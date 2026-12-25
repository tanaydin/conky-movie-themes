-- The Two Towers (2002): alevli gökte iki kule. Sağdaki göz saniyede bir göz kırpar
local _ENV = F.env()
local fire, ember = hex('FF7A1C'), hex('FFB65C')
local function tower(x, base, h, w, c, horn)
    poly({ x - w, base, x - w * 0.55, base - h * 0.75, x + w * 0.55, base - h * 0.75, x + w, base }, c)
    for i = 1, 5 do rect(x - w * (1 - i * 0.075) - 2, base - h * i * 0.14, 2 * w * (1 - i * 0.075) + 4, 3, c) end
    poly({ x - w * 0.8, base - h * 0.72, x + w * 0.8, base - h * 0.72, x + w * 0.6, base - h * 0.8, x - w * 0.6, base - h * 0.8 }, c)
    for _, k in ipairs(horn) do poly({ x + k * w * 0.7 - 3, base - h * 0.78, x + k * w * 0.95, base - h, x + k * w * 0.7 + 3, base - h * 0.78 }, c) end
end
theme {
    font = 'C059', data = 'Lato',
    text = hex('FBE6D0'), dim = hex('BE9A80'), label = ember, accent = hex('FFC27A'), warn = hex('FFD24A'), crit = hex('FF6A5A'),
    bars = { fire, hex('D9A066'), hex('B8693C'), hex('9A7A70'), hex('FF5030') }, net = { ember, hex('E0482A') },
    names = { system = 'Helm’s Deep', net = 'Ravens and Riders', io = 'The Forges', proc = 'Ten Thousand Strong', weather = 'First Light' },
    title_h = 24, title = rule_title(ember, hex('BE9A80'), hex('8A3E1A'), nil, 15),
    -- mazgallı sur
    bar = function(x, y, w, h, pct, c, ghost)
        local n = w // 8
        for i = 0, n - 1 do
            local p = (i + 0.5) / n * 100
            local col, a = p <= pct and c or p <= ghost and c or hex('3E241A'), (p <= pct or p > ghost) and 1 or 0.45
            rect(x + i * 8, y + 3.5, 8, h - 3.5, col, a) rect(x + i * 8, y, 4.6, 4, col, a)
        end
    end,
    clip = true, header_h = 184,
    header = function()
        grad(0, 0, W, 184, { { 0, hex('1E0A08') }, { 0.55, hex('8E2C0E') }, { 1, hex('F28A2A') } })
        for i = 1, 8 do oval(i * 57 - 50, 26 + i * 17 % 44, 66, 9, hex('2A0D08'), 0.4) end
        poly({ 0, 184, 0, 158, 60, 142, 130, 164, 210, 148, 290, 166, 360, 144, 420, 160, 420, 184 }, hex('200B07'))
        tower(48, 176, 150, 24, hex('0C0605'), { -1, 1, -0.35, 0.35 })
        tower(372, 176, 158, 26, hex('0C0605'), { -1, 1 })
        glow(372, 26, 46, fire, 0.95)
        local open = second() % 11 == 0 and 1.5 or 8
        oval(372, 26, 16, open, hex('FFC04A')) oval(372, 26, 11, open * 0.85, fire) oval(372, 26, 2.2, open * 0.9, hex('120403'))
        text(clock(), 210, 90, 60, hex('FFF1DC'), 'c', true)
        text(date('%A'), 210, 116, 18, hex('FFDFA8'), 'c', true, nil, true)
        text(date('%d %B %Y'), 210, 135, 13.5, hex('FFF1DC'), 'c')
        local r = random(second() + 1)      -- kıvılcımlar
        for i = 1, 22 do dot(r(80, 340), r(100, 180), r(0.6, 1.7), hex('FFD98A'), r(0.3, 1)) end
        text(up(), 210, 176, 12, hex('FFE3C0'), 'c')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('200B07') }, { 0.4, hex('1B0E0B') }, { 1, hex('120A09') } }) end,
}
