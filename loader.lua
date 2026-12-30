-- ============================================================
--   fnnguyen Hub  |  loader.lua
--   Người dùng chỉ cần chạy file này (1 dòng loadstring)
-- ============================================================

local HttpService = game:GetService("HttpService")

local BASE_URL = "https://raw.githubusercontent.com/intorbmn/InfinitalHUB/main/"

local requestId = HttpService:GenerateGUID(false)
-- ========== FETCH CONFIG ==========
local ok, configRaw = pcall(function()
    return game:HttpGet(BASE_URL .. "config.json?run=" .. requestId)
end)

if not ok then
    warn("[fnnguyen Hub] ❌ Không thể kết nối server. Kiểm tra lại URL hoặc kết nối mạng.")
    return
end

local ok2, config = pcall(function()
    return HttpService:JSONDecode(configRaw)
end)

if not ok2 or type(config) ~= "table" then
    warn("[fnnguyen Hub] ❌ config.json bị lỗi hoặc không đọc được.")
    return
end

-- ========== KILL SWITCH (tắt hub từ xa) ==========
if config.enabled == false then
    warn("[fnnguyen Hub] ⛔ Hub hiện đang tạm ngưng. Vui lòng thử lại sau.")
    if config.notice and config.notice ~= "" then
        warn("[fnnguyen Hub] 📢 " .. config.notice)
    end
    return
end

-- ========== IN THÔNG BÁO ==========
print(string.rep("─", 40))
print(string.format("  %s  v%s  by %s",
    config.hub_name  or "fnnguyen Hub",
    config.version   or "?",
    config.author    or "fnnguyen"))
if config.notice and config.notice ~= "" then
    print("  📢 " .. config.notice)
end
print(string.rep("─", 40))

-- ========== INJECT CONFIG VÀO GLOBAL ==========
-- hub_ui.lua sẽ đọc _G.HUB_CONFIG để biết BASE_URL và config
for _, entry in ipairs(config.games or {}) do
    if type(entry.script_url) == "string" and entry.script_url ~= "" then
        local sep = entry.script_url:find("?", 1, true) and "&" or "?"
        entry.script_url = entry.script_url .. sep .. "run=" .. requestId
    end
end
_G.HUB_CONFIG = {
    base_url   = BASE_URL,
    remote_cfg = config,
}

-- ========== LOAD HUB UI ==========
local ok3, uiRaw = pcall(function()
    return game:HttpGet(BASE_URL .. "hub_ui.lua?run=" .. requestId)
end)

if not ok3 then
    warn("[fnnguyen Hub] ❌ Không load được hub_ui.lua: " .. tostring(uiRaw))
    return
end

local fn, err = loadstring(uiRaw)
if not fn then
    warn("[fnnguyen Hub] ❌ Lỗi compile hub_ui.lua: " .. tostring(err))
    return
end

local ok4, err4 = pcall(fn)
if not ok4 then
    warn("[fnnguyen Hub] ❌ Lỗi runtime hub_ui.lua: " .. tostring(err4))
end
