-- American Beauty (1999): gül yaprakları, rüzgârda uçan torba, banliyö çiti
local _ENV = F.env()
local rose, deep, white, brick = hex('D41C3A'), hex('8E0E26'), hex('FBF6F2'), hex('A8443A')
local function petal(x, y, s, rot, a) at(x, y, rot, s, s, function() F.blob({ 0, 7, -7, 1, -5, -7, 0, -5, 5, -7, 7, 1 }, rose, a) F.blob({ 0, 6, -4, 1, -2, -4, 2, -3, 3, 1 }, hex('F0506A'), (a or 1) * 0.6) end) end
theme {
    font = 'Bitstream Charter', data = 'Lato', radius = 6,
    text = hex('32181C'), dim = hex('8A6A6C'), label = deep, accent = rose, warn = hex('A85A00'), crit = rose,
    bars = { rose, hex('6E8AA0'), hex('C9924A'), hex('94808E'), hex('E0562E') }, net = { hex('6E8AA0'), rose },
    names = { system = 'Look Closer', net = 'The Neighbors', io = 'Video Tapes', proc = 'Robin Hood Trail', weather = 'A Minute Before Snow' },
    title_h = 27, title = function(y, name, note) petal(PAD + 6, y + 11, 1, 0.5) text(name, PAD + 21, y + 16.5, 17, deep, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, hex('8A6A6C'), 'r', false, 'Lato') end rect(PAD, y + 22.5, W - 2 * PAD, 0.8, rose, 0.5) end, graph = area_graph,
    -- taç yaprakları
    bar = F.cells(10, function(x, y, h, c, a, i) if a == 0.95 then dot(x + 4.5, y + 5.5, 1.2, c) else at(x + 4.6, y + 5.5, i * 1.3, 0.76, 0.76, function() F.blob({ 0, 7, -7, 1, -5, -7, 0, -5, 5, -7, 7, 1 }, c, a) F.blob({ 0, 5, -3, 1, -1, -3, 2, -2, 3, 1 }, white, 0.3 * a) end) end end, hex('D9BFBC'), 0.95),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('8FB6D0') }, { 1, hex('F2E3DC') } }) rect(196, 66, 206, 96, hex('F4F0EA')) poly({ 184, 68, 299, 22, 414, 68 }, hex('6A6E78')) rect(354, 20, 16, 34, brick) for i = 0, 3 do if i ~= 2 then rect(212 + i * 48, 86, 26, 38, hex('5A7488')) rect(224 + i * 48, 86, 2, 38, white) rect(206 + i * 48, 86, 6, 38, hex('3A4A58')) rect(238 + i * 48, 86, 6, 38, hex('3A4A58')) end end rect(306, 92, 32, 70, rose) dot(332, 130, 1.8, hex('E9C36A')) rect(300, 86, 44, 6, white)      -- kırmızı kapı
        rect(0, 160, W, 40, hex('7FA05E')) for i = 0, 26 do local x = 172 + i * 10 rect(x, 150, 6, 32, white) poly({ x, 150, x + 3, 145, x + 6, 150 }, white) end rect(172, 158, 260, 3, hex('E4DED6')) rect(172, 172, 260, 3, hex('E4DED6')) for i = 0, 9 do local x = 180 + i * 26 dot(x, 186 + i % 2 * 5, 9, hex('4E7A40')) dot(x - 2, 183 + i % 2 * 5, 4, rose) dot(x + 6, 188 + i % 2 * 4, 3.4, rose) end
        local t = second() / 60 * 2 * math.pi * 3 at(226 + math.cos(t) * 20, 42 + math.sin(t * 2) * 10, math.sin(t) * 0.5, 1, 1, function() F.blob({ -13, 15, -15, -6, -8, -10, 0, -4, 8, -10, 15, -5, 13, 15, 0, 18 }, white, 0.92) F.flow({ -8, -9, -10, -20, -3, -18, -2, -6 }, white, 2.4) F.flow({ 8, -9, 10, -20, 3, -18, 2, -6 }, white, 2.4) F.flow({ -8, 0, -4, 6, -7, 12 }, hex('B9C4CC'), 1) F.flow({ 5, 0, 3, 7, 7, 12 }, hex('B9C4CC'), 1) end)
        F.stamp(PAD - 2, 72, { size = 58, c = hex('32181C'), c2 = rose, c3 = hex('32181C'), sub = 'Bitstream Charter' }) local r = random(57) for i = 1, 22 do petal(r(0, 172), r(148, 198), r(0.7, 1.5), r(0, 6)) end
    end,
    paper = function(h) rect(0, 0, W, h, hex('FAEFEA')) local r = random(58) for i = 1, 26 do petal(r(0, W), r(200, h), r(0.9, 2.2), r(0, 6), 0.08) end end,
}
