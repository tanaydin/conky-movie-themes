-- Fight Club (1999): bodrum yeşili, pembe sabun kalıbı, arada bir görünüp kaybolan kareler
local _ENV = F.env()
local pink, sick, dirt = hex('F08BA8'), hex('B9C77A'), hex('14170F')
theme {
    font = 'Lato Black', data = 'Liberation Sans', radius = 3,
    text = hex('E6E8D6'), dim = hex('9BA088'), label = sick, accent = pink, warn = hex('F0B040'), crit = hex('FF6A5E'),
    bars = { pink, sick, hex('D8A878'), hex('8FA8A0'), hex('E8665A') }, net = { sick, pink },
    names = { system = 'Paper Street', net = 'Nobody Talks', io = 'Raw Materials', proc = 'Support Group', weather = 'Outside' },
    core = function(i) return 'Rule ' .. i end,
    title_h = 25,
    title = function(y, name, note, i)
        at(PAD, y + 12, i % 2 == 0 and -0.012 or 0.01, 1, 1, function() rect(-6, -11, 236, 20, pink) rect(224, -9, 9, 15, pink, 0.6) text(name, 2, 4.5, 13.5, dirt) end)
        if note then text(note, W - PAD, y + 16, 10.5, hex('9BA088'), 'r', false, 'Liberation Sans') end
    end,
    -- kullanıldıkça eriyen sabun
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y + 1, w, h - 1, 5, hex('2E3324'))
        if ghost > pct then rrect(x, y + 1, w * ghost / 100, h - 1, 5, c, 0.35) end
        local l = math.max(9, w * pct / 100)
        rrect(x, y, l, h, 5, c) rrect(x + 4, y + 2, math.max(1, l - 9), 2.2, 1, hex('FFFFFF'), 0.5)
        local r = random(math.floor(w + pct // 10))
        for i = 1, 3 do local d = r(1.2, 2.8) ring(math.min(x + w - 3, x + l + 2 + i * 4), y + r(3, 9), d, c, 0.8, 0.8) end
    end,
    header_h = 182,
    header = function()
        glow(300, 40, 230, hex('6E7A3A'), 0.55)
        rect(258, 0, 1.5, 20, hex('0A0C07')) poly({ 246, 20, 272, 20, 280, 32, 238, 32 }, hex('0A0C07')) glow(259, 36, 34, hex('F4F5C0'), 0.8)
        at(322, 122, -0.09, 1, 1, function()
            rrect(-82, -30, 168, 70, 18, hex('000000'), 0.4) rrect(-84, -36, 168, 70, 18, hex('C45F7E')) rrect(-84, -40, 168, 68, 18, pink)
            rrect(-72, -33, 144, 52, 13, hex('F7AEC2')) frame(-72, -33, 144, 52, 13, hex('C45F7E'), 1.5)
            text(clock(), 1, 11, 46, hex('FFD9E4'), 'c') text(clock(), 0, 10, 46, hex('A03E5E'), 'c')
        end)
        local r = random(12) for i = 1, 14 do ring(r(232, 410), r(158, 178), r(2, 7), hex('F7C6D4'), 1, 0.75) end
        text(date('%A'), PAD, 58, 19, hex('E6E8D6')) text(date('%d %B'), PAD, 84, 19, pink) text(date('%Y'), PAD, 110, 19, sick)
        text(up() .. ', no sleep', PAD, 134, 12.5, hex('9BA088'), 'l', false, 'Liberation Sans')
    end,
    paper = function(h)
        grad(0, 0, W, h, { { 0, hex('23281A') }, { 1, dirt } })
        local r = random(6) for i = 1, 14 do glow(r(0, W), r(180, h), r(30, 90), i % 2 == 0 and hex('000000') or hex('4A5228'), 0.28) end
        for i = 1, 30 do local x, y = r(0, W), r(0, h) line({ x, y, x + r(-12, 12), y + r(6, 40) }, hex('E6E8D6'), 0.6, 0.07) end
    end,
    overlay = function(h)      -- bir saniyelik kare kayması
        local s = second() if s % 20 ~= 7 then return end
        rect(0, h * 0.42, W, 5, pink, 0.6) rect(0, h * 0.42 + 9, W, 2, hex('FFFFFF'), 0.5) rect(W - 34, 14, 18, 18, hex('F4F5C0'), 0.9)
    end,
}
