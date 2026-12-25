-- Schindler's List (1993): siyah beyaz, daktiloyla yazılmış liste, iki mum. Renk yalnızca alevde ve uyarılarda
local _ENV = F.env()
local white, grey, red = hex('EDEDED'), hex('8E8E8E'), hex('D8423A')
local function candle(x, y, h, k)
    grad(x - 7, y, 14, h, { { 0, hex('F2F2F0') }, { 0.5, hex('BDBDBB') }, { 1, hex('6E6E6E') } }, true)
    line({ x, y, x, y - 5 }, hex('222222'), 1.4)
    local f = math.sin(second() * 1.9 + k) * 1.5
    glow(x, y - 14, 46, hex('FFB45E'), 0.5)
    at(x + f * 0.5, y - 14, f * 0.05, 1, 1, function()
        poly({ 0, -15 - f, 4, -5, 5, 2, 3, 8, 0, 10, -3, 8, -5, 2, -4, -5 }, hex('FF9A3C'))
        poly({ 0, -7, 2, 0, 2, 6, 0, 8, -2, 6, -2, 0 }, hex('FFF0C0'))
    end)
    -- duman
    curve(x, y - 34, x + 9 + f * 2, y - 46, x - 9 - f * 2, y - 56, x + 3 + f, y - 74, hex('BBBBBB'), 1.4, 0.3)
end
theme {
    font = 'Courier 10 Pitch', data = 'Courier 10 Pitch', radius = 2,
    text = white, dim = hex('A6A6A6'), label = hex('D0D0D0'), accent = hex('FFFFFF'), warn = hex('E8A15A'), crit = red,
    bars = { hex('E2E2E2'), hex('C2C2C2'), hex('A2A2A2'), hex('8C8C8C'), hex('CFCFCF') }, net = { hex('E0E0E0'), hex('8C8C8C') },
    names = { system = 'WORKSHOP', net = 'CORRESPONDENCE', io = 'LEDGER', proc = 'THE LIST', weather = 'WEATHER' },
    title_h = 24,
    title = function(y, name, note)
        text(name, PAD, y + 15, 14, white, 'l', true)
        if note then text(note, W - PAD, y + 15, 11, hex('A6A6A6'), 'r') end
        rect(PAD, y + 19, W - 2 * PAD, 1, grey) rect(PAD, y + 21.5, W - 2 * PAD, 1, grey)
    end,
    mark = function(i, x, y, c) text(i .. '.', x, y, 12, hex('A6A6A6')) return 22 end,
    -- daktilo vuruşları
    bar = function(x, y, w, h, pct, c, ghost)
        local n = w // 6
        for i = 0, n - 1 do
            local at_, bx = (i + 0.5) / n * 100, x + i * 6
            if at_ <= pct then rect(bx, y + 3, 4.6, 1.8, c) rect(bx, y + 7, 4.6, 1.8, c)
            elseif at_ <= ghost then rect(bx, y + 5, 4.6, 1.4, c, 0.75)
            else rect(bx + 1.5, y + 8, 1.6, 1.6, grey, 0.7) end
        end
    end,
    header_h = 172,
    header = function()
        candle(58, 92, 80, 0) candle(362, 104, 68, 2)
        text(clock(), 210, 92, 60, white, 'c', true)
        text(date('%A'), 210, 118, 17, hex('D8D8D8'), 'c', true)
        text(date('%d %B %Y'), 210, 137, 13, hex('C0C0C0'), 'c')
        text(up(), 210, 155, 12, hex('A6A6A6'), 'c')
    end,
    paper = function(h)
        grad(0, 0, W, h, { { 0, hex('0C0C0C') }, { 0.25, hex('1C1C1C') }, { 1, hex('131313') } })
        local r = random(9)      -- film greni
        for i = 1, 260 do rect(r(0, W), r(0, h), 1.2, 1.2, hex('FFFFFF'), r(0.02, 0.09)) end
    end,
}
