--      ██╗     ███████╗███████╗████████╗    ██████╗  █████╗ ███╗   ██╗███████╗██╗
--      ██║     ██╔════╝██╔════╝╚══██╔══╝    ██╔══██╗██╔══██╗████╗  ██║██╔════╝██║
--      ██║     █████╗  █████╗     ██║       ██████╔╝███████║██╔██╗ ██║█████╗  ██║
--      ██║     ██╔══╝  ██╔══╝     ██║       ██╔═══╝ ██╔══██║██║╚██╗██║██╔══╝  ██║
--      ███████╗███████╗██║        ██║       ██║     ██║  ██║██║ ╚████║███████╗███████╗
--      ╚══════╝╚══════╝╚═╝        ╚═╝       ╚═╝     ╚═╝  ╚═╝╚═╝  ╚═══╝╚══════╝╚══════╝

-- ===================================================================
-- Initialization
-- ===================================================================


-- local beautiful = require("beautiful")
-- local wibox = require("wibox")
-- local dpi = beautiful.xresources.apply_dpi
-- local awful = require("awful")
-- local gears = require("gears")
--
-- local tag_list = require("widgets.tag-list")
-- local separator = require("widgets.horizontal-separator")
-- local folder = require("widgets.folder")
--
-- local home_dir = os.getenv("HOME")
--
-- -- define module table
-- local left_panel = {}
--
--
-- -- ===================================================================
-- -- Bar Creation
-- -- ===================================================================
--
--
-- left_panel.create = function(s)
--
--    local panel_shape = function(cr, width, height)
--       gears.shape.partially_rounded_rect(cr, width, height, false, true, true, false, 40)
--    end
--    local maximized_panel_shape = function(cr, width, height)
--       gears.shape.rectangle(cr, width, height)
--    end
--
--    panel = wibox({
--       screen = s,
--       position = "left",
--       height = s.geometry.height,
--       width = beautiful.left_panel_width,
--       ontop = true,
--       visible = true,
--       bg = beautiful.bg_dark,
--       type = 'dock',
--       shape = panel_shape
--    })
--
--    panel:struts({
--       left = beautiful.left_panel_width
--    })
--
--    panel:setup {
--       expand = "none",
--       layout = wibox.layout.align.vertical,
--       wibox.layout.margin(require("widgets.layout-box"), dpi(13), dpi(13), dpi(13), dpi(13)),
--       {
--          layout = wibox.layout.fixed.vertical,
--          wibox.layout.margin(tag_list.create(s), dpi(5), dpi(5), 0, 0)
--       },
--       nil
--    }
--
--
--    -- ===================================================================
--    -- Functionality
--    -- ===================================================================
--
--
--    -- hide panel when client is fullscreen
--    local function change_panel_visibility(client)
--       if client.screen == s then
--          panel.ontop = not client.fullscreen
--       end
--    end
--
--    -- connect panel visibility function to relevant signals
--    client.connect_signal("property::fullscreen", change_panel_visibility)
--    client.connect_signal("focus", change_panel_visibility)
--
--    -- maximize panel if client is maximized
--    local function toggle_maximize_left_panel(is_maximized)
--       if s == awful.screen.focused() then
--          if is_maximized then
--             panel.shape = maximized_panel_shape
--          else
--             panel.shape = panel_shape
--          end
--       end
--    end
--
--    -- maximize if a client is maximized
--    client.connect_signal("property::maximized", function(c)
--       toggle_maximize_left_panel(c.maximized)
--    end)
--
--    client.connect_signal("manage", function(c)
--       if awful.tag.getproperty(c.first_tag, "layout") == awful.layout.suit.max then
--          toggle_maximize_left_panel(true)
--       end
--    end)
--
--    -- unmaximize if a client is removed and there are no maximized clients left
--    client.connect_signal("unmanage", function(c)
--       local t = awful.screen.focused().selected_tag
--       -- if client was maximized
--       if c.maximized then
--          -- check if any clients that are open are maximized
--          for _, c in pairs(t:clients()) do
--             if c.maximized then
--                return
--             end
--          end
--          toggle_maximize_left_panel(false)
--
--       -- if tag was maximized
--       elseif awful.tag.getproperty(t, "layout") == awful.layout.suit.max then
--          -- check if any clients are open (and therefore maximized)
--          for _ in pairs(t:clients()) do
--             return
--          end
--          toggle_maximize_left_panel(false)
--       end
--    end)
--
--    -- maximize if layout is maximized and a client is in the layout
--    tag.connect_signal("property::layout", function(t)
--       -- check if layout is maximized
--       if (awful.tag.getproperty(t, "layout") == awful.layout.suit.max) then
--          -- check if clients are open
--          for _ in pairs(t:clients()) do
--             toggle_maximize_left_panel(true)
--             return
--          end
--          toggle_maximize_left_panel(false)
--       else
--          toggle_maximize_left_panel(false)
--       end
--    end)
--
--    -- maximize if a tag is swapped to with a maximized client
--    tag.connect_signal("property::selected", function(t)
--       -- check if layout is maximized
--       if (awful.tag.getproperty(t, "layout") == awful.layout.suit.max) then
--          -- check if clients are open
--          for _ in pairs(t:clients()) do
--             toggle_maximize_left_panel(true)
--             return
--          end
--          toggle_maximize_left_panel(false)
--       else
--          -- check if any clients that are open are maximized
--          for _, c in pairs(t:clients()) do
--             if c.maximized then
--                toggle_maximize_left_panel(true)
--                return
--             end
--          end
--          toggle_maximize_left_panel(false)
--       end
--    end)
--
-- end
--
-- return left_panel

local beautiful = require("beautiful")
local wibox = require("wibox")
local dpi = beautiful.xresources.apply_dpi
local awful = require("awful")
local gears = require("gears")

local tag_list = require("widgets.tag-list")

local left_panel = {}

local return_thing = {}

left_panel.create = function(s)
   local panel_shape = function(cr, width, height)
      gears.shape.partially_rounded_rect(cr, width, height, false, true, true, false, 40)
   end

   local maximized_panel_shape = function(cr, width, height)
      gears.shape.rectangle(cr, width, height)
   end

   local panel_width = beautiful.left_panel_width
   local hidden_x = -panel_width + dpi(2)
   local visible_x = 0

   local panel = wibox({
      screen = s,
      x = visible_x,
      y = 0,
      height = s.geometry.height,
      width = panel_width,
      ontop = true,
      visible = true,
      bg = beautiful.bg_dark,
      type = "dock",
      shape = panel_shape
   })

   panel:struts({ left = panel_width })

   panel:setup {
      expand = "none",
      layout = wibox.layout.align.vertical,
      wibox.layout.margin(require("widgets.layout-box"), dpi(13), dpi(13), dpi(13), dpi(13)),
      {
         layout = wibox.layout.fixed.vertical,
         wibox.layout.margin(tag_list.create(s), dpi(5), dpi(5), 0, 0)
      },
      nil
   }

   local anim = gears.timer({ timeout = 0.01 })
   local target_x = visible_x

   anim:connect_signal("timeout", function()
      if panel.x == target_x then
         anim:stop()
         if panel.x <= hidden_x + 1 then
            panel:struts({ left = 0 })
         else
            panel:struts({ left = panel_width })
         end
         return
      end

      local step = math.max(1, math.floor(math.abs(panel.x - target_x) / 5))

      if panel.x < target_x then
         panel.x = math.min(panel.x + step, target_x)
      else
         panel.x = math.max(panel.x - step, target_x)
      end
   end)

   local function hide_panel()
      target_x = hidden_x
      anim:again()
   end

   local hide_timer = gears.timer({
      timeout = 3, -- seconds before auto-hide
      single_shot = true,
      autostart = false,
      callback = function()
         hide_panel()
      end
   })

   local function show_panel()
      target_x = visible_x
      panel.visible = true
      anim:again()
      hide_timer:stop()
      hide_timer:start()
   end

   hide_timer:stop()
   hide_timer:start()

   return_thing.show = show_panel
   return_thing.hide = hide_panel
   return_thing.timer = hide_timer

   panel:connect_signal("mouse::enter", show_panel)
   panel:connect_signal("mouse::leave", hide_panel)

   awful.mouse.append_global_mousebinding({
      modifiers = {},
      button = 0,
      on_press = function()
         if mouse.coords().x <= 2 then
            show_panel()
         end
      end
   })

   local function change_panel_visibility(client)
      if client.screen == s then
         panel.ontop = not client.fullscreen
      end
   end

   client.connect_signal("property::fullscreen", change_panel_visibility)
   client.connect_signal("focus", change_panel_visibility)

   local function toggle_maximize_left_panel(is_maximized)
      if s == awful.screen.focused() then
         if is_maximized then
            panel.shape = maximized_panel_shape
         else
            panel.shape = panel_shape
         end
      end
   end

   client.connect_signal("property::maximized", function(c)
      toggle_maximize_left_panel(c.maximized)
   end)

   client.connect_signal("manage", function(c)
      if awful.tag.getproperty(c.first_tag, "layout") == awful.layout.suit.max then
         toggle_maximize_left_panel(true)
      end
   end)

   client.connect_signal("unmanage", function(c)
      local t = awful.screen.focused().selected_tag
      if c.maximized then
         for _, c2 in pairs(t:clients()) do
            if c2.maximized then
               return
            end
         end
         toggle_maximize_left_panel(false)
      elseif awful.tag.getproperty(t, "layout") == awful.layout.suit.max then
         for _ in pairs(t:clients()) do
            return
         end
         toggle_maximize_left_panel(false)
      end
   end)

   tag.connect_signal("property::layout", function(t)
      if awful.tag.getproperty(t, "layout") == awful.layout.suit.max then
         for _ in pairs(t:clients()) do
            toggle_maximize_left_panel(true)
            return
         end
         toggle_maximize_left_panel(false)
      else
         toggle_maximize_left_panel(false)
      end
   end)

   tag.connect_signal("property::selected", function(t)
      if awful.tag.getproperty(t, "layout") == awful.layout.suit.max then
         for _ in pairs(t:clients()) do
            toggle_maximize_left_panel(true)
            return
         end
         toggle_maximize_left_panel(false)
      else
         for _, c in pairs(t:clients()) do
            if c.maximized then
               toggle_maximize_left_panel(true)
               return
            end
         end
         toggle_maximize_left_panel(false)
      end
   end)
end

return_thing[#return_thing + 1] = left_panel

return return_thing
