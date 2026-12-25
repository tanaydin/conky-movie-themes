-- Spotlight (2015): gece haber odası, matbaa ruloları, dosya kutuları, masa lambası, kilise silueti
local _ENV = F.env()
local blue, lamp, paper_, red, blk = '4E7A9A', 'FFE3A0', 'F3F0E6', 'B8342A', '1C2228'
theme {
    font = 'C059', data = 'Lato', radius = 2,
    text = '262B30', dim = '7C848A', label = '2E5A7A', accent = 'A82A20', warn = '94600A', crit = 'B8241A',
    bars = { blue, red, 'C09A4A', '949CA2', 'CC7A40' }, net = { blue, red },
    names = { system = 'The Boston Globe', net = 'On the Record', io = 'Sealed Documents', proc = 'The Spotlight Team', weather = 'Metro Edition' },
    core = function(i) return 'Desk ' .. i end, title_h = 29,
    title = function(y, name, note) rect(PAD, y, F.INNER, 2.4, '262B30') rect(PAD, y + 4, F.INNER, 0.7, '262B30') text(name, PAD, y + 20, 17, '262B30', 'l', true) if note then text(note, W - PAD, y + 19, 10.5, '7C848A', 'r', false, 'Lato') end rect(PAD, y + 25.4, F.INNER, 0.7, '262B30') end, note_y = 19,
    -- gazete sütunları
    bar = F.cells(13, function(x, y, h, c, a) rect(x, y, 11, 3, c, a) for i = 0, 2 do rect(x, y + 4.4 + i * 2.4, i == 2 and 7 or 11, 1.3, c, a * (a == 1 and 0.75 or 1)) end end, 'D3D3CC'),
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '26333E') local t = second() rect(180, 14, 230, 84, '121A24') F.city(1131, 98, 14, 44, '1E2C3A', lamp, 16, 28) poly({ 330, 98, 330, 58, 339, 30, 348, 58, 348, 98 }, '0C1218') rect(338, 20, 2, 12, '0C1218') rect(335, 23.6, 8, 1.8, '0C1218') for i = 0, 4 do rect(180 + i * 57, 14, 3, 84, '3E4E5C') end rect(180, 54, 230, 2.4, '3E4E5C') rect(176, 96, 238, 5, '3E4E5C')
        for i, x in ipairs({ 206, 292, 378 }) do rect(x - 22, 0, 44, 4, 'E9F2F6') poly({ x - 22, 4, x + 22, 4, x + 52, 150, x - 52, 150 }, 'E9F2F6', 0.05) end rect(170, 152, 260, 52, '6E5A44') rect(170, 150, 260, 5, '8E765A') for i, q in ipairs({ { 214, 'A9B8C4' }, { 262, 'B85A4A' }, { 344, 'D9D3C4' }, { 392, '5E7A8E' } }) do at(q[1], 152, 0, 1.25, 1.25, function() F.blob({ -12, 2, -11, -16, 0, -21, 11, -16, 12, 2 }, q[2]) dot(0, -27, 5.6, 'E3BE9C') F.blob({ -6, -26, -6, -33, 0, -36, 6, -33, 6, -26, 0, -30 }, ({ '3A2A20', '5E3A22', '2A2A2C', '8A8A86' })[i]) end) end
        for i = 0, 2 do at(236 + i * 66, 152, 0, 1, 1, function() for k = 0, 2 + i % 2 do rect(-15 + k % 2, -8 - k * 8, 30, 7, k % 2 == 0 and 'C9A66E' or 'B8945C') rect(-4, -6 - k * 8, 9, 3, paper_) end end) end at(306, 200, 0, 1, 1, function() poly({ -46, -36, 46, -36, 56, 4, -56, 4 }, paper_) text('SPOTLIGHT', 0, -21, 14, blk, 'c', true) for k = 0, 3 do rect(-44 - k * 2.6 + k * 0, -14 + k * 4.4, 40 + k * 2, 1.5, '8E8E88') rect(5, -14 + k * 4.4, 40 + k * 2, 1.5, '8E8E88') end end)
        F.stamp(PAD - 2, 72, { size = 60, c = paper_, c2 = lamp, c3 = 'D5DDE2' }) at(52, 196, 0, 1, 1, function() poly({ -2, -28, 26, -28, 76, 6, -16, 6 }, lamp, 0.35) line({ -22, 4, -14, -22, 6, -38 }, 'C9A24A', 3) rrect(-34, 2, 25, 5, 2, 'C9A24A') F.blob({ -4, -28, 0, -42, 14, -43, 28, -28 }, '2E6A4A') glow(12, -26, 22, lamp, 0.9) end)
    end, paper = F.fade('F8F6EE', 'E6E4DB'),
}
