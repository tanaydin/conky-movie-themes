-- Monsters, Inc. (2001): askıda kayan kapılar, tek gözlü yeşil, mavi tüylü dev, çığlık tüpleri, küçük kız
local _ENV = F.env()
local blue, green, purple, navy, yel = '3EB0D8', 'A4D83A', '8E5AC0', '1E3258', 'F8D03A'
local D = { 'F078A0', 'F8D03A', '6EC0E8', 'F08A4A', 'B08AE0', '7ED08A', 'FFFFFF' }
local function door(x, y, s, c, r) at(x, y, r or 0, s, s, function() rect(-13, -44, 26, 46, 'E9E6DC') rect(-10.4, -41, 20.8, 43, c) for i = 0, 1 do for j = 0, 1 do F.frame(-8 + i * 9, -37 + j * 20, 7, 15, 1, navy, 0.9, 0.4) end end dot(7, -18, 1.6, yel) end) end
theme {
    font = 'Quicksand', data = 'Ubuntu', radius = 14,
    text = '203354', dim = '6E84A0', label = '2A7EB0', accent = '7A3AB4', warn = 'A86400', crit = 'CC2E2A',
    bars = { blue, '7EB81E', purple, '8A9AB0', 'F07A4A' }, net = { '7EB81E', purple },
    names = { system = 'Scare Floor F', net = 'Door Conveyor', io = 'Scream Canisters', proc = 'Top Scarers', weather = 'Monstropolis' }, title_h = 27,
    title = F.icon_title(function(x, y, i) dot(x, y, 8.4, 'FFFFFF') ring(x, y, 8.4, ({ blue, '7EB81E', purple })[i % 3 + 1], 1.8) dot(x + math.sin(second() / 2 + i) * 2, y, 4.2, ({ blue, '7EB81E', purple })[i % 3 + 1]) dot(x + math.sin(second() / 2 + i) * 2, y, 2, '14203A') end, '203354', { size = 16.5, dx = 25, rule = 'B4D8E8' }),
    -- raydan sarkan kapılar
    bar = F.cells(9, function(x, y, h, c, a, i) rect(x, y, 9, 1, a == 1 and '6E84A0' or c, a) rect(x + 1, y + 1.8, 6.4, h - 1.8, a == 1 and i % 4 == 3 and purple or c, a) if a == 1 then dot(x + 6, y + 7, 0.8, 'FFFFFF') end end, 'C6DAE6', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '3A5E9A' }, { 1, 'A9DCEC' } }) for i = 0, 5 do rect(172 + i * 46, 0, 3, 204, '4E78B4', 0.6) end local t = second() for l = 0, 2 do local y, s = 14 + l * 21, 0.5 + l * 0.22 rect(150, y, 280, 2 + l, navy, 0.6 + l * 0.2) for i = 0, 8 do local g = 44 + l * 14 local x = (i * g + t * (1 + l) * (l % 2 == 0 and 1 or -1)) % (g * 9) + 120 if x > 176 then line({ x, y, x, y + 7 }, navy, 1.2) door(x, y + 7 + 44 * s, s, D[(i * 3 + l) % 7 + 1], math.sin(t / 2 + i) * 0.05) end end end rect(0, 178, W, 26, '5E6E8E') rect(0, 176, W, 4, yel) for i = 0, 21 do poly({ i * 20, 180, i * 20 + 9, 180, i * 20 + 4, 176, i * 20 - 5, 176 }, navy) end
        at(330, 184, 0, 0.98, 0.98, function() F.blob({ -36, 4, -40, -34, -34, -66, -20, -86, 0, -92, 20, -86, 34, -66, 40, -34, 36, 4, 12, 6, 0, -2, -12, 6 }, blue) for i, p in ipairs({ { -24, -50 }, { 20, -60 }, { -12, -30 }, { 25, -30 }, { 6, -14 }, { -26, -14 }, { 10, -42 } }) do oval(p[1], p[2], 5.4, 4, purple, 1, i) end poly({ -21, -82, -33, -98, -11, -89 }, 'E9E6DC') poly({ 21, -82, 33, -98, 11, -89 }, 'E9E6DC') for _, x in ipairs({ -8, 9 }) do dot(x, -72, 6.4, 'FFFFFF') dot(x, -72, 3, '2A8EB8') dot(x, -72, 1.4, navy) end oval(0, -62, 6, 3.4, purple) F.flow({ -14, -54, 0, -48, 14, -54 }, navy, 2) end)
        at(262, 184, 0, 1, 1, function() line({ -7, -10, -8, 2 }, green, 4) line({ 7, -10, 8, 2 }, green, 4) line({ -18, -30, -28, -20, -26, -10 }, green, 3.4) line({ 18, -30, 28, -44 }, green, 3.4) dot(0, -30, 21, green) poly({ -10, -48, -13, -56, -5, -51 }, 'E9E6DC') poly({ 10, -48, 13, -56, 5, -51 }, 'E9E6DC') dot(0, -34, 11, 'FFFFFF') dot(math.sin(t / 2) * 3, -34, 6, '3E9A5E') dot(math.sin(t / 2) * 3, -34, 3, navy) F.flow({ -10, -18, 0, -14, 10, -18 }, navy, 2) end) at(388, 186, 0, 1, 1, function() F.blob({ -11, 0, -12, -22, 0, -28, 12, -22, 11, 0 }, purple) dot(0, -29, 9, purple) dot(-5, -40, 4, 'FFFFFF') dot(5, -40, 4, 'FFFFFF') dot(-5, -40, 1.6, navy) dot(5, -40, 1.6, navy) dot(0, -26, 6, 'F6CDA8') dot(-2, -27, 1, navy) dot(3, -27, 1, navy) end)
        F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = yel, c3 = 'F0F8FC' }) at(0, 62, 0, 1, 0.7, function() for i = 0, 2 do local x = 38 + i * 32 rrect(x - 9, 138, 18, 40, 6, yel) rrect(x - 5, 130, 10, 9, 2, '8A9AB0') rect(x - 5, 148, 10, 24, navy) rect(x - 5, 172 - (6 + (i * 7 + t) % 17), 10, 6 + (i * 7 + t) % 17, 'F0503E') end end)
    end, paper = F.fade('F6FBFD', 'DDEDF4'),
}
