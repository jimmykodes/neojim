local Base = require("statusline.components.languages.base")

return Base.extend({
	render = function()
		local icon, _ = require("nvim-web-devicons").get_icon_by_filetype("python")
		if vim.env.VIRTUAL_ENV ~= nil then
			return icon .. " " .. vim.fs.basename(vim.env.VIRTUAL_ENV)
		else
			return icon
		end
	end,
})
