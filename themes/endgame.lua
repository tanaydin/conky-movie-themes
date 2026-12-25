-- Avengers: Endgame (2019): kuantum tüneli, mor-gri şafak, zaman platformu, açılan geçitler
local _ENV = F.env()
local violet, white, orange, blue = hex('A98CF0'), hex('F2F0FA'), hex('FF9A3C'), hex('5FC2F0')
theme {
    font = 'Lato', data = 'Lato', radius = 8,
    text = white, dim = hex('A5A0BE'), label = hex('C9B8FF'), accent = orange, warn = hex('FFB04A'), crit = hex('FF6A6A'),
    bars = { violet, blue, orange, hex('8E8AA8'), hex('F0607A') }, net = { blue, orange },
    names = { system = 'QUANTUM REALM', net = 'ON YOUR LEFT', io = 'TIME HEIST', proc = 'ASSEMBLED', weather = 'FIVE YEARS LATER' },
    core = function(i) return 'Suit ' .. i end, title_h = 25,
    title = function(y, name, note) for i = 0, 2 do F.star(PAD + 6, y + 10.5, 9 - i * 3, i % 2 == 0 and violet or hex('1A1730'), 1, 6, 0.87) end text(name, PAD + 22, y + 15.5, 14, white, 'l', true) if note then text(note, W - PAD, y + 15, 10.5, hex('A5A0BE'), 'r') end grad(PAD, y + 21, W - 2 * PAD, 1.2, { { 0, violet }, { 0.6, blue }, { 1, blue, 0 } }, true) end,
    -- kıvılcım halkaları
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y + 4, w, 3, 1.5, hex('38345A')) if ghost > pct then rrect(x, y + 4, w * ghost / 100, 3, 1.5, c, 0.4) end local l = w * pct / 100 grad(x, y + 4, math.max(1, l), 3, { { 0, c, 0.35 }, { 1, c } }, true)
        local ex, r = x + math.max(5, math.min(w - 5, l)), random(second() + math.floor(x + y)) glow(ex, y + 5.5, 11, c, 0.7) dot(ex, y + 5.5, 4, hex('1A1730')) ring(ex, y + 5.5, 4.4, c, 1.8) for i = 1, 7 do local a = r(0, 6.28) dot(ex + math.cos(a) * r(5, 8), y + 5.5 + math.sin(a) * r(4, 6), 0.8, hex('FFE3B0')) end
    end,
    clip = true, header_h = 198,
    header = function()
        grad(0, 0, W, 198, { { 0, hex('1A1438') }, { 0.6, hex('5A4A8E') }, { 1, hex('C98AA8') } }) F.stars(29, 60, 0, 0, W, 110, white) F.hills(31, 158, 13, 198, hex('2E2550'), 1, 40) F.hills(32, 176, 8, 198, hex('17122E'), 1, 36)
        for i, q in ipairs({ { 292, 96, 58 }, { 384, 74, 28 }, { 208, 128, 20 } }) do local x, y, R = q[1], q[2], q[3] glow(x, y, R * 1.7, orange, 0.55) dot(x, y, R, i == 1 and hex('F6D9A8') or hex('8FC8E8')) if i == 1 then within({ x - 58, y, x - 41, y - 41, x, y - 58, x + 41, y - 41, x + 58, y, x + 41, y + 41, x, y + 58, x - 41, y + 41 }, function() grad(x - 60, y - 60, 120, 120, { { 0, hex('8FD0E8') }, { 1, hex('FFE9BE') } }) F.hills(3, y + 26, 5, y + 70, hex('B98A5A'), 1, 24) end) end
            local r = random(second() * 3 + i) ring(x, y, R, orange, 3) ring(x, y, R - 3, hex('FFE3A0'), 1.2) for k = 1, R * 1.1 do local a = r(0, 6.28) local d = r(2, 13) line({ x + math.cos(a) * R, y + math.sin(a) * R, x + math.cos(a + 0.12) * (R + d), y + math.sin(a + 0.12) * (R + d) }, k % 2 == 0 and orange or hex('FFE3A0'), 1.1) end end
        for i, q in ipairs({ { 292, 184, 1.5 }, { 268, 182, 1.2 }, { 318, 182, 1.25 }, { 248, 178, 0.9 }, { 338, 178, 0.95 }, { 384, 120, 0.5 }, { 374, 118, 0.42 } }) do F.man(q[1], q[2], q[3], hex('0E0A20'), { coat = i == 3 }) end
        F.stamp(PAD - 2, 72, { size = 58, c = white, c2 = hex('D8C8FF'), c3 = hex('E4DEF6'), tail = ', whatever it takes' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('221C42') }, { 1, hex('0F0C22') } }) for i = 0, 7 do F.star(330, h * 0.62, 30 + i * 28, hex('8E7AE0'), 0.025, 6, 0.87, i * 0.09) end end,
}
