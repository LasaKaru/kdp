-- Builds the KDP-upload eBook .docx from the combined manuscript.
--   * Book title  -> "Book Title" style (not a heading, so it stays out of the Kindle TOC)
--   * Chapters and back matter -> Heading 1 (KDP builds the clickable Kindle TOC from these)
--   * A real page break (the same break Word's Ctrl+Enter makes) before every section
--   * Copyright and Dedication pages carry no visible heading
--   * Contents list -> hyperlinks that jump to each Heading 1
--   * ISBN placeholder lines are dropped (a Kindle eBook needs no ISBN)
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
local FRONT_HEADED = { ['A Note Before You Begin'] = true, ['Contents'] = true }

function Pandoc(doc)
  local out = {}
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
      elseif FRONT_HEADED[name] then
        bodyStyle = nil
        table.insert(out, styled('Front Heading', { pandoc.Para(b.content) }))
      else
        bodyStyle = nil
        table.insert(out, pandoc.Header(1, b.content, pandoc.Attr(slug(name), {}, {})))
      end

    elseif section == 'Contents' and b.t == 'BulletList' then
      for _, item in ipairs(b.content) do
        local inl = item[1].content
        local target = '#' .. slug(pandoc.utils.stringify(inl))
        table.insert(out, styled('Contents Entry', { pandoc.Para({ pandoc.Link(inl, target) }) }))
      end

    elseif b.t == 'HorizontalRule' then
      table.insert(out, styled('Scene Break', { pandoc.Para({ pandoc.Str('*'), pandoc.Space(),
        pandoc.Str('*'), pandoc.Space(), pandoc.Str('*') }) }))

    elseif section == 'Copyright' and pandoc.utils.stringify(b):find('%[Insert') then
      -- drop ISBN placeholders from the eBook

    elseif bodyStyle then
      table.insert(out, styled(bodyStyle, { b }))

    else
      table.insert(out, b)
    end
  end
  return pandoc.Pandoc(out, doc.meta)
end
