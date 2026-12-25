-- Toy Story (1995): bulutlu duvar kâğıdı, oyuncak kutusu, roket, renkli küpler
local _ENV = F.env()
local sky, red, yellow, blue, green, ink = hex('6FB9E8'), hex('E2382C'), hex('FFCF2E'), hex('2F6FC4'), hex('58B24A'), hex('1D3557')
theme {
    font = 'League Spartan', data = 'Ubuntu', radius = 14,
    text = ink, dim = hex('3F6A92'), label = hex('1F4E8E'), accent = hex('B8201A'), warn = hex('8E4E00'), crit = hex('B8141A'),
    bars = { red, hex('F0A81E'), blue, hex('8A5CC0'), hex('F0702A') }, net = { blue, red },
    names = { system = 'Andy’s Room', net = 'Walkie-Talkie', io = 'Toy Box', proc = 'Roll Call', weather = 'To Infinity' },
    title_h = 26, title = F.tag_title(function(i) return ({ red, blue, green, hex('F0902A'), hex('8A5CC0'), red })[i] end, hex('FFFFFF'), { r = 6, size = 14, note = hex('3F6A92') }),
    -- alfabe küpleri
    bar = F.cells(13, function(x, y, h, c, a, i) rrect(x, y, 11.4, h, 2, c, a) if a > 0.4 and a ~= 0.7 then F.frame(x + 1.6, y + 1.6, 8.2, h - 3.2, 1, hex('FFFFFF'), 0.8, 0.75) text(string.char(65 + i), x + 5.7, y + 8.6, 7.6, hex('FFFFFF'), 'c', true, 'Lato') end end, hex('FFFFFF'), 0.7),
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, hex('5AAEE4')) local function cloud(x, y, s) for _, q in ipairs({ { -14, 2, 10 }, { 0, -4, 14 }, { 15, 1, 11 }, { 27, 4, 7 }, { -24, 5, 6 } }) do dot(x + q[1] * s, y + q[2] * s, q[3] * s, hex('FFFFFF')) end rrect(x - 30 * s, y + 1 * s, 63 * s, 11 * s, 5 * s, hex('FFFFFF')) end
        for i = 0, 11 do cloud(30 + i % 4 * 116 + i // 4 % 2 * 52, 22 + i // 4 * 56, 0.62) end rect(0, 158, W, 42, hex('B8763E')) rect(0, 154, W, 6, hex('F4EAD8')) for i = 0, 4 do rect(0, 164 + i * 9, W, 0.8, hex('8E5528')) end
        rect(188, 122, 92, 56, hex('D9A05A')) rect(188, 122, 92, 6, hex('B87A38')) F.frame(188, 122, 92, 56, 1, hex('8E5528'), 2) text('TOYS', 234, 161, 23, blue, 'c', true) poly({ 188, 122, 280, 122, 290, 92, 198, 92 }, hex('C48C48')) F.frame(196, 94, 88, 26, 1, hex('8E5528'), 1)
        dot(222, 116, 13, yellow) clip(200, 100, 100, 22, function() dot(222, 116, 13, yellow) F.star(222, 116, 9, red) dot(256, 118, 11, green) end)      -- top ve arkadaşları
        at(340, 124, 0.16 + math.sin(second() * 0.8) * 0.03, 1, 1, function() F.blob({ -16, 26, -18, -14, 0, -58, 18, -14, 16, 26 }, hex('F4F4F0')) F.blob({ -11, -34, 0, -58, 11, -34, 0, -31 }, red) poly({ -16, 6, -34, 32, -15, 26 }, red) poly({ 16, 6, 34, 32, 15, 26 }, red) rect(-16, 20, 32, 7, blue) dot(0, -10, 8.6, blue) dot(0, -10, 6, hex('BFE6F8')) text('AR', 0, 14, 11, red, 'c', true) F.blob({ -10, 28, -5, 52 + second() % 2 * 5, 0, 38, 5, 54 - second() % 2 * 5, 10, 28 }, yellow) F.blob({ -5, 28, 0, 42, 5, 28 }, hex('FF7A1E')) end)
        for i, q in ipairs({ { 384, 160, 'A', red }, { 402, 178, 'B', green }, { 378, 178, 'C', blue } }) do rrect(q[1] - 10, q[2] - 2, 20, 20, 2.5, q[4]) F.frame(q[1] - 7.4, q[2] + 0.6, 14.8, 14.8, 1.5, hex('FFFFFF'), 1) text(q[3], q[1], q[2] + 13, 13, hex('FFFFFF'), 'c', true) end
        rrect(10, 14, 168, 128, 10, yellow) F.frame(14, 18, 160, 120, 7, red, 2.4) F.stamp(24, 70, { size = 52, c = blue, c2 = red, c3 = ink, day = 18 })
    end,
    paper = function(h) rect(0, 0, W, h, hex('BFE2F6')) for i = 0, h // 74 do for k = -1, 3 do local x, y = k * 130 + i % 2 * 65, 214 + i * 74 oval(x, y, 24, 9, hex('FFFFFF'), 0.35) oval(x + 5, y - 7, 13, 8, hex('FFFFFF'), 0.35) end end end,
}
