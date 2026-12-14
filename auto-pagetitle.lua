-- Use the first level-1 heading as the browser title when no explicit title is set.
function Pandoc(doc)
  if doc.meta.title then
    return doc
  end

  local filename = pandoc.path.filename(quarto.doc.input_file)
  local filename_title = filename:gsub("%.[^.]+$", "")
  local pagetitle = pandoc.utils.stringify(doc.meta.pagetitle or "")

  -- If the pagetitle is explicitly set and does not match the filename, we leave it alone.
  -- Note (edge case): an explicit pagetitle matching the filename is indistinguishable
  --   from Quarto's fallback, and thus we allow it to be overridden by a level-1 heading.
  if pagetitle ~= "" and pagetitle ~= filename_title then
    return doc
  end

  for _, block in ipairs(doc.blocks) do
    if block.t == "Header" and block.level == 1 then
      doc.meta.pagetitle = pandoc.utils.stringify(block.content)
      break
    end
  end

  return doc
end
