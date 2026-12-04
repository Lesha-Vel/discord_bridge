local discord_bridge = {}
discord_bridge.protocol_version = '0.0.16-dev'
discord_bridge.http = minetest.request_http_api()
local settings = minetest.settings

discord_bridge.game_startup_time = os.time()
discord_bridge.mod_storage = minetest.get_mod_storage()

-- Configuration
-- Bridge
discord_bridge.host = settings:get('discord_bridge.host') or '127.0.0.1'
discord_bridge.port = settings:get('discord_bridge.port') or 9692
discord_bridge.token = settings:get('discord_bridge.token') or ''
discord_bridge.channel_id_list = settings:get('discord_bridge.channel_id_list') or ''
discord_bridge.command_prefix = settings:get('discord_bridge.command_prefix') or '!'
discord_bridge.auto_logout_timeout = tonumber(settings:get('discord_bridge.auto_logout_timeout')) or 604800
discord_bridge.login_file = settings:get('discord_bridge.login_file') or 'discord_logins.txt'
discord_bridge.date = settings:get('discord_bridge.date') or '%m/%d/%Y %I:%M%p'
-- Options
discord_bridge.escape_formatting = settings:get_bool('discord_bridge.escape_formatting', true)
discord_bridge.mirror_chats = settings:get_bool('discord_bridge.mirror_chats', true)
discord_bridge.persistent_logins = settings:get_bool('discord_bridge.persistent_logins', true)
discord_bridge.send_every_3s = settings:get_bool('discord_bridge.send_every_3s', true)
discord_bridge.clean_invites = settings:get_bool('discord_bridge.clean_invites', true)
discord_bridge.use_nicknames = settings:get_bool('discord_bridge.use_nicknames', true)
-- Sent
discord_bridge.send_server_startup = settings:get_bool('discord_bridge.send_server_startup', true)
discord_bridge.send_server_shutdown = settings:get_bool('discord_bridge.send_server_shutdown', true)
discord_bridge.include_server_status_on_startup = settings:get_bool('discord_bridge.include_server_status_on_startup', true)
discord_bridge.include_server_status_on_shutdown = settings:get_bool('discord_bridge.include_server_status_on_shutdown', true)
discord_bridge.send_joins = settings:get_bool('discord_bridge.send_joins', true)
discord_bridge.send_last_login = settings:get_bool('discord_bridge.send_last_login', true)
discord_bridge.send_leaves = settings:get_bool('discord_bridge.send_leaves', true)
discord_bridge.send_welcomes = settings:get_bool('discord_bridge.send_welcomes', true)
discord_bridge.send_deaths = settings:get_bool('discord_bridge.send_deaths', true)
discord_bridge.send_backend_startups = settings:get_bool('discord_bridge.send_backend_startups', true)
discord_bridge.send_command_success = settings:get_bool('discord_bridge.send_command_success', true)
-- Allow
discord_bridge.allow_commands = settings:get_bool('discord_bridge.allow_commands', true)
discord_bridge.allow_logins = settings:get_bool('discord_bridge.allow_logins', true)
discord_bridge.allow_send_to_offline_players = settings:get_bool('discord_bridge.allow_send_to_offline_players', true)
discord_bridge.allow_whereis = settings:get_bool('discord_bridge.allow_whereis', true)
-- Embed
discord_bridge.use_embeds_on_cmd_fail = settings:get_bool('discord_bridge.use_embeds_on_cmd_fail', false)
discord_bridge.use_embeds_on_svc_cmd = settings:get_bool('discord_bridge.use_embeds_on_svc_cmd', true)
discord_bridge.use_embeds_on_login = settings:get_bool('discord_bridge.use_embeds_on_login', true)
discord_bridge.use_embeds_on_pwd_leak_srv_down = settings:get_bool('discord_bridge.use_embeds_on_pwd_leak_srv_down', true)
discord_bridge.use_embeds_on_joins_and_leaves = settings:get_bool('discord_bridge.use_embeds_on_joins_and_leaves', true)
discord_bridge.use_embeds_on_welcomes = settings:get_bool('discord_bridge.use_embeds_on_welcomes', true)
discord_bridge.use_embeds_on_deaths = settings:get_bool('discord_bridge.use_embeds_on_deaths', true)
discord_bridge.use_embeds_on_server_updates = settings:get_bool('discord_bridge.use_embeds_on_server_updates', true)
discord_bridge.use_embeds_on_dm_cmd = settings:get_bool('discord_bridge.use_embeds_on_dm_cmd', false)
-- Texts
discord_bridge.chat_message_format = settings:get('discord_bridge.chat_message_format') or '<%s@%s> %s'
discord_bridge.outgoing_message_format = settings:get('discord_bridge.outgoing_message_format') or '<**%s**>  %s'
discord_bridge.startup_text = settings:get('discord_bridge.startup_text') or '*** Server started!'
discord_bridge.shutdown_text = settings:get('discord_bridge.shutdown_text') or '*** Server shutting down...'
discord_bridge.join_text = settings:get('discord_bridge.join_text') or '\\*\\*\\* **%s** joined the game'
discord_bridge.last_login_text = settings:get('discord_bridge.last_login_text') or '\\*\\*\\* **%s** joined the game. Last login: %s'
discord_bridge.leave_text = settings:get('discord_bridge.leave_text') or '\\*\\*\\* **%s** left the game'
discord_bridge.welcome_text = settings:get('discord_bridge.welcome_text') or '\\*\\*\\* **%s** joined the game for the first time. Welcome!'
discord_bridge.death_text = settings:get('discord_bridge.death_text') or '\\*\\*\\* **%s** died'
-- Colors
discord_bridge.text_color = settings:get('discord_bridge.text_color') or '#ffffff'
discord_bridge.startup_color = settings:get('discord_bridge.startup_color') or '#5865f2'
discord_bridge.shutdown_color = settings:get('discord_bridge.shutdown_color') or 'NOT_SET'
discord_bridge.join_color = settings:get('discord_bridge.join_color') or '#57f287'
discord_bridge.leave_color = settings:get('discord_bridge.leave_color') or '#ed4245'
discord_bridge.welcome_color = settings:get('discord_bridge.welcome_color') or '#57f287'
discord_bridge.death_color = settings:get('discord_bridge.death_color') or 'NOT_SET'
discord_bridge.cmd_chat_send_player_color = settings:get('discord_bridge.cmd_chat_send_player_color') or 'NOT_SET'
discord_bridge.cmd_ret_value_color = settings:get('discord_bridge.cmd_ret_value_color') or 'NOT_SET'
discord_bridge.svc_dms_banned_color = settings:get('discord_bridge.svc_dms_banned_color') or '#ed4245'
discord_bridge.svc_dms_privs_color = settings:get('discord_bridge.svc_dms_privs_color') or '#ede442'
discord_bridge.svc_dms_cnf_color = settings:get('discord_bridge.svc_dms_cnf_color') or '#ed9d42'
discord_bridge.login_success_color = settings:get('discord_bridge.login_success_color') or '#57f287'
discord_bridge.login_fail_color = settings:get('discord_bridge.login_fail_color') or '#ed4245'
discord_bridge.coords_color = settings:get('discord_bridge.coords_color') or 'NOT_SET'
discord_bridge.not_logged_in_color = settings:get('discord_bridge.not_logged_in_color') or '#46e8e8'
discord_bridge.server_down_color = settings:get('discord_bridge.server_down_color') or '#ede442'
discord_bridge.password_leak_color = settings:get('discord_bridge.password_leak_color') or '#ed9d42'

discord_bridge.timeout = tonumber(settings:get('dedicated_server_step') or '0.09') * 30
discord_bridge.chatcommand_msg_time_threshold = tonumber(settings:get("chatcommand_msg_time_threshold")) or 0.1

discord_bridge.irc_enabled = minetest.get_modpath("irc")
discord_bridge.xban2_enabled = minetest.get_modpath("xban2")

discord_bridge.channel_id_list_table = {}

for _,v in ipairs(string.split(discord_bridge.channel_id_list, ',%s?', false, -1, true)) do
    table.insert(discord_bridge.channel_id_list_table, string.split(v, '%s*=%s*', false, 2, true))
end

assert(#discord_bridge.channel_id_list_table ~= 0, 'discord_bridge.channel_id_list is invalid')

if not discord_bridge.persistent_logins or not discord_bridge.mod_storage:contains('saved_logins') then
    discord_bridge.mod_storage:set_string('saved_logins', '[]')
end

discord_bridge.server_config = {
    protocol_version = discord_bridge.protocol_version,
    token = discord_bridge.token,
    command_prefix = discord_bridge.command_prefix,
    channel_id_list = discord_bridge.channel_id_list_table,
    allow_commands = discord_bridge.allow_commands,
    allow_logins = discord_bridge.allow_logins,
    allow_whereis = discord_bridge.allow_whereis,
    use_nicknames = discord_bridge.use_nicknames,
    send_backend_startups = discord_bridge.send_backend_startups,
    use_embeds = discord_bridge.use_embeds_on_pwd_leak_srv_down,
    server_down_color = discord_bridge.server_down_color,
    password_leak_color = discord_bridge.password_leak_color,
    mirror_chats = discord_bridge.mirror_chats
}

-- user id -> playername
discord_bridge.authenticated_users = {}
-- playername -> user id
discord_bridge.authenticated_users_ids = {}
-- user id -> timestamp
discord_bridge.authenticated_users_timestamps = {}
-- user id -> {name, nick}
discord_bridge.authenticated_users_names = {}

-- load saved logins here
for _, v in ipairs(minetest.parse_json(discord_bridge.mod_storage:get_string('saved_logins'))) do
    discord_bridge.authenticated_users_ids[v.name] = v.id
    discord_bridge.authenticated_users[v.id] = v.name
    discord_bridge.authenticated_users_timestamps[v.id] = v.timestamp
    discord_bridge.authenticated_users_names[v.id] = v.names
end

discord_bridge.ready = false

assert(discord_bridge.token ~= '', 'token not set')

function discord_bridge.escape_message(str, always)
    str = minetest.strip_escapes(str)
    if discord_bridge.clean_invites then
        str = str:gsub("%S*discord%.gg%S*", ""):gsub("%S*discordapp%.com/invite%S*", "")
    end
    if not discord_bridge.escape_formatting and not always then return str end
    return (str:gsub("([_*~\\`%[%]()<>|])", "\\%1"):gsub("^#", "\\#"):gsub("\n#", "\n\\#"):gsub("(https?://)(/*[^ /])", "`%1`%2"))
end

if discord_bridge.allow_send_to_offline_players then
discord_bridge.old_msg_func = minetest.registered_chatcommands.msg.func
minetest.override_chatcommand('msg', {
    func = function(name, param)
        local target_player, message = param:match('^(%S+)%s(.+)$')
        if discord_bridge.authenticated_users_ids[target_player] then
            minetest.log('action', 'DM from ' .. name .. ' to a discord user ' .. target_player .. ': ' .. message)
            message = minetest.format_chat_message(name:gsub('_', '\\_'), discord_bridge.escape_message(message))
            local data = {
                type = 'DISCORD_DIRECT_MESSAGE',
                playername = target_player,
                id = discord_bridge.authenticated_users_ids[target_player],
                content = minetest.strip_escapes(message)
            }
            discord_bridge.http.fetch({
                url = discord_bridge.host .. ':' .. discord_bridge.port,
                timeout = discord_bridge.timeout,
                method = 'POST',
                data = minetest.write_json(data)
            }, discord_bridge.handle_response)
            if not minetest.get_player_by_name(target_player) then
                return true, 'DM sent to a discord user ' .. target_player .. ': ' .. message
            end
        end
        return discord_bridge.old_msg_func(name, param)
    end
})
end

discord_bridge.old_ban_func = minetest.registered_chatcommands.ban.func
minetest.override_chatcommand("ban", {
    func = function (name, param)
        local success, result = discord_bridge.old_ban_func(name, param)
        if success and discord_bridge.authenticated_users_ids[param] then
            discord_bridge.register_logout(discord_bridge.authenticated_users_ids[param])
        end
        return success, result
    end
})

if discord_bridge.xban2_enabled then
	discord_bridge.old_xban_func = minetest.registered_chatcommands.xban.func
	minetest.override_chatcommand("xban", {
        func = function (name, param)
            local success, result = discord_bridge.old_xban_func(name, param)
            if success then
                local player = param:match("^(%S+).+")
                if discord_bridge.authenticated_users_ids[player] then
                    discord_bridge.register_logout(discord_bridge.authenticated_users_ids[player])
                end
            end
            return success, result
        end
    })
	discord_bridge.old_xtempban_func = minetest.registered_chatcommands.xtempban.func
	minetest.override_chatcommand("xtempban", {
        func = function (name, param)
            local success, result = discord_bridge.old_xtempban_func(name, param)
            if success then
                local player = param:match("^(%S+).+")
                if discord_bridge.authenticated_users_ids[player] then
                    discord_bridge.register_logout(discord_bridge.authenticated_users_ids[player])
                end
            end
            return success, result
        end
    })
end

minetest.register_chatcommand("dc_send", {
    params = "<message>",
    description = "sends a chatmessage, works approximately as a transparent prefix, e.g. " ..
        "'/dc_send /me hello' or even '/dc_send /dc_send /dc_send /me hello' = '/me hello'",
    func = function(name, param)
        if not minetest.check_player_privs(name, 'shout') and param:sub(1,1) ~= "/" then
            return false, '-!- You don\'t have permission to shout.'
        end
        if not param:find("[^%s]") then
            return true
        end
        for _, v in ipairs(minetest.registered_on_chat_messages) do
            if v(name, param) then
                return true
            end
        end
        minetest.chat_send_all(minetest.format_chat_message(name, param))
        return true
    end
})

if discord_bridge.allow_whereis then
    minetest.register_chatcommand('dc_whereis', {
        params = '<player>',
        description = 'get player coordinates',
        func = function (_, param)
            if not minetest.is_valid_player_name(param) then
                return false, '-!- illigal player name'
            end
            local player = minetest.get_player_by_name(param)

            if player then
                local pos = player:get_pos()
                local posStr = 'player ' .. param .. ' is located at: ' ..
                math.round(pos.x) .. ', ' .. math.round(pos.y) .. ', ' .. math.round(pos.z)
                return true, posStr
            elseif discord_bridge.mod_storage:contains('_' .. param) then
                local pos = minetest.string_to_pos(discord_bridge.mod_storage:get_string('_' .. param))
                if pos then
                    local posStr = 'offline player ' .. param .. ' is located at: ' ..
                    math.round(pos.x) .. ', ' .. math.round(pos.y) .. ', ' .. math.round(pos.z)
                    return true, posStr
                else
                    return false, 'it seems like something went wrong, contact server staff.'
                end
            else
                return false, 'Player ' .. param .. ' is not known.'
            end
        end
    })
end

minetest.register_chatcommand('dc_count', {
    description = 'get number of players in whereis database',
    privs = { server = true },
    func = function ()
        local players_count = 0
        for _,v in ipairs(discord_bridge.mod_storage:get_keys()) do
            if string.sub(v, 1, 1) == '_' then
                players_count = players_count + 1
            end
        end
        return true, 'players in database: ' .. players_count
    end
})

minetest.register_chatcommand("dc_kick", {
    params = "<message>",
    privs = { kick = true },
    description = "kick a user from discord",
    func = function(_, param)
        if discord_bridge.ready then
            if discord_bridge.authenticated_users_ids[param] then
                discord_bridge.register_logout(discord_bridge.authenticated_users_ids[param])
                return true, "kick was invoked for user: " .. param
            else
                return false, "user is not logged in: " .. param
            end
        else
            return false, "bridge isn't ready yet"
        end
    end
})

minetest.register_chatcommand("dc_logout_all", {
    privs = { kick = true },
    description = "log everyone out and clean the logins database",
    func = function ()
        discord_bridge.authenticated_users = {}
        discord_bridge.authenticated_users_ids = {}
        discord_bridge.authenticated_users_timestamps = {}
        discord_bridge.authenticated_users_names = {}
        discord_bridge.mod_storage:set_string("saved_logins", "[]")
        return true, "kicked everyone from Discord"
    end
})

minetest.register_chatcommand("dc_logins", {
    description = "lists users logged in from discord",
    func = function ()
        local msg = 'logged in users: '
        local first = true
        for i, j in pairs(discord_bridge.authenticated_users) do
            local discord_name = discord_bridge.authenticated_users_names[i][discord_bridge.use_nicknames and "nick" or "name"]
            msg = msg .. (first and '' or ', ') .. j .. ' = ' .. discord_name
            first = false
        end
        if first then
            msg = 'there\'re no users currently logged in'
        end
        return true, msg
    end
})

if discord_bridge.allow_send_to_offline_players then
discord_bridge.old_get_server_status = minetest.get_server_status

minetest.get_server_status = function (name, joined)
    local original_status = discord_bridge.old_get_server_status(name, joined)
    if original_status == nil then return nil end

    local users_list = ''
    local match = string.find(original_status, '\n')

    local first = true
    for k in pairs(discord_bridge.authenticated_users_ids) do
        if first then
            users_list = users_list .. ' | discord: '
        end
        users_list = users_list .. (not first and ', ' or '') .. k
        first = false
    end

    if match == nil then
        return original_status .. users_list
    else
        return original_status:sub(1, match - 1) .. users_list .. original_status:sub(match)
    end
end
end

minetest.register_on_prejoinplayer(function (name)
    if name == 'discord_relay' then
        return 'this name is reserver for discord_bridge mod internal usage'
    end
end)

minetest.after(0, function ()
    minetest.remove_player('discord_relay')
    minetest.remove_player_auth('discord_relay')
end)

discord_bridge.msg_queue = ''

function discord_bridge.save_logins()
    if discord_bridge.persistent_logins then
        local logged_in_users = {}
        for i, v in pairs(discord_bridge.authenticated_users) do
            table.insert(logged_in_users, {
                id = i,
                name = v,
                timestamp = discord_bridge.authenticated_users_timestamps[i],
                names = discord_bridge.authenticated_users_names[i]
            })
        end
        local json = minetest.write_json(logged_in_users)
        if json == 'null' then
            json = '[]'
        end
        discord_bridge.mod_storage:set_string('saved_logins', json)
    end
end

function discord_bridge.register_logout(id)
    if discord_bridge.authenticated_users[id] then
        discord_bridge.authenticated_users_ids[discord_bridge.authenticated_users[id]] = nil
    end
    discord_bridge.authenticated_users[id] = nil
    discord_bridge.authenticated_users_timestamps[id] = nil
    discord_bridge.authenticated_users_names[id] = nil
    discord_bridge.save_logins()
end

function discord_bridge.handle_response(response)
    local data = response.data
    if data == '' or data == nil then return end
    if data == 'NO_SETUP' then
        discord_bridge.http.fetch_async({
            url = discord_bridge.host .. ':' .. discord_bridge.port .. '/setup',
            timeout = discord_bridge.timeout,
            method = 'POST',
            data = minetest.write_json(discord_bridge.server_config)
        })
        return
    end
    data = minetest.parse_json(response.data)
    if not data then return end
    if data.messages then
        for _, message in ipairs(data.messages) do
            if discord_bridge.clean_invites then
                message.content = message.content:gsub("%S*discord%.gg%S*", ""):gsub("%S*discordapp%.com/invite%S*", "")
            end
            local msg = (discord_bridge.chat_message_format):format(message.author, message.server, message.content)
            minetest.chat_send_all(minetest.colorize(discord_bridge.text_color, msg))
            if discord_bridge.irc_enabled then
                irc.say(msg)
            end
            minetest.log('action', '[Discord] Message: '..msg)
        end
    end
    if data.commands then
        local commands = minetest.registered_chatcommands
        for _, v in ipairs(data.commands) do
            repeat
            local actor_name = v.bypass_auth and 'discord_relay' or discord_bridge.authenticated_users[v.id]
            if not v.bypass_auth and not discord_bridge.authenticated_users[v.id] then
                if not discord_bridge.use_embeds_on_cmd_fail then
                    discord_bridge.send('⚠️ Not logged in.', nil, nil, nil, v.id)
                else
                    discord_bridge.send('Not logged in.', nil, discord_bridge.not_logged_in_color, nil, v.id)
                end
                break
            end
            local xban2_banned = nil
            if discord_bridge.xban2_enabled then
                local _, banned, record = xban.get_info(actor_name)
                xban2_banned = banned and record
            end
            if minetest.get_ban_description(actor_name) ~= '' or xban2_banned then
                if not discord_bridge.use_embeds_on_cmd_fail then
                    discord_bridge.send('⚠️ You cannot run commands because you are banned.', v.context)
                else
                    discord_bridge.send('You cannot run commands because you are banned.', v.context, discord_bridge.svc_dms_banned_color)
                end
                break
            end
            minetest.log("verbose", "Handling in-game command from Discord " .. v.command .. " with params " .. v.params or "")
            local do_break
            for _, w in ipairs(minetest.registered_on_chatcommands) do
                if w(actor_name, v.command, v.params or "") then
                    do_break = true
                end
            end
            if do_break then break end
            if commands[v.command] then
                -- Check player privileges
                local required_privs = commands[v.command].privs or {}
                local privs_check_success, missing_privs = minetest.check_player_privs(actor_name, required_privs)
                if not privs_check_success then
                    if not discord_bridge.use_embeds_on_cmd_fail then
                        discord_bridge.send('⚠️ Insufficient privileges, missing: ' .. table.concat(missing_privs, ", "), v.context)
                    else
                        discord_bridge.send('Insufficient privileges, missing: ' .. table.concat(missing_privs, ", "), v.context, discord_bridge.svc_dms_privs_color)
                    end
                    break
                end
                local old_chat_send_player = minetest.chat_send_player
                minetest.chat_send_player = function(name, message)
                    old_chat_send_player(name, message)
                    if name == actor_name then
                        message = discord_bridge.escape_message(message, true)
                        if not discord_bridge.use_embeds_on_dm_cmd then
                            discord_bridge.send(message, v.context)
                        else
                            discord_bridge.send(nil, v.context, discord_bridge.cmd_chat_send_player_color, message)
                        end
                    end
                end
                local begin_time = os.clock()
                local success, ret_val = commands[v.command].func(actor_name, v.params or '')
                local elapsed = os.clock() - begin_time
                if ret_val ~= nil or success ~= false then
                    local ret_val_empty = false
                    if ret_val == nil then
                        ret_val = ""
                        ret_val_empty = true
                    end
                    ret_val = discord_bridge.escape_message(ret_val, true)
                    if v.type == 'status' then
                        if not discord_bridge.use_embeds_on_svc_cmd then
                            discord_bridge.send(ret_val, v.context)
                        else
                            discord_bridge.send(ret_val, v.context, discord_bridge.cmd_ret_value_color)
                        end
                    elseif v.type == 'whereis' then
                        if not discord_bridge.use_embeds_on_svc_cmd then
                            discord_bridge.send(ret_val, v.context)
                        else
                            discord_bridge.send(ret_val, v.context, discord_bridge.coords_color)
                        end
                    elseif v.type == "logins" then
                        if not discord_bridge.use_embeds_on_svc_cmd then
                            discord_bridge.send(ret_val, v.context)
                        else
                            discord_bridge.send(ret_val, v.context, 'NOT_SET')
                        end
                    else
                        if elapsed >= discord_bridge.chatcommand_msg_time_threshold then
                            if ret_val_empty then
                                ret_val = string.format("Command execution took %.5f s", elapsed)
                            else
                                ret_val = ret_val .. string.format(" (%.5f s)", elapsed)
                            end
                        end
                        if ret_val ~= "" then
                            if discord_bridge.send_command_success then
                                ret_val = (success ~= false and '✔️ ' or '❌ ') .. ret_val
                            end
                            if not discord_bridge.use_embeds_on_dm_cmd then
                                discord_bridge.send(ret_val, v.context)
                            else
                                discord_bridge.send(nil, v.context, discord_bridge.cmd_ret_value_color, ret_val)
                            end
                        end
                    end
                else
                    local chatcommand_help = "/" .. v.command
                    if commands[v.command].params and commands[v.command].params ~= "" then
                        chatcommand_help = chatcommand_help .. " " .. commands[v.command].params
                    end
                    if commands[v.command].description and commands[v.command].description ~= "" then
                        chatcommand_help = chatcommand_help .. ": " .. commands[v.command].description
                    end
                    chatcommand_help = discord_bridge.escape_message(chatcommand_help, true)
                    if not discord_bridge.use_embeds_on_cmd_fail then
                        discord_bridge.send("⚠️ Invalid command usage.\n" .. chatcommand_help, v.context)
                    else
                        discord_bridge.send("Invalid command usage.", v.context, discord_bridge.cmd_ret_value_color, chatcommand_help)
                    end
                end
                minetest.chat_send_player = old_chat_send_player
            else
                if not discord_bridge.use_embeds_on_cmd_fail then
                    discord_bridge.send(('⚠️ Command not found: `%s`'):format(v.command), v.context)
                else
                    discord_bridge.send(('Command not found: `%s`'):format(v.command), v.context, discord_bridge.svc_dms_cnf_color)
                end
            end
            until true
        end
    end
    if data.logins then
        local auth = minetest.get_auth_handler()
        for _, v in ipairs(data.logins) do
            local authdata = auth.get_auth(v.username)
            local result = false
            if authdata then
                result = minetest.check_password_entry(v.username, authdata.password, v.password)
            end
            local banned = minetest.get_ban_description(v.username) ~= ''
            if discord_bridge.xban2_enabled then
                local _, xbanned, record = xban.get_info(v.username)
                banned = banned or (xbanned and record)
            end
            if result and not banned then
                if discord_bridge.authenticated_users_ids[v.username] then
                    discord_bridge.authenticated_users[discord_bridge.authenticated_users_ids[v.username]] = nil
                    discord_bridge.authenticated_users_names[discord_bridge.authenticated_users_ids[v.username]] = nil
                    discord_bridge.authenticated_users_timestamps[discord_bridge.authenticated_users_ids[v.username]] = nil
                    discord_bridge.authenticated_users_ids[v.user_id] = nil
                end
                if discord_bridge.authenticated_users[v.user_id] then
                    discord_bridge.authenticated_users_ids[discord_bridge.authenticated_users[v.user_id]] = nil
                end
                discord_bridge.authenticated_users_ids[v.username] = v.user_id
                discord_bridge.authenticated_users[v.user_id] = v.username
                discord_bridge.authenticated_users_timestamps[v.user_id] = os.time()
                discord_bridge.authenticated_users_names[v.user_id] = {name = v.dc_name, nick = v.dc_nick}
                discord_bridge.save_logins()
                if not discord_bridge.use_embeds_on_login then
                    discord_bridge.send('🟢 Login successful.', nil, nil, nil, v.user_id)
                else
                    discord_bridge.send('Login successful.', nil, discord_bridge.login_success_color, nil, v.user_id)
                end
            elseif result then
                if not discord_bridge.use_embeds_on_login then
                    discord_bridge.send('⚠️ You are banned.', v.context, nil, nil, v.user_id)
                else
                    discord_bridge.send('You are banned.', v.context, discord_bridge.svc_dms_banned_color, nil, v.user_id)
                end
            else
                if not discord_bridge.use_embeds_on_login then
                    discord_bridge.send('🔴 Login failed.', nil, nil, nil, v.user_id)
                else
                    discord_bridge.send('Login failed.', nil, discord_bridge.login_fail_color, nil, v.user_id)
                end
            end
            minetest.log('action', 'Discord login: ' .. v.user_id .. ':' .. v.dc_name .. ':' .. v.dc_nick ..
                ':' .. v.username .. ':' .. (result and (banned and "banned" or "success") or "failed"))
            if discord_bridge.login_file ~= '' then
                local f, err = io.open(minetest.get_worldpath() .. '/' .. discord_bridge.login_file, 'a')
                if f then
                    f:write(v.user_id .. ':' .. v.dc_name .. ':' .. v.dc_nick .. ':' .. v.username .. ':' ..
                        os.date('!%Y-%m-%dT%H:%M:%SZ') .. ':' .. (result and (banned and "banned" or "success") or "failed") .. '\n')
                    f:close()
                else
                    minetest.log("error", "login file write failed: " .. tostring(err))
                end
            end
        end
    end
    if data.service_commands then
        for _, v in ipairs(data.service_commands) do
            if v.cmd == 'whoami' then
                if discord_bridge.authenticated_users[v.author_id] then
                    local name = discord_bridge.authenticated_users[v.author_id]:gsub('_', '\\_')
                    if discord_bridge.auto_logout_timeout > 0 then
                        local remaining_time_str = os.date(discord_bridge.date, discord_bridge.authenticated_users_timestamps[v.author_id] + discord_bridge.auto_logout_timeout)
                        if not discord_bridge.use_embeds_on_svc_cmd then
                            discord_bridge.send("your ingame name is: " .. name .. "\nwill logout at: " .. remaining_time_str, v.context)
                        else
                            discord_bridge.send("your ingame name is: " .. name, v.context, "NOT_SET", "will logout at: " .. remaining_time_str)
                        end
                    else
                        if not discord_bridge.use_embeds_on_svc_cmd then
                            discord_bridge.send("your ingame name is: " .. name, v.context)
                        else
                            discord_bridge.send("your ingame name is: " .. name, v.context, "NOT_SET")
                        end
                    end
                else
                    if not discord_bridge.use_embeds_on_svc_cmd then
                        discord_bridge.send('Not logged in.', v.context)
                    else
                        discord_bridge.send('Not logged in.', v.context, discord_bridge.not_logged_in_color)
                    end
                end
            end
            if v.cmd == 'logout' then
                if v.send_dm then
                    if not discord_bridge.use_embeds_on_login then
                        discord_bridge.send('logout was invoked', v.context, nil, nil, v.author_id)
                    else
                        discord_bridge.send('logout was invoked', v.context, 'NOT_SET', nil, v.author_id)
                    end
                end
                discord_bridge.register_logout(v.author_id)
            end
        end
    end
end

function discord_bridge.send(message, id, embed_color, embed_description, userid)
    local data = {
        type = 'DISCORD_RELAY_MESSAGE'
    }
    if message then
        data.content = message
    else
        data.content = nil
    end
    if id then
        data.context = id
    end
    if embed_color then
        data.embed_color = embed_color
    end
    if embed_description then
        data.embed_description = embed_description
    end
    if userid then
        data.userid = userid
    end
    discord_bridge.http.fetch({
        url = discord_bridge.host .. ':' .. discord_bridge.port,
        timeout = discord_bridge.timeout,
        method = 'POST',
        data = minetest.write_json(data)
    }, discord_bridge.handle_response)
end

function discord_bridge.send_buffered(message)
    if discord_bridge.send_every_3s then
        if discord_bridge.msg_queue ~= '' then
            discord_bridge.msg_queue = discord_bridge.msg_queue .. '\n' .. message
        else
            discord_bridge.msg_queue = message
        end
    else
        discord_bridge.send(message)
    end
end

if discord_bridge.send_every_3s then
    discord_bridge.send_timer = 0
    minetest.register_globalstep(function (dtime)
        if not dtime then return end
        discord_bridge.send_timer = discord_bridge.send_timer + dtime
        if discord_bridge.msg_queue == '' or (discord_bridge.send_timer <= 3 and
            #discord_bridge.msg_queue < 2000 - math.min(tonumber(minetest.settings:get('chat_message_max_size')) or 500, 800))
            then return end
        discord_bridge.send(discord_bridge.msg_queue)
        discord_bridge.msg_queue = ''
        discord_bridge.send_timer = 0
    end)
end

function discord_bridge.main_loop()
minetest.log('verbose', 'discord_bridge.main_loop is invoked')
if discord_bridge.ready then return end
minetest.log('verbose', 'discord_bridge.main_loop is started')
discord_bridge.ready = true

minetest.register_on_chat_message(function(name, message)
    discord_bridge.send_buffered(discord_bridge.outgoing_message_format:format(name:gsub("_", "\\_"), discord_bridge.escape_message(message)))
end)

discord_bridge.old_me_func = minetest.registered_chatcommands.me.func
minetest.override_chatcommand('me', {
    func = function(name, param)
        discord_bridge.send_buffered('\\* ' .. name:gsub("_", "\\_") .. ' ' .. discord_bridge.escape_message(param))
        return discord_bridge.old_me_func(name, param)
    end
})

if discord_bridge.send_joins then
    minetest.register_on_joinplayer(function(player, last_login)
        local name = player:get_player_name():gsub("_", "\\_")

        if last_login == nil and discord_bridge.send_welcomes then
            if not discord_bridge.use_embeds_on_welcomes then
                discord_bridge.send_buffered(discord_bridge.welcome_text:format(name))
            else
                discord_bridge.send(nil, nil, discord_bridge.welcome_color,
                    discord_bridge.welcome_text:format(name))
            end
        else
            if not discord_bridge.use_embeds_on_joins_and_leaves then
                discord_bridge.send_buffered(discord_bridge.send_last_login and
                    discord_bridge.last_login_text:format(name, os.date(discord_bridge.date, last_login)) or
                    discord_bridge.join_text:format(name))
            else
                discord_bridge.send(nil, nil, discord_bridge.join_color,
                    (discord_bridge.send_last_login and
                    discord_bridge.last_login_text:format(name, os.date(discord_bridge.date, last_login)) or
                    discord_bridge.join_text:format(name)))
            end
        end
    end)
end

if discord_bridge.send_leaves then
    minetest.register_on_leaveplayer(function(player)
        local name = player:get_player_name():gsub("_", "\\_")

        if not discord_bridge.use_embeds_on_joins_and_leaves then
            discord_bridge.send_buffered(discord_bridge.leave_text:format(name))
        else
            discord_bridge.send(nil, nil, discord_bridge.leave_color, discord_bridge.leave_text:format(name))
        end

    end)
end

if discord_bridge.send_deaths then
    minetest.register_on_dieplayer(function(player)
        local name = player:get_player_name():gsub("_", "\\_")

        if not discord_bridge.use_embeds_on_deaths then
            discord_bridge.send_buffered(discord_bridge.death_text:format(name))
        else
            discord_bridge.send(nil, nil, discord_bridge.death_color, discord_bridge.death_text:format(name))
        end

    end)
end

discord_bridge.timer = 0
discord_bridge.stale_logout_timer = 20
discord_bridge.ongoing = nil
minetest.register_globalstep(function(dtime)
    if not dtime then return end
    discord_bridge.timer = discord_bridge.timer + dtime
    discord_bridge.stale_logout_timer = discord_bridge.stale_logout_timer + dtime
    if discord_bridge.allow_logins and discord_bridge.auto_logout_timeout > 0 and discord_bridge.stale_logout_timer > 15 then
        local logout_ids = {}
        for i, v in pairs(discord_bridge.authenticated_users_timestamps) do
            if os.time() - v > discord_bridge.auto_logout_timeout then
                table.insert(logout_ids, i)
            end
        end
        for _, v in ipairs(logout_ids) do
            discord_bridge.register_logout(v)
        end
        discord_bridge.stale_logout_timer = 0
    end
    if discord_bridge.timer > 0.2 then
        if not discord_bridge.ongoing then
            discord_bridge.ongoing = discord_bridge.http.fetch_async({
                url = discord_bridge.host .. ':' .. discord_bridge.port,
                timeout = discord_bridge.timeout,
            })
        else
            local res = discord_bridge.http.fetch_async_get(discord_bridge.ongoing)
            if res.completed == true then
                discord_bridge.handle_response(res)
                discord_bridge.ongoing = discord_bridge.http.fetch_async({
                    url = discord_bridge.host .. ':' .. discord_bridge.port,
                    timeout = discord_bridge.timeout,
                })
            end
        end
        discord_bridge.timer = 0
    end
end)

minetest.register_on_shutdown(function()
    if discord_bridge.send_server_shutdown then
        if discord_bridge.use_embeds_on_server_updates then
            discord_bridge.send(discord_bridge.shutdown_text, nil, discord_bridge.shutdown_color,
                (discord_bridge.include_server_status_on_shutdown and discord_bridge.escape_message(minetest.get_server_status(), true) or nil))
        else
            discord_bridge.send(discord_bridge.shutdown_text ..
                (discord_bridge.include_server_status_on_shutdown and " - " .. discord_bridge.escape_message(minetest.get_server_status(), true) or ""))
        end
    end
end)

if discord_bridge.irc_enabled then
    discord_bridge.old_irc_sendLocal = irc.sendLocal
    function irc.sendLocal(msg)
        discord_bridge.old_irc_sendLocal(msg)
        discord_bridge.send_buffered(discord_bridge.escape_message(msg))
    end
end

if discord_bridge.send_server_startup and os.time() - discord_bridge.game_startup_time < 15 then
    -- some delay to prevent startup message drop
    minetest.after(0, function ()
        if discord_bridge.use_embeds_on_server_updates then
            discord_bridge.send(discord_bridge.startup_text, nil, discord_bridge.startup_color,
                (discord_bridge.include_server_status_on_startup and discord_bridge.escape_message(minetest.get_server_status(), true) or nil))
        else
            discord_bridge.send(discord_bridge.startup_text ..
                (discord_bridge.include_server_status_on_startup and " - " .. discord_bridge.escape_message(minetest.get_server_status(), true) or ""))
        end
    end)
end
end

minetest.register_on_leaveplayer(function (player)
    local pos_str = minetest.pos_to_string(player:get_pos())
    discord_bridge.mod_storage:set_string('_' .. player:get_player_name(), pos_str)
end)

minetest.register_on_shutdown(function()
    for _, v in ipairs(minetest.get_connected_players()) do
        local pos_str = minetest.pos_to_string(v:get_pos())
        discord_bridge.mod_storage:set_string('_' .. v:get_player_name(), pos_str)
    end
end)

discord_bridge.setup_completed = false
discord_bridge.setup_ongoing = nil
discord_bridge.setup_timer = 0
discord_bridge.setup_failed_attemps = 0
minetest.register_globalstep(function(dtime)
    if discord_bridge.setup_completed then return end
    if not dtime then return end
    if discord_bridge.setup_failed_attemps > 30 then
        discord_bridge.setup_timer = discord_bridge.setup_timer + dtime
        if discord_bridge.setup_timer < 1 then return end
        discord_bridge.setup_timer = 0
    end
    discord_bridge.setup_failed_attemps = discord_bridge.setup_failed_attemps + 1

    if not discord_bridge.setup_ongoing then
        discord_bridge.setup_ongoing = discord_bridge.http.fetch_async({
            url = discord_bridge.host .. ':' .. discord_bridge.port .. '/setup',
            timeout = discord_bridge.timeout,
            method = 'POST',
            data = minetest.write_json(discord_bridge.server_config)
        })
    else
        local res = discord_bridge.http.fetch_async_get(discord_bridge.setup_ongoing)

        if res.completed == true then
            if res.data ~= '' and res.data ~= nil then
                local data = minetest.parse_json(res.data)
                if type(data) == 'table' and data.status == 'SUCCESS' then
                    if data.running then
                        -- Register the callbacks after other mods load so that anything
                        -- that overrides chat will work correctly
                        minetest.after(0, discord_bridge.main_loop)
                    else
                        local function start_main_loop()
                            discord_bridge.http.fetch({
                                url = discord_bridge.host .. ':' .. discord_bridge.port,
                                timeout = discord_bridge.timeout
                            }, function (response)
                                if response.succeeded then
                                    discord_bridge.main_loop()
                                end
                            end)
                        end
                        minetest.after(0.18, start_main_loop)
                    end
                    discord_bridge.setup_completed = true
                    return
                elseif type(data) == 'table' and data.status == 'VERSION_MISMATCH' then
                    error("discord_bridge VERSION MISMATCH! expected " .. discord_bridge.protocol_version .. " got " .. data.ver)
                end
            end
            discord_bridge.setup_ongoing = discord_bridge.http.fetch_async({
                url = discord_bridge.host .. ':' .. discord_bridge.port .. '/setup',
                timeout = discord_bridge.timeout,
                method = 'POST',
                data = minetest.write_json(discord_bridge.server_config)
            })
        end
    end
end)
