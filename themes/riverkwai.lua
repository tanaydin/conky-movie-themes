-- The Bridge on the River Kwai (1957): ahşap köprü, tren, orman, ıslık, patlayıcı kolu
local _ENV = F.env()
local wood, jungle, sun, blk = '7A5230', '3E6A3E', 'FFE39A', '1E1A10'
theme {
    font = 'URW Bookman', data = 'Lato', radius = 4,
    text = 'F6F0D8', dim = 'A9AC86', label = 'E3CC7A', accent = 'FFE79A', warn = 'F0A640', crit = 'F06E50',
    bars = { 'D89A4A', '8EC07E', 'E8D28A', '948E70', 'E06A3E' }, net = { '8EC07E', 'D89A4A' },
    names = { system = 'Camp 16', net = 'Jungle Telegraph', io = 'Timber and Pilings', proc = 'The Colonel’s Men', weather = 'Monsoon over Burma' }, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 15.5, 15.5, 'E3CC7A', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, 'A9AC86', 'r', false, 'Lato') end rect(PAD, y + 20, F.INNER, 1.6, 'D89A4A') for i = 0, 18 do local x = PAD + i * 20 line({ x, y + 21, x + 10, y + 26, x + 20, y + 21 }, 'D89A4A', 0.9) end rect(PAD, y + 25.4, F.INNER, 1, 'D89A4A') end, note_y = 15,
    -- köprüde ilerleyen tren
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 7, w, 1.2, '6E6040') for i = 0, w // 9 - 1 do local on = (i + 0.5) / (w // 9) * 100 <= math.max(pct, ghost) line({ x + i * 9, y + h, x + i * 9 + 4.5, y + 8, x + i * 9 + 9, y + h }, on and c or '6E6040', 0.9, on and 0.8 or 1) end local l = math.max(12, w * pct / 100) for i = 0, 40 do local X = x + l - 12 - i * 10 if X - 9 < x then break end rect(X - 8.6, y + 2, 8, 4.6, c) end rect(x + l - 11, y + 2.4, 9, 4.4, 'F6F0D8') rect(x + l - 11, y - 0.4, 4, 3, 'F6F0D8') rect(x + l - 4, y, 1.8, 3, 'F6F0D8') end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'F0A85A' }, { 1, 'FFE9B0' } }) dot(312, 52, 28, 'FFF6D8') glow(312, 52, 100, sun, 0.7) F.hills(771, 88, 24, 204, '8EA876', 1, 40, true) F.hills(772, 116, 14, 204, '5E8A54', 1, 34, true) rect(0, 160, W, 44, '8EB0A0') for i = 0, 10 do rect((i * 47 + second()) % 440 - 20, 166 + i * 7 % 34, 28, 1.6, 'FFFFFF', 0.5) end
        rect(150, 92, 280, 5, blk) rect(150, 100, 280, 2.4, wood) for i = 0, 6 do local x = 168 + i * 42 line({ x - 9, 184, x - 3, 98 }, blk, 4) line({ x + 9, 184, x + 3, 98 }, blk, 4) for k = 0, 3 do line({ x - 8 + k, 172 - k * 20, x + 8 - k, 172 - k * 20 }, wood, 2.4) end line({ x - 8, 170, x + 5, 118 }, wood, 1.8) line({ x + 8, 170, x - 5, 118 }, wood, 1.8) if i < 6 then line({ x + 4, 102, x + 21, 134, x + 38, 102 }, blk, 2.4) line({ x + 8, 140, x + 34, 140 }, wood, 1.6) end end
        local tx = 200 + second() * 2.4 at(tx, 92, 0, 1, 1, function() rrect(0, -20, 38, 16, 4, blk) rect(-6, -26, 16, 22, blk) rect(-3, -22, 9, 8, sun) rect(28, -30, 5, 11, blk) for i = 0, 3 do dot(4 + i * 10, -3.4, 4, blk) end for k = 1, 2 do rect(-6 - k * 34, -18, 30, 14, '4A3420') for i = 0, 2 do rect(-2 - k * 34 + i * 8, -15, 5, 5, sun, 0.6) end dot(-k * 34, -3, 3, blk) dot(16 - k * 34, -3, 3, blk) end for i = 0, 5 do dot(30 - i * 11, -36 - i * 5, 5 + i * 2.4, 'FFFFFF', 0.75 - i * 0.11) end end)
        for i = 0, 6 do local a = -2.4 + i * 0.3 F.blob({ 424, 206, 424 + math.cos(a) * 42, 206 + math.sin(a) * 50, 424 + math.cos(a) * 88, 206 + math.sin(a) * 82 + 12, 424 + math.cos(a + 0.14) * 42, 206 + math.sin(a + 0.14) * 50 }, jungle) end F.veil('F2C07A', 190, 160, 0.75)
        F.stamp(PAD - 2, 72, { size = 56, c = blk, c2 = 'A84A14', c3 = '33291A' }) at(62, 200, 0, 1, 1, function() rect(-22, -26, 44, 26, 'A83A24') F.frame(-22, -26, 44, 26, 0, blk, 1.6) text('TNT', 0, -8, 13, 'FFF2D0', 'c', true) rect(-1.6, -46, 3.2, 20, blk) rrect(-15, -49, 30, 5, 2, blk) F.flow({ 22, -8, 44, -14, 70, -4, 110, -12 }, blk, 1.6) end)
    end, paper = F.fade('34371F', '16180E'),
}
