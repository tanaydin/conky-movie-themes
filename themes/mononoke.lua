-- Princess Mononoke (1997): sedir ormanı, orman ruhu, küçük kodamalar, kırmızı maske
local _ENV = F.env()
local moss, light, red, bark = hex('8FC46A'), hex('DDF2B8'), hex('D8402E'), hex('14261C')
local function kodama(x, y, s, a, tilt) at(x, y, 0, s, s, function() F.blob({ -4, 0, -4.6, -8, 0, -11, 4.6, -8, 4, 0 }, hex('F4F8EE'), a) at(0, -11, tilt or 0, 1, 1, function() F.blob({ -7, -1, -8, -9, -1, -13, 7, -10, 7, -2, 0, 1 }, hex('F4F8EE'), a) dot(-3, -7, 1.7, hex('1A2A1E'), a) dot(3, -8, 1.3, hex('1A2A1E'), a) dot(0.6, -3, 1, hex('1A2A1E'), a) end) end) end
theme {
    font = 'Noto Serif CJK JP', data = 'Lato', radius = 8,
    text = hex('EAF2DE'), dim = hex('94AE92'), label = light, accent = hex('C4F08A'), warn = hex('F0B45A'), crit = hex('F2705A'),
    bars = { moss, hex('6FBEB4'), hex('D8C27A'), hex('A68E78'), red }, net = { hex('6FBEB4'), red },
    names = { system = '森  Ancient Forest', net = '風  Wolf Calls', io = '鉄  Iron Town', proc = '木霊  Kodama', weather = '霧  Mist in the Cedars' },
    title_h = 27, title = function(y, name, note) text(name, PAD, y + 16, 14.5, light, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, hex('94AE92'), 'r', false, 'Lato') end F.flow({ PAD, y + 22, PAD + 120, y + 23.4, PAD + 250, y + 21.4, W - PAD, y + 22.6 }, moss, 1.4) for i = 0, 6 do local x = PAD + 22 + i * 56 oval(x, y + 20.6, 4.4, 1.8, moss, 1, -0.5) oval(x + 5, y + 24.4, 4.4, 1.8, moss, 1, 0.5) end end,
    mark = function(i, x, y) kodama(x + 5, y + 1, 0.55, i <= 1 + second() % 7 and 1 or 0.45, i % 2 == 0 and 0.35 or -0.3) return 17 end,
    -- filizlenen sarmaşık
    bar = function(x, y, w, h, pct, c, ghost)
        local function vine(l, a, leaf) local p = {} for i = 0, l // 6 do p[#p + 1], p[#p + 2] = x + i * 6, y + 5.5 + math.sin(i * 1.1) * 1.6 end p[#p + 1], p[#p + 2] = x + l, y + 5.5 if #p >= 4 then F.flow(p, c, 1.6, a) end if leaf then for i = 1, l // 9 do oval(x + i * 9 - 2, y + (i % 2 == 0 and 2.6 or 8.6), 3.8, 1.9, c, a, i % 2 == 0 and -0.6 or 0.6) end end end
        rect(x, y + 5.2, w, 0.7, hex('94AE92'), 0.35) if ghost > pct then vine(w * ghost / 100, 0.35, false) end vine(w * pct / 100, 1, true)
    end,
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('3E6A4A') }, { 0.6, hex('8FB87A') }, { 1, hex('3A5E40') } }) glow(290, 90, 150, hex('F0FFC8'), 0.75) local r = random(46)
        for l = 0, 2 do for i = 0, 7 do local x, w_ = r(-10, 420), r(8, 16) + l * 9 if l < 2 or x < 200 and x > 170 or x > 385 then poly({ x, 0, x + w_, 0, x + w_ * 1.25, 200, x - w_ * 0.25, 200 }, ({ hex('6A9A68'), hex('3E6A48'), hex('1A3424') })[l + 1], l == 0 and 0.6 or 0.9) end end end for i = 0, 3 do poly({ 210 + i * 46, 0, 226 + i * 46, 0, 200 + i * 40, 200, 160 + i * 40, 200 }, hex('F4FFD0'), 0.11) end
        F.hills(47, 172, 7, 200, hex('1E3A28'), 1, 46, true)
        at(296, 170, 0, 1.05, 1.05, function() local c = hex('F6F2D8') glow(0, -36, 70, hex('FFFBD8'), 0.8)      -- orman ruhu
            F.blob({ -26, -24, -24, -42, 0, -46, 18, -50, 26, -40, 20, -26, -8, -22 }, c) F.blob({ 14, -44, 22, -66, 34, -66, 32, -52, 26, -36 }, c) for _, x in ipairs({ -22, -14, 10, 17 }) do line({ x, -28, x + (x < 0 and -2 or 2), 0 }, c, 3.4) end F.blob({ 24, -58, 25, -70, 34, -72, 38, -62, 32, -55 }, hex('C8443A')) dot(29, -65, 1.2, bark) dot(34, -65, 1.2, bark)
            for i = 0, 6 do local a = -2.5 + i * 0.31 F.flow({ 28, -70, 28 + math.cos(a) * 14, -70 + math.sin(a) * 17, 28 + math.cos(a) * 21 + 2, -72 + math.sin(a) * 32 }, c, 1.7) end end)
        for i, q in ipairs({ { 214, 178, 1 }, { 236, 188, 1.35 }, { 358, 186, 1.3 }, { 380, 176, 0.9 }, { 188, 190, 0.8 } }) do kodama(q[1], q[2], q[3], 0.95, math.sin(second() * 1.6 + i) * 0.4) end
        rect(0, 0, 168, 142, bark, 0.42) F.stamp(PAD - 2, 68, { size = 54, c = hex('FBFFEC'), c2 = hex('D8F59A'), c3 = hex('EAF2DE'), sub = 'Lato' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('1E3828') }, { 1, hex('0E1A14') } }) end,
    overlay = function(h) local r, t = random(49), second() for i = 1, 18 do local x, y = (r(0, W) + math.sin(t / 5 + i) * 10) % W, (r(0, h) - t * r(0.5, 3)) % h glow(x, y, 4, hex('F0FFC0'), 0.45) end end,
}
