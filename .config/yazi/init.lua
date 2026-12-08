if ya.target_os() == "macos" then
	require("mactag"):setup({
		-- Keys used to add or remove tags
		keys = {
			r = "レッド",
			o = "オレンジ",
			y = "イエロー",
			g = "グリーン",
			b = "ブルー",
			p = "パープル",
		},
		-- Colors used to display tags
		colors = {
			["レッド"] = "#ee7b70",
			["オレンジ"] = "#f5bd5c",
			["イエロー"] = "#fbe764",
			["グリーン"] = "#91fc87",
			["ブルー"] = "#5fa3f8",
			["パープル"] = "#cb88f8",
		},
		-- Order of the color circle showing in the line mode
		order = 500,
	})
end

function Linemode:size_and_mtime()
	local time = math.floor(self._file.cha.mtime or 0)
	if time == 0 then
		time = ""
	elseif os.date("%Y", time) == os.date("%Y") then
		time = os.date("%m/%d %H:%M", time) -- 今年のファイル: 12/09 14:30
	else
		time = os.date("%Y/%m/%d", time) -- 去年以前のファイル: 2025/03/01
	end

	local size = self._file:size()
	return string.format("%s %s", size and ya.readable_size(size) or "-", time)
end
