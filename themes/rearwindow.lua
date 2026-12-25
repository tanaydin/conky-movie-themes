-- Rear Window (1954): avlunun karşısındaki pencereler, storlar, uzun objektif
local _ENV = F.env()
local brick, cream, teal = hex('A8573F'), hex('F8E6C2'), hex('3E8A86')
theme {
    font = 'League Spartan', data = 'Lato',
    text = hex('FBEBD0'), dim = hex('C9A48C'), label = hex('F2C879'), accent = hex('FFD98F'), warn = hex('FFA544'), crit = hex('FF7A5E'),
    bars = { hex('F2C879'), hex('6FC0B8'), hex('E08A6A'), hex('B9A7C9'), hex('F0744E') }, net = { hex('6FC0B8'), hex('F2C879') },
    names = { system = 'Courtyard', net = 'Party Line', io = 'Flash Bulbs', proc = 'The Neighbors', weather = 'Heat Wave' },
    core = function(i) return 'Apt. ' .. i end, title_h = 25,
    title = function(y, name, note) rect(PAD - 4, y + 1, W - 2 * PAD + 8, 3, cream) for i = 0, 3 do rect(PAD - 4, y + 5.6 + i * 3.6, W - 2 * PAD + 8, 2.2, cream, 0.10) end text(name, PAD, y + 18, 15, hex('F2C879'), 'l', true) if note then text(note, W - PAD, y + 17, 10.5, hex('C9A48C'), 'r', false, 'Lato') end end, note_y = 17,
    -- ışığı yanan pencereler
    bar = F.cells(11, function(x, y, h, c, a) rect(x, y, 9, h, c, a) rect(x + 4, y, 1, h, hex('3A1E18')) rect(x, y + 5, 9, 1, hex('3A1E18')) end, hex('4A2A22')),
    clip = true, header_h = 198,
    header = function()
        rect(0, 0, W, 198, brick) for row = 0, 24 do for i = -1, 17 do rect(i * 26 + row % 2 * 13, row * 8, 25, 7, hex('8E4634'), (i * 7 + row * 5) % 4 * 0.15) end end
        local t = second() // 6
        for i = 0, 7 do local x, y = 172 + i % 4 * 62, 12 + i // 4 * 74 local on = (i * 3 + t) % 5 ~= 0
            rect(x - 3, y - 3, 54, 64, cream) rect(x, y, 48, 56, on and hex('FFDF94') or hex('2A3A48'))
            if on then if i == 0 then F.man(x + 24, y + 56, 1.05, hex('5A2E22'), { dress = true, arm = { 14, -42 }, arm2 = { -14, -42 } }) elseif i == 1 then rect(x + 8, y + 38, 28, 4, hex('5A2E22')) F.man(x + 34, y + 56, 0.95, hex('5A2E22')) elseif i == 3 then F.man(x + 14, y + 56, 0.95, hex('5A2E22')) F.man(x + 34, y + 56, 0.9, hex('5A2E22'), { dress = true }) elseif i == 5 then F.man(x + 26, y + 56, 1.15, hex('3A1E18'), { hat = true }) glow(x + 34, y + 20, 9, hex('FF5A2A'), 0.9) elseif i == 6 then line({ x + 6, y + 44, x + 42, y + 44 }, hex('5A2E22'), 3) oval(x + 24, y + 38, 9, 4, hex('5A2E22')) else F.man(x + 20, y + 56, 0.9, hex('5A2E22')) end end
            if i % 3 ~= 0 then for k = 0, 3 + i % 3 * 2 do rect(x, y + k * 3.4, 48, 2.4, hex('E8D3A6')) end end rect(x + 23.4, y, 1.4, 56, cream) rect(x - 6, y + 58, 60, 4, hex('D8BE94')) end
        rect(0, 158, W, 40, hex('5C2E22')) for i = 0, 8 do oval(i * 52, 162, 24, 9 + i % 3 * 5, i % 2 == 0 and teal or hex('4E7A4A')) end
        at(136, 176, -0.32, 1, 1, function() rrect(-40, -15, 44, 32, 4, hex('1C1818')) rrect(-30, -22, 20, 9, 2, hex('1C1818')) rect(4, -10, 42, 22, hex('2E2828')) rect(46, -14, 34, 30, hex('1C1818')) rect(12, -10, 3, 22, hex('8E8A84')) rect(26, -10, 3, 22, hex('8E8A84')) oval(80, 1, 5, 15, hex('9FD0DC')) end)
        rect(0, 0, 160, 128, hex('3A1E18'), 0.82) F.stamp(PAD - 4, 62, { size = 52, c = cream, c2 = hex('FFD98F'), c3 = hex('F0D8B4'), sub = 'Lato', tail = '' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('5C2E22') }, { 1, hex('331A15') } }) end,
}
