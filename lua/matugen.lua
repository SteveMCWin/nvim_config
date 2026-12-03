 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#151310',
    base01 = '#211f1b',
    base02 = '#2c2a26',
    base03 = '#979082',
    base04 = '#cec6b7',
    base05 = '#e7e2db',
    base06 = '#e7e2db',
    base07 = '#e7e2db',
    base08 = '#ffb4ab',
    base09 = '#bbcda1',
    base0A = '#d1c5ab',
    base0B = '#dac58f',
    base0C = '#bbcda1',
    base0D = '#dac58f',
    base0E = '#d1c5ab',
    base0F = '#eee1c6',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  hi('TelescopeNormal',         { fg = '#e7e2db',          bg = '#151310' })
  hi('TelescopeBorder',         { fg = '#979082',             bg = '#151310' })
  hi('TelescopePromptNormal',   { fg = '#e7e2db',          bg = '#151310' })
  hi('TelescopePromptBorder',   { fg = '#979082',             bg = '#151310' })
  hi('TelescopePromptPrefix',   { fg = '#dac58f',             bg = '#151310' })
  hi('TelescopePromptCounter',  { fg = '#cec6b7',  bg = '#151310' })
  hi('TelescopePromptTitle',    { fg = '#151310',             bg = '#dac58f' })
  hi('TelescopePreviewTitle',   { fg = '#151310',             bg = '#d1c5ab' })
  hi('TelescopeResultsTitle',   { fg = '#151310',             bg = '#bbcda1' })
  hi('TelescopeSelection',      { fg = '#e7e2db',          bg = '#2c2a26' })
  hi('TelescopeSelectionCaret', { fg = '#dac58f',             bg = '#2c2a26' })
  hi('TelescopeMatching',       { fg = '#dac58f',             bold = true })
end

 -- Register a signal handler for SIGUSR1 (matugen updates)
 local signal = vim.uv.new_signal()
 signal:start(
   'sigusr1',
   vim.schedule_wrap(function()
     package.loaded['matugen'] = nil
     require('matugen').setup()
   end)
 )

 return M
