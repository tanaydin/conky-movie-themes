-- Ikiru (1952): karda sallanan salıncak, çocuk parkı, dosya yığınları, tavşan oyuncağı
local _ENV = F.env()
local snow, ink, grey, warm = hex('F1F1EC'), hex('17181B'), hex('A2A4A6'), hex('F0C890')
theme {
    font = 'Noto Serif CJK JP', data = 'Noto Serif', radius = 2,
    text = snow, dim = grey, label = hex('D6D8D8'), accent = warm, warn = hex('E8AC62'), crit = hex('EE7C68'),
    bars = { snow, hex('C2C5C8'), hex('A0A4A8'), hex('7E8286'), warm }, net = { snow, warm },
    names = { system = '役所  City Hall, Section 1', net = '噂  Rumors', io = '書類  Thirty Years of Files', proc = '市民課  Citizens’ Affairs', weather = '雪  Snow on the Playground' },
    core = function(i) return 'Desk ' .. i end, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 16, 13.5, snow, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, grey, 'r', false, 'Noto Serif') end rect(PAD, y + 22, W - 2 * PAD, 0.8, grey) for i = 0, 4 do dot(PAD + 180 + i * 47, y + 22 - 1.4, 1.7, snow, 0.8) end end, graph = area_graph,
    -- üst üste evrak
    bar = F.cells(5, function(x, y, h, c, a, i) local k = i * 5 % 4 rect(x, y + k * 0.7, 3.4, h - k * 0.7, c, a) rect(x, y + 4 + k * 0.5, 3.4, 1.2, ink, 0.6) end, hex('3E4146')),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('17191E') }, { 1, hex('5A5F68') } }) F.city(111, 150, 20, 56, hex('24272D'), hex('E9E2CC'), 24, 48) grad(0, 0, 200, 164, { { 0, hex('24272E'), 0.9 }, { 0.7, hex('24272E'), 0.75 }, { 1, hex('24272E'), 0 } }, true) rect(258, 64, 3, 110, hex('0C0D10')) glow(259, 60, 84, hex('FFF4DA'), 0.6) dot(259, 60, 6, hex('FFF8E8')) F.hills(112, 168, 3, 200, hex('D9DCDD'), 1, 80, true)
        local sw = math.sin(second() * 0.9) * 0.2 for _, x in ipairs({ 268, 388 }) do line({ x, 44, x - 12, 178 }, ink, 4) line({ x, 44, x + 12, 178 }, ink, 4) end line({ 262, 44, 394, 44 }, ink, 4.4) at(306, 44, sw, 1, 1, function() line({ -12, 0, -12, 100 }, hex('A9ADB2'), 1.4) line({ 14, 0, 14, 100 }, hex('A9ADB2'), 1.4) rect(-16, 98, 34, 4.4, ink)
            F.blob({ -11, 100, -12, 78, -4, 68, 8, 70, 12, 84, 11, 100 }, ink) dot(2, 61, 6.4, ink) oval(2, 57, 11, 2.2, ink) rrect(-4.6, 49, 13, 8, 2.4, ink) line({ -9, 78, -12, 66 }, ink, 3) line({ 10, 78, 14, 66 }, ink, 3) line({ 8, 98, 22, 104, 20, 124 }, ink, 5) line({ 2, 99, 14, 106, 12, 126 }, ink, 5) oval(0, 56, 9, 1.6, snow, 0.8) end) at(356, 44, -sw * 0.4, 1, 1, function() line({ -11, 0, -11, 104 }, hex('A9ADB2'), 1.4) line({ 11, 0, 11, 104 }, hex('A9ADB2'), 1.4) rect(-15, 102, 30, 4.4, ink) rect(-15, 100, 30, 2.4, snow) end)
        at(214, 186, 0, 1, 1, function() F.blob({ -9, 0, -10, -10, 0, -14, 9, -8, 9, 0 }, snow) dot(8, -14, 5.4, snow) oval(6, -23, 1.9, 6, snow, 1, -0.15) oval(11, -23, 1.9, 6, snow, 1, 0.25) dot(10, -15, 0.9, ink) line({ -11, 2, 12, 2 }, warm, 1.6) dot(-6, 3, 2.4, warm) dot(7, 3, 2.4, warm) end)      -- kurmalı tavşan
        F.stamp(PAD - 2, 72, { size = 56, c = snow, c2 = warm, c3 = hex('DADCDC'), sub = 'Noto Serif', tail = '' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2A2D33') }, { 1, hex('131518') } }) end,
    overlay = function(h) local t, r = second(), random(115) for i = 1, 90 do local v = r(3, 9) local x, y = (r(0, W) + math.sin(t / 4 + i) * 6) % W, (r(0, h) + t * v) % h dot(x, y, r(0.7, 2), hex('FFFFFF'), y < 200 and 0.85 or 0.16) end end,
}
