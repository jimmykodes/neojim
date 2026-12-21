local Base = require("statusline.components.languages.base")

local utils = require "statusline.utils"
local version = ""

vim.system({ "go", "mod", "edit", "-json" }, function(out)
	if out.code ~= 0 then
		return
	end
	version = vim.json.decode(out.stdout).Go
	utils.redraw()
end)

return Base.extend({
	render = function()
		local icon, _ = require("nvim-web-devicons").get_icon_by_filetype("go")
		return icon .. " " .. version
	end,
})
