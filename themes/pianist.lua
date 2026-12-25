-- The Pianist (2002): yıkık şehirde tek piyano, tuşlar ve kar
local _ENV = F.env()
local ivory, ash, coat = hex('E9E6DC'), hex('8D949A'), hex('B9925A')
theme {
    font = 'Bitstream Charter', data = 'Lato',
    text = ivory, dim = hex('98A0A6'), label = hex('CFC4A8'), accent = hex('E8C88A'), warn = hex('DFA050'), crit = hex('E8705E'),
    bars = { ivory, hex('BFC7CC'), hex('CDB48A'), hex('9FAAB0'), hex('D8906A') }, net = { ivory, hex('CDB48A') },
    names = { system = 'Ballade No. 1 in G minor', net = 'Radio Warsaw', io = 'The Attic', proc = 'Still Playing', weather = 'Ruins under Snow' },
    title_h = 27, title = function(y, name, note)      -- beş çizgili porte
        for i = 0, 4 do rect(PAD, y + 5 + i * 4, W - 2 * PAD, 0.5, ash, 0.35) end
        text(name, PAD, y + 17, 15, ivory, 'l', false, nil, true) if note then text(note, W - PAD, y + 17, 10.5, hex('98A0A6'), 'r', false, 'Lato') end
    end,
    graph = area_graph,
    bar = function(x, y, w, h, pct, c, ghost)      -- klavye: çalınan tuşlar renkli
        local n = w // 6 local s = w / n
        for i = 0, n - 1 do local p = (i + 0.5) / n * 100 rect(x + i * s, y, s - 0.8, h, p <= pct and c or p <= ghost and c or hex('4A5157'), p <= pct and 1 or p <= ghost and 0.5 or 1) end
        for i = 1, n - 1 do if i % 7 ~= 0 and i % 7 ~= 3 then rect(x + i * s - 1.6, y, 2.6, h * 0.58, hex('14171A')) end end
    end,
    clip = true, header_h = 194,
    header = function()
        grad(0, 0, W, 194, { { 0, hex('56616A') }, { 1, hex('A9AFB0') } })
        local r = random(14)
        for i = 0, 8 do local x, h_ = 170 + i * 30, r(50, 118) poly({ x, 170, x, 170 - h_, x + r(5, 12), 170 - h_ - r(4, 18), x + r(14, 20), 170 - h_ + r(4, 18), x + 28, 170 - h_ + r(-8, 14), x + 28, 170 }, i % 2 == 0 and hex('4A5258') or hex('5C656B'))
            for k = 0, 4 do for m = 0, 1 do local wy = 170 - h_ + 22 + k * 17 if wy < 156 then rect(x + 5 + m * 12, wy, 6, 9, hex('A3AAAC')) end end end end
        F.hills(33, 166, 7, 194, hex('DADCD8'), 1, 45)
        F.blob({ 218, 126, 236, 116, 300, 114, 322, 120, 318, 140, 262, 142, 220, 140 }, hex('121416')) poly({ 236, 118, 318, 114, 332, 76, 262, 88 }, hex('1D2125')) line({ 300, 116, 312, 84 }, hex('121416'), 1.6)      -- kuyruklu piyano
        for _, x in ipairs({ 230, 262, 308 }) do rect(x, 138, 4, 34, hex('121416')) end rect(216, 131, 34, 4, ivory) for i = 0, 6 do rect(218 + i * 4.6, 131, 1.6, 2.4, hex('121416')) end
        at(196, 176, 0, 1.12, 1.12, function() F.blob({ -7, -12, -6, -32, 2, -37, 8, -32, 7, -12 }, hex('5A4630')) line({ 6, -30, 20, -36 }, hex('5A4630'), 3.4) line({ 0, -12, 14, -12, 14, 0 }, hex('2C2620'), 4) dot(4, -43, 5, hex('C9A88A')) F.blob({ -2, -42, -1, -49, 6, -49, 7, -46, 2, -44, 1, -38 }, hex('2A2019')) rect(-10, -12, 15, 3, hex('121416')) rect(-4, -12, 2, 12, hex('121416')) end)
        F.stamp(PAD - 2, 70, { size = 60, c = hex('15181B'), c2 = hex('3A2B18'), c3 = hex('22272B'), sub = 'Bitstream Charter' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2F363B') }, { 1, hex('181C1F') } }) end,
    overlay = function(h) local t, r = second(), random(77) for i = 1, 60 do local x, v = r(0, W), r(3, 9) dot((x + math.sin(t / 3 + i) * 5) % W, (r(0, 194) + t * v) % 194, r(0.6, 1.7), hex('FFFFFF'), 0.8) end end,
}
