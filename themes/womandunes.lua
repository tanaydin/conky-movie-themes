-- Woman in the Dunes (1964): akan kum dalgaları, çukurdaki kulübe, ip merdiven, böcek
local _ENV = F.env()
local sand, dk = 'D8CDB4', '1B1916'
theme {
    font = 'Noto Serif CJK JP', data = 'Lato', radius = 2,
    text = 'EFE8D8', dim = 'A39A86', label = 'D9CCAA', accent = 'FFF0C8', warn = 'DDA658', crit = 'E47660',
    bars = { 'D9CCAA', 'A9B0A8', 'C4A878', '8C8678', 'D88A5A' }, net = { 'A9B0A8', 'C4A878' },
    names = { system = '砂の女  Suna no Onna', net = '縄梯子  Rope Ladder', io = '砂  Shovelling Sand', proc = '村人  The Villagers', weather = '乾き  Thirst' }, title_h = 27, graph = area_graph,
    title = function(y, name, note) text(name, PAD, y + 15.5, 14, 'EFE8D8', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, 'A39A86', 'r', false, 'Lato') end for k = 0, 2 do F.flow({ PAD, y + 21 + k * 2, PAD + 60, y + 19.6 + k * 2, PAD + 130, y + 22 + k * 2, PAD + 230, y + 20 + k * 2, W - PAD, y + 21.6 + k * 2 }, sand, 0.8, 0.9 - k * 0.28) end end,
    -- kum birikintisi
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h - 1, w, 1, '57513F') local function heap(q, a) local l = w * q / 100 if l > 3 then F.blob({ x, y + h, x + 2, y + 3, x + l * 0.3, y + 1.6, x + l * 0.62, y + 2.8, x + l * 0.9, y + 5, x + l + 3, y + h }, c, a) end end if ghost > pct then heap(ghost, 0.35) end heap(pct, 1) local r = random(math.floor(x + y)) for i = 1, w * pct // 400 do dot(x + r(3, math.max(4, w * pct / 100 - 6)), y + r(5, 9), 0.6, dk, 0.6) end end,
    clip = true, header_h = 202,
    header = function()
        local t = second() / 60 * 2 * math.pi rect(0, 0, W, 202, 'BDB296') for i = 0, 26 do local y = -12 + i * 8.6 local p = {} for k = 0, 9 do p[#p + 1] = -10 + k * 50 p[#p + 1] = y + math.sin(k * 0.9 + i * 0.28 + t) * (4 + i * 0.32) end F.flow(p, i % 2 == 0 and 'E9E0C8' or '968B70', 2.4, 0.75) end
        F.blob({ 200, 216, 214, 120, 236, 70, 300, 48, 366, 66, 396, 114, 412, 216 }, '3A352A') F.blob({ 216, 216, 232, 140, 256, 102, 300, 88, 348, 100, 376, 138, 394, 216 }, dk) for i = 0, 8 do F.flow({ 222 + i * 20, 80 - math.sin(i / 2.6) * 24, 226 + i * 19, 120, 232 + i * 17, 168 }, 'BDB296', 0.8, 0.25) end
        at(302, 190, 0, 1, 1, function() poly({ -48, -28, -30, -56, 34, -58, 50, -27 }, '8E8264') rect(-38, -28, 78, 28, '5E563F') for i = 0, 7 do line({ -36 + i * 10.6, -54, -44 + i * 13, -28 }, '6E644A', 1) end rect(-14, -24, 24, 24, 'FFE3A0') glow(-2, -12, 34, 'FFE3A0', 0.6) F.man(-3, 0, 0.55, dk, { dress = true }) end) for i = 0, 1 do line({ 356 + i * 11, 64, 350 + i * 11, 176 }, 'D8CDB4', 1.4) end for i = 0, 10 do line({ 355.6 - i * 0.55, 70 + i * 10, 366.6 - i * 0.55, 70 + i * 10 }, 'D8CDB4', 1.4) end
        local s = second() for i = 0, 26 do local k = ((i * 7 + s * 5) % 60) / 60 dot(236 + (i * 5) % 14 + k * 9, 72 + k * 96, 1, 'E9E0C8', 0.9) end F.veil('BDB296', 200, 140, 0.8)
        F.stamp(PAD - 2, 72, { size = 56, c = dk, c2 = '8A5A22', c3 = dk, sub = 'Noto Serif CJK JP' }) at(56, 174, 0.3, 1.3, 1.3, function() oval(0, 2, 8, 12, dk) dot(0, -12, 4.6, dk) line({ 0, -8, 0, 14 }, 'BDB296', 0.8) for k = -1, 1 do line({ -7, k * 6, -14, k * 8 - 2, -17, k * 9 + 3 }, dk, 1.4) line({ 7, k * 6, 14, k * 8 - 2, 17, k * 9 + 3 }, dk, 1.4) end line({ -2, -15, -6, -21 }, dk, 1) line({ 2, -15, 6, -21 }, dk, 1) end)
    end, paper = F.fade('332F25', '171511'),
}
