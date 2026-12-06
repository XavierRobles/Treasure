---------------------------------------------------------------------------
-- Treasure · store.lua · Waky
---------------------------------------------------------------------------

require('common')
local timeutil = require('timeutil')
local persist = require('persist')

local store = {}
local res = AshitaCore:GetResourceManager()
local root = ('%s\\config\\addons\\treasure\\sessions\\')
        :format(AshitaCore:GetInstallPath())
if not ashita.fs.exists(root) then
    ashita.fs.create_dir(root)
end

local SAVE_MIN_INTERVAL = 0.5
-- The TTL covers changes made outside the addon.
local LIST_CACHE_TTL = 30.0

local save_gate = setmetatable({}, { __mode = 'k' })
local pending_save = setmetatable({}, { __mode = 'k' })
local list_cache = {
    at = 0,
    files = nil,
    sorted_from = nil,
    filtered = {},
}

local function invalidate_list_cache()
    list_cache.at = 0
    list_cache.files = nil
    list_cache.sorted_from = nil
    list_cache.filtered = {}
end

local zone_tag = {
    [134] = 'Beauc', [135] = 'Xarcabard', [185] = 'Sandy', [186] = 'Bastok',
    [187] = 'Windy', [188] = 'Jeuno',
    -- Dreamland zones (Dynamis - <zone>)
    [39] = 'Valkurm', [40] = 'Buburimu', [41] = 'Qufim', [42] = 'Tavnazia',
    -- Dynamis-Divergence cities
    [294] = 'Sandy[D]', [295] = 'Bastok[D]', [296] = 'Windy[D]', [297] = 'Jeuno[D]',
}

local LIMBUS_PATH_FILE_TAG = {
    apollyon_west = 'Apollyon-NW',
    apollyon_east = 'Apollyon-NE',
    apollyon_south_west = 'Apollyon-SW',
    apollyon_south_east = 'Apollyon-SE',
    apollyon_central = 'Apollyon-Central',
    temenos_west = 'Temenos-West',
    temenos_east = 'Temenos-East',
    temenos_north = 'Temenos-North',
    temenos_central_1 = 'Temenos-Central1',
    temenos_central_2 = 'Temenos-Central2',
    temenos_central_3 = 'Temenos-Central3',
    temenos_central_4 = 'Temenos-Central4',
}

local function ztag(zid)
    if zone_tag[zid] then
        return zone_tag[zid]
    end

    local name = (res and res:GetString('zones.names', zid)) or ''
    if name ~= '' then
        -- Common forms: "Dynamis - Valkurm", "Dynamis - San d'Oria", "Dynamis - San d'Oria [D]"
        local part = name:match('^Dynamis%s*%-%s*(.+)$') or name:match('^Dynamis%s+(.+)$')
        if part and part ~= '' then
            local normalize = {
                ["San d'Oria"] = 'Sandy',
                ["Bastok"] = 'Bastok',
                ["Windurst"] = 'Windy',
                ["Jeuno"] = 'Jeuno',
                ["Beaucedine"] = 'Beauc',
                ["Beaucedine Glacier"] = 'Beauc',
                ["Xarcabard"] = 'Xarcabard',
            }
            return normalize[part] or part
        end
        return name
    end

    return tostring(zid)
end

local function normalize_event_id(event_id)
    local id = tostring(event_id or ''):lower()
    if id == '' then
        return 'dynamis'
    end
    return id
end

local function title_case(s)
    return tostring(s or ''):gsub("(%a)([%w_']*)", function(a, b)
        return a:upper() .. b:lower()
    end)
end

local function event_prefix(event_id)
    local id = normalize_event_id(event_id)
    if id == 'dynamis' then
        return 'Dynamis'
    end
    return title_case(id)
end

local function fname(event_id, zid, ts, pname, run_index, zone_override)
    local ev_id = normalize_event_id(event_id)
    local zone_name = tostring(zone_override or '')
    if zone_name == '' then
        zone_name = ztag(zid)
    end
    if ev_id == 'dynamis' then
        return ('%s - %s - %s - %s.lua')
                :format(event_prefix(ev_id), zone_name, os.date('%Y-%m-%d', ts), pname)
    end
    local run = tonumber(run_index) or 1
    if run < 1 then
        run = 1
    end
    return ('%s - %s - %s - Run %d - %s.lua')
            :format(event_prefix(ev_id), zone_name, os.date('%Y-%m-%d', ts), run, pname)
end

local function esc_lua_pattern(s)
    return tostring(s or ''):gsub('([%^%$%(%)%%%.%[%]%*%+%-%?])', '%%%1')
end

local function parse_filename_meta(filename)
    local f = tostring(filename or '')

    local ev, zone, date, run, player = f:match('^(.-)%s%-%s(.-)%s%-%s(%d%d%d%d%-%d%d%-%d%d)%s%-%s[Rr]un%s+(%d+)%s%-%s(.+)%.lua$')
    if ev and zone and date and run and player then
        return {
            event_prefix = ev,
            zone_tag = zone,
            date = date,
            run_index = tonumber(run) or 1,
            has_run = true,
            player = player,
        }
    end

    -- Legacy format: "<Event> - <zone> - <date> - <player>.lua"
    ev, zone, date, player = f:match('^(.-)%s%-%s(.-)%s%-%s(%d%d%d%d%-%d%d%-%d%d)%s%-%s(.+)%.lua$')
    if ev and zone and date and player then
        return {
            event_prefix = ev,
            zone_tag = zone,
            date = date,
            run_index = 1,
            has_run = false,
            player = player,
        }
    end

    return nil
end

local function scan_session_files()
    local now = timeutil.now()
    if list_cache.files and (now - (list_cache.at or 0) <= LIST_CACHE_TTL) then
        return list_cache.files
    end

    local files = {}
    local ok, names = pcall(ashita.fs.get_dir, root, '.*\\.lua', true)
    if ok and type(names) == 'table' then
        for _, name in ipairs(names) do
            if type(name) == 'string' and name:match('%.lua$') then
                files[#files + 1] = name
            end
        end
    elseif not ok then
        local p = io.popen('dir /b "' .. root:gsub('/', '\\') .. '"')
        if p then
            for line in p:lines() do
                if line:match('%.lua$') then
                    files[#files + 1] = line
                end
            end
            p:close()
        end
    end

    list_cache.files = files
    list_cache.at = now
    return files
end

local function matching_run_files(event_id, zid, pname, day)
    local out = {}
    local prefix = event_prefix(event_id)
    local tag1 = ztag(zid)
    local tag2 = tostring(zid)
    local pref_pat = '^' .. esc_lua_pattern(prefix) .. '%s%-%s'

    for _, file in ipairs(scan_session_files()) do
        if file:match(pref_pat) then
            local meta = parse_filename_meta(file)
            if meta and meta.date == day and meta.player == pname then
                local zone_ok = (meta.zone_tag == tag1) or (meta.zone_tag == tag2)
                if (not zone_ok) and event_id == 'limbus' then
                    local mz = tostring(meta.zone_tag or '')
                    if (tag1 ~= '' and mz:sub(1, #tag1 + 1) == (tag1 .. '-'))
                            or (tag2 ~= '' and mz:sub(1, #tag2 + 1) == (tag2 .. '-')) then
                        zone_ok = true
                    end
                end
                if zone_ok then
                    out[#out + 1] = {
                        name = file,
                        run_index = tonumber(meta.run_index) or 1,
                        has_run = (meta.has_run == true),
                    }
                end
            end
        end
    end

    local ev_id = normalize_event_id(event_id)
    if ev_id == 'dynamis' then
        table.sort(out, function(a, b)
            local ar = (a.has_run == true)
            local br = (b.has_run == true)
            if ar ~= br then
                -- Prefer canonical Dynamis filenames without "Run N".
                return (not ar) and br
            end
            return tostring(a.name) > tostring(b.name)
        end)
    else
        table.sort(out, function(a, b)
            local ra = tonumber(a.run_index) or 1
            local rb = tonumber(b.run_index) or 1
            if ra ~= rb then
                return ra > rb
            end
            return tostring(a.name) > tostring(b.name)
        end)
    end

    return out
end

local function dump_into(out, tbl, ind, seen)
    if seen[tbl] then
        error('cannot serialize cyclic session table')
    end
    seen[tbl] = true
    out[#out + 1] = '{\n'
    for k, v in pairs(tbl) do
        if k ~= 'pool_live' and type(v) ~= 'function' then
            if type(k) == 'number' then
                out[#out + 1] = ind .. '  [' .. k .. '] = '
            elseif type(k) == 'string' then
                out[#out + 1] = ind .. '  [' .. string.format('%q', k) .. '] = '
            else
                error('unsupported session key type: ' .. type(k))
            end
            if type(v) == 'table' then
                dump_into(out, v, ind .. '  ', seen)
            elseif type(v) == 'string' then
                out[#out + 1] = string.format('%q', v)
            elseif type(v) == 'number' or type(v) == 'boolean' or type(v) == 'nil' then
                out[#out + 1] = tostring(v)
            else
                error('unsupported session value type: ' .. type(v))
            end
            out[#out + 1] = ',\n'
        end
    end
    seen[tbl] = nil
    out[#out + 1] = ind .. '}'
end

local function dump(tbl)
    local out = {}
    dump_into(out, tbl, '', {})
    return table.concat(out)
end

-- Saves a session table to disk.
-- opts:
--   true / { force = true } => bypass debounce guard.
--   { min_interval = <seconds> } => custom debounce interval.
function store.save(sess, opts)
    if type(sess) ~= 'table' then
        return false
    end

    local force = false
    local min_interval = SAVE_MIN_INTERVAL
    local event_id_opt = nil
    if opts == true then
        force = true
    elseif type(opts) == 'table' then
        force = opts.force == true
        if tonumber(opts.min_interval) then
            min_interval = math.max(0, tonumber(opts.min_interval))
        end
        if type(opts.event_id) == 'string' then
            event_id_opt = opts.event_id
        end
    end

    local now = timeutil.now()
    local last = save_gate[sess] or 0
    if (not force) and ((now - last) < min_interval) then
        pending_save[sess] = { min_interval = min_interval, event_id = event_id_opt }
        return true
    end

    -- Get the current character name.
    local ent = GetPlayerEntity()
    local current_pname = ent and ent.Name
    local existing_meta = sess._filename and parse_filename_meta(sess._filename) or nil
    local pname
    if sess._filename and sess._filename ~= '' then
        pname = (existing_meta and existing_meta.player) or sess.player_name or current_pname
    else
        pname = current_pname or sess.player_name
    end
    pname = pname or 'UNKNOWN'
    if not pname or pname == '' or pname == "UNKNOWN" then
        -- print("[Treasure][store] Session not saved: player name is UNKNOWN")
        return false
    end
    if not sess.player_name or sess.player_name == '' then
        sess.player_name = pname
    end

    local sess_event_id = type(sess.event_id) == 'string' and sess.event_id ~= '' and sess.event_id or nil
    local ev_id = normalize_event_id(sess_event_id or event_id_opt)
    local filename
    local filename_was_new = not (sess._filename and sess._filename ~= '')
    if sess._filename and sess._filename ~= '' then
        filename = sess._filename
    elseif ev_id == 'dynamis' then
        -- Policy: one Dynamis file per day and zone; no Run suffix.
        sess.run_index = 1
        filename = fname(ev_id, sess.zone_id, tonumber(sess.start_time) or os.time(), pname, 1)
        sess._filename = filename
    else
        local day = os.date('%Y-%m-%d', tonumber(sess.start_time) or os.time())
        local run_idx = tonumber(sess.run_index)
        if not run_idx or run_idx < 1 then
            local used = {}
            for _, it in ipairs(matching_run_files(ev_id, sess.zone_id, pname, day)) do
                local idx = tonumber(it.run_index) or 1
                used[idx] = true
            end
            run_idx = 1
            while used[run_idx] do
                run_idx = run_idx + 1
            end
            sess.run_index = run_idx
        end
        local zone_part = nil
        if ev_id == 'limbus' then
            local pid = tostring(sess.limbus_path_id or '')
            local mapped = LIMBUS_PATH_FILE_TAG[pid]
            if mapped and mapped ~= '' then
                zone_part = mapped
            end
        end
        filename = fname(ev_id, sess.zone_id, sess.start_time, pname, run_idx, zone_part)
        sess._filename = filename
    end

    local ok_dump, serialized = pcall(dump, sess)
    if not ok_dump then
        return false
    end
    local ok_write = persist.write_atomic(root .. filename, 'return ' .. serialized .. '\n')
    if not ok_write then
        return false
    end

    save_gate[sess] = now
    pending_save[sess] = nil
    -- Updating an existing session does not change the directory contents.
    -- Keep the history list cache unless this save introduced a new file.
    if filename_was_new then
        invalidate_list_cache()
    end

    return true
end

function store.flush_pending()
    local now = timeutil.now()
    local due = nil
    for sess, opts in pairs(pending_save) do
        if (now - (save_gate[sess] or 0)) >= (tonumber(opts.min_interval) or SAVE_MIN_INTERVAL) then
            due = due or {}
            due[#due + 1] = sess
        end
    end
    for _, sess in ipairs(due or {}) do
        local opts = pending_save[sess]
        pending_save[sess] = nil
        store.save(sess, opts)
    end
end


function store.load(zid, opts)
    local ent = GetPlayerEntity()
    local pname = (ent and ent.Name)
    if not pname or pname == '' or pname == "UNKNOWN" then
        -- print("[Treasure][store] Session not loaded: player name is UNKNOWN")
        return nil
    end

    local ev_id = 'dynamis'
    if type(opts) == 'string' then
        ev_id = normalize_event_id(opts)
    elseif type(opts) == 'table' then
        if type(opts.event_id) == 'string' then
            ev_id = normalize_event_id(opts.event_id)
        end
    end

    local only_active = true
    if type(opts) == 'table' and opts.only_active ~= nil then
        only_active = (opts.only_active == true)
    end

    local today = os.date('%Y-%m-%d')
    local yesterday = os.date('%Y-%m-%d', os.time() - 86400)
    local candidates = matching_run_files(ev_id, zid, pname, today)
    for _, cand in ipairs(matching_run_files(ev_id, zid, pname, yesterday)) do
        candidates[#candidates + 1] = cand
    end
    if #candidates == 0 then
        return nil
    end

    for _, cand in ipairs(candidates) do
        local fullpath = root .. cand.name
        local sess = persist.load_table(fullpath)
        if type(sess) == 'table' then
            local can_use = ((not only_active) or (sess.ended ~= true))
            local meta = parse_filename_meta(cand.name)
            local is_today = meta and meta.date == today
            if only_active and ev_id == 'dynamis' and is_today then
                -- Policy: always resume today's Dynamis file for this zone/player.
                can_use = true
            end
            if not is_today then
                local age = os.time() - (tonumber(sess.start_time) or 0)
                can_use = can_use and age >= 0 and age <= (12 * 60 * 60)
            end

            if can_use then
                sess._filename = cand.name

                if not sess.event_id or sess.event_id == '' then
                    local meta = parse_filename_meta(cand.name)
                    local pref = meta and meta.event_prefix or cand.name:match('^(.-)%s%-%s')
                    sess.event_id = normalize_event_id(pref)
                end
                if not sess.player_name or sess.player_name == '' then
                    local meta = parse_filename_meta(cand.name)
                    sess.player_name = (meta and meta.player) or sess.player_name
                end
                if not sess.run_index then
                    local meta = parse_filename_meta(cand.name)
                    sess.run_index = (meta and meta.run_index) or cand.run_index or 1
                end

                return sess
            end
        end
    end

    return nil
end

-- Returns a list of saved session filenames.
-- opts:
--   { event_id = 'dynamis' | 'limbus' | ... }  -- optional filter
function store.list_sessions(opts)
    local filter_event = nil
    if type(opts) == 'string' then
        filter_event = normalize_event_id(opts)
    elseif type(opts) == 'table' and type(opts.event_id) == 'string' then
        filter_event = normalize_event_id(opts.event_id)
    end

    -- Callers must treat the cached list as read-only.
    local raw_files = scan_session_files()
    if list_cache.sorted_from ~= raw_files then
        list_cache.sorted_from = raw_files
        list_cache.filtered = {}
    end
    local cache_key = filter_event or ''
    if list_cache.filtered[cache_key] then
        return list_cache.filtered[cache_key]
    end

    local items = {}

    local function date_key(fname)
        local y, m, d = fname:match('%s%-%s(%d%d%d%d)%-(%d%d)%-(%d%d)%s%-%s')
        if not y then
            return 0
        end
        return (tonumber(y) or 0) * 10000 + (tonumber(m) or 0) * 100 + (tonumber(d) or 0)
    end

    local function run_key(fname)
        local meta = parse_filename_meta(fname)
        return (meta and tonumber(meta.run_index)) or 1
    end

    for _, line in ipairs(raw_files) do
        items[#items + 1] = { name = line, key = date_key(line), run = run_key(line) }
    end

    table.sort(items, function(a, b)
        if a.key ~= b.key then
            return a.key > b.key
        end
        if (a.run or 1) ~= (b.run or 1) then
            return (a.run or 1) > (b.run or 1)
        end
        return a.name < b.name
    end)

    local out = {}
    local want_prefix = filter_event and (event_prefix(filter_event) .. ' - ') or nil
    for i = 1, #items do
        local n = items[i].name
        if (not want_prefix) or n:sub(1, #want_prefix) == want_prefix then
            out[#out + 1] = n
        end
    end
    list_cache.filtered[cache_key] = out
    return out
end


-- Loads a session from a given filename.
function store.load_file(filename)
    if not filename or filename == '' then
        return nil
    end
    if filename:find('[\\/]', 1) or not filename:match('%.lua$') then
        return nil
    end
    local path = root .. filename
    local sess = persist.load_table(path)
    if type(sess) == 'table' then
        -- Filename convention:
        -- "<Event> - <zone_tag> - <YYYY-MM-DD> - Run <n> - <player>.lua"
        -- Legacy: "<Event> - <zone_tag> - <YYYY-MM-DD> - <player>.lua"
        sess._filename = filename
        local meta = parse_filename_meta(filename)
        if not sess.event_id or sess.event_id == '' then
            local pref = (meta and meta.event_prefix) or filename:match('^(.-)%s%-%s')
            sess.event_id = normalize_event_id(pref)
        end
        if not sess.player_name or sess.player_name == '' then
            sess.player_name = (meta and meta.player) or sess.player_name
        end
        if not sess.run_index then
            sess.run_index = (meta and meta.run_index) or 1
        end
        return sess
    end
    return nil
end

return store
