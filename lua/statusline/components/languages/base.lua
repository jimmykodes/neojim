local devicons = require("nvim-web-devicons")

local Base = {}

Base.hl = function()
	local _, hl = devicons.get_icon_by_filetype(vim.bo.filetype)
	if hl ~= nil then
		return hl
	end
end

Base.show = function()
	local icon, _ = devicons.get_icon_by_filetype(vim.bo.filetype)
	return icon ~= nil
end

Base.render = function()
	local icon, _ = devicons.get_icon_by_filetype(vim.bo.filetype)
	if icon ~= nil then
		return icon
	end
end

Base.extend = function(obj)
	return setmetatable(obj, { __index = Base })
end

return Base
