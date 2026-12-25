-- Se7en (1995): yağmur, tırmıklanmış yazılar, defter yaprakları. Yedi süreç yedi günahla numaralanır
local _ENV = F.env()
local bone, rust, mud = hex('E2D8C2'), hex('B8492E'), hex('16130F')
local SINS = { 'gluttony', 'greed', 'sloth', 'lust', 'pride', 'envy', 'wrath' }
local ROMAN = { 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII' }
local function scratched(s, x, y, size, c, align, seed)
    text(s, x + 1.4, y + 0.8, size, rust, align, false, nil, false, 0.55)
    local w_ = text(s, x, y, size, c, align, true)
    local l, r = align == 'r' and x - w_ or align == 'c' and x - w_ / 2 or x, random(seed or 5)
    for i = 1, size > 30 and 4 or 1 do line({ l + r(-6, 10), y - r(0.1, 0.7) * size, l + w_ + r(-10, 8), y - r(0.1, 0.7) * size }, i % 2 == 0 and mud or c, r(0.4, 1.1), 0.75) end
end
theme {
    font = 'Courier 10 Pitch', data = 'Courier 10 Pitch', radius = 0,
    text = bone, dim = hex('A0937C'), label = hex('CDBE9E'), accent = hex('F0A47E'), warn = hex('E8A040'), crit = hex('FF6A4A'),
    bars = { bone, hex('B8A47E'), hex('9A8A6A'), hex('7E7462'), rust }, net = { hex('CDBE9E'), rust },
    names = { system = 'case file 7', net = 'phone taps', io = 'notebooks', proc = 'seven deadly', weather = 'rain, again' },
    title_h = 25,
    title = function(y, name, note, i)
        scratched(name, PAD, y + 16, 17, bone, 'l', i * 31)
        if note then text(note, W - PAD, y + 15, 10.5, hex('A0937C'), 'r') end
        line({ PAD, y + 21, W * 0.4, y + 20, W - PAD, y + 21.6 }, hex('6A5E4A'), 0.9)
    end,
    mark = function(i, x, y, c) text(ROMAN[i] or i, x, y, 11, rust, 'l', true) return 32 end,
    -- jiletle atılmış çizikler
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + h - 1, w, 0.8, hex('6A5E4A'))
        local r, n = random(math.floor(x + y)), w // 3.4
        for i = 0, n - 1 do
            local p, a, b, k = (i + 0.5) / n * 100, r(0, 3), r(-1.5, 1.5), r(0.8, 1.7)
            if p <= pct or p <= ghost then line({ x + i * 3.4 + 1, y + a, x + i * 3.4 + 1 + b, y + h - 1 }, c, k, p <= pct and 1 or 0.35) end
        end
    end,
    header_h = 180,
    header = function()
        glow(210, 60, 260, hex('5E5030'), 0.5)
        -- iğnelenmiş defter sayfaları
        for i, p in ipairs({ { 66, 66, -0.14 }, { 104, 98, 0.1 } }) do at(p[1], p[2], p[3], 1, 1, function()
            rect(-42, -48, 84, 100, hex('000000'), 0.4) rect(-45, -52, 84, 100, i == 1 and hex('B5A680') or hex('CFC19B'))
            local r = random(i * 77) for l = 0, 12 do local x = -40 while x < 32 do local s = r(4, 13) line({ x, -44 + l * 7, x + s, -44 + l * 7 + r(-0.8, 0.8) }, hex('2A2118'), 0.8, 0.85) x = x + s + 3 end end
            if i == 2 then ring(4, 10, 17, rust, 2, 0.8, 0.3, 6.1) end
            dot(-3, -48, 3, rust)
        end) end
        scratched(clock(), 402, 92, 60, bone, 'r', 3)
        text(date('%A'), 402, 118, 17, hex('F0A47E'), 'r', true) text(date('%d %B %Y'), 402, 136, 12.5, bone, 'r') text(up(), 402, 153, 11.5, hex('A0937C'), 'r')
        text('today: ' .. SINS[tonumber(date('%u')) or 1], 402, 170, 11.5, rust, 'r', true)
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('262017') }, { 1, mud } }) local r = random(14) for i = 1, 16 do glow(r(0, W), r(0, h), r(20, 80), i % 2 == 0 and hex('000000') or hex('4A3C22'), 0.3) end end,
    overlay = function(h)      -- yağmur
        local r = random(second() * 7 + 1) for i = 1, 60 do local x, y, l = r(0, W), r(0, h), r(10, 28) line({ x, y, x - l * 0.16, y + l }, hex('C9D2D0'), 0.7, 0.22) end
    end,
}
