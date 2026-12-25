-- Reservoir Dogs (1992): turuncu depo, uzun gölgeli takım elbiseliler, renk kod adları
local _ENV = F.env()
local C = { 'E8A0B0', 'F2F0EA', 'F08A2E', '4A86C8', '8E5E3E', 'D8C23A' }
theme {
    font = 'League Spartan', data = 'Lato', radius = 2,
    text = '2A1D14', dim = '80644A', label = 'A83A1A', accent = 'B02A14', warn = 'A85A00', crit = 'C41E12',
    bars = { 'D8452A', '3A72B0', '7A5236', '6E6258', 'C8781A' }, net = { '3A72B0', 'D8452A' },
    names = { system = 'Mr. System', net = 'Mr. Blue', io = 'Mr. Brown', proc = 'Mr. Pink', weather = 'K-Billy Super Sounds' },
    core = function(i) return ({ 'White', 'Orange', 'Blonde', 'Pink' })[i] or 'Core ' .. i end, title_h = 27,
    title = function(y, name, note, i) rrect(PAD, y + 3, 14, 17, 1.5, '1C1714') poly({ PAD + 4, y + 3, PAD + 10, y + 3, PAD + 7, y + 11 }, 'FFFFFF') poly({ PAD + 6, y + 5, PAD + 8, y + 5, PAD + 8.8, y + 14, PAD + 7, y + 16, PAD + 5.2, y + 14 }, C[i]) text(name, PAD + 22, y + 17, 16, '2A1D14', 'l', true) if note then text(note, W - PAD, y + 16, 10.5, '80644A', 'r', false, 'Lato') end end,
    -- kravatlar
    bar = F.cells(8, function(x, y, h, c, a) poly({ x + 1.6, y, x + 5, y, x + 4.3, y + 2.6, x + 6, y + 8, x + 3.3, y + h, x + 0.6, y + 8, x + 2.3, y + 2.6 }, c, a) end, 'D9BC96'),
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, 'F0A24A') rect(0, 0, W, 104, 'E08A34') for i = 0, 14 do rect(i * 30, 0, 1.4, 104, 'C87426') end rect(0, 104, W, 3, 'A85A1C')
        for i = 0, 5 do local x = 208 + i * 37 poly({ x - 6, 150, x + 7, 150, x - 56, 214, x - 92, 214 }, '6A3410', 0.55) end
        local t = second() for i = 0, 5 do local x = 208 + i * 37 at(x, 152, 0, 1.45, 1.45, function() local s = (t + i) % 2 == 0 and 2 or -2 line({ -2, -18, -3 - s, 0 }, '1C1714', 4) line({ 3, -18, 4 + s, 0 }, '1C1714', 4) F.blob({ -8, -16, -9, -34, -4, -38, 5, -38, 9, -34, 8, -16 }, '1C1714') poly({ -2.4, -38, 2.8, -38, 0.2, -26 }, 'FFFFFF') line({ 0.2, -36, 0.2, -28 }, C[i + 1], 1.5) dot(0.2, -44, 5, 'E8BE94') F.blob({ -5, -44, -4, -50, 4, -50, 5.4, -44, 0, -47 }, '2A1C14') rect(-4.6, -45.6, 9.6, 2.2, '1C1714') end) end
        F.stamp(PAD - 2, 72, { size = 60, c = '1C1714', c2 = 'FFF2DC', c3 = '1C1714' }) for i, c in ipairs(C) do rrect(PAD + (i - 1) * 20, 172, 16, 16, 2, c) end
    end, paper = F.fade('FBE9CC', 'F2D6AC'),
}
