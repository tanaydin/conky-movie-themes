-- Ben-Hur (1959): dört beyaz at, spina ve yunuslar, toz, arena tribünleri, kadırga kürekleri
local _ENV = F.env()
local sand, red, gold, blk = 'D8AE74', 'B8301E', 'E8BC52', '2A1810'
theme {
    font = 'League Spartan', data = 'P052', upper = true, radius = 2,
    text = 'FBEBD0', dim = 'C2A07E', label = gold, accent = 'FFDC8C', warn = 'F2A33C', crit = 'F0684A',
    bars = { gold, 'D85A3A', '9AB2BC', 'A08C78', 'F0903E' }, net = { '9AB2BC', 'D85A3A' },
    names = { system = 'Circus Maximus', net = 'Ramming Speed', io = 'Scrolls of Judea', proc = 'The Charioteers', weather = 'Antioch, Race Day' },
    core = function(i) return 'Lap ' .. ({ 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII' })[i] end, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 15, 15, gold, 'l', true) if note then text(note, W - PAD, y + 14.5, 10.5, 'C2A07E', 'r', false, 'P052') end for i = 0, 18 do local x = PAD + i * 20 line({ x, y + 25, x, y + 20, x + 14, y + 20, x + 14, y + 24, x + 6, y + 24, x + 6, y + 22.4 }, gold, 1.1) line({ x, y + 25.4, x + 20, y + 25.4 }, gold, 0.8) end end, note_y = 15,
    -- tur sayacı: at başları
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h - 1.4, w, 1.2, '6E4A30') if ghost > pct then rect(x, y + h - 1.6, w * ghost / 100, 1.6, c, 0.45) end local l = math.max(16, w * pct / 100) rect(x, y + h - 2, l - 12, 2, c) for i = 0, math.min(4, (l - 23) // 6) do dot(x + l - 21 - i * 6, y + h - 2.6 - i % 2 * 1.6, 2 + i * 0.3, 'E9D2A8', 0.65 - i * 0.12) end at(x + l - 12, y + h - 1, 0, 1, 1, function() dot(-5, -3, 2.8, c) dot(-5, -3, 1.2, blk) F.blob({ -8, -5, -2, -5, -1, -9, -4, -7 }, c) end) at(x + l - 4, y + h - 0.6, 0, 0.16, 0.16, function() F.horse(0, 0, 1, 'FFFFFF', nil, { run = second() % 2 == 0 }) end) end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '6EAED0' }, { 1, 'F2DDAE' } }) rect(150, 52, 280, 60, 'D9BA8A') for i = 0, 12 do rect(156 + i * 21, 56, 3, 52, 'B8946A') rrect(162 + i * 21, 64, 13, 26, 6, '8E6A48') end rect(150, 46, 280, 7, 'EBD2A4') local r, t = random(801), second() for i = 1, 190 do dot(r(160, 420), r(96, 124), 2, ({ red, 'F6EBD0', '3E6E9A', gold, '5A3A26' })[i % 5 + 1]) end rect(150, 124, 280, 8, 'EBD2A4')
        rect(0, 132, W, 72, sand) at(384, 132, 0, 1, 1, function() rect(-16, -10, 36, 14, 'EBD2A4') poly({ -5, -10, 5, -10, 3, -58, 0, -66, -3, -58 }, 'C9A478') for i = 0, 2 do F.blob({ -17 + i * 11, -10, -14 + i * 11, -20, -7 + i * 11, -18, -10 + i * 11, -14, -11 + i * 11, -10 }, gold) end end)
        for i = 0, 11 do oval((176 + i * 13 + math.sin(t + i) * 5), 190 - i % 3 * 7, 21, 11, 'F6E3BE', 0.5) end at(214, 190, 0, 1, 1, function() F.blob({ -14, -8, -16, -34, 6, -32, 12, -10 }, red) F.flow({ -14, -30, 0, -26, 6, -30 }, gold, 1.8) ring(0, -9, 14, blk, 3) for k = 0, 3 do local a = k * 0.785 + t line({ -math.cos(a) * 13, -9 - math.sin(a) * 13, math.cos(a) * 13, -9 + math.sin(a) * 13 }, blk, 1.4) end line({ 6, -14, 40, -20 }, blk, 2.4) F.blob({ -7, -30, -6, -54, 0, -58, 7, -53, 5, -30 }, 'E9DCC0') dot(1, -63, 5.2, 'D8A078') F.blob({ -5, -62, -4, -69, 5, -69, 6, -64 }, '3A2014') line({ 5, -52, 17, -45, 24, -42 }, 'D8A078', 4) F.blob({ -6, -54, -30, -50, -40, -36, -24, -40, -6, -34 }, '2E5EA0') end)
        for i = 3, 0, -1 do F.horse(276 + i * 27, 186 + (3 - i) * 3.4 + (t + i) % 2 * 2, 0.95, i % 2 == 0 and 'FFFFFF' or 'F2EBDC', nil, { run = (t + i) % 2 == 0 }) line({ 238, 146, 304 + i * 27, 138 + (3 - i) * 3 }, blk, 0.9) end
        F.veil('E3D4B0', 188, 132, 0.85) F.stamp(PAD - 2, 72, { size = 58, c = red, c2 = blk, c3 = '4A2A1A', upper = true, sub = 'P052' }) for i = 0, 6 do local on = i <= t // 9 F.blob({ 26 + i * 17, 186, 27 + i * 17, 170, 38 + i * 17, 168, 35 + i * 17, 176, 33 + i * 17, 186 }, on and gold or 'B8946A') end
    end, paper = F.fade('4A2A1C', '21120C'),
}
