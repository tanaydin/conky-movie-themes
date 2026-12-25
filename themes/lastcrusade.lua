-- Indiana Jones and the Last Crusade (1989): kayadaki tapınak, kupalar, X işareti, inanç köprüsü
local _ENV = F.env()
local gold, rock = 'F0BC4A', 'C87848'
local function cup(x, y, s, c) at(x, y, 0, s, s, function() F.blob({ -7, -12, 7, -12, 6, -4, 0, -0.5, -6, -4 }, c) rect(-1, -2, 2, 6, c) oval(0, 4.6, 5, 1.5, c) oval(0, -12, 7, 1.5, 'FFF2C8', 0.7) end) end
theme {
    font = 'P052', data = 'Lato', radius = 4,
    text = 'F8E8CC', dim = 'BFA082', label = gold, accent = 'FFD67A', warn = 'F2A24A', crit = 'F87058',
    bars = { gold, 'E07E4A', 'A8BE8A', 'A89080', 'F0603C' }, net = { 'A8BE8A', 'E07E4A' },
    names = { system = 'The Grail Diary', net = 'X Marks the Spot', io = 'Library, Venice', proc = 'Three Trials', weather = 'Canyon of the Crescent Moon' }, title_h = 27,
    title = F.icon_title(function(x, y) cup(x, y + 3, 0.85, gold) end, 'F8E8CC', { size = 17, rule = 'A86A3E' }),
    bar = F.cells(11, function(x, y, h, c, a) cup(x + 4.6, y + 7.4, 0.62, c) if a < 1 then rect(x - 0.5, y - 1, 10.5, h + 2, '2E1C14', 0.62) end end, 'A07A5A', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'E8965A' }, { 1, 'F8D49A' } }) F.blob({ 150, 230, 172, 90, 158, 30, 190, -20, 450, -20, 450, 230 }, 'A8583A') local r = random(351) for i = 0, 26 do local x = r(180, 420) F.flow({ x, -4, x + r(-6, 6), 60, x + r(-10, 10), 130, x + r(-8, 8), 206 }, i % 2 == 0 and rock or '8E4630', r(1, 4), 0.55) end
        at(304, 178, 0, 1, 1, function() local c, d = 'EBA872', '5A281C' rect(-62, -78, 124, 80, c) for i = 0, 5 do rect(-58 + i * 21.4, -74, 9, 74, 'F6C490') rect(-60 + i * 21.4, -78, 13, 5, 'F6C490') end rect(-66, -86, 132, 8, 'F6C490') poly({ -40, -86, 0, -104, 40, -86 }, c) rect(-14, -58, 28, 58, d) glow(0, -26, 36, 'FFE09A', 0.75) for _, x in ipairs({ -46, 46 }) do rect(x - 10, -128, 20, 42, c) poly({ x - 14, -126, x + 14, -126, x, -142 }, 'F6C490') rect(x - 4, -116, 8, 24, d) end dot(0, -122, 15, c) rect(-15, -120, 30, 30, c) poly({ -18, -130, 18, -130, 0, -152 }, 'F6C490') rect(-4, -118, 8, 24, d) end)
        rect(150, 176, 280, 28, 'C88A5A') F.horse(222, 198, 0.62, '3A2016', '3A2016', { hat = true }) F.horse(382, 200, 0.58, '3A2016', '3A2016', { hat = true, flip = true })
        F.stamp(PAD - 2, 72, { size = 60, c = '4A1E12', c2 = 'A8281A', c3 = '4A1E12' }) cup(38, 180, 1.5, 'B8763A') cup(74, 180, 1.5, gold) cup(110, 180, 1.5, 'C8CCD0') glow(38, 172, 26, 'FFF2C0', 0.8)
    end, paper = F.fade('4A2E20', '22140E'),
}
