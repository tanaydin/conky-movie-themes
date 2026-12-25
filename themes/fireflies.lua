-- Grave of the Fireflies (1988): gece çayırı, şeker kutusu, yanıp sönen ateşböcekleri
local _ENV = F.env()
local glowc, red, night = hex('FFE98A'), hex('C8453A'), hex('14231F')
theme {
    font = 'Noto Serif CJK JP', data = 'Lato',
    text = hex('EDEBD6'), dim = hex('96A890'), label = hex('CBD79A'), accent = glowc, warn = hex('F0A850'), crit = hex('F07860'),
    bars = { glowc, hex('A9CF7C'), hex('E59A7A'), hex('8FBFB8'), hex('F0905A') }, net = { hex('A9CF7C'), glowc },
    names = { system = '蛍  Fireflies', net = '海  Letters to the Navy', io = '飴  Fruit Drops', proc = '家  The Shelter', weather = '夏  Summer Night' },
    title_h = 26, title = rule_title(glowc, hex('96A890'), hex('4F6A4E'), nil, 14),
    -- renkli meyve şekerleri
    bar = F.cells(12, function(x, y, h, c, a, i)
        local C = a == 0.35 and c or ({ hex('E8574A'), hex('F2B63C'), hex('8CC665'), hex('F2EBD8'), hex('B77AC0'), hex('F08F9E') })[i % 6 + 1]
        rrect(x, y + 1, 10, h - 2, 4.4, C, a) rrect(x + 2, y + 2.6, 4, 1.8, 0.9, hex('FFFFFF'), a * 0.6)
    end, hex('2A3F35'), 0.35),
    clip = true, header_h = 192,
    header = function()
        grad(0, 0, W, 192, { { 0, hex('0E1A2E') }, { 0.65, hex('2C4A4C') }, { 1, hex('3E5B3C') } }) F.stars(5, 50, 0, 0, W, 100, hex('FFFFFF'), 1)
        F.hills(11, 124, 10, 192, hex('1C3430'), 1, 80, true)
        at(352, 172, 0.06, 1, 1, function() rrect(-24, -56, 48, 60, 3, red) rect(-24, -44, 48, 5, glowc) rect(-24, -10, 48, 5, glowc) rrect(-13, -62, 26, 8, 2, hex('C9CED0')) for i = 0, 4 do dot(-14 + i * 7, -26 + i % 2 * 6, 4, ({ hex('F2B63C'), hex('8CC665'), hex('F2EBD8'), hex('E8879A'), hex('B77AC0') })[i + 1]) end end)
        at(286, 178, 0, 1, 1, function() F.man(-16, 0, 1.25, hex('0B1512')) F.man(12, 0, 0.8, hex('0B1512'), { dress = true, arm2 = { -14, -18 } }) end)
        local r = random(8) for i = 1, 130 do local x, l = r(0, W), r(10, 30) curve(x, 194, x + 1, 186, x + 2, 180, x + r(-7, 7), 194 - l, i % 2 == 0 and hex('16281C') or hex('24402A'), 1.4) end
        F.stamp(PAD - 2, 68, { size = 58, c = hex('F6F3DC'), c2 = glowc, c3 = hex('D5DDC4'), sub = 'Lato' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('22392F') }, { 1, hex('0E1814') } }) end,
    overlay = function(h) local t, r = second(), random(63) for i = 1, 26 do local x, y, p = r(0, W), i < 15 and r(60, 180) or r(190, h), r(0, 6) local a = math.max(0, math.sin(t * 0.9 + p)) x, y = x + math.sin(t / 6 + p) * 9, y + math.cos(t / 5 + p) * 6 glow(x, y, 9, glowc, a * (i < 15 and 0.9 or 0.35)) if i < 15 then dot(x, y, 1.5, hex('FFFBE0'), a) end end end,
}
