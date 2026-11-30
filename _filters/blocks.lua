-- Two blocks for the materials pages.
--
-- Datasets: a card that links to the session's data folder.
--
--   ::: {.datasets href="https://drive.google.com/drive/folders/…" title="Workshop datasets"}
--   One or two sentences on what is in the folder.
--   :::
--
-- Code step: one chunk of code that folds open, numbered within its part,
-- with Quarto's Copy button on the code.
--
--   ::: {.code-step title="Load the records"}
--   Optional sentence on what the code does.
--
--   ```python
--   import pandas as pd
--   ```
--   :::

local function escape(s)
  return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

local function datasets(div)
  local href = div.attributes["href"] or ""
  local title = escape(div.attributes["title"] or "Datasets")
  local label = escape(div.attributes["label"] or "Open the folder")
  local blocks = pandoc.List({
    pandoc.RawBlock("html", '<div class="datasets-card"><span class="dc-mark" aria-hidden="true"></span><div class="dc-body"><p class="dc-title">' .. title .. '</p>')
  })
  blocks:extend(div.content)
  blocks:insert(pandoc.RawBlock("html",
    '<a class="datasets-button" href="' .. escape(href) .. '" target="_blank" rel="noopener">' .. label .. '</a></div></div>'))
  return blocks
end

local function code_step(div)
  local title = escape(div.attributes["title"] or "Code")
  local open = div.attributes["open"] == "true" and " open" or ""
  local blocks = pandoc.List({
    pandoc.RawBlock("html", '<details class="code-step"' .. open .. '><summary><span class="cs-no" aria-hidden="true"></span><span class="cs-title">' .. title .. '</span></summary><div class="cs-body">')
  })
  blocks:extend(div.content)
  blocks:insert(pandoc.RawBlock("html", '</div></details>'))
  return blocks
end

function Div(div)
  if div.classes:includes("datasets") then return datasets(div) end
  if div.classes:includes("code-step") then return code_step(div) end
  return nil
end
