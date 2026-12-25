-- One Flew Over the Cuckoo's Nest (1975): solgun hastane yeşili, parmaklıklı pencere, ilaç kapsülleri
local _ENV = F.env()
local ink, mint, teal = hex('1E3B38'), hex('DCEBE2'), hex('2F7F78')
theme {
    font = 'Quicksand', data = 'Liberation Sans', radius = 6,
    text = ink, dim = hex('4F6F6A'), label = hex('1F625C'), accent = hex('A33E1C'), warn = hex('A35200'), crit = hex('B51A1A'),
    bars = { hex('D8553A'), teal, hex('E0A02C'), hex('7A78B8'), hex('C44A6A') }, net = { teal, hex('D8553A') },
    names = { system = 'Vital Signs', net = 'Phone Privileges', io = 'Medical Records', proc = 'Group Therapy', weather = 'Fishing Trip Weather' },
    core = function(i) return 'Bed ' .. i end,
    title_h = 25,
    title = function(y, name, note)
        rrect(PAD - 6, y + 1, W - 2 * PAD + 12, 20, 4, hex('BCD8CC')) rect(PAD, y + 9, 10, 4, hex('C23A2A')) rect(PAD + 3, y + 6, 4, 10, hex('C23A2A'))
        text(name, PAD + 18, y + 16, 14, ink, 'l', true)
        if note then text(note, W - PAD, y + 15.5, 10.5, hex('3F5F5A'), 'r', false, 'Liberation Sans') end
    end,
    note = hex('3F5F5A'),
    -- iki renkli kapsül
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y, w, h, 5.5, hex('FFFFFF')) 
        clip(x, y, w * math.max(pct, ghost) / 100, h, function() rrect(x, y, w, h, 5.5, c, 0.35) end)
        clip(x, y, w * pct / 100, h, function() rrect(x, y, w, h, 5.5, c) end)
        rrect(x + 5, y + 2, w - 10, 2.2, 1.1, hex('FFFFFF'), 0.55) frame(x + 0.5, y + 0.5, w - 1, h - 1, 5, hex('6E9A8E'), 0.9)
    end,
    header_h = 188,
    header = function()
        -- pencere, dışarıda kaz sürüsü
        rrect(18, 16, 176, 156, 3, hex('8FB5A6'))
        clip(26, 24, 160, 140, function()
            grad(26, 24, 160, 140, { { 0, hex('F6C77A') }, { 0.6, hex('F7E6C0') }, { 1, hex('BFD6C4') } })
            poly({ 26, 164, 26, 142, 66, 118, 104, 138, 142, 112, 186, 140, 186, 164 }, hex('5E8A78'))
            for i = 0, 12 do poly({ 28 + i * 13, 164, 34 + i * 13, 138 + i * 7 % 11, 40 + i * 13, 164 }, hex('335E52')) end
            local t = second() / 60 * 210 - 20
            for i = 0, 6 do local k = i - 3 local gx, gy, f = 26 + t - math.abs(k) * 10, 66 + k * 8, (second() + i) % 2 * 3 line({ gx - 5, gy - 3 + f, gx, gy, gx + 5, gy - 3 + f }, ink, 1.4) end
        end)
        for i = 1, 5 do rect(26 + i * 26.6 - 1.5, 24, 3, 140, hex('E8F2EC')) end
        rect(26, 92, 160, 3, hex('E8F2EC')) frame(26, 24, 160, 140, 0, hex('5F8A7C'), 1.5)
        text(clock(), 402, 82, 62, ink, 'r', true) text(date('%A'), 402, 107, 18, teal, 'r', true) text(date('%d %B %Y'), 402, 126, 13, ink, 'r', false, 'Liberation Sans') text('admitted: ' .. up(), 402, 143, 11.5, hex('4F6F6A'), 'r', false, 'Liberation Sans')
        -- ilaç kabı
        for i, p in ipairs({ { 330, 0.5, 'D8553A' }, { 350, -0.4, '2F7F78' }, { 370, 0.2, 'E0A02C' } }) do at(p[1], 160 + i % 2 * 3, p[2], 1, 1, function() rrect(-9, -4, 18, 8, 4, hex('FFFFFF')) clip(-9, -4, 9, 8, function() rrect(-9, -4, 18, 8, 4, hex(p[3])) end) frame(-9, -4, 18, 8, 4, hex('6E9A8E'), 0.7) end) end
    end,
    paper = function(h)
        rect(0, 0, W, h, mint)
        for y = 0, h, 28 do rect(0, y, W, 0.8, hex('B7D2C5'), 0.7) end for x = 0, W, 28 do rect(x, 0, 0.8, h, hex('B7D2C5'), 0.7) end
        grad(0, 0, W, h, { { 0, hex('FFFFFF'), 0.25 }, { 1, hex('8FB5A6'), 0.25 } })
    end,
}
