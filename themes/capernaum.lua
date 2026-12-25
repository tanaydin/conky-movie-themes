-- Capernaum (2018): Beyrut damları, sarkan kablolar, tencereden kaykay, gemi hayali
local _ENV = F.env()
local dust, teal, coral, ink = hex('E8CFA6'), hex('3E8E94'), hex('DE6A48'), hex('33251F')
theme {
    font = 'Ubuntu', data = 'Lato', radius = 4,
    text = hex('F6EBD8'), dim = hex('B9A38C'), label = hex('F0C27A'), accent = hex('FFB48A'), warn = hex('F2A84A'), crit = hex('FF7A5E'),
    bars = { coral, hex('5FB6BC'), hex('F0C27A'), hex('A9988A'), hex('F0844A') }, net = { hex('5FB6BC'), coral },
    names = { system = 'The Courtroom', net = 'Tangled Wires', io = 'Paperless', proc = 'Twelve, Perhaps', weather = 'Over Beirut' },
    title_h = 27, title = function(y, name, note) text(name, PAD, y + 15.5, 15.5, hex('F0C27A'), 'l', true) if note then text(note, W - PAD, y + 15, 10.5, hex('B9A38C'), 'r', false, 'Lato') end for k = 0, 1 do F.flow({ PAD - 10, y + 20, PAD + 95, y + 23.6 + k * 2, PAD + 190, y + 20 + k, PAD + 290, y + 24 + k * 1.4, W - PAD + 10, y + 20 }, hex('B9A38C'), 0.9, 0.8) end for _, x in ipairs({ PAD + 190 }) do dot(x, y + 20.6, 2, coral) end end,
    -- yamalı tuğla duvar
    bar = F.cells(12, function(x, y, h, c, a, i) rect(x, y + 0.5, 10.6, h / 2 - 1, c, a) rect(x - (i > 0 and 5 or 0), y + h / 2 + 0.6, i > 0 and 10.6 or 5.4, h / 2 - 1, c, a * 0.8) end, hex('54443A')),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('86B8C4') }, { 1, hex('F6DDB0') } }) rect(0, 87, W, 42, teal) at(238, 98, 0, 1, 1, function() poly({ -30, -8, 32, -8, 24, 2, -24, 2 }, hex('F4F0E8')) rect(-16, -16, 26, 8, hex('F4F0E8')) rect(-2, -24, 7, 9, coral) end)
        local r = random(71) for i = 0, 11 do local x, h_, w_ = i * 38 - 8, r(40, 92), r(34, 44) if x < 190 then h_ = r(30, 46) end local c = ({ hex('D9B98C'), hex('C9A07A'), hex('E3C9A0'), hex('B98E70') })[i % 4 + 1] rect(x, 200 - h_, w_, h_, c) rect(x, 200 - h_, w_, 3, hex('8E6A50')) for k = 0, 4 do for m = 0, 1 do if 210 - h_ + k * 17 < 192 then rect(x + 6 + m * 16, 210 - h_ + k * 17, 9, 10, r() > 0.75 and hex('FFE39A') or hex('5A4438')) end end end if i % 3 == 1 then rrect(x + 8, 188 - h_, 13, 12, 3, hex('4A6A7A')) elseif i % 3 == 2 then line({ x + 14, 200 - h_, x + 14, 182 - h_ }, ink, 1.4) F.wedge(x + 14, 184 - h_, 7, -0.6, 2.4, hex('E9E4DA')) end end
        for i = 0, 4 do F.flow({ 150, 78 + i * 9, 230, 98 + i * 8, 320, 76 + i * 11, 430, 92 + i * 7 }, ink, 1, 0.75) end for i, c in ipairs({ coral, hex('F6F0E4'), teal, hex('F0C25A') }) do local x = 296 + i * 21 poly({ x, 88, x + 14, 87, x + 13, 104, x + 1, 105 }, c) end
        rect(0, 184, W, 16, hex('8E6A50')) F.man(250, 188, 1.25, ink, { arm = { 20, -12 } }) at(296, 186, 0, 1, 1, function() rrect(-18, -17, 36, 14, 5, hex('C9CED2')) rect(-20, -18, 40, 2.4, hex('8E969C')) for _, x in ipairs({ -11, 11 }) do dot(x, -0.6, 3.4, ink) end dot(0, -25, 8, hex('7A4E38')) dot(-4, -31, 3.4, hex('2A1A14')) dot(4, -31, 3.4, hex('2A1A14')) rrect(-8, -20, 16, 6, 3, coral) end)
        F.stamp(PAD - 2, 62, { size = 56, c = ink, c2 = hex('B03E22'), c3 = hex('F9F3E6'), gap = 0.86, day = 18 })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('46342A') }, { 1, hex('221813') } }) end,
}
