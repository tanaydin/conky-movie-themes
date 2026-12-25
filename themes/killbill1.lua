-- Kill Bill: Vol. 1 (2003): karlı bahçe, mavi paravanda siluetler, sarı-siyah şerit, ölüm listesi
local _ENV = F.env()
local yel, blk, red, blue = 'F8D21E', '14120E', 'D8201E', '2A62C8'
theme {
    font = 'League Spartan', data = 'Lato', upper = true, radius = 2,
    text = 'FBF6E2', dim = 'A89F84', label = yel, accent = 'FFE86A', warn = 'FFA83A', crit = 'FF5244',
    bars = { yel, red, '5A94F0', '928B7A', 'F08A2E' }, net = { '5A94F0', red },
    names = { system = 'House of Blue Leaves', net = 'Green Hornet Radio', io = 'Hattori Hanzo', proc = 'Death List Five', weather = 'Snow in the Garden' },
    core = function(i) return (({ 'O-Ren', 'Vernita', 'Budd', 'Elle' })[i] or 'Core') end, title_h = 26,
    title = function(y, name, note) rect(PAD, y + 1, F.INNER, 19, yel) rect(PAD, y + 2.6, F.INNER, 2, blk) rect(PAD, y + 16.4, F.INNER, 2, blk) rect(PAD, y + 4.6, F.INNER, 11.8, yel) text(name, PAD + 7, y + 15, 12.5, blk, 'l', true) if note then text(note, W - PAD - 7, y + 14, 9.5, blk, 'r', true, 'Lato') end end,
    -- üstü çizilen liste
    bar = function(x, y, w, h, pct, c, ghost) for i = 0, w // 9 - 1 do local p = (i + 0.5) / (w // 9) * 100 local on = p <= pct rect(x + i * 9 + 2, y + 0.6, 1.8, h - 1.2, on and 'FBF6E2' or '5A5444') if on and i % 5 == 4 or on and i == (w // 9 * pct // 100) - 1 then end if not on and p <= ghost then rect(x + i * 9 + 2, y + 0.6, 1.8, h - 1.2, c, 0.6) end end local l = w * pct / 100 if l > 3 then F.flow({ x, y + 7, x + l * 0.3, y + 4.4, x + l * 0.7, y + 6.4, x + l + 2, y + 3.6 }, c, 3.2, 0.95) end end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '0E1834') rect(176, 14, 250, 134, blue) for i = 0, 5 do rect(176 + i * 50, 14, 2.4, 134, '0E1834') end for i = 0, 3 do rect(176, 14 + i * 44, 250, 2, '0E1834') end glow(300, 80, 110, '7AB0FF', 0.7)
        F.blob({ -10, 214, -10, 156, 100, 148, 220, 152, 330, 146, 430, 152, 430, 214 }, 'DCE8F6') for i = 0, 1 do local x = i == 0 and 196 or 410 rect(x - 5, 130, 10, 32, '6E7A94') rect(x - 11, 124, 22, 8, '6E7A94') poly({ x - 17, 126, x + 17, 126, x, 112 }, '4A5670') oval(x, 114, 15, 4, 'FFFFFF') rect(x - 4, 126, 8, 5, 'FFD88A') end
        local s = math.sin(second() * 0.7) * 0.03 at(250, 184, s, 1.75, 1.75, function() line({ -3, -20, -10, -8, -11, 0 }, yel, 5) line({ 3, -20, 9, -9, 13, 0 }, yel, 5) line({ -5, -18, -12, -7 }, blk, 1.2) line({ 5, -18, 11, -8 }, blk, 1.2) F.blob({ -6, -17, -7, -36, 0, -39, 7, -36, 6, -17 }, yel) line({ -6.4, -34, -5.4, -18 }, blk, 1.2) line({ 6.4, -34, 5.4, -18 }, blk, 1.2) line({ -5, -34, -4, -25, 8, -27 }, yel, 3.6) line({ 6, -34, 13, -28, 8, -26 }, yel, 3.6) dot(0, -44, 4.8, 'F2CCA0') F.blob({ -6, -38, -6, -48, 0, -51, 6, -47, 3, -46, -3, -45 }, 'E8C25A') F.flow({ 8, -27, 24, -38, 38, -54 }, 'F4F8FC', 1.8) line({ 5, -25, 10, -29 }, blk, 2.4) end)
        at(368, 184, -s, 1.7, 1.7, function() F.blob({ -10, 0, -8, -20, -6, -36, 0, -39, 6, -36, 8, -20, 10, 0 }, 'F6F6F4') rect(-6.6, -25, 13.2, 5, red) F.blob({ -6, -35, -14, -22, -11, -17, -4, -26 }, 'F6F6F4') F.blob({ 6, -35, 12, -22, 9, -17, 3, -26 }, 'F6F6F4') dot(0, -44, 4.8, 'F2D4B4') F.blob({ -6, -43, -6, -49, 0, -52, 6, -49, 6, -43, 0, -47 }, blk) dot(1, -53, 3.2, blk) line({ -7, -51, 8, -54 }, 'FFE08A', 1) F.flow({ -9, -22, -24, -33, -36, -50 }, 'F4F8FC', 1.8) end)
        rect(0, 0, W, 5, yel) rect(0, 7, W, 3, yel) F.stamp(PAD - 2, 72, { size = 58, c = yel, c2 = 'FFFFFF', c3 = 'E3E9F2', upper = true, sub = 'Lato' }) for i = 0, 4 do rect(PAD + i * 15, 168, 3, 19, '1E2C4E') end F.flow({ 14, 184, 50, 172, 98, 178 }, red, 3)
    end, paper = F.fade('2A2618', '12100A'), overlay = function() F.snow(60, 'FFFFFF', 0.9, 10, 204, 571) end,
}
