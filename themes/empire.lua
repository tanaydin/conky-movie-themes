-- The Empire Strikes Back (1980): bulut şehri gün batımı, uzak yıldızlar, ışın kılıcı çubuklar
local _ENV = F.env()
local blue, red, pale = hex('6CC4FF'), hex('FF4A44'), hex('F3EEE6')
theme {
    font = 'League Spartan', data = 'Lato',
    text = pale, dim = hex('A9A3B8'), label = hex('FFD98A'), accent = hex('FFD98A'), warn = hex('FFA53A'), crit = red,
    bars = { blue, hex('6EE08A'), hex('B98CFF'), hex('F4D35E'), hex('FF8A5C') }, net = { blue, red },
    names = { system = 'Echo Base', net = 'Holonet', io = 'Carbon Freeze', proc = 'Bounty Hunters', weather = 'Ice Planet Forecast' },
    title_h = 24, title = rule_title(hex('FFD98A'), hex('A9A3B8'), hex('5E557E'), nil, 15),
    -- ışın kılıcı
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, bx, len = y + h / 2, x + 17, w - 19
        rrect(x, cy - 2.6, 16, 5.2, 1.5, hex('B8BDC6')) rect(x + 4, cy - 2.6, 1.6, 5.2, hex('3A3E48')) rect(x + 7, cy - 2.6, 1.6, 5.2, hex('3A3E48')) rect(x + 12, cy - 3.4, 2, 2, hex('D8423A'))
        line({ bx, cy, bx + len, cy }, hex('FFFFFF'), 1, 0.12)
        if ghost > pct then line({ bx, cy, bx + len * ghost / 100, cy }, c, 2, 0.4) end
        if pct > 0 then
            local ex = bx + len * pct / 100
            line({ bx, cy, ex, cy }, c, 9, 0.22) line({ bx, cy, ex, cy }, c, 5.5, 0.6) line({ bx, cy, ex, cy }, hex('FFFFFF'), 2.4)
        end
    end,
    clip = true, header_h = 186,
    header = function()
        grad(0, 0, W, 186, { { 0, hex('141433') }, { 0.45, hex('6B3A6E') }, { 0.8, hex('F08A55') }, { 1, hex('FFC47A') } })
        local r = random(17) for i = 1, 40 do dot(r(0, W), r(0, 70), r(0.4, 1.2), hex('FFFFFF'), (i + second()) % 9 == 0 and 0.3 or 0.9) end
        glow(224, 176, 80, hex('FFE3A0'), 0.8)
        -- bulutların üstünde yüzen disk şehir
        poly({ 268, 100, 388, 100, 340, 128, 332, 160, 324, 160, 316, 128 }, hex('4A2A4C'))
        oval(328, 100, 62, 9, hex('6E4260')) oval(328, 97, 56, 6, hex('9A6272'))
        for i, b in ipairs({ { 296, 12 }, { 308, 22 }, { 321, 32 }, { 335, 26 }, { 349, 16 }, { 359, 9 } }) do rrect(b[1], 96 - b[2], 9, b[2], 3, i % 2 == 0 and hex('5A3352') or hex('7A4A62')) end
        for i = 0, 9 do rect(282 + i * 10, 99.5, 4, 1.6, hex('FFD98A')) end
        for i = 1, 11 do oval(i * 44 - 40, 178 - i * 13 % 18, 44, 10, hex('FFD9B0'), 0.4) end
        -- iki küçük gemi geçiyor
        local x = second() / 60 * 460 - 20
        for i = 0, 1 do at(x - i * 24, 62 + i * 9, -0.05, 1, 1, function() rrect(-7, -2, 14, 4, 2, hex('2A1830')) rect(-3, -4.5, 5, 9, hex('2A1830')) glow(-9, 0, 6, hex('FFB060'), 0.9) end) end
        text(clock(), PAD - 2, 98, 66, hex('FFFFFF'), 'l', true)
        text(date('%A'), PAD, 124, 19, hex('FFE9B8'), 'l', true) text(date('%d %B %Y'), PAD, 143, 14, hex('FFFFFF'), 'l', true)
        text(up(), PAD, 161, 13, hex('3A1C38'), 'l', true)
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('1A1638') }, { 1, hex('090A17') } }) local r = random(23) for i = 1, 110 do dot(r(0, W), r(190, h), r(0.3, 1), hex('FFFFFF'), r(0.1, 0.55)) end end,
}
