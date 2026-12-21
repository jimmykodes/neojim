local Base = require("statusline.components.languages.base")

local languages = setmetatable({
	python = require('statusline.components.languages.python'),
	go = require('statusline.components.languages.go'),
}, { __index = function() return Base end })


return {
	hl = function() return languages[vim.bo.filetype].hl() end,
	show = function() return languages[vim.bo.filetype].show() end,
	render = function() return languages[vim.bo.filetype].render() end,
}
