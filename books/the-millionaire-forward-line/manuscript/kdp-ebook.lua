-- Builds the KDP-upload eBook .docx from the combined manuscript.
--   * Book title  -> "Book Title" style (not a heading, so it stays out of the Kindle TOC)
--   * Chapters and back matter -> Heading 1 (KDP builds the clickable Kindle TOC from these)
--   * A real page break (the same break Word's Ctrl+Enter makes) before every section
--   * Copyright and Dedication pages carry no visible heading
--   * Contents -> a real Word Table of Contents field (References > Table of Contents,
--     hyperlinks, no page numbers) inside a 'Table of Contents' content control, with a
--     bookmark named 'toc' on its heading. This is what KDP's TOC check looks for.
--   * ISBN placeholder lines are dropped (a Kindle eBook needs no ISBN)
--   * "[Optional: ...]" author-note lines are dropped
--   * "- [ ]" checklists -> "Checklist" paragraphs (a box, no bullet, hanging indent)
--   * ### and #### subheadings -> Heading 2 and Heading 3 (kept out of the Kindle TOC)
--   * "---" scene breaks -> centered "* * *"

local PAGEBREAK = pandoc.RawBlock('openxml',
  '<w:p><w:r><w:br w:type="page"/></w:r></w:p>')

local function styled(style, blocks)
  return pandoc.Div(blocks, pandoc.Attr('', {}, {['custom-style'] = style}))
end

local function slug(text)
  local s = text:lower():gsub('[^%w%s-]', ''):gsub('%s+', '-')
  return s
end

local SILENT = { ['Copyright'] = 'Copyright Text', ['Dedication'] = 'Dedication' }
local FRONT_HEADED = { ['Contents'] = true }

local function xml(text)
  return (text:gsub('&', '&amp;'):gsub('<', '&lt;'):gsub('>', '&gt;'))
end

-- Word TOC field whose cached result is one hyperlinked "TOC 1" paragraph per Heading 1
local function word_toc(entries)
  local x = {'<w:sdt><w:sdtPr><w:docPartObj><w:docPartGallery w:val="Table of Contents"/>',
             '<w:docPartUnique/></w:docPartObj></w:sdtPr><w:sdtContent>'}
  for i, e in ipairs(entries) do
    local p = '<w:p><w:pPr><w:pStyle w:val="TOC1"/></w:pPr>'
    if i == 1 then
      p = p .. '<w:r><w:fldChar w:fldCharType="begin"/></w:r>'
             .. '<w:r><w:instrText xml:space="preserve"> TOC \\o "1-1" \\h \\z \\u \\n </w:instrText></w:r>'
             .. '<w:r><w:fldChar w:fldCharType="separate"/></w:r>'
    end
    p = p .. '<w:hyperlink w:anchor="' .. e.id .. '" w:history="1"><w:r><w:t xml:space="preserve">'
          .. xml(e.title) .. '</w:t></w:r></w:hyperlink>'
    if i == #entries then p = p .. '<w:r><w:fldChar w:fldCharType="end"/></w:r>' end
    table.insert(x, p .. '</w:p>')
  end
  table.insert(x, '</w:sdtContent></w:sdt>')
  return pandoc.RawBlock('openxml', table.concat(x))
end

-- inline content -> Word runs (keeps italics such as the Book 2 title)
local function runs(inlines, italic)
  local r = {}
  for _, il in ipairs(inlines) do
    if il.t == 'Emph' then
      table.insert(r, runs(il.content, true))
    else
      local t = (il.t == 'Space' or il.t == 'SoftBreak') and ' ' or pandoc.utils.stringify(il)
      table.insert(r, '<w:r>' .. (italic and '<w:rPr><w:i/></w:rPr>' or '')
        .. '<w:t xml:space="preserve">' .. xml(t) .. '</w:t></w:r>')
    end
  end
  return table.concat(r)
end

-- Heading 1 paragraph carrying the _Toc bookmark the Table of Contents links to
local function heading1(inlines, id, n)
  return pandoc.RawBlock('openxml', '<w:p><w:pPr><w:pStyle w:val="Heading1"/></w:pPr>'
    .. '<w:bookmarkStart w:id="' .. (9100 + n) .. '" w:name="' .. id .. '"/>' .. runs(inlines)
    .. '<w:bookmarkEnd w:id="' .. (9100 + n) .. '"/></w:p>')
end

local TOC_HEADING = pandoc.RawBlock('openxml',
  '<w:p><w:pPr><w:pStyle w:val="FrontHeading"/></w:pPr><w:bookmarkStart w:id="9001" w:name="toc"/>'
  .. '<w:r><w:t>Contents</w:t></w:r><w:bookmarkEnd w:id="9001"/></w:p>')

function Pandoc(doc)
  -- first pass: every section that becomes a Heading 1 gets a Word-style _Toc bookmark id
  local ids, entries = {}, {}
  for _, b in ipairs(doc.blocks) do
    if b.t == 'Header' and b.level == 2 then
      local name = pandoc.utils.stringify(b.content)
      if not SILENT[name] and not FRONT_HEADED[name] then
        ids[name] = { id = string.format('_Toc%06d', #entries + 1), n = #entries + 1 }
        table.insert(entries, { id = ids[name].id, title = name })
      end
    end
  end

  local out = {}
  local afterHeading = false   -- the paragraph right after a chapter heading is not indented
  local section = 'title'     -- current H2 section name ('title' = title page)
  local bodyStyle = 'Centered'

  for _, b in ipairs(doc.blocks) do
    if b.t == 'Header' and b.level == 1 then
      table.insert(out, styled('Book Title', { pandoc.Para(b.content) }))

    elseif b.t == 'Header' and b.level == 2 then
      local name = pandoc.utils.stringify(b.content)
      section = name
      table.insert(out, PAGEBREAK)
      if SILENT[name] then
        bodyStyle = SILENT[name]
      elseif name == 'Contents' then
        bodyStyle = nil
        table.insert(out, TOC_HEADING)
        table.insert(out, word_toc(entries))
      elseif FRONT_HEADED[name] then
        bodyStyle = nil
        table.insert(out, styled('Front Heading', { pandoc.Para(b.content) }))
      else
        bodyStyle = nil
        table.insert(out, heading1(b.content, ids[name].id, ids[name].n))
        afterHeading = true
      end

    elseif b.t == 'Header' and b.level >= 3 then
      b.level = b.level - 1
      table.insert(out, b)
      afterHeading = true

    elseif b.t == 'BulletList' and #b.content > 0
        and pandoc.utils.stringify(b.content[1]):find('^\u{2610}') then
      -- task-list checklist: one "Checklist" paragraph per item (box, no bullet)
      for _, item in ipairs(b.content) do
        local inl = {}
        for _, blk in ipairs(item) do
          if blk.content then for _, il in ipairs(blk.content) do table.insert(inl, il) end end
        end
        table.insert(out, styled('Checklist', { pandoc.Para(inl) }))
      end

    elseif b.t == 'Para' and pandoc.utils.stringify(b):find('^%[Optional') then
      -- drop optional author-note placeholders from the eBook

    elseif section == 'Contents' and b.t == 'BulletList' then
      -- replaced by the Word TOC field above

    elseif b.t == 'HorizontalRule' then
      table.insert(out, styled('Scene Break', { pandoc.Para({ pandoc.Str('*'), pandoc.Space(),
        pandoc.Str('*'), pandoc.Space(), pandoc.Str('*') }) }))

    elseif section == 'Copyright' and pandoc.utils.stringify(b):find('%[Insert') then
      -- drop ISBN placeholders from the eBook

    elseif afterHeading and b.t == 'Para' then
      afterHeading = false
      table.insert(out, styled('First Paragraph', { b }))

    elseif bodyStyle then
      table.insert(out, styled(bodyStyle, { b }))

    else
      table.insert(out, b)
    end
  end
  return pandoc.Pandoc(out, doc.meta)
end
