-- The Intouchables (2011): gece Paris'inde hız, yamaç paraşütü, siyah-beyaz notalar
local _ENV = F.env()
local sky, sun, coral = hex('5DB7E0'), hex('FFC94F'), hex('F0705A')
theme {
    font = 'Quicksand', data = 'Lato', radius = 12,
    text = hex('23364A'), dim = hex('5F7A90'), label = hex('1F6E9A'), accent = hex('CF452E'), warn = hex('B86A00'), crit = hex('CC2B1E'),
    bars = { hex('2F8FC4'), hex('E79B1E'), coral, hex('6BAA7A'), hex('E0603E') }, net = { hex('2F8FC4'), coral },
    names = { system = 'Both of Them', net = 'Boulevards at Night', io = 'The Fabergé Egg', proc = 'Household Staff', weather = 'Good Day to Fly' },
    title_h = 25, title = F.tag_title(function(i) return ({ hex('2F8FC4'), coral, hex('E79B1E'), sky, hex('6BAA7A'), hex('2F8FC4') })[i] end, hex('FFFFFF'), { r = 9.5, size = 14 }), graph = area_graph,
    -- yamaç paraşütü ucu
    bar = F.tube { h = 4, r = 2, track = hex('C8DCE6'), tip = function(ex, cy, c, x) ex = math.max(ex, x + 7) curve(ex - 9, cy - 1, ex - 6, cy - 8, ex + 6, cy - 8, ex + 9, cy - 1, c, 3) line({ ex - 8, cy - 1, ex, cy + 5, ex + 8, cy - 1 }, c, 0.7) dot(ex, cy + 4, 1.8, hex('23364A')) end },
    clip = true, header_h = 192,
    header = function()
        grad(0, 0, W, 192, { { 0, hex('4FA9DA') }, { 1, hex('E3F3F4') } }) dot(384, 40, 20, hex('FFF2B8')) glow(384, 40, 70, hex('FFF2B8'), 0.7)
        F.hills(2, 152, 18, 192, hex('8FBFCB'), 1, 60) F.hills(7, 168, 9, 192, hex('5C9C82'), 1, 60, true) for i, x in ipairs({ 40, 120, 200 }) do oval(x * 1.9 + second() % 30, 128 + i * 6, 34, 5, hex('FFFFFF'), 0.7) end
        local function glider(x, y, s, c1, c2) at(x, y, math.sin(second() / 5 + x) * 0.07, s, s, function()
            for i = 0, 9 do local a, b = math.pi * (1.12 + i * 0.076), math.pi * (1.12 + (i + 1) * 0.076) poly({ math.cos(a) * 62, math.sin(a) * 40, math.cos(b) * 62, math.sin(b) * 40, math.cos(b) * 54, math.sin(b) * 27, math.cos(a) * 54, math.sin(a) * 27 }, i % 2 == 0 and c1 or c2) line({ math.cos(a) * 54, math.sin(a) * 27, 0, 40 }, hex('23364A'), 0.5, 0.7) end
            F.blob({ -10, 40, -4, 32, 6, 34, 14, 44, 2, 50 }, hex('23364A')) dot(-2, 28, 4.6, hex('23364A')) line({ 8, 44, 20, 47 }, hex('23364A'), 3) end) end
        glider(292, 74, 1.15, coral, hex('FFF3DC')) glider(376, 122, 0.62, sun, hex('2F8FC4'))
        F.stamp(PAD - 2, 72, { size = 60, c = hex('FFFFFF'), c2 = hex('17415E'), c3 = hex('17415E'), sub = 'Quicksand', tail = ' together' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('EDF6F6') }, { 1, hex('FDF3E2') } }) end,
}
