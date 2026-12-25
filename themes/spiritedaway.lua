-- Spirited Away (2001): gece hamamı, kırmızı köprü, sudaki tren, kurum topları
local _ENV = F.env()
local red, lamp, sea = hex('D8402F'), hex('FFC65A'), hex('17344E')
local function soot(x, y, s, c, a) F.star(x, y, 6 * s, c, a, 11, 0.72) dot(x - 1.7 * s, y - 0.5 * s, 1.5 * s, hex('FFFFFF'), a) dot(x + 1.7 * s, y - 0.5 * s, 1.5 * s, hex('FFFFFF'), a) dot(x - 1.4 * s, y - 0.4 * s, 0.6 * s, hex('000000')) dot(x + 2 * s, y - 0.4 * s, 0.6 * s, hex('000000')) end
theme {
    font = 'Noto Serif CJK JP', data = 'Noto Sans',
    text = hex('F6EEDC'), dim = hex('9DB4C4'), label = lamp, accent = lamp, warn = hex('FF9F43'), crit = hex('FF6B58'),
    bars = { lamp, hex('6FC3C0'), hex('E8806A'), hex('A9A0D8'), red }, net = { hex('6FC3C0'), hex('E8806A') },
    names = { system = '油屋  Bathhouse', net = '電車  Sea Railway', io = '釜  Boiler Room', proc = '名  Stolen Names', weather = '雨  After the Rain' },
    title_h = 26, title = function(y, name, note)
        text(name, PAD, y + 16, 14, lamp, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, hex('9DB4C4'), 'r', false, 'Noto Sans') end
        rect(PAD, y + 21.5, W - 2 * PAD, 1.6, red) for i = 0, 19 do rect(PAD + i * 20, y + 19.5, 2, 5.5, red) end
    end,
    graph = area_graph,
    bar = function(x, y, w, h, pct, c, ghost)      -- kömür taşıyan kurum topu
        rrect(x, y + 4, w, 4, 2, hex('0C1C2C')) if ghost > pct then rrect(x, y + 4, w * ghost / 100, 4, 2, c, 0.4) end
        rrect(x, y + 4, math.max(2, w * pct / 100), 4, 2, c) soot(x + 6 + (w - 12) * pct / 100, y + 5.5, 1, hex('05070A'), 1)
    end,
    clip = true, header_h = 196,
    header = function()
        grad(0, 0, W, 196, { { 0, hex('101B3C') }, { 0.7, hex('3E5C8A') }, { 1, hex('C9826A') } }) F.stars(6, 40, 0, 0, W, 90, hex('FFFFFF'))
        local function roof(x, y, w_, h_) F.blob({ x - w_ / 2 - 12, y + 3, x - w_ / 2 + 8, y - 6, x - 8, y - h_, x + 8, y - h_, x + w_ / 2 - 8, y - 6, x + w_ / 2 + 12, y + 3 }, hex('1E5A56')) end
        for i, q in ipairs({ { 134, 38, 136, 12 }, { 108, 30, 104, 10 }, { 76, 26, 72, 12 } }) do      -- katlı hamam
            local y = 168 - ({ 0, 42, 78 })[i] rect(312 - q[1] / 2, y - q[2], q[1], q[2], hex('8E2B24')) glow(312, y - 12, q[1] * 0.6, lamp, 0.35)
            for k = 0, q[1] // 13 - 1 do rect(312 - q[1] / 2 + 4 + k * 13, y - q[2] + 8, 8, q[2] - 14, lamp) rect(312 - q[1] / 2 + 7.5 + k * 13, y - q[2] + 8, 1, q[2] - 14, hex('8E2B24')) end
            roof(312, y - q[2] + 2, q[1], q[4])
        end
        rect(372, 60, 9, 60, hex('38211E')) for i = 0, 3 do oval(384 + i * 9 + second() % 4, 50 - i * 11, 9 + i * 3, 6 + i * 2, hex('D9DCE8'), 0.4 - i * 0.08) end
        rect(0, 168, W, 28, sea) for i = 0, 11 do rect(250 + i * 11, 172 + i % 3 * 6, 9, 1.4, lamp, 0.6) end
        F.flow({ -10, 172, 60, 156, 150, 150, 240, 156, 260, 166 }, red, 5) F.flow({ -10, 158, 60, 142, 150, 136, 240, 142, 260, 152 }, red, 3) for i = 0, 11 do local x = 6 + i * 22 local y = 172 - math.sin(x / 300 * math.pi) * 21 rect(x, y - 16, 2.5, 18, red) end
        F.man(120, 150, 0.62, hex('0B1020'), { dress = true })
        text(clock(), PAD - 2, 64, 54, hex('FFF4DC'), 'l', true) text(date('%A'), PAD, 88, 16, lamp, 'l', true) text(date('%d %B %Y'), PAD, 106, 12.5, hex('F6EEDC'), 'l', false, 'Noto Sans') text(up(), PAD, 122, 11, hex('C9D6E4'), 'l', false, 'Noto Sans')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('1C3E5C') }, { 1, hex('0E1E30') } })
        for i = 0, h // 16 do for x = 0, 11 do ring(x * 40 + i % 2 * 20, i * 16 + 20, 17, hex('6FA3C0'), 0.7, 0.10, math.pi, 2 * math.pi) end end end,
}
