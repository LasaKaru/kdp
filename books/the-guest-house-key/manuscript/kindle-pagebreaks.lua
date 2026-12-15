-- Pandoc filter for Kindle Create / Word: page break before every chapter (##) heading,
-- and centered "* * *" scene breaks instead of horizontal rules.
local pagebreak = pandoc.RawBlock('openxml', '<w:p><w:r><w:br w:type="page"/></w:r></w:p>')
local first_h2 = true
function Header(el)
  if el.level == 2 then
    return { pagebreak, el }
  end
end
function HorizontalRule()
  return pandoc.RawBlock('openxml', '<w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="240" w:after="240"/></w:pPr><w:r><w:t>* * *</w:t></w:r></w:p>')
end
