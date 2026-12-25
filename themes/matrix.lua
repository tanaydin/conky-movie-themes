-- The Matrix (1999): akan yeşil kod, iki hap, terminal yazısı
local _ENV = F.env()
local green, lime, dim = hex('36E36B'), hex('C8FFD4'), hex('3FA45C')
local GLYPH = {} for _, c in utf8.codes('アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワン0123456789:=*+<>') do GLYPH[#GLYPH + 1] = utf8.char(c) end
theme {
    font = 'SauceCodePro NF', data = 'DejaVu Sans Mono', radius = 2,
    text = hex('B4F5C2'), dim = hex('57B26F'), label = green, accent = lime, warn = hex('E8E04A'), crit = hex('FF5A4E'),
    bars = { green, hex('5CC97C'), hex('2FB08A'), hex('4A9A5E'), hex('A8E04A') }, net = { green, hex('2FB08A') },
    names = { system = '> construct', net = '> operator', io = '> white_rabbit', proc = '> agents', weather = '> desert_of_the_real' },
    title_h = 23,
    title = function(y, name, note)
        rect(PAD - 6, y + 1, W - 2 * PAD + 12, 18, hex('0C3A1B'), 0.85)
        local w_ = text(name, PAD, y + 14.5, 13, lime, 'l', true)
        if second() % 2 == 0 then rect(PAD + w_ + 4, y + 4, 7, 12, green) end
        if note then text(note, W - PAD, y + 14.5, 10, dim, 'r', false, 'DejaVu Sans Mono') end
    end,
    bar = function(x, y, w, h, pct, c, ghost)      -- karakter hücreleri
        local n = w // 6
        for i = 0, n - 1 do
            local p = (i + 0.5) / n * 100
            if p <= pct then rect(x + i * 6, y, 5, 5, c) rect(x + i * 6, y + 6, 5, 5, c, 0.7)
            elseif p <= ghost then rect(x + i * 6, y, 5, 11, c, 0.3)
            else rect(x + i * 6 + 2, y + 5, 1.4, 1.4, dim, 0.7) end
        end
    end,
    header_h = 176,
    header = function()
        rrect(80, 44, 260, 92, 4, hex('020A04'), 0.82) frame(80, 44, 260, 92, 4, green, 1, 0.8)
        glow(210, 84, 130, green, 0.16)
        text(clock(), 210, 100, 58, lime, 'c', true)
        text(date('%a %d %b %Y') .. '  ' .. up(), 210, 124, 11.5, green, 'c')
        at(42, 92, 0.6, 1, 1, function() rrect(-22, -9, 44, 18, 9, hex('B3131B')) rrect(-17, -6, 32, 5, 2.5, hex('FF8A84'), 0.8) end)
        at(378, 92, -0.6, 1, 1, function() rrect(-22, -9, 44, 18, 9, hex('1850C4')) rrect(-17, -6, 32, 5, 2.5, hex('9CC2FF'), 0.8) end)
    end,
    paper = function(h)
        rect(0, 0, W, h, hex('030B05'))
        local t = second()
        for i = 0, 2 * (W // 15) + 1 do local c = i // 2      -- her sütun kendi hızında akar
            local r = random(i * 7919 + 5)
            local speed, len, off = 1 + math.floor(r(0, 3)), math.floor(r(9, 26)), math.floor(r(0, 60))
            local rows = h // 15
            local head = (off + t * speed) % (rows + len)
            for k = 0, len do
                local row = head - k
                if row >= 0 and row <= rows then
                    local g = GLYPH[(row * 7 + c * 13 + (k == 0 and t or 0)) % #GLYPH + 1]
                    local top = row * 15 < 170 and 1 or 0.42
                    text(g, c * 15 + 7, row * 15 + 12, 13, k == 0 and lime or green, 'c', false, 'IPAGothic', false, (k == 0 and 0.9 or 0.65 * (1 - k / len)) * top)
                end
            end
        end
        rect(0, 178, W, h, hex('030B05'), 0.45)
    end,
}
