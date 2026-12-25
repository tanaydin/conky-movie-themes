-- The Shining (1980): altıgen halı, 237 numaralı oda, daktilo, karla kaplı labirent
local _ENV = F.env()
local orange, brown, red, cream = hex('E8702A'), hex('4A1F16'), hex('B8201C'), hex('F8E9D0')
local function hexa(x, y, r, c) local p = {} for i = 0, 5 do local a = i * math.pi / 3 p[#p + 1], p[#p + 2] = x + math.cos(a) * r, y + math.sin(a) * r end poly(p, c) end
theme {
    font = 'Nimbus Mono PS', data = 'Lato', radius = 0,
    text = cream, dim = hex('D0A088'), label = hex('FFB070'), accent = hex('FFC27A'), warn = hex('FFB03A'), crit = hex('FFE04A'),
    bars = { orange, hex('E8C89A'), hex('D0453A'), hex('B98A7A'), hex('FF8A4A') }, net = { hex('E8C89A'), orange },
    names = { system = 'The Overlook', net = 'KDK 12, Over', io = 'Room 237', proc = 'Come Play with Us', weather = 'Snowed In' },
    core = function(i) return 'Rm ' .. 233 + i end, title_h = 26,
    title = function(y, name, note) rect(PAD - 6, y + 1, W - 2 * PAD + 12, 20, cream) local s = 0 for i = 1, #name do local ch = name:sub(i, i) s = s + text(ch, PAD + s, y + 15.6 + (i * 7 % 3 - 1) * 0.7, 15.5, hex('241210'), 'l', true) end if note then text(note, W - PAD, y + 15, 10, hex('6A3A2A'), 'r', false, 'Lato') end end, note = hex('6A3A2A'),
    -- koridor halısının altıgenleri
    bar = F.cells(12, function(x, y, h, c, a) at(x + 5.6, y + h / 2, 0, 1, 1, function() for i, q in ipairs({ { 5.8, c }, { 3.8, brown }, { 2, c } }) do local p = {} for k = 0, 5 do p[#p + 1], p[#p + 2] = math.cos(k * math.pi / 3) * q[1], math.sin(k * math.pi / 3) * q[1] * 0.98 end poly(p, q[2], a) end end) end, hex('7A3524'), 0.7),
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, hex('7E1F18')) poly({ 0, 0, 254, 62, 254, 120, 0, 200 }, hex('E9D2A8')) poly({ 420, 0, 326, 62, 326, 120, 420, 200 }, hex('E9D2A8')) poly({ 0, 0, 420, 0, 326, 62, 254, 62 }, hex('F6EAD0')) poly({ 254, 120, 326, 120, 420, 200, 0, 200 }, brown)      -- koridor
        within({ 254, 120, 326, 120, 420, 200, 0, 200 }, function() for row = 0, 5 do local k = ((row + 0.5) / 5.6) ^ 1.7 local y, s = 120 + k * 84, 4 + k * 22 for i = -6, 6 do local x = 290 - k * 60 + (i + row % 2 * 0.5) * s * 2.1 oval(x, y, s * 0.92, s * 0.36, orange) oval(x, y, s * 0.62, s * 0.23, red) oval(x, y, s * 0.3, s * 0.11, orange) end end end)
        rect(254, 62, 72, 58, hex('C9A878')) rrect(272, 72, 36, 48, 1, hex('8E2A1E')) rect(288.8, 72, 1.4, 48, hex('4A1210')) F.wedge(290, 72, 10, math.pi, 2 * math.pi, hex('D9AE5A')) F.man(282, 124, 0.52, hex('8FB8D8'), { dress = true }) F.man(298, 124, 0.52, hex('8FB8D8'), { dress = true })
        for i, q in ipairs({ { 350, 46, 78 }, { 392, 26, 122 } }) do local d = (q[1] - 326) / 94 poly({ q[1], 62 - 62 * d + 26, q[1] + 16 * i, 62 - 62 * d + 18 - 5 * i, q[1] + 16 * i, 126 + 80 * d + 6 * i, q[1], 122 + 78 * d - 4 }, hex('A8442E')) end rrect(346, 74, 24, 13, 2, cream) text('237', 358, 84, 10, hex('241210'), 'c', true, 'Lato')
        rrect(10, 26, 176, 122, 2, hex('FBF5E6')) F.stamp(PAD - 1, 72, { size = 46, c = hex('241210'), c2 = red, c3 = hex('3A2420'), day = 18 }) text('all work and no play', PAD, 42 - 5, 8.6, hex('8A7A6A'))
    end,
    paper = function(h) rect(0, 0, W, h, hex('5E1A14')) for row = 0, h // 34 do for i = 0, 7 do local x, y = i * 60 + row % 2 * 30, 200 + row * 34 if y < h + 20 then hexa(x, y, 21, hex('6E2418')) hexa(x, y, 13, hex('5A1812')) end end end end,
}
