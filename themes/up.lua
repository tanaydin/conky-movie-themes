-- Up (2009): balonlarla uçan ev, bulutlar, macera defteri, şelale
local _ENV = F.env()
local B = { 'F0503E', 'F8A62E', 'F6D83A', '5CBF62', '3FA0E0', '9A6AD0', 'F07AAE' }
local function balloon(x, y, s, c) line({ x, y + s * 1.2, x, y + s * 2.4 }, '7A8A98', 0.8) oval(x, y, s * 0.92, s * 1.12, c) oval(x - s * 0.3, y - s * 0.4, s * 0.2, s * 0.32, 'FFFFFF', 0.6) poly({ x - s * 0.2, y + s * 1.3, x + s * 0.2, y + s * 1.3, x, y + s }, c) end
theme {
    font = 'Quicksand', data = 'Ubuntu', radius = 14,
    text = '2E3E54', dim = '6E8298', label = '2A72B4', accent = 'D03A28', warn = 'A86400', crit = 'CC2A20',
    bars = { B[1], B[5], B[4], B[6], B[2] }, net = { B[5], B[1] },
    names = { system = 'The Spirit of Adventure', net = 'Squirrel! Channel', io = 'My Adventure Book', proc = 'Wilderness Explorers', weather = 'Paradise Falls' }, title_h = 27,
    title = F.icon_title(function(x, y, i) balloon(x, y - 1, 6, B[i]) end, '2E3E54', { size = 15.5, rule = 'B9D4E6' }),
    bar = F.cells(9, function(x, y, h, c, a, i) oval(x + 4, y + 4.4 + i % 2, 3.7, 4.4, c, a) if a == 1 then dot(x + 2.8, y + 2.8 + i % 2, 1, 'FFFFFF', 0.75) line({ x + 4, y + 8.8 + i % 2, x + 4, y + 11 }, '7A8A98', 0.7) end end, 'CBDDE8', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '5AB4EC' }, { 1, 'D9F1FB' } }) F.cloud(396, 150, 1.2, 'FFFFFF', 0.9) F.cloud(206, 172, 1.4, 'FFFFFF', 0.85) F.cloud(70, 190, 1.7, 'FFFFFF', 0.9) F.cloud(330, 200, 1.9, 'FFFFFF', 0.95)
        local r, dy = random(306), math.sin(second() / 5) * 3 at(300, dy, 0.03, 1, 1, function()
            for i = 0, 8 do line({ -34 + i * 8.5, 80, -4 + i, 122 }, '8A98A6', 0.6) end for i = 1, 74 do local a, q = r(0, 6.28), math.sqrt(r()) local x, y = math.cos(a) * 58 * q, 50 + math.sin(a) * 42 * q oval(x, y, 7.6, 9, B[i % 7 + 1]) oval(x - 2.4, y - 3, 1.6, 2.6, 'FFFFFF', 0.55) end
            rect(-20, 138, 40, 28, 'F4C84A') rect(-20, 152, 40, 14, 'E88AA0') poly({ -26, 139, 0, 116, 26, 139 }, '6E8EB0') rect(8, 114, 7, 14, 'B0583E') rect(-14, 142, 9, 10, 'FFFFFF') rect(5, 142, 9, 10, 'FFFFFF') rect(-4, 151, 8, 15, '8E5A3A') poly({ -8, 134, 0, 126, 8, 134 }, 'F4C84A') dot(0, 131.5, 2.2, 'FFFFFF') rect(-24, 164, 48, 3, 'B08A6A')
        end)
        F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = 'C8321E', c3 = '24405E' })
    end, paper = F.fade('F6FBFE', 'E0F0F8'),
}
