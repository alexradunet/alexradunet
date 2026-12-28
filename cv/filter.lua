-- Turn the canonical Markdown CV into explicit, print-friendly HTML.
local function attr(class)
  return pandoc.Attr("", { class }, {})
end

local function classified(block, class)
  return pandoc.Div({ block }, attr(class))
end

local function raw(html)
  return pandoc.RawBlock("html", html)
end

local function append_all(destination, source)
  for _, block in ipairs(source) do table.insert(destination, block) end
end

local function text(block)
  return pandoc.utils.stringify(block.content or block)
end

local function starts(block, prefix)
  return block.t == "Para" and text(block):sub(1, #prefix) == prefix
end

local function escape(value)
  return (value:gsub("&", "&amp;"):gsub('"', "&quot;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end

local function split_contact(block)
  local lines, line = {}, {}
  for _, inline in ipairs(block.content) do
    if inline.t == "SoftBreak" or inline.t == "LineBreak" then
      table.insert(lines, line)
      line = {}
    else
      table.insert(line, inline)
    end
  end
  table.insert(lines, line)

  local result = {}
  for _, content in ipairs(lines) do
    local paragraph = pandoc.Para(content)
    local label = text(paragraph):match("^([^:]+):"):lower()
    table.insert(result, classified(paragraph, "contact-" .. label))
  end
  return result
end

local function make_jobs(blocks)
  local jobs, current = {}, nil
  for _, block in ipairs(blocks) do
    if block.t == "Header" and block.level == 3 then
      current = { block }
      table.insert(jobs, current)
    elseif current then
      table.insert(current, block)
    end
  end

  local result = {}
  for _, job in ipairs(jobs) do
    table.insert(result, raw('<article class="job">'))
    local after_title = true
    for _, block in ipairs(job) do
      if block.t == "Header" then
        block.attr.classes = { "job-title" }
        table.insert(result, block)
      elseif after_title and block.t == "Para" then
        table.insert(result, classified(block, "job-meta"))
        after_title = false
      elseif block.t == "Para" and block.content[1] and block.content[1].t == "Emph" then
        table.insert(result, classified(block, "job-stack"))
      elseif block.t == "Para" then
        table.insert(result, classified(block, "job-summary"))
      else
        table.insert(result, block)
      end
    end
    table.insert(result, raw('</article>'))
  end
  return result
end

local function emit_section(output, section)
  local id = section.header.attr.identifier
  section.header.attr = pandoc.Attr("", { "section-title" }, {})
  table.insert(output, raw(('<section id="%s" class="section section-%s">'):format(escape(id), escape(id))))
  table.insert(output, section.header)
  local content = id == "experience" and make_jobs(section.content) or section.content
  append_all(output, content)
  table.insert(output, raw('</section>'))
end

function Pandoc(doc)
  local blocks = doc.blocks
  local first_rule, last_rule
  for i, block in ipairs(blocks) do
    if block.t == "HorizontalRule" then
      first_rule = first_rule or i
      last_rule = i
    end
  end
  if not first_rule then error("CV.md needs a horizontal rule after the introduction") end

  local title = blocks[1]
  local name = text(title):match("^(.-)%s+—") or text(title)
  title.content = pandoc.read(name, "markdown").blocks[1].content
  title.attr = pandoc.Attr("", { "name" }, {})

  local copy = { raw('<p class="eyebrow">Curriculum vitae</p>'), title }
  local contact, strengths = {}, {}
  local paragraph = 0
  for i = 2, first_rule - 1 do
    local block = blocks[i]
    if starts(block, "Location:") then
      append_all(contact, split_contact(block))
    elseif starts(block, "Core strengths:") then
      table.insert(strengths, block)
    else
      paragraph = paragraph + 1
      local class = ({ "role", "specialism", "intro" })[paragraph] or "intro"
      table.insert(copy, classified(block, class))
    end
  end

  local output = { raw('<header class="hero"><div class="hero-copy">') }
  append_all(output, copy)
  table.insert(output, raw('</div><img class="portrait" src="portrait.svg" alt="" width="1000" height="1440"></header>'))
  table.insert(output, pandoc.Div(contact, attr("contact")))
  table.insert(output, pandoc.Div(strengths, attr("strengths")))

  local sections, current, footer = {}, nil, {}
  for i = first_rule + 1, #blocks do
    local block = blocks[i]
    if i > last_rule then
      table.insert(footer, block)
    elseif block.t == "HorizontalRule" then
      current = nil
    elseif block.t == "Header" and block.level == 2 then
      current = { header = block, content = {} }
      table.insert(sections, current)
    elseif current then
      table.insert(current.content, block)
    end
  end

  local index = 1
  while index <= #sections do
    local section = sections[index]
    local following = sections[index + 1]
    local id = section.header.attr.identifier
    if id == "education" and following and following.header.attr.identifier == "certifications" then
      table.insert(output, raw('<div class="section-pair">'))
      emit_section(output, section)
      emit_section(output, following)
      table.insert(output, raw('</div>'))
      index = index + 2
    else
      emit_section(output, section)
      index = index + 1
    end
  end

  if #footer > 0 then table.insert(output, pandoc.Div(footer, attr("source-note"))) end
  return pandoc.Pandoc(output, doc.meta)
end
