-- Demon Slayer: Infinity Castle (2025): ters yüz odalar, fusumalar, su nefesi dalgası, biwa, damalı desen
local _ENV = F.env()
local org, green, blk, blue = 'F09A3E', '2E9A7A', '16120F', '3EA0E8'
theme {
    font = 'Noto Serif CJK JP', data = 'Lato', radius = 2,
    text = 'FBF0DC', dim = 'BCA288', label = 'FFBE6E', accent = '7AD0FF', warn = 'FFA63C', crit = 'FF6252',
    bars = { org, '4AC09A', blue, '9A887A', 'F0563E' }, net = { blue, org },
    names = { system = '無限城  Infinity Castle', net = '琵琶  Biwa Echo', io = '炭売り  Charcoal Box', proc = '鬼殺隊  The Corps', weather = '夜明け  Until Dawn' }, title_h = 27,
    title = function(y, name, note) for j = 0, 1 do for i = 0, 3 do rect(PAD + i * 5, y + 4 + j * 5 + (i % 2) * 0, 5, 5, (i + j) % 2 == 0 and green or '0E0C0A') rect(PAD + i * 5, y + 14, 5, 5, i % 2 == 0 and green or '0E0C0A') end end text(name, PAD + 28, y + 15.5, 14, 'FBF0DC', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, 'BCA288', 'r', false, 'Lato') end rect(PAD + 28, y + 21.5, F.INNER - 28, 1, org, 0.7) end,
    -- su nefesi: kıvrımlı dalga
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h - 2, w, 1, '5A4636') if ghost > pct then rect(x, y + h - 2.4, w * ghost / 100, 1.8, c, 0.4) end local l = w * pct / 100 for i = 0, l // 14 - 1 do local X = x + i * 14 F.blob({ X, y + h - 1, X + 4, y + 4, X + 10, y + 0.6, X + 14, y + 3, X + 10.6, y + 4, X + 11, y + 7, X + 15, y + h - 1 }, c) F.flow({ X + 3, y + 7, X + 7, y + 3.4, X + 11, y + 2 }, 'FFFFFF', 0.9, 0.8) end end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '24140E') local cx, cy = 304, 100 glow(cx, cy, 150, org, 0.7) local r = random(651) for k = 6, 1, -1 do local s = 0.72 ^ (7 - k) * 0 + k / 6 at(cx, cy, k * 0.22 + math.sin(second() / 10) * 0.05, s, s, function() F.frame(-124, -106, 248, 212, 0, k % 2 == 0 and '5A3220' or '7A4628', 9) for i = 0, 5 do local x = -112 + i * 38 rect(x, -104, 34, 22, (i + k) % 3 == 0 and 'FFD88A' or 'E8A85A') rect(x, 82, 34, 22, (i + k) % 3 == 1 and 'FFD88A' or 'E8A85A') line({ x + 17, -104, x + 17, -82 }, '5A3220', 1) line({ x, -93, x + 34, -93 }, '5A3220', 1) line({ x + 17, 82, x + 17, 104 }, '5A3220', 1) line({ x, 93, x + 34, 93 }, '5A3220', 1) end for i = 0, 3 do rect(-122, -76 + i * 40, 20, 34, i % 2 == 0 and 'E8A85A' or 'B8683A') rect(102, -76 + i * 40, 20, 34, i % 2 == 1 and 'E8A85A' or 'B8683A') end end) end
        local t = second() * 0.1 for k = 0, 3 do local p = {} for i = 0, 20 do local a, d = t + i * 0.27 + k * 0.12, 74 - i * 2 + k * 6 p[#p + 1] = cx + math.cos(a) * d * 1.2 p[#p + 1] = cy + 14 + math.sin(a) * d * 0.72 end F.flow(p, ({ '1E5EB0', blue, '8AD4FF', 'FFFFFF' })[k + 1], ({ 9, 7, 4, 1.6 })[k + 1]) end
        at(cx, 152, 0, 1.45, 1.45, function() line({ -3, -18, -10, -8, -14, 0 }, '2A2A3A', 5) line({ 3, -18, 11, -9, 9, 0 }, '2A2A3A', 5) F.blob({ -10, -14, -8, -36, 0, -40, 8, -36, 13, -12, 2, -16 }, green) for j = 0, 2 do for i = 0, 2 do if (i + j) % 2 == 0 then rect(-6 + i * 4.4, -33 + j * 5, 4.4, 5, '0E0C0A') end end end dot(0, -45, 5.4, 'F2C8A0') F.blob({ -7, -42, -8, -50, -3, -54, 1, -52, 6, -54, 8, -47, 5, -46, 0, -48 }, '5A1E1A') line({ 6, -34, 17, -42 }, green, 4.4) line({ 16, -42, 40, -58 }, '0E0C0A', 2.4) line({ 18, -43.4, 40, -58.6 }, 'D5E3EE', 0.8) end)
        F.veil('24140E', 200, 204, 0.88) F.stamp(PAD - 2, 72, { size = 54, c = 'FFF6E6', c2 = 'FFBE6E', c3 = 'F0E0CC', sub = 'Noto Serif CJK JP' }) for j = 0, 2 do for i = 0, 10 do rect(PAD + i * 11, 160 + j * 11, 11, 11, (i + j) % 2 == 0 and green or '0E0C0A') end end
    end, paper = F.fade('38231A', '170E0A'),
}
