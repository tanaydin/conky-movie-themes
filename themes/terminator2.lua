-- Terminator 2 (1991): kırmızı görüş ekranı, sıvı metal, erimiş çelik
local _ENV = F.env()
local red, hot, steel = hex('FF3A2E'), hex('FF9A3C'), hex('B8C6D4')
theme {
    font = 'Lato Black', data = 'JetBrainsMono Nerd Font', radius = 2,
    text = hex('F2D9D4'), dim = hex('B0756E'), label = red, accent = hex('FFFFFF'), warn = hot, crit = hex('FFE04A'),
    bars = { steel, hex('8FA9C0'), hex('C9D2DA'), hex('8693A0'), hot }, net = { steel, red },
    names = { system = 'NEURAL NET CPU', net = 'SKYNET UPLINK', io = 'MEMORY CHIP', proc = 'TARGETS', weather = 'NO FATE FORECAST' },
    core = function(i) return 'T-' .. i .. '00' end, title_h = 25,
    title = function(y, name, note, i)
        text(name, PAD, y + 14, 11, red) if note then text(note, W - PAD, y + 14, 9.5, hex('B0756E'), 'r', false, 'JetBrainsMono Nerd Font') end
        line({ PAD - 8, y + 4, PAD - 8, y + 20, W - PAD + 8, y + 20, W - PAD + 8, y + 4 }, red, 1, 0.7)
    end,
    -- cıva: parlak kenarlı akışkan
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y + 1, w, h - 2, 4.5, hex('2A0C0A')) if ghost > pct then rrect(x, y + 1, w * ghost / 100, h - 2, 4.5, c, 0.35) end
        local l = w * pct / 100 if l < 4 then return end
        rrect(x, y + 1, l, h - 2, 4.5, c) rrect(x + 2, y + 2.4, math.max(1, l - 5), 2.2, 1, hex('FFFFFF'), 0.85) rrect(x + 2, y + 6.5, math.max(1, l - 4), 1.6, 0.8, hex('1C2630'), 0.55)
        dot(math.min(x + w - 3, x + l + 4), y + h / 2, 2, c)
    end,
    clip = true, header_h = 188,
    header = function()
        grad(0, 0, W, 188, { { 0, hex('4A0906') }, { 1, hex('16100F') } })
        glow(312, 74, 120, red, 0.55)
        for r_ = 1, 4 do ring(312, 74, 12 + r_ * 13, red, r_ == 3 and 2.5 or 1, 0.8, r_ + second() * 0.1, r_ + second() * 0.1 + 4.4) end
        dot(312, 74, 13, hex('FFD2C4')) dot(312, 74, 7, red) line({ 236, 74, 388, 74 }, red, 1, 0.7) line({ 312, 8, 312, 140 }, red, 1, 0.7)
        local r = random(second() // 2 + 3)
        for i = 0, 8 do text(string.format('%04X %03d %04X', math.floor(r(4096, 65535)), math.floor(r(0, 999)), math.floor(r(4096, 65535))), 404, 20 + i * 12, 7.5, red, 'r', false, 'JetBrainsMono Nerd Font', false, 0.55) end
        grad(0, 158, W, 30, { { 0, hex('FFC04A') }, { 0.4, hex('FF6A1E') }, { 1, hex('8E1A08') } })      -- erimiş çelik ve cıva
        F.blob({ 0, 160, 50, 153, 110, 161, 180, 154, 250, 161, 330, 154, 420, 161, 420, 166, 0, 166 }, hex('FFE08A'))
        F.blob({ 196, 170, 206, 150, 222, 146, 230, 128, 242, 126, 247, 146, 264, 152, 272, 170, 236, 177 }, hex('9FB0C0')) F.flow({ 208, 160, 222, 152, 236, 134, 241, 132 }, hex('FFFFFF'), 2.4) dot(280, 158, 4, steel) dot(188, 163, 3, steel)
        text(clock(), PAD - 2, 72, 40, hex('5A6A78')) text(clock(), PAD - 3, 70.5, 40, hex('EAF1F7'))
        text(date('%A'):upper(), PAD, 97, 13, red) text(date('%d %B %Y'), PAD, 115, 12, hex('F2D9D4'), 'l', false, 'JetBrainsMono Nerd Font') text(up() .. ' since 08.29.97', PAD, 132, 10.5, hex('D79A92'), 'l', false, 'JetBrainsMono Nerd Font')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('1A0605') }, { 1, hex('0B0708') } }) for y = 0, h, 3 do rect(0, y, W, 1, red, 0.035) end end,
}
