-- Catch Me If You Can (2002): düz grafik şeritler, pilot silueti, uçak, çekler, kovalayan ajan
local _ENV = F.env()
local blue, org, yel, blk, cream = '2A7EC0', 'F0702A', 'F8C83A', '16202E', 'FFF4E0'
local function plane(x, y, s, c, rot) at(x, y, rot or 0, s, s, function() F.blob({ -34, 0, -28, -5, 22, -5, 36, 0, 22, 5, -28, 5 }, c) poly({ 6, -2, -12, -26, -20, -26, -8, -2 }, c) poly({ 6, 2, -12, 26, -20, 26, -8, 2 }, c) poly({ -28, -2, -40, -13, -44, -13, -36, 0, -44, 13, -40, 13, -28, 2 }, c) end) end
theme {
    font = 'League Spartan', data = 'Lato', radius = 8,
    text = blk, dim = '6E8296', label = '1E6AA8', accent = 'D04A10', warn = 'A86200', crit = 'CC2E1A',
    bars = { blue, org, 'E0AE1E', '7E8EA0', 'D83A4A' }, net = { blue, org },
    names = { system = 'Pan Am, 1964', net = 'Collect Call', io = 'Payroll Checks', proc = 'Doctor, Lawyer, Pilot', weather = 'Two Mice in Cream' }, title_h = 27,
    title = function(y, name, note, i) local c = ({ blue, org, 'E0AE1E' })[i % 3 + 1] rect(0, y + 11, PAD - 2, 2.4, c) plane(PAD + 7, y + 12, 0.27, c) text(name, PAD + 24, y + 17, 16.5, blk, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, '6E8296', 'r', false, 'Lato') end end,
    -- pistten kalkan uçak
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 4.4, w, 2.2, 'D5DFE4') if ghost > pct then rect(x, y + 4.4, w * ghost / 100, 2.2, c, 0.4) end local l = math.max(8, w * pct / 100) rect(x, y + 3.2, l - 6, 4.6, c) plane(x + l - 3, y + 5.5, 0.24, blk) end,
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, blue) poly({ 150, 0, 420, 0, 420, 202, 230, 202 }, org) poly({ 330, 0, 420, 0, 420, 202, 390, 202 }, yel) for i = 0, 5 do rect(0, 150 + i * 9, W, 3.4, i % 2 == 0 and cream or blk, 0.18) end rect(0, 188, W, 14, blk)
        local t = second() local px = 236 + t * 2.6 line({ 178, 42, px - 30, 40 }, cream, 3) plane(px, 38, 0.9, cream, -0.08)
        at(296, 188, 0, 1.75, 1.75, function() local s = t % 2 == 0 and 1 or -1 line({ -1, -20, -10 * s, -10, -17 * s, -3 }, blk, 5) line({ 2, -20, 10 * s, -10, 9 * s, 1 }, blk, 5) F.blob({ -7, -17, -8, -36, 0, -40, 8, -36, 7, -17 }, blk) poly({ -3, -39, 4, -39, 0.6, -26 }, cream) line({ 0.6, -37, 0.6, -28 }, org, 1.4) line({ 6, -35, 14, -27, 20, -32 }, blk, 4) line({ -6, -35, -14, -28, -12, -20 }, blk, 4) rrect(-18, -21, 13, 9, 1.4, '6E3E1E') dot(1, -45, 5, 'F6CFA8') oval(2, -48, 8.4, 1.8, blk) F.blob({ -6, -48, -7, -54, 1, -57, 9, -53, 7, -48 }, blk) dot(3, -51.6, 1.5, yel) rect(-8, -26, 4, 1.4, yel) rect(5, -26, 3, 1.4, yel) end)
        at(386, 188, 0, 1.3, 1.3, function() local s = t % 2 == 0 and 1 or -1 F.blob({ -10, -10, -11, -32, 0, -38, 10, -32, 11, -9, 2, -13 }, '3A4658') line({ -2, -12, -8 * s, 0 }, blk, 4) line({ 3, -12, 8 * s, -1 }, blk, 4) line({ -8, -31, -19, -36 }, '3A4658', 4) dot(-1, -42, 4.6, 'F6CFA8') oval(-1, -45, 9, 1.8, blk) F.blob({ -6, -45, -5, -51, 4, -51, 5, -45 }, blk) end)
        for i = 0, 3 do local x, y = 216 + i * 56, 74 + (i * 23 + t * 2) % 66 at(x, y, math.sin(t / 3 + i) * 0.5, 1, 1, function() rect(-15, -7, 30, 14, cream) rect(-12, -4, 11, 1.4, blue) rect(-12, 2, 24, 1, 'A9B4BE') rect(5, -4, 7, 3, org) end) end
        F.stamp(PAD - 2, 72, { size = 58, c = cream, c2 = yel, c3 = cream })
    end, paper = F.fade('FFFAF0', 'EDF1EE'),
}
