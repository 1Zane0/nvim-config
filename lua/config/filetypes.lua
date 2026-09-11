-- Unreal Engine project/config/shader files don't have built-in filetype detection.
vim.filetype.add({
  extension = {
    uproject = "jsonc",
    uplugin = "jsonc",
    usf = "hlsl",
    ush = "hlsl",
  },
  pattern = {
    [".*/Config/.*%.ini"] = "dosini",
  },
})
