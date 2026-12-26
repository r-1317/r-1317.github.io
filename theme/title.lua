-- A leading H1 can serve as the page title without YAML front matter.
function Pandoc(doc)
  local first = doc.blocks[1]
  if not doc.meta.title and first and first.t == "Header" and first.level == 1 then
    doc.meta.title = first.content
    doc.meta.titleid = first.identifier
    doc.blocks:remove(1)
  end
  if not doc.meta.title and not doc.meta.pagetitle then
    doc.meta.pagetitle = pandoc.path.split_extension(pandoc.path.filename(PANDOC_STATE.input_files[1]))
  end
  return doc
end
