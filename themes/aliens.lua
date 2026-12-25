-- Aliens (1986): hareket dedektörü ekranı, yükleyici robot, sarı-siyah ikaz şeridi
local _ENV = F.env()
local blue, yellow, bg, white = hex('5FC8F0'), hex('F5C22E'), hex('0A141C'), hex('E4F1F6')
theme {
    font = 'Ubuntu Mono', data = 'Ubuntu', upper = true, radius = 6,
    text = white, dim = hex('7FA0B0'), label = blue, accent = yellow, warn = hex('FFA53A'), crit = hex('FF5E4A'),
    bars = { blue, yellow, hex('6FB8A0'), hex('8A9AA8'), hex('F0783A') }, net = { blue, yellow },
    names = { system = 'Hadley’s Hope', net = 'Dropship Uplink', io = 'Ammo Counter', proc = 'Movement Detected', weather = 'Atmosphere Processor' },
    core = function(i) return 'Gun ' .. i end, title_h = 26,
    title = function(y, name, note) clip(PAD - 6, y + 2, 22, 18, function() rect(0, y, 60, 24, yellow) for i = 0, 4 do poly({ PAD - 12 + i * 12, y + 22, PAD - 6 + i * 12, y + 22, PAD + 8 + i * 12, y, PAD + 2 + i * 12, y }, hex('14181A')) end end) text(name, PAD + 23, y + 16, 15.5, yellow, 'l', true) if note then text(note, W - PAD, y + 15, 9.5, hex('7FA0B0'), 'r', false, 'Ubuntu') end rect(PAD + 20, y + 20.5, W - 2 * PAD - 14, 1, yellow, 0.5) end,
    mark = function(i, x, y) local on = (second() + i) % 7 == 0 glow(x + 4, y - 4, 8, blue, on and 1 or 0.3) dot(x + 4, y - 4, 2.8, on and white or blue) return 14 end,
    -- mühimmat sayacı
    bar = F.cells(5, function(x, y, h, c, a, i) rrect(x, y + (i % 5 == 0 and 0 or 2), 3.2, h - (i % 5 == 0 and 0 or 2), 1, c, a) end, hex('22343F')),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('0C1A24') }, { 1, hex('163446') } }) local cx, cy = 128, 176
        for i = 1, 6 do ring(cx, cy, i * 26, blue, i == 6 and 1.8 or 0.8, 0.45, math.pi, 2 * math.pi) end for i = 0, 8 do local a = math.pi * (1 + i / 8) line({ cx, cy, cx + math.cos(a) * 156, cy + math.sin(a) * 156 }, blue, 0.7, 0.22) end local k = (second() % 3 + 1) * 52 ring(cx, cy, k, hex('C8F2FF'), 3, 0.55, math.pi, 2 * math.pi) glow(cx, cy, 60, blue, 0.3)
        local r = random(second() // 3 + 8) for i = 1, 7 do local a, d = math.pi * r(1.58, 1.92), r(96, 146) local x, y = cx + math.cos(a) * d, cy + math.sin(a) * d glow(x, y, 11, white, 0.9) dot(x, y, 3.4, white) end
        at(330, 190, 0, 1, 1, function() local Y, D = yellow, hex('10161A')      -- yük robotu
            for s = -1, 1, 2 do at(0, 0, 0, s, 1, function() poly({ 12, -58, 26, -56, 34, -26, 28, 0, 14, 0, 18, -26 }, Y) rect(10, -5, 28, 7, D) dot(25, -30, 5, D) poly({ 22, -108, 44, -104, 50, -70, 40, -68 }, Y) dot(44, -72, 6, D) line({ 46, -70, 52, -44 }, Y, 9) line({ 46, -44, 42, -26 }, D, 5) line({ 58, -44, 62, -26 }, D, 5) rect(42, -48, 20, 7, D) end) end
            rrect(-26, -120, 52, 12, 3, Y) rrect(-22, -62, 44, 12, 3, Y) rect(-26, -112, 5, 54, Y) rect(21, -112, 5, 54, Y) clip(-26, -120, 52, 12, function() for i = 0, 6 do poly({ -30 + i * 11, -106, -25 + i * 11, -106, -17 + i * 11, -122, -22 + i * 11, -122 }, D) end end) F.man(0, -50, 1.25, hex('2A3A44')) dot(0, -95.6, 5, hex('C9A088')) dot(18, -126, 4, second() % 2 == 0 and hex('FF9A2E') or hex('6A3A14')) if second() % 2 == 0 then glow(18, -126, 22, hex('FF9A2E'), 0.8) end end)
        text(clock(), PAD - 2, 60, 58, white, 'l', true) text(date('%A'):upper(), PAD, 83, 18, yellow, 'l', true) text(date('%d %b %Y'):upper(), PAD, 100, 13.5, white, 'l', true) text(string.format('%02.0fM', 20 - second() % 15), cx, 170, 21, white, 'c', true) text(up():upper(), PAD, 192, 11.5, hex('A9CFE0'), 'l', false, 'Ubuntu')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('10222E') }, { 1, bg } }) for y = 0, h, 26 do rect(0, y, W, 0.5, blue, 0.07) end for x = 0, W, 26 do rect(x, 200, 0.5, h, blue, 0.07) end end,
}
