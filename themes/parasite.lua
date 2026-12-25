-- Parasite (2019): yukarıda camlı ev, aşağıda bodrum penceresi; arada merdiven, yağmur ve mors kodu
local _ENV = F.env()
local lawn, warm, mould = hex('7FA05A'), hex('F2D9A0'), hex('8FA08C')
theme {
    font = 'Lato Black', data = 'Lato',
    text = hex('EDEFE6'), dim = hex('9AA596'), label = hex('C4D6A0'), accent = warm, warn = hex('F0A94A'), crit = hex('F07458'),
    bars = { lawn, warm, hex('7FB0B4'), hex('A59A84'), hex('D98A5A') }, net = { hex('7FB0B4'), warm },
    names = { system = 'The House', net = 'Neighbour’s Wi-Fi', io = 'Storage below the Bunker', proc = 'Who Lives Here', weather = 'Such a Good Rain' },
    core = function(i) return 'Floor ' .. (2 - i) end, title_h = 24, title = rule_title(warm, hex('9AA596'), hex('5E6B58')),
    -- merdiven: her basamak biraz daha yukarıda
    bar = function(x, y, w, h, pct, c, ghost)
        local n = 14 local s = w / n
        for i = 0, n - 1 do local p, t = (i + 0.5) / n * 100, 2 + (h - 1) * (i + 1) / n rect(x + i * s, y + h - t, s + 0.3, t, p <= pct and c or p <= ghost and c or hex('3A443A'), p <= pct and 1 or p <= ghost and 0.45 or 1) end
    end,
    clip = true, header_h = 212,
    header = function()
        grad(0, 0, W, 106, { { 0, hex('A9C6D2') }, { 1, hex('EEE9D0') } })
        rect(168, 28, 252, 62, hex('4A4540')) rect(160, 22, 260, 9, hex('2E2B28')) for i = 0, 3 do rect(178 + i * 58, 38, 52, 46, warm) rect(178 + i * 58, 70, 52, 14, hex('B98A54'), 0.7) end rect(196, 62, 66, 5, hex('6A4326')) F.man(312, 84, 0.72, hex('4A3626')) F.man(374, 84, 0.66, hex('4A3626'), { dress = true })
        rect(0, 88, W, 18, lawn) for i = 0, 8 do oval(i * 20 - 4, 86, 13, 12 + i % 3 * 5, hex('4E7040')) end
        rect(0, 106, W, 106, hex('232A25')) for i = 0, 13 do rect(i * 30, 106 + 0, 29, 9, hex('39423A')) end
        rect(196, 126, 200, 58, hex('8FB0A8')) glow(300, 150, 90, hex('DDE8C0'), 0.5) rect(196, 166, 200, 18, hex('5E6A60')) rect(352, 132, 5, 40, hex('3A4038')) line({ 214, 168, 224, 136, 232, 168 }, hex('4A544C'), 3)      -- sokak hizası
        for i = 0, 7 do rect(196 + i * 28, 126, 2.4, 58, hex('1A1F1B')) end frame(196, 126, 200, 58, 0, hex('10130F'), 4) at(250, 203, 0, 1, 1, function() rect(-30, -6, 60, 16, hex('BFC4B0')) for i = 0, 4 do rect(-28, -4 + i * 3, 56, 1, hex('8E947E')) end end)
        local m = ({ 1, 0, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0 })[second() % 12 + 1] if m == 1 then glow(182, 40, 26, hex('FFF2B0'), 1) end dot(182, 40, 3, m == 1 and hex('FFFFFF') or hex('6A6458'))
        text(clock(), PAD - 3, 58, 46, hex('24302A'), 'l')
        text(date('%A'), PAD, 142, 21, warm) text(date('%d %B %Y'), PAD, 160, 13, hex('EDEFE6'), 'l', false, 'Lato') text(up() .. ' in the basement', PAD, 177, 11.5, hex('B7C2AE'), 'l', false, 'Lato')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('232A25') }, { 1, hex('141916') } }) for i = 1, 5 do glow(random(i * 7)() * W, h * (0.25 + i * 0.13), 90, mould, 0.07) end end,
    overlay = function(h) local r = random(second() + 1) for i = 1, 34 do local x, y = r(0, W), r(106, 212) line({ x, y, x - 2, y + r(7, 15) }, hex('CFE0DC'), 0.7, 0.35) end end,
}
