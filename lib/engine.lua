-- Film temalarının ortak motoru: veri, çizim yardımcıları, bölümler.
-- Tek başına bir şey çizmez; themes/<ad>.lua bundan SONRA yüklenir ve
-- F.theme{...} ile sahnesini, renklerini ve çubuk stilini tanımlar.
-- Yükleme sırası: lib/detect.lua, lib/helpers.lua, lib/engine.lua, themes/<ad>.lua
-- Ölçüler 1080p pikselidir; pencereye göre otomatik ölçeklenir.

require 'cairo'
pcall(require, 'cairo_xlib')

---------------------------------------------------------------------------
-- Ayarlar: settings.lua (boş bırakılanları lib/detect.lua doldurur)
---------------------------------------------------------------------------
local W      = 420          -- tasarım genişliği (lib/window.lua -> DESIGN_W ile aynı)
local PAD    = 20
local DISK   = SETTINGS.disk
local CITIES = SETTINGS.cities
local NPROCS = math.min(10, SETTINGS.processes)
local HIST   = 80           -- grafikteki örnek sayısı (saniye)
local ICONS  = 'JetBrainsMono Nerd Font Propo'
local DIR    = SETTINGS.dir
local WIRED, WIFI = SETTINGS.wired, SETTINGS.wifi

local function hex(s)
    return { tonumber(s:sub(1, 2), 16) / 255, tonumber(s:sub(3, 4), 16) / 255, tonumber(s:sub(5, 6), 16) / 255 }
end

---------------------------------------------------------------------------
-- Veri yardımcıları
---------------------------------------------------------------------------
local function var(s) return conky_parse('${' .. s .. '}') or '' end
local function num(s) return tonumber((var(s):gsub('[%s%%]', ''))) or 0 end

local MULT = { B = 1, K = 1024, M = 1024 ^ 2, G = 1024 ^ 3, T = 1024 ^ 4 }
local function bytes(s)
    local n, u = s:match('([%d%.]+)%s*(%a?)')
    return (tonumber(n) or 0) * (MULT[(u or 'B'):upper()] or 1)
end

-- komut çıktısını `every` saniyede bir yeniler (betikler hemen döner)
local cache = {}
local function cmd(line, every)
    local c, now = cache[line], os.time()
    if not c or now - c.t >= every then
        local p = io.popen(line .. ' 2>/dev/null')
        local out = p and p:read('*a') or ''
        if p then p:close() end
        c = { t = now, raw = out, text = (out:gsub('%${[^}]*}', ''):gsub('%s+$', '')) }
        cache[line] = c
    end
    return c
end

-- hwmon numarası açılışta değişebildiği için sensör adıyla bulunur
local function sensor(name)
    for i = 0, 15 do
        local f = io.open('/sys/class/hwmon/hwmon' .. i .. '/name')
        if f then
            local n = f:read('*l')
            f:close()
            if n == name then return '/sys/class/hwmon/hwmon' .. i .. '/temp1_input' end
        end
    end
end
local TEMP = sensor('coretemp') or sensor('k10temp')
local function temperature()
    local f = TEMP and io.open(TEMP)
    if not f then return nil end
    local t = tonumber(f:read('*l'))
    f:close()
    return t and t / 1000
end

local NCPU = 0
for line in io.lines('/proc/stat') do if line:match('^cpu%d') then NCPU = NCPU + 1 end end

-- geçmiş: saniyede bir örnek (0..100)
local hist = {}
local function push(key, v)
    local h = hist[key]
    if not h then h = { t = 0 } hist[key] = h end
    local now = os.time()
    if now ~= h.t then
        h.t = now
        h[#h + 1] = v
        if #h > HIST then table.remove(h, 1) end
    end
    return h
end

-- log ölçek: 1 KiB/s = 0, 1 GiB/s = 100
local function log_io(v)
    if v <= 1024 then return 0 end
    return math.min(100, math.log(v / 1024) / math.log(1024 ^ 2) * 100)
end


---------------------------------------------------------------------------
-- Çizim yardımcıları
---------------------------------------------------------------------------
local cr
local T                     -- etkin tema
local te = cairo_text_extents_t:create()
if tolua and tolua.takeownership then tolua.takeownership(te) end

-- renkler hex('RRGGBB') ya da doğrudan 'RRGGBB' olarak verilebilir
local HEX = setmetatable({}, { __index = function(t, k) local v = hex(k) t[k] = v return v end })
local function color(c, a) if type(c) == 'string' then c = HEX[c] end cairo_set_source_rgba(cr, c[1], c[2], c[3], a or 1) end

local function rect(x, y, w, h, c, a)
    color(c, a)
    cairo_rectangle(cr, x, y, w, h)
    cairo_fill(cr)
end

local function shape(x, y, w, h, r)
    r = math.max(0, math.min(r, w / 2, h / 2))
    cairo_new_sub_path(cr)
    cairo_arc(cr, x + w - r, y + r, r, -math.pi / 2, 0)
    cairo_arc(cr, x + w - r, y + h - r, r, 0, math.pi / 2)
    cairo_arc(cr, x + r, y + h - r, r, math.pi / 2, math.pi)
    cairo_arc(cr, x + r, y + r, r, math.pi, 1.5 * math.pi)
    cairo_close_path(cr)
end
local function rrect(x, y, w, h, r, c, a) shape(x, y, w, h, r) color(c, a) cairo_fill(cr) end

local function stroke(c, lw, a)
    color(c, a)
    cairo_set_line_width(cr, lw or 1)
    cairo_stroke(cr)
end
local function frame(x, y, w, h, r, c, lw, a) shape(x, y, w, h, r) stroke(c, lw, a) end

-- p = { x1, y1, x2, y2, ... }
local function trace(p)
    cairo_new_path(cr)
    for i = 1, #p, 2 do cairo_line_to(cr, p[i], p[i + 1]) end
end
local function poly(p, c, a) trace(p) cairo_close_path(cr) color(c, a) cairo_fill(cr) end
local function line(p, c, lw, a)
    trace(p)
    cairo_set_line_cap(cr, CAIRO_LINE_CAP_ROUND)
    cairo_set_line_join(cr, CAIRO_LINE_JOIN_ROUND)
    stroke(c, lw, a)
    cairo_set_line_cap(cr, CAIRO_LINE_CAP_BUTT)
end
local function curve(x, y, x1, y1, x2, y2, x3, y3, c, lw, a)
    cairo_new_path(cr)
    cairo_move_to(cr, x, y)
    cairo_curve_to(cr, x1, y1, x2, y2, x3, y3)
    cairo_set_line_cap(cr, CAIRO_LINE_CAP_ROUND)
    stroke(c, lw, a)
    cairo_set_line_cap(cr, CAIRO_LINE_CAP_BUTT)
end
local function dot(x, y, r, c, a)
    cairo_new_path(cr)
    cairo_arc(cr, x, y, r, 0, 2 * math.pi)
    color(c, a)
    cairo_fill(cr)
end
local function ring(x, y, r, c, lw, a, from, to)
    cairo_new_path(cr)
    cairo_arc(cr, x, y, r, from or 0, to or 2 * math.pi)
    stroke(c, lw, a)
end
-- (x, y) noktasına taşınmış, döndürülmüş, ölçeklenmiş çizim
local function at(x, y, rot, sx, sy, fn)
    cairo_save(cr)
    cairo_translate(cr, x, y)
    cairo_rotate(cr, rot)
    cairo_scale(cr, sx, sy)
    fn()
    cairo_restore(cr)
end
local function oval(x, y, rx, ry, c, a, rot) at(x, y, rot or 0, rx, ry, function() dot(0, 0, 1, c, a) end) end
local function clip(x, y, w, h, fn)
    cairo_save(cr)
    cairo_rectangle(cr, x, y, w, h)
    cairo_clip(cr)
    fn()
    cairo_restore(cr)
end
local function fill_pattern(p, stops, x, y, w, h)
    for _, s in ipairs(stops) do
        local c = type(s[2]) == 'string' and HEX[s[2]] or s[2]
        cairo_pattern_add_color_stop_rgba(p, s[1], c[1], c[2], c[3], s[3] or 1)
    end
    cairo_set_source(cr, p)
    cairo_rectangle(cr, x, y, w, h)
    cairo_fill(cr)
    cairo_pattern_destroy(p)
end
-- stops = { { konum, renk, saydamlık }, ... }
local function grad(x, y, w, h, stops, horizontal)
    fill_pattern(cairo_pattern_create_linear(x, y, horizontal and x + w or x, horizontal and y or y + h), stops, x, y, w, h)
end
local function glow(x, y, r, c, a)
    fill_pattern(cairo_pattern_create_radial(x, y, 0, x, y, r), { { 0, c, a or 1 }, { 1, c, 0 } }, x - r, y - r, 2 * r, 2 * r)
end
-- her çağrıda aynı diziyi veren rastgele sayı üreteci (0..1)
local function random(seed)
    local s = seed or 1
    return function(a, b)
        s = (s * 1103515245 + 12345) % 2147483648
        local v = (s // 1024) % 65536 / 65536
        return a and a + v * (b - a) or v
    end
end

local function set_font(size, bold, face, italic)
    cairo_select_font_face(cr, face or T.font, italic and CAIRO_FONT_SLANT_ITALIC or CAIRO_FONT_SLANT_NORMAL,
        bold and CAIRO_FONT_WEIGHT_BOLD or CAIRO_FONT_WEIGHT_NORMAL)
    cairo_set_font_size(cr, size)
end
-- align: 'l' | 'c' | 'r'; y: taban çizgisi; dönüş değeri metnin genişliği
local function text(s, x, y, size, c, align, bold, face, italic, a)
    s = tostring(s)
    set_font(size, bold, face, italic)
    cairo_text_extents(cr, s, te)
    local adv = te.x_advance
    if align == 'c' then x = x - adv / 2 elseif align == 'r' then x = x - adv end
    color(c, a)
    cairo_move_to(cr, x, y)
    cairo_show_text(cr, s)
    cairo_new_path(cr)
    return adv
end
local function fit(s, max, size, bold, face)
    if not utf8.len(s) then s = s:gsub('[\128-\255]', '?') end
    set_font(size, bold, face)
    cairo_text_extents(cr, s, te)
    if te.x_advance <= max then return s end
    while utf8.len(s) > 1 do
        s = s:sub(1, utf8.offset(s, -1) - 1)
        cairo_text_extents(cr, s .. '…', te)
        if te.x_advance <= max then break end
    end
    return s .. '…'
end

local function level(v, warn, crit, normal)
    return v >= crit and T.crit or v >= warn and T.warn or normal
end
local function cap(s) return T.upper and s:upper() or s end

---------------------------------------------------------------------------
-- Bölümler: yükseklik, çizim(y)
---------------------------------------------------------------------------
local EXT_SLOTS = 4
local ROW = 21
local INNER = W - 2 * PAD
local COLW = (INNER - 20) / 2
local COL2 = PAD + COLW + 20

local function data(s, x, y, size, c, align, bold) return text(s, x, y, size, c, align, bold, T.data) end
local function bar(x, y, w, pct, c, ghost)
    T.bar(x, y, w, 11, math.max(0, math.min(100, pct)), c, math.max(0, math.min(100, ghost or 0)))
end
local function title(y, key, note, i) T.title(y, cap(T.names[key]), note and cap(note), i) end

-- T.clip: sahne kendi zeminini boyuyorsa taşan kısımları alttaki bölümlere sızmasın
local function header_card()
    return T.header_h, T.clip and function(y) clip(0, 0, W, T.header_h, function() T.header(y) end) end or T.header
end

local function system_card()
    local n = 0
    for i = 1, EXT_SLOTS do if conky_exthas(i) == 1 then n = n + 1 end end
    return T.title_h + 12 + (5 + math.ceil(NCPU / 2) + n) * ROW, function(y)
        title(y, 'system', var('processes') .. ' tasks, ' .. var('running_processes') .. ' running', 1)
        local ly = y + T.title_h + 14
        local function row(name, pct, warn, crit, c, right, ghost, unit)
            data(cap(name), PAD, ly, 12, T.label, 'l', true)
            bar(PAD + 46, ly - 10, 180, pct, level(pct, warn, crit, c), ghost)
            data(math.floor(pct + 0.5) .. (unit or '%'), PAD + 268, ly, 13, level(pct, warn, crit, T.text), 'r', true)
            data(right, W - PAD, ly, 11.5, T.dim, 'r')
            ly = ly + ROW
        end
        row('CPU', num('cpu cpu0'), 60, 85, T.bars[1], var('freq_g') .. ' GHz')
        for i = 1, NCPU do
            local x = (i - 1) % 2 == 0 and PAD or COL2
            local cy = ly + math.floor((i - 1) / 2) * ROW
            local v = num('cpu cpu' .. i)
            data(T.core and T.core(i) or 'Core ' .. i, x, cy, 11, T.dim)
            bar(x + 46, cy - 10, COLW - 46 - 38, v, level(v, 60, 85, T.bars[1]))
            data(v .. '%', x + COLW, cy, 11.5, T.text, 'r')
        end
        ly = ly + math.ceil(NCPU / 2) * ROW
        row('RAM', num('memperc'), 70, 90, T.bars[2], conky_ut('mem', '|', 'memmax'), conky_memcache())
        row('Disk', num('fs_used_perc /'), 80, 90, T.bars[3], conky_ut('fs_used /', '|', 'fs_size /'))
        for i = 1, n do      -- takılı harici diskler
            row(fit(conky_extname(i), 42, 12, true, T.data), conky_extperc(i), 80, 90, T.bars[3], conky_extut(i))
        end
        row('Swap', num('swapperc'), 25, 60, T.bars[4], conky_ut('swap', '|', 'swapmax'))
        row('Temp', temperature() or 0, 75, 90, T.bars[5], 'core', nil, '°')
    end
end

-- varsayılan grafik: indirme yukarı, yükleme aşağı. T.graph ile değiştirilebilir
local function bars_graph(h, x, base, w, height, c, up)
    local step = w / HIST
    for i = 1, #h do
        local bh = math.max(1, h[i] / 100 * height)
        rect(x + w - (#h - i + 1) * step, up and base - bh or base + 1, step - 1, bh, c)
    end
end
local function area_graph(h, x, base, w, height, c, up)
    if #h < 2 then return end
    local step, s = w / (HIST - 1), up and -1 or 1
    local p = { x + w - (#h - 1) * step, base }
    for i = 1, #h do p[#p + 1], p[#p + 2] = x + w - (#h - i) * step, base + s * h[i] / 100 * height end
    p[#p + 1], p[#p + 2] = x + w, base
    poly(p, c, 0.35)
    local q = {}
    for i = 3, #p - 2 do q[#q + 1] = p[i] end
    line(q, c, 1.6)
end

local function net_card()
    local wired = conky_parse('${if_up ' .. WIRED .. '}1${endif}') == '1'
    local ifc = wired and WIRED or WIFI
    return T.title_h + 92 + (wired and 0 or 17), function(y)
        title(y, 'net', ifc .. ', ' .. var('tcp_portmon 1 65535 count') .. ' connections', 2)
        local ly = y + T.title_h + 14
        local pub = cmd("'" .. DIR .. "scripts/pubip.sh'", 5)
        data('LAN', PAD, ly, 11, T.dim)
        data(var('addr ' .. ifc), PAD + 32, ly, 12, T.text)
        data('WAN', COL2, ly, 11, T.dim)
        data(pub.text, W - PAD, ly, 12, pub.raw:find('c dim', 1, true) and T.dim or T.text, 'r')
        if not wired then
            ly = ly + 17
            data('Wifi', PAD, ly, 11, T.dim)
            data(fit(var('wireless_essid ' .. WIFI), 250, 12, false, T.data), PAD + 32, ly, 12, T.text)
            data(var('wireless_link_qual_perc ' .. WIFI) .. '%', W - PAD, ly, 12, T.text, 'r')
        end
        for i, d in ipairs({ { 'Down', 'downspeedf', 'totaldown' }, { 'Up', 'upspeedf', 'totalup' } }) do
            local x = i == 1 and PAD or COL2
            data(cap(d[1]), x, ly + 19, 12, T.net[i], 'l', true)
            data(conky_netrate(d[2], ifc), x + COLW, ly + 19, 13, T.text, 'r', true)
            data('peak ' .. conky_netpeak(d[2], ifc), x, ly + 33, 10, T.dim)
            data(conky_sp(d[3], ifc), x + COLW, ly + 33, 10, T.dim, 'r')
        end
        -- log ölçek: 1 KiB/s .. 100 MiB/s
        local base, g = ly + 61, T.graph or bars_graph
        rect(PAD, base, INNER, 1, T.dim, 0.5)
        g(push('dn' .. ifc, conky_netbar('downspeedf', ifc)), PAD, base, INNER, 22, T.net[1], true)
        g(push('up' .. ifc, conky_netbar('upspeedf', ifc)), PAD, base, INNER, 12, T.net[2], false)
    end
end

local function disk_card()
    return T.title_h + 38, function(y)
        title(y, 'io', DISK, 3)
        local ly = y + T.title_h + 14
        for i, d in ipairs({ { 'diskio_read', 'Read' }, { 'diskio_write', 'Write' } }) do
            local x = i == 1 and PAD or COL2
            data(cap(d[2]), x, ly, 12, T.label, 'l', true)
            data(conky_iorate(d[1], DISK), x + COLW, ly, 12, T.text, 'r')
            bar(x, ly + 6, COLW, log_io(bytes(var(d[1] .. ' ' .. DISK))), T.net[i])
        end
    end
end

-- yalnızca çekirdek derlenirken görünür (settings.lua: kernel_dir)
local function kernel_card()
    if conky_kbon() ~= 1 then return nil end
    return T.title_h + 38, function(y)
        local pct = conky_kbpct()
        T.title(y, cap('Kernel ' .. conky_kbver()), conky_kbelapsed(), 4)
        local ly = y + T.title_h + 14
        data(conky_kbstate(), PAD, ly, 12, T.text)
        data(conky_kbobj() .. '  ' .. conky_kbpcttext(), W - PAD, ly, 12, T.text, 'r')
        bar(PAD, ly + 6, INNER, pct, T.bars[1])
    end
end

local function proc_card()
    local rh = 19
    return T.title_h + 8 + NPROCS * rh, function(y)
        title(y, 'proc', nil, 5)
        for i, h in ipairs({ { 'PID', 108 }, { 'CPU', 52 }, { 'MEM', 0 } }) do
            data(h[1], W - PAD - h[2], y + (T.note_y or 15), 10, T.note or T.dim, 'r')
        end
        for i = 1, NPROCS do
            local ly = y + T.title_h + 13 + (i - 1) * rh
            local c, m = num('top cpu ' .. i), num('top mem ' .. i)
            local fg = i == 1 and T.accent or T.text
            local dx = T.mark and T.mark(i, PAD, ly, fg) or 0
            data(fit((var('top name ' .. i):gsub('%s+$', '')), 215 - dx, 12, i == 1, T.data), PAD + dx, ly, 12, fg, 'l', i == 1)
            data((var('top pid ' .. i):gsub('%s', '')), W - PAD - 108, ly, 11, T.dim, 'r')
            data(string.format('%.1f', c), W - PAD - 52, ly, 12, level(c, 40, 75, fg), 'r', i == 1)
            data(string.format('%.1f', m), W - PAD, ly, 11.5, T.dim, 'r')
        end
    end
end

local function weather_card()
    return T.title_h + 4 + #CITIES * 34, function(y)
        title(y, 'weather', nil, 6)
        for i, city in ipairs(CITIES) do
            local ly = y + T.title_h + 14 + (i - 1) * 34
            local function get(mode) return cmd("'" .. DIR .. "scripts/weather.sh' '" .. city .. "' x " .. mode, 60).text end
            local now = get('text')
            local cond, temp = now:match('^(.-)%s+([%+%-]?%d+°C)$')
            local hilo, hint = get('extra'):match('^(.-)%s*·%s*(.*)$')
            text(get('icon'), PAD + 13, ly + 10, 20, T.accent, 'c', false, ICONS)
            data(city, PAD + 36, ly, 12.5, T.text, 'l', true)
            data(((hilo or ''):gsub('%s%s+', ' ')), PAD + 128, ly, 11, T.dim)
            data(fit((cond or now) .. (hint and ', ' .. hint or ''), 262, 11, false, T.data), PAD + 36, ly + 14, 11, T.dim)
            data(temp and temp:gsub('^%+', ''):gsub('C$', '') or '', W - PAD, ly + 9, 21, T.accent, 'r', true)
        end
    end
end

local function footer_card()
    if not T.footer then return nil end
    return T.footer_h or 26, T.footer
end

---------------------------------------------------------------------------
-- Tema arayüzü
-- Zorunlu: font, data, text, dim, label, accent, warn, crit, bars[5], net[2],
--   names, title_h, title(y, ad, not, sıra), bar(x, y, w, h, yüzde, renk, önbellek),
--   header_h, header(y), paper(h)
-- İsteğe bağlı: upper, core(i), graph, mark(i, x, y, renk) -> genişlik,
--   note (sütun başlığı rengi), note_y, clip, footer(y) + footer_h, overlay(h)
---------------------------------------------------------------------------
F = {
    W = W, PAD = PAD, hex = hex, rect = rect, rrect = rrect, frame = frame, poly = poly, line = line, curve = curve,
    dot = dot, ring = ring, at = at, oval = oval, clip = clip, grad = grad, glow = glow, random = random,
    text = text, var = var, num = num, area_graph = area_graph, bars_graph = bars_graph,
    clock = function() return var('time %H:%M') end,
    second = function() return tonumber(var('time %S')) or 0 end,
    date = function(f) return var('time ' .. (f or '%A %d %B %Y')) end,
    up = function() return 'up ' .. var('uptime_short') end,
}
-- p çokgeninin içinde çizer
function F.within(p, fn)
    cairo_save(cr)
    trace(p)
    cairo_close_path(cr)
    cairo_clip(cr)
    fn()
    cairo_restore(cr)
end
-- tema dosyalarının başındaki `local _ENV = F.env()`: yardımcılar F. yazmadan kullanılır
function F.env()
    return setmetatable({}, { __index = function(_, k) local v = F[k] if v ~= nil then return v end return _G[k] end })
end
-- basit bölüm başlığı üreteci: ad solda, not sağda, altında çizgi
function F.rule_title(c, note, rule, face, size, bold)
    return function(y, name, extra)
        text(name, PAD, y + 15, size or 14, c, 'l', bold ~= false, face)
        if extra then text(extra, W - PAD, y + 15, 10.5, note, 'r', false, T.data) end
        rect(PAD, y + 20, INNER, 1, rule or c, 0.7)
    end
end
---------------------------------------------------------------------------
-- Sahne yardımcıları (Top 100 temalarının çoğu bunları kullanır)
---------------------------------------------------------------------------
-- p noktalarından geçen yumuşak eğri (Catmull-Rom); closed: kapalı şekil
local function smooth(p, closed)
    local n = #p // 2
    local function pt(i)
        if closed then i = (i - 1) % n + 1 else i = math.max(1, math.min(n, i)) end
        return p[2 * i - 1], p[2 * i]
    end
    cairo_new_path(cr)
    cairo_move_to(cr, pt(1))
    for i = 1, closed and n or n - 1 do
        local ax, ay = pt(i - 1) local bx, by = pt(i) local cx, cy = pt(i + 1) local dx, dy = pt(i + 2)
        cairo_curve_to(cr, bx + (cx - ax) / 6, by + (cy - ay) / 6, cx - (dx - bx) / 6, cy - (dy - by) / 6, cx, cy)
    end
end
function F.blob(p, c, a) smooth(p, true) cairo_close_path(cr) color(c, a) cairo_fill(cr) end
function F.flow(p, c, lw, a)
    smooth(p)
    cairo_set_line_cap(cr, CAIRO_LINE_CAP_ROUND)
    stroke(c, lw, a)
    cairo_set_line_cap(cr, CAIRO_LINE_CAP_BUTT)
end
function F.wedge(x, y, r, from, to, c, a)
    cairo_new_path(cr)
    cairo_move_to(cr, x, y)
    cairo_arc(cr, x, y, r, from, to)
    cairo_close_path(cr)
    color(c, a)
    cairo_fill(cr)
end
function F.star(x, y, r, c, a, n, inner, rot)
    local p, k = {}, (n or 5) * 2
    for i = 0, k - 1 do
        local q, d = (rot or -math.pi / 2) + i * 2 * math.pi / k, i % 2 == 0 and r or r * (inner or 0.4)
        p[#p + 1], p[#p + 2] = x + math.cos(q) * d, y + math.sin(q) * d
    end
    poly(p, c, a)
end
-- konturlu yazı
function F.otext(s, x, y, size, c, oc, o, align, bold, face, italic)
    for i = 0, 11 do
        local q = i * math.pi / 6
        text(s, x + math.cos(q) * o, y + math.sin(q) * o, size, oc, align, bold, face, italic)
    end
    return text(s, x, y, size, c, align, bold, face, italic)
end
function F.stars(seed, n, x, y, w, h, c, rmax)
    local r = random(seed)
    for _ = 1, n do dot(x + r() * w, y + r() * h, r(0.3, rmax or 1.2), c, r(0.2, 0.9)) end
end
-- sırt çizgisi: y çevresinde amp kadar oynar, bottom'a kadar dolar
function F.hills(seed, y, amp, bottom, c, a, step, soft)
    local r, p, x = random(seed), { -30, bottom, -30, y }, 0
    while x <= W + (step or 40) do p[#p + 1], p[#p + 2] = x, y + r(-amp, amp) x = x + (step or 40) * r(0.7, 1.3) end
    p[#p + 1], p[#p + 2] = W + 30, bottom
    if soft then
        p[1], p[2] = -30, bottom + 60 p[#p] = bottom + 60
        clip(0, 0, W, bottom, function() F.blob(p, c, a) end)
    else poly(p, c, a) end
end
-- pencereli bina sırası
function F.city(seed, base, lo, hi, c, win, wmin, wmax)
    local r, x = random(seed), -6
    while x < W do
        local w, h = r(wmin or 18, wmax or 38), r(lo, hi)
        rect(x, base - h, w + 0.6, h, c)
        if win then
            for wy = base - h + 6, base - 6, 8 do
                for wx = x + 4, x + w - 5, 7 do if r() > 0.6 then rect(wx, wy, 3, 4, win, r(0.4, 0.95)) end end
            end
        end
        x = x + w
    end
end
-- ayakta duran insan silueti; (x, y) ayak ucu, s = 1 iken boy yaklaşık 40 piksel
function F.man(x, y, s, c, o)
    o = o or {}
    at(x, y, 0, s * (o.flip and -1 or 1), s, function()
        poly({ -5.5, 0, -4.5, -19, 4.5, -19, 5.5, 0, 1.4, 0, 0, -14, -1.4, 0 }, c)
        F.blob({ -6.5, -16, -7, -30, 0, -32.5, 7, -30, 6.5, -16 }, c)
        if o.coat then poly({ -6, -28, 6, -28, 8.5, -7, -8.5, -7 }, c) end
        if o.dress then poly({ -4, -24, 4, -24, 10, -5, -10, -5 }, c) end
        dot(0, -36.5, 4, c)
        if o.hat then rect(-7, -39.6, 14, 1.7, c) rrect(-4.2, -44.5, 8.4, 6, 1.5, c) end
        if o.arm then line({ 5, -28, o.arm[1], o.arm[2] }, c, 2.6) end
        if o.arm2 then line({ -5, -28, o.arm2[1], o.arm2[2] }, c, 2.6) end
    end)
end
-- saat, gün, tarih, açık kalma süresi. o: size, c, c2, c3, align, face, bold, sub (yazı tipi), upper, tail, gap
function F.stamp(x, y, o)
    local al, k = o.align or 'l', o.gap or 1
    text(F.clock(), x, y, o.size or 58, o.c, al, o.bold ~= false, o.face)
    local day = F.date('%A')
    if o.upper then day = day:upper() end
    text(day, x, y + 25 * k, o.day or 17, o.c2 or o.c, al, true, o.sub)
    text(F.date('%d %B %Y'), x, y + 44 * k, 13, o.c3 or o.c, al, false, o.sub)
    text(F.up() .. (o.tail or ''), x, y + 61 * k, 11.5, o.c3 or o.c, al, false, o.sub)
end
-- dolgulu başlık şeridi. o: w (genişlik), r (köşe), size, face, bold, note, pre(y) (ek çizim)
function F.tag_title(bg, fg, o)
    o = o or {}
    return function(y, name, note, i)
        local size = o.size or 13
        set_font(size, o.bold ~= false, o.face)
        cairo_text_extents(cr, name, te)
        rrect(PAD - 6, y + 1, o.w or te.x_advance + 14, 19, o.r or 2, type(bg) == 'function' and bg(i) or bg)
        if o.pre then o.pre(y, i, te.x_advance) end
        text(name, PAD + 1, y + 15, size, type(fg) == 'function' and fg(i) or fg, 'l', o.bold ~= false, o.face)
        if note then text(note, W - PAD, y + 15, 10.5, o.note or T.dim, 'r', false, T.data) end
    end
end
-- tekrarlanan simgelerden çubuk: draw(x, y, h, renk, saydamlık, sıra, kısım 0..1)
function F.cells(step, draw, off, offa)
    return function(x, y, w, h, pct, c, ghost)
        local n = math.floor(w / step)
        local s = w / n
        for i = 0, n - 1 do
            local p = (i + 0.5) / n * 100
            if p <= pct then draw(x + i * s, y, h, c, 1, i, i / n)
            elseif p <= ghost then draw(x + i * s, y, h, c, 0.4, i, i / n)
            else draw(x + i * s, y, h, off, offa or 1, i, i / n) end
        end
    end
end
-- düz çubuk. o: h, r, track, ta, over(x, y, l, h, renk) dolgu üstü desen, tip(ex, cy, renk, x, w) uç simgesi, edge (çerçeve rengi)
function F.tube(o)
    return function(x, y, w, h, pct, c, ghost)
        local bh = o.h or h
        local by, l = y + (h - bh) / 2, w * pct / 100
        rrect(x, by, w, bh, o.r or 0, o.track, o.ta)
        if ghost > pct then rrect(x, by, w * ghost / 100, bh, o.r or 0, c, 0.4) end
        if l >= 1 then
            rrect(x, by, l, bh, o.r or 0, c)
            if o.over then clip(x, by, l, bh, function() o.over(x, by, l, bh, c) end) end
        end
        if o.edge then frame(x, by, w, bh, o.r or 0, o.edge, 1) end
        if o.tip then o.tip(x + l, y + h / 2, c, x, w) end
    end
end
-- başlık: solda simge, ad, not, altında çizgi. draw(x, y, sıra) simgeyi 14x14 alana çizer
function F.icon_title(draw, c, o)
    o = o or {}
    return function(y, name, note, i)
        draw(PAD + 7, y + 10.5, i)
        text(name, PAD + (o.dx or 22), y + 16, o.size or 15, type(c) == 'function' and c(i) or c, 'l', o.bold ~= false, o.face, o.italic)
        if note then text(note, W - PAD, y + 15.5, 10.5, o.note or T.dim, 'r', false, T.data) end
        if o.rule then rect(PAD, y + 22, INNER, o.lw or 1, o.rule, 0.8) end
    end
end
function F.fade(c1, c2) return function(h) grad(0, 0, W, h, { { 0, c1 }, { 1, c2 } }) end end
-- başlık yazısının arkasını sakinleştiren soldan sağa geçiş
function F.veil(c, w, h, a) grad(0, 0, w, h, { { 0, c, a or 0.85 }, { 0.7, c, (a or 0.85) * 0.85 }, { 1, c, 0 } }, true) end
function F.rain(n, c, a, y0, y1, slant)
    local r = random(tonumber(var('time %S')) + 7)
    for _ = 1, n do local x, y, l = r(0, W), r(y0, y1), r(7, 16) line({ x, y, x - l * (slant or 0.2), y + l }, c, 0.8, a) end
end
function F.snow(n, c, a, y0, y1, seed)
    local t, r = tonumber(var('time %S')), random(seed or 5)
    for i = 1, n do dot((r(0, W) + math.sin(t / 4 + i) * 6) % W, y0 + (r(0, y1 - y0) + t * r(2, 8)) % (y1 - y0), r(0.7, 1.9), c, a) end
end
function F.cloud(x, y, s, c, a)
    for _, q in ipairs({ { -14, 2, 10 }, { 0, -4, 14 }, { 15, 1, 11 }, { 27, 4, 7 }, { -24, 5, 6 } }) do dot(x + q[1] * s, y + q[2] * s, q[3] * s, c, a) end
    rrect(x - 30 * s, y + s, 63 * s, 11 * s, 5 * s, c, a)
end
function F.bird(x, y, s, c) local f = tonumber(var('time %S')) % 2 * 2 F.flow({ x - 7 * s, y + (f - 3) * s, x - 3 * s, y - 4 * s, x, y, x + 3 * s, y - 4 * s, x + 7 * s, y + (f - 3) * s }, c, 1.5 * s) end
function F.tree(x, y, s, trunk, leaf, a)
    at(x, y, 0, s, s, function()
        F.blob({ -4, 0, -2, -22, 0, -34, 2, -22, 5, 0 }, trunk)
        for _, q in ipairs({ { 0, -52, 17 }, { -14, -42, 13 }, { 14, -43, 14 }, { -5, -36, 12 }, { 7, -34, 11 } }) do dot(q[1], q[2], q[3], leaf, a) end
    end)
end
function F.pine(x, y, s, c) at(x, y, 0, s, s, function() rect(-1.6, -8, 3.2, 8, c) for i = 0, 3 do poly({ -13 + i * 2.6, -6 - i * 10, 0, -24 - i * 10, 13 - i * 2.6, -6 - i * 10 }, c) end end) end
function F.house(x, y, w, h, c, roof, win)
    rect(x, y - h, w, h, c) poly({ x - 5, y - h, x + w / 2, y - h - w * 0.36, x + w + 5, y - h }, roof)
    for k = 0, w // 22 - 1 do rect(x + 7 + k * 22, y - h + 9, 10, 12, win) end
end
-- yandan otomobil, tekerlekler y'de. kind: 'sedan' | 'classic' | 'race' | 'taxi'
function F.car(x, y, s, c, kind, o)
    o = o or {}
    at(x, y, 0, s * (o.flip and -1 or 1), s, function()
        local d = o.dark or '15161A'
        if kind == 'race' then
            F.blob({ -46, -8, -40, -17, -14, -18, -4, -26, 10, -25, 20, -16, 46, -10, 49, -5, -46, -4 }, c) F.blob({ -3, -18, 1, -24, 9, -23, 15, -17 }, o.glass or 'BFDDE8') rect(-48, -22, 4, 14, c) rect(-52, -24, 13, 3, c)
        elseif kind == 'classic' then
            F.blob({ -46, -6, -48, -16, -34, -20, 20, -20, 46, -16, 48, -6 }, c) F.blob({ -28, -18, -20, -33, 6, -34, 18, -18 }, c) poly({ -23, -20, -17, -30, -7, -30, -7, -20 }, o.glass or 'BFDDE8') poly({ -4, -20, -4, -30, 5, -30, 13, -20 }, o.glass or 'BFDDE8') rect(-50, -8, 100, 2.6, 'D5D9DC')
        else
            rrect(-48, -19, 96, 14, 5, c) poly({ -34, -18, -25, -33, 12, -33, 26, -18 }, c) poly({ -29, -19, -22, -30, -7, -30, -7, -19 }, o.glass or 'BFDDE8') poly({ -4, -19, -4, -30, 10, -30, 20, -19 }, o.glass or 'BFDDE8')
            if kind == 'taxi' then rrect(-13, -39, 18, 6, 1.5, 'FFF2B8') for i = 0, 11 do rect(-46 + i * 8, -14, 4, 3, d) end end
        end
        for _, w in ipairs({ -29, 29 }) do dot(w, -5, 8.6, d) dot(w, -5, 3.8, 'B9BEC4') end
        dot(46, -13, 2.4, 'FFF2B8')
    end)
end
-- yandan at; rider: binici rengi, o.hat şapka
function F.horse(x, y, s, c, rider, o)
    o = o or {}
    at(x, y, 0, s * (o.flip and -1 or 1), s, function()
        F.blob({ -30, -28, -32, -40, -16, -45, 12, -43, 26, -50, 27, -32, 16, -26, -18, -25 }, c)
        F.blob({ 16, -42, 28, -66, 36, -70, 49, -57, 47, -52, 38, -56, 30, -40, 23, -34 }, c) poly({ 33, -68, 35, -75, 38, -68 }, c)
        local g = o.run and 9 or 0
        for _, q in ipairs({ { -26, -32, -31 - g, -16, -26 - g * 1.7, 0 }, { -19, -30, -18 + g, -14, -20 + g, 0 }, { 14, -30, 15 - g, -14, 12 - g, 0 }, { 21, -32, 29 + g, -20, 26 + g * 1.7, -5 } }) do line(q, c, 4.4) end
        F.flow({ -30, -40, -41, -34, -40, -13 }, c, 4.4)
        if rider then
            F.blob({ -9, -40, -9, -66, -2, -71, 5, -67, 7, -42 }, rider) line({ 1, -43, 10, -30, 7, -20 }, rider, 5) dot(-1, -77, 5.2, rider) line({ 3, -64, 16, -56, 29, -56 }, rider, 2.8)
            if o.hat then oval(-1, -80, 12, 2.4, rider) rrect(-6, -88, 10, 8, 2.6, rider) end
        end
    end)
end
function F.flame(x, y, s, o)
    local f = math.sin((tonumber(var('time %S')) + x) * 2.3) * 1.6
    glow(x, y - 8 * s, 22 * s, 'FFB04A', 0.6)
    F.blob({ x - 6 * s, y, x - 6.5 * s, y - 7 * s, x + f * s * 0.5, y - 21 * s, x + 6.5 * s, y - 7 * s, x + 6 * s, y }, o or 'FF8A2A')
    F.blob({ x - 3 * s, y, x - 3 * s, y - 5 * s, x + f * s * 0.3, y - 12 * s, x + 3 * s, y - 5 * s, x + 3 * s, y }, 'FFE48A')
end
F.INNER = W - 2 * PAD
function F.theme(t) T = t end

---------------------------------------------------------------------------
-- Ana çizim
---------------------------------------------------------------------------
local CARDS = { header_card, system_card, net_card, disk_card, kernel_card, proc_card, weather_card, footer_card }
local proc_band = nil   -- süreç bölümünün pencere içindeki y aralığı
local GAP, GAP_MAX = 8, 22     -- bölümler arası boşluk; yer varsa panel yüksekliğini dolduracak kadar açılır

function conky_film()
    if conky_window == nil or conky_window.width < 10 then return end
    local ww, wh = conky_window.width, conky_window.height
    local cs = cairo_xlib_surface_create(conky_window.display, conky_window.drawable, conky_window.visual, ww, wh)
    cr = cairo_create(cs)

    local list, total = {}, 6
    for _, make in ipairs(CARDS) do
        local h, draw = make()
        if h then
            list[#list + 1] = { h = h, draw = draw, proc = make == proc_card }
            total = total + h + GAP
        end
    end
    local gap = math.max(GAP, math.min(GAP_MAX, GAP + (wh * W / ww - total) / #list))
    total = total + (gap - GAP) * #list
    -- sığmazsa (çok sayıda disk + kernel derlemesi) hafifçe küçült; dikeyde ortala
    local s = math.min(ww / W, wh / total)
    local top = (wh - total * s) / 2
    cairo_translate(cr, ww - W * s, top)
    cairo_scale(cr, s, s)
    shape(0, 0, W, total, T.radius or 8)
    cairo_clip(cr)

    T.paper(total)
    local y = 0
    for _, c in ipairs(list) do
        if c.proc then proc_band = { top + y * s, top + (y + c.h) * s } end
        c.draw(y)
        y = y + c.h + gap
    end
    if T.overlay then T.overlay(total) end

    cairo_destroy(cr)
    cairo_surface_destroy(cs)
    cr = nil
end

---------------------------------------------------------------------------
-- Fare: süreç bölümüne sol tık görev yöneticisini root olarak açar
-- (pkexec parola sorar) ya da açıksa öne getirir. İmleç bölümde ele dönüşür.
---------------------------------------------------------------------------
local TASKMGR = SETTINGS.taskmanager
local wid, hand_on = nil, false

local function find_wid()
    local p = io.popen("for w in $(xdotool search --class '^Conky$' 2>/dev/null); do " ..
        "eval $(xdotool getwindowgeometry --shell $w); echo \"$((WIDTH*HEIGHT)) $w\"; done | sort -n | tail -1")
    local out = p and p:read('*a') or ''
    if p then p:close() end
    return out:match('%d+ (%d+)')
end

local function set_hand(on)
    if on == hand_on then return end
    hand_on = on
    wid = wid or find_wid()
    if not wid then return end
    os.execute("python3 -I '" .. DIR .. "scripts/cursor.py' " .. wid .. (on and ' hand' or ' default') .. ' >/dev/null 2>&1 &')
end

local function over_procs(y)
    return y and proc_band and y >= proc_band[1] and y <= proc_band[2] or false
end

function conky_film_mouse(ev)
    if ev.type == 'mouse_move' or ev.type == 'mouse_enter' then
        set_hand(over_procs(ev.y))
        return false
    elseif ev.type == 'mouse_leave' then
        set_hand(false)
        return false
    end
    if ev.type ~= 'button_down' or (ev.button ~= 1 and ev.button ~= 'left') or not over_procs(ev.y) then return false end
    local env = "DISPLAY='" .. (os.getenv('DISPLAY') or ':0') .. "' XAUTHORITY='" ..
        (os.getenv('XAUTHORITY') or (os.getenv('HOME') .. '/.Xauthority')) .. "'"
    os.execute("(xdotool search --class '" .. TASKMGR .. "' windowactivate 2>/dev/null" ..
        " || setsid pkexec env " .. env .. " " .. TASKMGR .. ") >/dev/null 2>&1 &")
    return true
end
