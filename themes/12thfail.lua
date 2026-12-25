-- 12th Fail (2023): masa lambası altında ders, "Restart" duvarı, defter sayfası
local _ENV = F.env()
local ink, red, lamp, page = hex('22386A'), hex('C8322E'), hex('FFC24A'), hex('FBF6E4')
theme {
    font = 'Quicksand', data = 'Lato', radius = 4,
    text = hex('26345A'), dim = hex('6A7596'), label = ink, accent = red, warn = hex('B06200'), crit = red,
    bars = { ink, hex('2F8A6A'), hex('D08A1E'), hex('7A6AA8'), red }, net = { hex('2F8A6A'), red },
    names = { system = 'Attempt No. 4', net = 'Letter to Shraddha', io = 'Library Shelves', proc = 'Syllabus', weather = 'Mukherjee Nagar' },
    core = function(i) return 'Paper ' .. i end, title_h = 26,
    title = function(y, name, note) rect(PAD - 3, y + 6, 190, 11, lamp, 0.55) text(name, PAD, y + 16, 16.5, ink, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, hex('6A7596'), 'r', false, 'Lato') end end,
    mark = function(i, x, y, c) F.frame(x, y - 9, 10, 10, 1.5, ink, 1.2) if i % 2 == 1 then line({ x + 2, y - 4, x + 4.4, y - 1, x + 11, y - 11 }, red, 1.8) end return 18 end,
    -- kurşun kalem
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + h - 1.4, w, 0.8, hex('9FB4D8')) if ghost > pct then rect(x, y + 3, w * ghost / 100, h - 5, c, 0.3) end local l = 16 + (w - 16) * pct / 100
        rrect(x, y + 2, 5, h - 4, 1.4, hex('F08A8A')) rect(x + 4, y + 2, 3, h - 4, hex('B9BEC8')) rect(x + 7, y + 2, l - 14, h - 4, c) rect(x + 7, y + 4.4, l - 14, 1.6, hex('FFFFFF'), 0.4) poly({ x + l - 7.2, y + 2, x + l, y + h / 2, x + l - 7.2, y + h - 2 }, hex('EBC99A')) poly({ x + l - 2.6, y + h / 2 - 1.3, x + l, y + h / 2, x + l - 2.6, y + h / 2 + 1.3 }, hex('26345A'))
    end,
    clip = true, header_h = 198,
    header = function()
        rect(0, 0, W, 198, hex('1E2A44')) glow(296, 96, 160, lamp, 0.65) for i = 0, 4 do rect(170 + i * 54, 14, 46, 5, hex('6A4A2E')) end for i = 0, 28 do local hh = 18 + i * 13 % 14 if i ~= 9 and i ~= 17 then rect(172 + i * 8.6, 62 - hh, 7, hh, ({ hex('C8504A'), hex('4E8A7A'), hex('D9A440'), hex('5A6FA8'), hex('E3D9C0') })[i * 3 % 5 + 1]) end end rect(168, 62, 252, 5, hex('6A4A2E'))
        rect(0, 164, W, 34, hex('5A3A24')) rect(0, 162, W, 4, hex('8A5E3A')) at(296, 162, 0, 1, 1, function() F.blob({ -34, 0, -30, -34, -12, -46, 12, -46, 30, -34, 34, 0 }, hex('3E5E8E')) dot(0, -58, 14, hex('8A5A3C')) F.blob({ -15, -58, -14, -74, 2, -78, 15, -70, 14, -60, 6, -66, -8, -66 }, hex('17130F')) line({ 26, -28, 20, -4, -2, -4 }, hex('3E5E8E'), 9) dot(-3, -4, 4.4, hex('8A5A3C')) line({ -6, -2, 0, -16 }, lamp, 2) end)
        poly({ 262, 160, 296, 156, 296, 166, 256, 170 }, page) poly({ 296, 156, 332, 160, 338, 170, 296, 166 }, page) for i = 0, 2 do rect(270, 160 + i * 3, 20, 0.7, ink) rect(302, 160 + i * 3, 22, 0.7, ink) end
        line({ 382, 162, 390, 124, 368, 96 }, red, 4) rrect(370, 159, 26, 5, 2, red) at(364, 94, 0.5, 1, 1, function() F.wedge(0, 4, 17, math.pi, 2 * math.pi, red) oval(0, 5, 13, 3, hex('FFF6D0')) end) poly({ 352, 100, 374, 108, 330, 164, 260, 162 }, hex('FFF0B8'), 0.22)
        F.stamp(PAD - 2, 72, { size = 56, c = page, c2 = lamp, c3 = hex('D5DCEE') }) at(20, 156, -0.05, 1, 1, function() rrect(0, -15, 96, 22, 3, red) text('RESTART', 48, 2, 16, page, 'c', true) end)
    end,
    paper = function(h) rect(0, 0, W, h, page) for y = 212, h, 21 do rect(0, y, W, 0.7, hex('A9C0E4'), 0.6) end rect(13, 198, 1, h, hex('E88A8A')) end,
}
