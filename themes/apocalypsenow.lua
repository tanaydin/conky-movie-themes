-- Apocalypse Now (1979): turuncu gün batımı, helikopterler, nehir ve palmiyeler
local _ENV = F.env()
local orange, sun, jungle = hex('FF8A2A'), hex('FFD07A'), hex('14100A')
local function heli(x, y, s) at(x, y, 0.08, s, s, function() F.blob({ -16, 0, -10, -8, 6, -8, 14, 0, 8, 7, -10, 7 }, jungle) poly({ 10, -4, 44, -7, 44, -4, 10, 2 }, jungle) poly({ 40, -14, 47, -15, 46, 0, 42, -2 }, jungle) rect(-1, -14, 2, 7, jungle) local l = second() % 2 == 0 and 38 or 30 line({ -l, -14, l, -15 }, jungle, 1.6) line({ -14, 11, 12, 11 }, jungle, 1.4) line({ -7, 6, -8, 11 }, jungle, 1) line({ 5, 6, 6, 11 }, jungle, 1) end) end
local function palm(x, y, h, lean) F.flow({ x, y, x + lean * 0.3, y - h * 0.5, x + lean, y - h }, jungle, 4) for i = 0, 7 do local a = -math.pi * (i / 7) local dx, dy = math.cos(a) * 30, math.sin(a) * 15 F.flow({ x + lean, y - h, x + lean + dx * 0.6, y - h + dy - 5, x + lean + dx, y - h + dy + 12 }, jungle, 3) end end
theme {
    font = 'Nimbus Sans Narrow', data = 'Liberation Sans', upper = true, radius = 2,
    text = hex('FBE3BE'), dim = hex('C79468'), label = sun, accent = hex('FFE09A'), warn = hex('FFA94A'), crit = hex('FF7452'),
    bars = { orange, hex('B8B45A'), sun, hex('B08A6A'), hex('FF6A3A') }, net = { hex('B8B45A'), orange },
    names = { system = 'Nung River Patrol', net = 'PBR Street Gang', io = 'Classified Dossier', proc = 'Boat Crew', weather = 'Surf Report' },
    title_h = 26, title = function(y, name, note) rect(PAD - 6, y + 2, 4, 18, orange) text(name, PAD + 4, y + 17, 18, sun, 'l', true) if note then text(note, W - PAD, y + 16, 10, hex('C79468'), 'r', false, 'Liberation Sans') end for i = 0, 2 do rect(PAD + 4 + i * 8, y + 21, W - 2 * PAD - 4 - i * 8, 0.6, orange, 0.5) end end,
    -- fişek dizisi
    bar = F.cells(7, function(x, y, h, c, a) rect(x, y + 4, 4.6, h - 4, c, a) F.blob({ x, y + 4.4, x + 2.3, y - 0.4, x + 4.6, y + 4.4 }, a == 1 and hex('FFE9C0') or c, a) rect(x, y + h - 2, 4.6, 1, jungle, 0.6) end, hex('4A2C16'), 0.99),
    clip = true, header_h = 196,
    header = function()
        grad(0, 0, W, 196, { { 0, hex('C8401A') }, { 0.55, hex('FF9A34') }, { 0.78, hex('FFC45E') } }) dot(270, 98, 54, hex('FFE39A')) glow(270, 98, 130, hex('FFE39A'), 0.6)
        F.hills(12, 146, 7, 160, hex('7A3214'), 1, 40) rect(0, 154, W, 42, hex('D9661E')) for i = 0, 16 do local y = 157 + i % 6 * 6 rect(270 - 58 + (i * 37) % 90 - 10, y, 34, 1.8, hex('FFE39A'), 0.75) end
        at(196, 170, 0, 1, 1, function() poly({ -34, 0, 30, 0, 38, -9, -32, -9 }, jungle) rect(-14, -20, 22, 12, jungle) line({ 10, -10, 10, -28 }, jungle, 1.4) F.man(24, -8, 0.42, jungle) F.man(-24, -8, 0.42, jungle) end)
        heli(318, 48, 0.8) heli(232, 36, 0.52) heli(376, 82, 0.6) heli(268, 70, 0.38) palm(402, 196, 96, -14) palm(374, 200, 62, 10) palm(10, 200, 42, 8)
        text(clock(), PAD - 2, 72, 70, hex('2A0E06'), 'l', true) text(date('%A'):upper(), PAD, 97, 20, hex('FFF0C0'), 'l', true) text(date('%d %B %Y'):upper(), PAD, 115, 14.5, hex('2A0E06'), 'l', true) text((up() .. ' upriver'):upper(), PAD, 131, 12.5, hex('2A0E06'), 'l', true)
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('4E230E') }, { 1, hex('180E08') } }) end,
}
