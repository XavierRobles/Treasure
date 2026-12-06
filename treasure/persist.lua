---------------------------------------------------------------------------
-- Treasure · persist.lua
-- Safe loading and atomic replacement for serialized Lua tables.
---------------------------------------------------------------------------

local persist = {}

local function file_exists(path)
    local f = io.open(path, 'rb')
    if not f then return false end
    f:close()
    return true
end

local function load_one(path)
    local f = io.open(path, 'rb')
    if not f then return nil end
    local content = f:read('*a')
    f:close()

    local loader = loadstring(content)
    if not loader then return nil end
    if setfenv then
        setfenv(loader, {})
    end
    local ok, data = pcall(loader)
    if ok and type(data) == 'table' then
        return data
    end
    return nil
end

-- Keys starting with '_' are runtime-only.
function persist.dump_cfg(tbl, ind)
    ind = ind or ''
    local out = { '{\n' }
    for k, v in pairs(tbl) do
        if (type(k) ~= 'string' or k:sub(1, 1) ~= '_') and type(v) ~= 'function' then
            out[#out + 1] = ind .. '  [' ..
                    (type(k) == 'number' and k or string.format('%q', k)) .. '] = '
            if type(v) == 'table' then
                out[#out + 1] = persist.dump_cfg(v, ind .. '  ')
            elseif type(v) == 'string' then
                out[#out + 1] = string.format('%q', v)
            else
                out[#out + 1] = tostring(v)
            end
            out[#out + 1] = ',\n'
        end
    end
    out[#out + 1] = ind .. '}'
    return table.concat(out)
end

function persist.serialize(value, indent)
    indent = indent or 0
    local t = type(value)
    if t == 'nil' then return 'nil' end
    if t == 'number' or t == 'boolean' then return tostring(value) end
    if t == 'string' then return string.format('%q', value) end
    if t ~= 'table' then return 'nil' end
    local pad = string.rep(' ', indent)
    local child = string.rep(' ', indent + 4)
    local parts = { '{' }
    for k, v in pairs(value) do
        local key
        if type(k) == 'string' and k:match('^[%a_][%w_]*$') then
            key = k
        else
            key = '[' .. persist.serialize(k, 0) .. ']'
        end
        parts[#parts + 1] = ('\n%s%s = %s,'):format(child, key, persist.serialize(v, indent + 4))
    end
    parts[#parts + 1] = '\n' .. pad .. '}'
    return table.concat(parts)
end

function persist.load_table(path)
    return load_one(path) or load_one(path .. '.bak')
end

function persist.write_atomic(path, content)
    if not path or path == '' then return false, 'invalid path' end

    local tmp = path .. '.tmp'
    local bak = path .. '.bak'
    local f, err = io.open(tmp, 'wb')
    if not f then return false, err end

    local ok_write, write_err = f:write(content or '')
    local ok_close, close_err = f:close()
    if not ok_write or not ok_close then
        os.remove(tmp)
        return false, write_err or close_err or 'write failed'
    end

    os.remove(bak)
    local had_original = file_exists(path)
    if had_original then
        local ok_backup, backup_err = os.rename(path, bak)
        if not ok_backup then
            os.remove(tmp)
            return false, backup_err or 'backup failed'
        end
    end

    local ok_replace, replace_err = os.rename(tmp, path)
    if not ok_replace then
        if had_original then
            os.rename(bak, path)
        end
        os.remove(tmp)
        return false, replace_err or 'replace failed'
    end

    return true
end

return persist
