-- Lawrence of Arabia (1962): serap içinden gelen develi, kum tepeleri, dev güneş, kibrit
local _ENV = F.env()
local sand, sun, night = 'E8B468', 'FFF2C4', '3A2416'
local function camel(x, y, s, c) at(x, y, 0, s, s, function() F.blob({ -24, -24, -22, -36, -8, -39, 0, -50, 9, -39, 22, -36, 22, -24, 0, -21 }, c) F.flow({ 20, -30, 31, -24, 34, -42, 33, -53 }, c, 5) F.blob({ 29, -52, 33, -58, 46, -53, 44, -49, 34, -48 }, c) for _, q in ipairs({ -20, -14, 13, 19 }) do line({ q, -26, q + 1, -12, q - 1, 0 }, c, 3) end line({ -23, -32, -28, -18 }, c, 2) F.blob({ -7, -46, -5, -66, 3, -72, 9, -62, 10, -44 }, 'F6F1E4') dot(3, -72, 4.6, 'F6F1E4') line({ 6, -62, 19, -84 }, c, 1.4) end) end
theme {
    font = 'P052', data = 'Lato', radius = 3,
    text = 'FBEBD0', dim = 'C2A27C', label = 'F4C67A', accent = 'FFD890', warn = 'F2A640', crit = 'FF7452',
    bars = { 'E8A04A', '7FB3BE', 'F0D39A', 'B08E72', 'E8703A' }, net = { '7FB3BE', 'E8A04A' },
    names = { system = 'Aqaba, from the Land', net = 'Telegraph Line', io = 'The Well', proc = 'The Caravan', weather = 'The Sun’s Anvil' }, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 16.5, 18, 'F4C67A', 'l', false, nil, true) if note then text(note, W - PAD, y + 16, 10.5, 'C2A27C', 'r', false, 'Lato') end F.flow({ PAD, y + 23, PAD + 70, y + 20.6, PAD + 150, y + 24, PAD + 260, y + 21, W - PAD, y + 23.4 }, 'E8A04A', 1.2) end,
    -- kum tepeleri: yüzdeye kadar rüzgârda yürüyen iz
    bar = function(x, y, w, h, pct, c, ghost) local function dune(q, col, a) if q > 1 then clip(x, y - 1, w * q / 100, h + 2, function() for i = 0, w // 22 + 1 do F.blob({ x + i * 22 - 3, y + h, x + i * 22 + 6, y + 3, x + i * 22 + 12, y + 1.6, x + i * 22 + 20, y + h * 0.7, x + i * 22 + 26, y + h }, col, a) end end) end end dune(100, '5E4028') dune(ghost, c, 0.35) dune(pct, c) rect(x, y + h - 0.6, w, 0.8, '8E6A48') end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, 'E8763A' }, { 0.6, 'F8C878' }, { 1, 'F2C684' } }) glow(300, 98, 150, sun, 0.8) dot(300, 98, 48, sun) local t = second() for i = 0, 5 do rect(200, 122 + i * 4, 210, 1.2, 'F8C878', 0.8) end
        F.blob({ -20, 220, -20, 146, 90, 136, 210, 128, 330, 134, 450, 122, 450, 220 }, 'E0A45A') F.blob({ 90, 220, 170, 176, 270, 152, 330, 160, 450, 146, 450, 220 }, 'C47E3C') F.blob({ -20, 220, -20, 170, 70, 160, 190, 178, 320, 196, 330, 220 }, 'A8622C')
        camel(296 + math.sin(t / 9) * 3, 134, 0.72, night) at(296, 136, 0, 0.72, -0.35, function() rect(-24, 0, 48, 1, night, 0.2) F.blob({ -22, -36, 0, -50, 22, -36, 18, -22, -18, -22 }, night, 0.22) end) for i = 0, 4 do camel(368 + i * 14, 150 - i * 1.4, 0.2, night) end
        line({ 40, 178, 78, 160 }, 'F6E3BC', 2.4) F.flame(80, 163, 0.7) F.stamp(PAD - 2, 72, { size = 58, c = 'FFF6E0', c2 = '7A2A10', c3 = night })
    end, paper = F.fade('4E301C', '24150C'),
}
