-- I Swear (2025): kendiliğinden kıvılcımlanan sözcükler, İskoç kasabası, ekose, cesaret madalyası
local _ENV = F.env()
local navy, red, gold = '1E3454', 'D8433A', 'F0BE4A'
local function spark(x, y, s, c) for i = 0, 7 do local a = i * math.pi / 4 + 0.2 local q = i % 2 == 0 and 1 or 0.6 line({ x + math.cos(a) * 3.4 * s, y + math.sin(a) * 3.4 * s, x + math.cos(a) * 8 * s * q, y + math.sin(a) * 8 * s * q }, c, 1.6 * s) end end
theme {
    font = 'Ubuntu', data = 'Lato', radius = 8,
    text = 'EDF1F6', dim = '98A9C0', label = '9CC4EC', accent = gold, warn = 'F2A44A', crit = 'FF7464',
    bars = { red, '6CA8E0', gold, '8E9CB4', 'F0824A' }, net = { '6CA8E0', red },
    names = { system = 'Community Centre', net = 'Words That Escape', io = 'Library Hush', proc = 'Tics', weather = 'Galashiels Drizzle' }, title_h = 26,
    title = F.icon_title(function(x, y, i) spark(x, y, 0.95, i % 2 == 0 and gold or red) end, 'EDF1F6', { rule = '4A6488', size = 15.5 }),
    -- ani sıçramalı ses dalgası
    bar = function(x, y, w, h, pct, c, ghost) local r, n = random(math.floor(x + y * 3)), w // 4 for i = 0, n - 1 do local p, k = (i + 0.5) / n * 100, r() ^ 3 * 9 + 2 rrect(x + i * 4, y + h / 2 - k / 2, 2.4, k, 1.1, p <= pct and c or p <= ghost and c or '3A4E6C', p > pct and p <= ghost and 0.4 or 1) end end,
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, '5E7EA4' }, { 1, 'D5DCE0' } }) F.hills(312, 96, 16, 200, '6E8A78', 1, 70, true) F.hills(313, 120, 9, 200, '5A7462', 1, 50, true) for i = 0, 4 do F.house(186 + i * 48, 172, 42, 34 + i % 2 * 9, ({ 'B9A894', '9E8E7E', 'C9BCA8' })[i % 3 + 1], '4A5058', 'FBE3A0') end poly({ 352, 138, 352, 92, 361, 66, 370, 92, 370, 138 }, '7E746A') rect(0, 172, W, 28, '4E5660') rect(0, 184, W, 2, 'E3E6E0', 0.6)
        F.man(270, 190, 1.5, navy, { coat = true }) local t = second() % 3 at(300, 118, 0, 1, 1, function() F.blob({ -22, 10, -24, -16, 0, -25, 34, -23, 56, -6, 50, 14, 14, 20, -8, 18, -22, 30 }, 'FFFFFF') for i = 0, 3 do text(({ '#', '!', '@', '*' })[(i + t) % 4 + 1], -10 + i * 15, 5 + (i + t) % 2 * 3, 18, ({ red, '3A78B8', gold, navy })[i + 1], 'c', true) end end) spark(284, 134, 1.5, gold)
        for i = 0, 10 do rect(i * 40, 196, 20, 4, red) rect(i * 40 + 20, 196, 20, 4, navy) end F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = 'FFE08A', c3 = '14243C' })
        at(40, 164, 0, 1, 1, function() poly({ -8, -20, 0, -20, 4, 0, -4, 0 }, navy) poly({ 8, -20, 0, -20, -4, 0, 4, 0 }, red) dot(0, 8, 11, gold) F.star(0, 8, 7, 'FFF2C8') end)
    end, paper = F.fade('24395A', '121E32'),
}
