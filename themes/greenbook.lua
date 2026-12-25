-- Green Book (2018): turkuaz Cadillac, güney yolları, piyano tuşları, kar, mektup
local _ENV = F.env()
local teal, cream, org = '2FA39A', 'FBF3E0', 'E8743A'
theme {
    font = 'Quicksand', data = 'Lato', radius = 9,
    text = '20403E', dim = '6E8A84', label = '127A72', accent = 'C2481A', warn = 'A86400', crit = 'C4301E',
    bars = { teal, org, 'E0B23A', '8A9A94', 'C84A34' }, net = { teal, org },
    names = { system = 'Carnegie Hall, Upstairs', net = 'Letters to Dolores', io = 'The Trunk', proc = 'The Don Shirley Trio', weather = 'Deep South, 1962' }, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 15, 15.5, '127A72', 'l', true) if note then text(note, W - PAD, y + 14.5, 10.5, '6E8A84', 'r', false, 'Lato') end rect(PAD, y + 19.6, F.INNER, 5.4, 'FFFFFF') F.frame(PAD, y + 19.6, F.INNER, 5.4, 0, '20403E', 0.6) for i = 1, 37 do rect(PAD + i * 10, y + 19.6, 0.6, 5.4, '20403E', 0.6) if i % 7 ~= 3 and i % 7 ~= 0 then rect(PAD + i * 10 - 2.6, y + 19.6, 5.2, 3.2, '20403E') end end end,
    bar = F.tube({ h = 7, r = 3.5, track = 'D3E2D8', over = function(x, y, w, h) rect(x + 2, y + 2.8, math.max(0, w - 4), 1.3, 'FFFFFF', 0.85) end, tip = function(x, y, c) poly({ x - 7, y - 3.4, x + 1, y - 7, x + 2, y + 3.4, x - 4, y + 3.4 }, c) dot(x + 0.6, y - 2, 1.7, 'FF4A38') end }),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '7CC8CC' }, { 1, 'FBE8BC' } }) dot(368, 52, 22, 'FFF6D8') F.hills(451, 122, 10, 202, '9CBE86', 1, 70, true) F.hills(452, 140, 7, 202, '7AA668', 1, 50, true) for i, q in ipairs({ { 212, 0.9 }, { 248, 0.7 }, { 398, 1 } }) do F.tree(q[1], 160, q[2], '6E5240', '4E8A5A') end for i = 0, 4 do local x = (i * 100 - second() * 2) % 500 - 30 if x > 186 then line({ x, 162, x, 84 }, '6E5240', 2.4) line({ x - 11, 92, x + 11, 92 }, '6E5240', 2) F.flow({ x, 92, x + 50, 102, x + 100, 92 }, '6E5240', 0.8) end end
        rect(0, 160, W, 42, '7E8684') for i = 0, 8 do rect((i * 58 - second() * 6) % 500 - 40, 180, 32, 3, 'FBE8A0') end
        at(296, 186, 0, 1.22, 1.22, function() local c = '1E9E98' F.blob({ -78, -9, -80, -24, -58, -26, 40, -27, 74, -23, 78, -9 }, c) poly({ -80, -24, -84, -38, -50, -25 }, c) poly({ -36, -26, -24, -43, 14, -43, 30, -26 }, c) poly({ -31, -27, -21, -40, -5, -40, -5, -27 }, 'D5F0F0') poly({ -1, -27, -1, -40, 12, -40, 24, -27 }, 'D5F0F0') dot(-14, -31, 4.4, '4A2E22') dot(9, -31, 4.4, 'D8A47E') rect(-82, -15, 162, 2.4, 'FFFFFF') dot(-78, -20, 2.6, 'FF4A38') dot(75, -18, 3, 'FFF6D0') for _, x in ipairs({ -48, 48 }) do dot(x, -6, 10, '22302E') dot(x, -6, 6.4, 'FFFFFF') dot(x, -6, 3, 'B9C4C2') end end)
        F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = 'B8401A', c3 = '1E403E' }) at(52, 158, -0.12, 1, 1, function() rect(-28, -17, 56, 35, cream) line({ -28, -17, 0, 4, 28, -17 }, 'C9A878', 1.3) dot(0, 3, 4.4, 'C8362A') end)
    end, paper = F.fade('F6FAF2', 'E3EEDF'),
}
