-- Turns the combined manuscript into print-ready HTML for WeasyPrint (6 x 9 in paperback).
--   * # Book title + the lines under it -> a title page block
--   * each ## section is wrapped in <div class="sec front|chapter|back ..." id="s-..."> so the
--     CSS can start chapters on right-hand pages and the contents can link to them
--   * "Chapter 3: Price Like..." -> data-num="Chapter 3" + title "Price Like...", for the opener
--   * Contents list -> links that the CSS turns into "title ..... page number"
--   * ISBN lines: replaced with the ISBN from the ISBN environment variable, or dropped if unset
--   * IMPRINT (environment): replaces the "Published by ..." line on the copyright page; with
--     "Independently published" (a free KDP ISBN) the title page shows no publisher line
--   * "[Optional: ...]" author-note lines are dropped
--   * "- [ ]" checklists -> a div.checklist of paragraphs (the CSS draws the box)
--   * tables lose pandoc's equal column widths so they size to their content

local ISBN = os.getenv('ISBN')
local IMPRINT = os.getenv('IMPRINT')
if IMPRINT == '' then IMPRINT = nil end

local function slug(text)
  return (text:lower():gsub('[^%w%s-]', ''):gsub('%s+', '-'))
end

local function kind(name)
  if name == 'Copyright' or name == 'Dedication' or name == 'Contents' then return 'front' end
  if name:find('^Chapter %d') or name:find('^Introduction') then return 'chapter' end
  return 'back'
end

local function strip_box(inlines)
  -- drop the leading "☐" and the space after it
  local out, skipping = {}, true
  for _, il in ipairs(inlines) do
    if skipping and il.t == 'Str' and il.text == '\u{2610}' then
    elseif skipping and il.t == 'Space' then skipping = false
    else skipping = false; table.insert(out, il) end
  end
  return out
end

-- let tables size their columns to the content instead of pandoc's equal widths
function Table(t)
  for i, c in ipairs(t.colspecs) do t.colspecs[i] = { c[1], pandoc.ColWidthDefault } end
  return t
end

function Pandoc(doc)
  local ids = {}
  for _, b in ipairs(doc.blocks) do
    if b.t == 'Header' and b.level == 2 then
      local name = pandoc.utils.stringify(b.content)
      ids[name] = 's-' .. slug(name)
    end
  end

  local out, title, section = {}, {}, 'title'
  local doc_out, cur_attr = out, nil
  local function flush()
    if cur_attr then table.insert(doc_out, pandoc.Div(out, cur_attr)) end
  end
  for _, b in ipairs(doc.blocks) do
    if section == 'title' and not (b.t == 'Header' and b.level == 2) then
      if b.t == 'Header' and b.level == 1 then
        -- "The Millionaire" / "Forward Line" on two lines
        local t = pandoc.utils.stringify(b.content)
        local a, c = t:match('^(.-) (Forward Line)$')
        local inl = a and { pandoc.Str(a), pandoc.LineBreak(), pandoc.Str(c) } or b.content
        table.insert(title, pandoc.Div({ pandoc.Para(inl) }, pandoc.Attr('', { 'book-title' })))
      elseif b.t == 'Para' then
        local cls = ({ 'subtitle', 'author' })[#title] or 'extra'
        local a, c = pandoc.utils.stringify(b):match('^(.-Guide) (to .+)$')
        if cls == 'subtitle' and a then
          b = pandoc.Para({ pandoc.Emph({ pandoc.Str(a), pandoc.LineBreak(), pandoc.Str(c) }) })
        end
        table.insert(title, pandoc.Div({ b }, pandoc.Attr('', { cls })))
        local pub = IMPRINT or 'HELAO2 (PVT) LTD'
        if cls == 'author' and pub ~= 'Independently published' then
          table.insert(title, pandoc.Div({ pandoc.Para({ pandoc.Str(pub) }) },
            pandoc.Attr('', { 'publisher' })))
        end
      end

    elseif b.t == 'Header' and b.level == 2 then
      if section == 'title' then
        table.insert(doc_out, pandoc.Div(title, pandoc.Attr('titlepage', { 'titlepage' })))
      end
      local name = pandoc.utils.stringify(b.content)
      section = name
      flush()
      cur_attr = pandoc.Attr(ids[name], { 'sec', kind(name), slug(name):match('^[%a]+') })
      out = {}
      b.identifier = ''
      local num, rest = name:match('^(Chapter %d+): (.+)$')
      if not num then num, rest = name:match('^(Introduction): (.+)$') end
      if num then
        b.attributes['data-num'] = num
        b.content = pandoc.Inlines(rest)
      end
      table.insert(out, b)

    elseif section == 'Contents' and b.t == 'BulletList' then
      local items = {}
      for _, item in ipairs(b.content) do
        local name = pandoc.utils.stringify(item)
        local target = ids[name]
        table.insert(items, pandoc.Para({ pandoc.Link(name, '#' .. target) }))
      end
      table.insert(out, pandoc.Div(items, pandoc.Attr('', { 'toc-list' })))
      table.insert(out, pandoc.Div({}, pandoc.Attr('', { 'front-filler' })))

    elseif section == 'Copyright' and IMPRINT and pandoc.utils.stringify(b):find('^Published by') then
      table.insert(out, pandoc.Para({ pandoc.Str(IMPRINT) }))

    elseif section == 'Copyright' and pandoc.utils.stringify(b):find('^ISBN') then
      local text = pandoc.utils.stringify(b)
      if ISBN and ISBN ~= '' and text:find('Paperback') then
        table.insert(out, pandoc.Para({ pandoc.Str('ISBN: ' .. ISBN) }))
      end

    elseif b.t == 'Para' and pandoc.utils.stringify(b):find('^%[Optional') then
      -- dropped

    elseif b.t == 'BulletList' and #b.content > 0
        and pandoc.utils.stringify(b.content[1]):find('^\u{2610}') then
      local paras = {}
      for _, item in ipairs(b.content) do
        local inl = {}
        for _, blk in ipairs(item) do
          if blk.content then for _, il in ipairs(blk.content) do table.insert(inl, il) end end
        end
        table.insert(paras, pandoc.Para(strip_box(inl)))
      end
      table.insert(out, pandoc.Div(paras, pandoc.Attr('', { 'checklist' })))

    else
      table.insert(out, b)
    end
  end
  flush()
  return pandoc.Pandoc(doc_out, doc.meta)
end
