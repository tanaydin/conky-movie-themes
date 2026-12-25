-- North by Northwest (1959): eğik cephe ızgarası, mısır tarlası, ilaçlama uçağı
local _ENV = F.env()
local teal, green, red = '2E6A78', '3FA06A', 'D8402E'
theme {
    font = 'Liberation Sans', data = 'Lato', radius = 0,
    text = 'EAF2EE', dim = '92AEB0', label = 'A8DCC0', accent = 'FFD98A', warn = 'F0AE4A', crit = 'FF7260',
    bars = { '6CC896', 'E8C878', '8CC2D8', '9AA6A8', 'F0785A' }, net = { '8CC2D8', '6CC896' },
    names = { system = 'United Nations Plaza', net = 'Wrong Man Paged', io = '20th Century Ltd.', proc = 'Section Agents', weather = 'Prairie Stop, Hwy 41' }, title_h = 26,
    title = function(y, name, note) poly({ PAD, y + 3, PAD + 14, y + 7, PAD + 14, y + 10, PAD, y + 6 }, '6CC896') poly({ PAD, y + 9, PAD + 14, y + 13, PAD + 14, y + 16, PAD, y + 12 }, 'E8C878') text(name, PAD + 22, y + 15.5, 14.5, 'EAF2EE', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, '92AEB0', 'r', false, 'Lato') end line({ PAD, y + 20, W - PAD, y + 22.6 }, '6CC896', 1) end,
    bar = function(x, y, w, h, pct, c, ghost) for i = 0, w // 6 - 1 do local X, p = x + i * 6, (i + 0.5) / (w // 6) * 100 poly({ X, y + 2, X + 4.6, y + 0.4, X + 4.6, y + h - 2, X, y + h - 0.4 }, p <= pct and c or p <= ghost and c or '2A4850', p > pct and p <= ghost and 0.4 or 1) end end,
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, '8FC2D4' }, { 1, 'EFE3B8' } }) clip(0, 0, 176, 200, function() rect(0, 0, 176, 200, teal) for i = -4, 14 do line({ 0, i * 24, 176, i * 24 + 44 }, '5E9AA4', 1.2) end for i = 0, 6 do line({ i * 30, 0, i * 30, 200 }, '5E9AA4', 1.2) end end) poly({ 176, 0, 196, 0, 176, 200 }, teal)
        rect(168, 126, 260, 74, 'C9A85A') local r = random(311) for i = 0, 130 do local x, y = r(300, 424), r(118, 200) line({ x, y, x + r(-3, 3), y - r(12, 24) }, i % 3 == 0 and 'A8882E' or '7E8A32', 2) end poly({ 206, 200, 272, 124, 280, 124, 290, 200 }, 'E3D2A0') line({ 180, 126, 180, 92 }, '4A3A28', 2) rect(172, 90, 17, 11, 'EFE8D4')
        local dx = math.sin(second() / 9) * 6 at(352 + dx, 58, 0.16, -1.15, 1.15, function() F.blob({ -30, -2, -20, -7, 18, -8, 28, -3, 24, 5, -14, 4 }, 'E8C23A') rect(-9, -17, 34, 3, '9A3A24') rect(-7, 5, 30, 3, '9A3A24') line({ -2, -15, -2, 6 }, '3A2E22', 1.4) line({ 17, -15, 17, 6 }, '3A2E22', 1.4) poly({ -30, -3, -37, -14, -24, -5 }, '9A3A24') dot(9, 12, 3.6, '2A221C') oval(30, -2, 1.6, 13, '2A221C', 0.5) dot(4, -10, 3, '2A221C') end) for i = 0, 7 do oval(384 + dx + i * 9, 64 - i * 2, 9 + i * 2, 5, 'FFFFFF', 0.45) end
        at(246, 186, 0.2, 1.7, 1.7, function() line({ -1, -17, -12, -6, -18, -9 }, '4A5664', 4.4) line({ 2, -17, 9, -6, 7, 4 }, '4A5664', 4.4) F.blob({ -7, -15, -7, -33, 6, -34, 8, -15 }, '5E6C7C') line({ 5, -31, 15, -22, 21, -28 }, '5E6C7C', 4) line({ -5, -31, -14, -23, -10, -15 }, '5E6C7C', 4) dot(1, -39, 4.8, 'E3B48C') F.blob({ -4, -40, -3, -45, 4, -45, 6, -40, 1, -42 }, '3A3430') end)
        F.stamp(PAD - 2, 72, { size = 54, c = 'FFFFFF', c2 = 'FFD98A', c3 = 'E3F0EE' })
    end, paper = F.fade('234650', '102228'),
}
