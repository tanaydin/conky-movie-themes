-- Stand by Me (1986): tren rayında dört çocuk, köprü, kamp ateşi, geyik, ağaç ev, plak
local _ENV = F.env()
local org, green, sky, rust, cream = 'E89A4A', '5E8450', '9ACAD8', 'A8542E', 'FBF0D6'
theme {
    font = 'URW Bookman', data = 'Quicksand', radius = 9,
    text = '3E3426', dim = '8E8268', label = 'A84E1E', accent = 'A83C1A', warn = '966008', crit = 'BA2C1A',
    bars = { org, green, '5E9EB4', 'AFA589', 'C85A3A' }, net = { '5E9EB4', green },
    names = { system = 'Castle Rock, 1959', net = 'KLAM Radio', io = 'The Tree House', proc = 'Four Friends', weather = 'Labor Day Weekend' },
    core = function(i) return ({ 'Gordie', 'Chris', 'Teddy', 'Vern' })[i] or 'Core ' .. i end, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 16, 15.5, 'A84E1E', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, '8E8268', 'r', false, 'Quicksand') end for i = 0, 31 do rect(PAD + i * 12, y + 20, 5, 5.6, 'C2A67C') end rect(PAD, y + 20.8, F.INNER, 1.1, '6E5E4A') rect(PAD, y + 23.8, F.INNER, 1.1, '6E5E4A') end, note_y = 15,
    -- tahta traversler ve ray
    bar = F.cells(8, function(x, y, h, c, a) rrect(x + 1, y, 4.4, h, 1, c, a) end, 'E0D2B0'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, sky }, { 1, 'FBE8BE' } }) dot(250, 46, 17, 'FFF8DC') glow(250, 46, 70, 'FFF2C4', 0.8) F.cloud(360, 32, 1, 'FFFFFF', 0.85) F.hills(1291, 82, 18, 204, '9AB494', 1, 44, true) F.hills(1292, 106, 10, 204, '7A9A6E', 1, 40, true) for i = 0, 10 do F.pine(174 + i * 26, 136 - i % 3 * 5, 1, i % 2 == 0 and '5E8450' or '4E7446') end rect(0, 134, W, 70, '8EA45E') poly({ 296, 130, 312, 130, 400, 204, 216, 204 }, 'B09A78') for i = 0, 7 do local k = (i / 7) ^ 1.7 local y, hw = 133 + k * 66, 10 + k * 76 rect(304 - hw, y, hw * 2, 2 + k * 5, '6E5238') end line({ 300, 130, 250, 204 }, '5A5E60', 3) line({ 308, 130, 366, 204 }, '5A5E60', 3)
        for i, q in ipairs({ { 268, 'E9E2D0', '5E7A9A' }, { 296, 'D8483A', '3E5A7A' }, { 324, '6E8A5A', '5E5038' }, { 354, 'E8B44A', '4A6A8A' } }) do at(q[1], 188 + i % 2 * 5, 0, 1.4, 1.4, function() local s = (second() + i) % 2 == 0 and 3 or -3 line({ -2, -15, -3 - s, 0 }, q[3], 4.4) line({ 2, -15, 3 + s, 0 }, q[3], 4.4) F.blob({ -6, -13, -6.4, -27, 0, -30, 6.4, -27, 6, -13 }, q[2]) line({ -6, -26, -9 - s * 0.4, -16 }, q[2], 2.8) line({ 6, -26, 9 + s * 0.4, -16 }, q[2], 2.8) dot(0, -34, 4.4, 'E8BE98') F.blob({ -5, -31, -5, -38, 0, -40, 5, -38, 5, -31 }, ({ '4A3222', 'B98A4E', '3A2A20', '7A5230' })[i]) if i % 2 == 1 then rrect(-9, -26, 6, 11, 3, '8E6A3E') end end) end
        F.veil('BCDCD8', 186, 140, 0.75) F.stamp(PAD - 2, 72, { size = 54, c = '34402E', c2 = 'A83C1A', c3 = '3E3426', sub = 'Quicksand' }) for i = -1, 1, 2 do line({ 54 - i * 17, 194, 54 + i * 15, 187 }, '6E4A2E', 5) end F.flame(54, 189, 1.5) dot(112, 176, 18, '221E1A') for i = 0, 2 do ring(112, 176, 15 - i * 3, '4A443C', 0.8) end dot(112, 176, 6.4, rust) dot(112, 176, 1.4, cream)
    end, paper = F.fade('FDF7E6', 'F1E6C9'),
}
