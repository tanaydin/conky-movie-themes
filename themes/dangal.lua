-- Dangal (2016): toprak güreş meydanı, akhara, altın madalya, Haryana tarlaları
local _ENV = F.env()
local earth, gold, blue, red = 'B8683A', 'F2BC3A', '2E7EC2', 'D8362E'
theme {
    font = 'Ubuntu', data = 'Ubuntu', radius = 8,
    text = 'FDF0DC', dim = 'CBA98A', label = 'FFC966', accent = 'FFD86A', warn = 'F8A63C', crit = 'FF7058',
    bars = { red, '5AA8E8', gold, 'B0917A', 'F0843A' }, net = { '5AA8E8', red },
    names = { system = 'The Akhara', net = 'Takedown, 5 Points', io = 'Training Before Dawn', proc = 'Phogat Sisters', weather = 'Balali, Haryana' },
    core = function(i) return i % 2 == 1 and 'Red ' .. i or 'Blue ' .. i end, title_h = 27,
    title = F.icon_title(function(x, y, i) poly({ x - 5, y - 9, x - 1, y - 9, x + 2, y - 1, x - 1, y }, red) poly({ x + 5, y - 9, x + 1, y - 9, x - 2, y - 1, x + 1, y }, blue) dot(x, y + 3.4, 5.6, gold) dot(x, y + 3.4, 3.6, 'FFE79A') end, 'FDF0DC', { size = 16, rule = '8E5030' }),
    -- hintlilerin gürzü: gada
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 4, w, 3, 1.5, '6A3E26') if ghost > pct then rrect(x, y + 4, w * ghost / 100, 3, 1.5, c, 0.4) end local l = math.max(10, w * pct / 100) rrect(x, y + 3.4, l - 4, 4.2, 2, c) dot(x + l - 4, y + 5.5, 5.4, c) dot(x + l - 5.6, y + 3.8, 1.5, 'FFFFFF', 0.6) poly({ x + l + 0.6, y + 3.8, x + l + 3.4, y + 5.5, x + l + 0.6, y + 7.2 }, c) end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, 'F8A04A' }, { 1, 'FFE2A0' } }) dot(300, 88, 42, 'FFF2C8') F.hills(461, 124, 5, 202, '8EA44A', 1, 60, true) for i = 0, 40 do line({ i * 11, 138, i * 11 + 2, 122 - i % 3 * 3 }, 'C8A83A', 2.4) end F.tree(396, 144, 1.5, '6A4026', '5E8A3E') F.house(196, 142, 50, 28, 'E0A878', 'A85A34', '6A3420')
        F.blob({ 120, 216, 160, 150, 250, 138, 350, 138, 440, 152, 440, 216 }, earth) oval(306, 178, 108, 21, 'CF8450') oval(306, 178, 86, 15, 'DB9560') local s = math.sin(second() * 0.8) * 2
        at(306, 184, 0, 1.45, 1.45, function() local a, b, k = red, blue, 'B07848' line({ -20 + s, -20, -32, -8, -30, 2 }, k, 6) line({ -18 + s, -20, -12, -8, -17, 2 }, k, 6) F.blob({ -28 + s, -17, -25 + s, -28, -6 + s, -38, 1 + s, -31, -12 + s, -18 }, a) line({ -4 + s, -34, 10 + s, -31, 16 + s, -24 }, k, 5) dot(-1 + s, -40, 5.4, k) F.blob({ -7 + s, -40, -5 + s, -47, 4 + s, -46, 4 + s, -42 }, '1E1410') line({ 20 + s, -20, 32, -8, 30, 2 }, k, 6) line({ 18 + s, -20, 12, -8, 17, 2 }, k, 6) F.blob({ 28 + s, -17, 25 + s, -28, 8 + s, -36, 1 + s, -29, 12 + s, -18 }, b) line({ 6 + s, -33, -8 + s, -27, -14 + s, -21 }, k, 5) dot(7 + s, -42, 5.4, k) F.blob({ 13 + s, -42, 11 + s, -49, 2 + s, -48, 3 + s, -44 }, '1E1410') end) for i = 0, 7 do dot(250 + i * 16, 194 - i % 3 * 4, 2.6, 'E8B07A', 0.8) end
        F.stamp(PAD - 2, 72, { size = 58, c = '4A1E10', c2 = 'B8281A', c3 = '4A1E10' }) at(50, 170, 0, 1, 1, function() poly({ -20, -34, -8, -34, 4, 0, -5, 2 }, red) poly({ 20, -34, 8, -34, -4, 0, 5, 2 }, 'FFFFFF') dot(0, 10, 17, gold) dot(0, 10, 12.5, 'FFE79A') text('1', 0, 16, 17, '8E5A0A', 'c', true) end)
    end, paper = F.fade('5A2E1A', '2A140C'),
}
