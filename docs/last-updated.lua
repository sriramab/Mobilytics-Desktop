-- "Last updated" date for each page of the website, taken from Git:
-- the date of the last commit that changed this page's .qmd file.
-- (Quarto's own "last-modified" uses the file date on disk, which on
-- GitHub Actions is always the time of the build.)
-- Without Git, or for a page that isn't committed yet, no date is shown.

local function git_date(path)
  local cmd = 'git log -1 --format=%cs -- "' .. path .. '"'
  local ok, pipe = pcall(io.popen, cmd)
  if not ok or not pipe then return nil end
  local out = pipe:read('*l')
  pipe:close()
  if out and out:match('^%d%d%d%d%-%d%d%-%d%d$') then return out end
  return nil
end

local MONTHS = { 'January', 'February', 'March', 'April', 'May', 'June', 'July',
  'August', 'September', 'October', 'November', 'December' }

-- 2026-12-08 -> 8 December 2026
local function pretty(iso)
  local y, m, d = iso:match('^(%d+)%-(%d+)%-(%d+)$')
  return tonumber(d) .. ' ' .. MONTHS[tonumber(m)] .. ' ' .. y
end

function Meta(meta)
  if not quarto.doc.is_format('html') then return nil end
  if meta['date-modified'] then return nil end   -- a date set by hand wins
  local input = quarto.doc.input_file
  if not input then return nil end
  local date = git_date(input)
  if date then
    meta['date-modified'] = pandoc.MetaString(pretty(date))
    return meta
  end
  return nil
end
