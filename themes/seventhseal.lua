-- The Seventh Seal (1957): deniz kıyısında Ölüm'le satranç, taş kumsal, ölüm dansı silueti, atmaca
local _ENV = F.env()
local wht, blk, grey, gold = 'ECEDE9', '0E1012', '83898D', 'C9B27C'
local function P(x, y, k, c, s) at(x, y, 0, s or 1, s or 1, function() rect(-4.4, -1.6, 8.8, 2, c) poly({ -3, -1.6, 3, -1.6, 1.6, -8, -1.6, -8 }, c) if k == 1 then dot(0, -10, 2.8, c) elseif k == 2 then rect(-3.4, -12, 6.8, 4, c) rect(-3.4, -14, 1.8, 2.4, c) rect(-0.9, -14, 1.8, 2.4, c) rect(1.6, -14, 1.8, 2.4, c) elseif k == 3 then oval(0, -11, 2.6, 4, c) dot(0, -15.6, 1, c) elseif k == 4 then F.blob({ -2, -7, -3.4, -12, 0, -16, 4.4, -11, 2, -10, 2, -7 }, c) else poly({ -3, -8, -3.6, -15, 0, -12, 3.6, -15, 3, -8 }, c) rect(-0.6, -18, 1.2, 5, c) rect(-1.8, -16.8, 3.6, 1.1, c) end end) end
theme {
    font = 'C059', data = 'Lato', radius = 0,
    text = wht, dim = '969DA1', label = 'D9CBA4', accent = 'F2E2B4', warn = 'D8A45C', crit = 'E46C58',
    bars = { wht, gold, 'A9B2B7', '71787D', 'C87456' }, net = { 'A9B2B7', gold },
    names = { system = 'Det Sjunde Inseglet', net = 'Silence in Heaven', io = 'Milk and Strawberries', proc = 'Dance of Death', weather = 'The Rocky Shore' }, title_h = 28,
    title = function(y, name, note, i) P(PAD + 6, y + 19, (i - 1) % 5 + 1, 'D9CBA4', 1) text(name, PAD + 21, y + 16.4, 16, wht, 'l', true) if note then text(note, W - PAD, y + 15.6, 10.5, '969DA1', 'r', false, 'Lato') end for k = 0, 37 do rect(PAD + k * 10, y + 22, 10, 2.6, k % 2 == 0 and wht or '3A3F43') end end, note_y = 15,
    -- satranç taşları
    bar = F.cells(10, function(x, y, h, c, a, i) at(0, 0, 0, 1, 1, function() rect(x, y + h - 1.6, 8.4, 1.6, c, a) poly({ x + 1.6, y + h - 1.6, x + 6.8, y + h - 1.6, x + 5.4, y + 4.4, x + 3, y + 4.4 }, c, a) if i % 4 == 0 then rect(x + 1.4, y + 0.6, 5.6, 4, c, a) elseif i % 4 == 2 then oval(x + 4.2, y + 2.6, 2, 3.2, c, a) else dot(x + 4.2, y + 3, 2.5, c, a) end end) end, '363B3F'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '3E464C' }, { 0.6, 'C2C8C8' }, { 1, 'E3E4DE' } }) for i = 0, 6 do F.cloud(180 + i * 40, 22 + i * 13 % 34, 1.3, '6E777C', 0.55) end glow(300, 98, 90, 'FFFFFF', 0.7) rect(0, 112, W, 60, '6E7A80') for i = 0, 11 do rect(166 + i * 53 % 240, 116 + i * 4, 40, 1.5, wht, 0.7) end F.blob({ -20, 112, 40, 104, 110, 108, 176, 90, 214, 84, 232, 114 }, '2A2F33') local t = second() for i = 0, 6 do at(116 + i * 17, 104 - i * 2.4, 0, 1, 1, function() F.man(0, 0, 0.42, blk, { arm = { 9, -28 }, arm2 = { -9, -26 }, flip = i % 2 == 0 }) end) end
        F.blob({ -20, 214, -20, 172, 100, 166, 240, 170, 430, 160, 430, 214 }, '3A4044') local r = random(1271) for i = 1, 34 do local x, y, s = r(150, 420), r(174, 202), r(3, 8) oval(x, y, s, s * 0.55, ({ '565E63', '6E777C', '2A2F33' })[i % 3 + 1]) end
        at(248, 184, 0, 1.62, 1.62, function() F.blob({ -14, 2, -13, -12, -8, -28, 0, -32, 9, -27, 11, -10, 17, 2 }, '7E868A') rect(-3, -24, 2, 18, blk) rect(-7, -19, 10, 2, blk) line({ 7, -24, 16, -17, 22, -17 }, '7E868A', 4) dot(0, -37, 5.2, 'E3DCCC') F.blob({ -6, -34, -6, -42, 0, -44, 5.6, -41, 5, -38, -2, -39, -3, -33 }, 'EDEBE0') end)
        at(368, 184, 0, 1.7, 1.7, function() F.blob({ -18, 2, -13, -14, -10, -30, 0, -36, 10, -30, 14, -10, 18, 2 }, blk) line({ -7, -26, -17, -19, -24, -18 }, blk, 4.4) dot(-24.6, -18, 2, 'EDEBE0') F.blob({ -8, -30, -8, -42, 0, -48, 8, -42, 8, -30, 0, -27 }, blk) oval(-1, -38, 4.6, 6, 'F2F0E6') dot(-3, -39, 0.9, blk) dot(1, -39, 0.9, blk) line({ -3, -35, 1, -35 }, blk, 0.8) end)
        rect(284, 164, 48, 5, blk) rect(294, 169, 28, 24, '2A2F33') for i = 0, 7 do rect(286 + i * 5.6, 162, 5.6, 2.6, i % 2 == 0 and wht or blk) end for i = 0, 6 do P(289 + i * 6.6, 162, ({ 2, 5, 1, 1, 4, 3, 2 })[i + 1], i < 3 and wht or blk, 0.95) end
        F.veil('6E777C', 176, 112, 0.35) F.stamp(PAD - 2, 72, { size = 60, c = 'FFFFFF', c2 = 'F2E2B4', c3 = 'F2F2EE' }) P(42, 196, 5, wht, 2) P(74, 196, 4, blk, 2) P(104, 196, 2, wht, 2)
    end, paper = F.fade('262A2D', '0E1012'),
}
