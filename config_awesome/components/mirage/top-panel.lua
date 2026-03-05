--      ████████╗ ██████╗ ██████╗     ██████╗  █████╗ ███╗   ██╗███████╗██╗
--      ╚══██╔══╝██╔═══██╗██╔══██╗    ██╔══██╗██╔══██╗████╗  ██║██╔════╝██║
--         ██║   ██║   ██║██████╔╝    ██████╔╝███████║██╔██╗ ██║█████╗  ██║
--         ██║   ██║   ██║██╔═══╝     ██╔═══╝ ██╔══██║██║╚██╗██║██╔══╝  ██║
--         ██║   ╚██████╔╝██║         ██║     ██║  ██║██║ ╚████║███████╗███████╗
--         ╚═╝    ╚═════╝ ╚═╝         ╚═╝     ╚═╝  ╚═╝╚═╝  ╚═══╝╚══════╝╚══════╝

-- ===================================================================
-- Initialization
-- ===================================================================


-- local awful = require("awful")
-- local beautiful = require("beautiful")
-- local wibox = require("wibox")
-- local gears = require("gears")
--
-- local dpi = beautiful.xresources.apply_dpi
--
-- -- define module table
-- local top_panel = {}
--
--
-- -- ===================================================================
-- -- Bar Creation
-- -- ===================================================================
--
-- local panel_shape = function(cr, width, height)
--    gears.shape.partially_rounded_rect(cr, width, height, true, true, true, true, 25)
-- end
--
-- top_panel.create = function(s)
--    local panel = wibox({
--       screen = s,
--       position = "bottom",
--       ontop = true,
--       visible = true,
--       height = beautiful.top_panel_height + 2,
--       width = 250 + 2,
--       bg = beautiful.bg_dark,
--       type = "dock",
--       shape = panel_shape,
--       border_width = 4,
--       border_color = beautiful.bg_normal
--    })
--
--    -- awful.placement.top_right(panel)
--
--    awful.placement.top_right(panel, {
--       margins = { top = 30, right = 30 }
--    })
--
--    -- panel:struts({
--    --    top = beautiful.top_panel_height + 10
--    -- })
--
--    panel:setup {
--       expand = "inside",
--       layout = wibox.layout.align.horizontal,
--       nil,
--       wibox.layout.margin(require("widgets.calendar").create(s), 10, 5, 5, 5),
--       {
--          layout = wibox.layout.fixed.horizontal,
--          wibox.layout.margin(wibox.widget.systray(), dpi(5), dpi(5), dpi(5), dpi(5)),
--          require("widgets.bluetooth"),
--          require("widgets.network")(),
--          require("widgets.battery")
--       }
--    }
--
--    local panel_bg = wibox({
--       screen = s,
--       position = "top",
--       ontop = false,
--       height = beautiful.top_panel_height,
--       width = s.geometry.width,
--       bg = beautiful.bg_dark,
--       visible = false
--    })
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
--    local function toggle_maximize_top_panel(is_maximized)
--       if s == awful.screen.focused() then
--          if is_maximized then
--             panel_bg.visible = true
--          else
--             panel_bg.visible = false
--          end
--       end
--    end
--
--    -- maximize if a client is maximized
--    client.connect_signal("property::maximized", function(c)
--       toggle_maximize_top_panel(c.maximized)
--    end)
--
--    client.connect_signal("manage", function(c)
--       if awful.tag.getproperty(c.first_tag, "layout") == awful.layout.suit.max then
--          toggle_maximize_top_panel(true)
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
--          toggle_maximize_top_panel(false)
--
--          -- if tag was maximized
--       elseif awful.tag.getproperty(t, "layout") == awful.layout.suit.max then
--          -- check if any clients are open (and therefore maximized)
--          for _ in pairs(t:clients()) do
--             return
--          end
--          toggle_maximize_top_panel(false)
--       end
--    end)
--
--    -- maximize if layout is maximized and a client is in the layout
--    tag.connect_signal("property::layout", function(t)
--       -- check if layout is maximized
--       if (awful.tag.getproperty(t, "layout") == awful.layout.suit.max) then
--          -- check if clients are open
--          for _ in pairs(t:clients()) do
--             toggle_maximize_top_panel(true)
--             return
--          end
--          toggle_maximize_top_panel(false)
--       else
--          toggle_maximize_top_panel(false)
--       end
--    end)
--
--    -- maximize if a tag is swapped to with a maximized client
--    tag.connect_signal("property::selected", function(t)
--       -- check if layout is maximized
--       if (awful.tag.getproperty(t, "layout") == awful.layout.suit.max) then
--          -- check if clients are open
--          for _ in pairs(t:clients()) do
--             toggle_maximize_top_panel(true)
--             return
--          end
--          toggle_maximize_top_panel(false)
--       else
--          -- check if any clients that are open are maximized
--          for _, c in pairs(t:clients()) do
--             if c.maximized then
--                toggle_maximize_top_panel(true)
--                return
--             end
--          end
--          toggle_maximize_top_panel(false)
--       end
--    end)
-- end
--
-- return top_panel

local awful = require("awful")
local beautiful = require("beautiful")
local wibox = require("wibox")
local gears = require("gears")

local dpi = beautiful.xresources.apply_dpi

local top_panel = {}

local panel_shape = function(cr, width, height)
   gears.shape.partially_rounded_rect(cr, width, height, true, true, true, true, 25)
end

top_panel.create = function(s)
   local left_border = dpi(25)
   local other_border = dpi(4)

   local panel = wibox({
      screen = s,
      ontop = true,
      visible = true,
      height = beautiful.top_panel_height + (other_border * 2),
      width = 250 + left_border + other_border,
      bg = beautiful.bg_normal,
      type = "dock",
      shape = panel_shape
   })

   awful.placement.top_right(panel, {
      margins = { top = 30, right = 30 }
   })

   panel:setup {
      {
         {
            expand = "inside",
            layout = wibox.layout.align.horizontal,
            nil,
            wibox.layout.margin(require("widgets.calendar").create(s), 10, 5, 5, 5),
            {
               layout = wibox.layout.fixed.horizontal,
               wibox.layout.margin(wibox.widget.systray(), dpi(5), dpi(5), dpi(5), dpi(5)),
               require("widgets.bluetooth"),
               require("widgets.network")(),
               require("widgets.battery")
            }
         },
         bg     = beautiful.bg_dark,
         widget = wibox.container.background,
         shape  = panel_shape
      },
      left   = left_border,
      right  = other_border,
      top    = other_border,
      bottom = other_border,
      widget = wibox.container.margin
   }

   local panel_bg = wibox({
      screen = s,
      position = "top",
      ontop = false,
      height = beautiful.top_panel_height,
      width = s.geometry.width,
      bg = beautiful.bg_dark,
      visible = false
   })

   local function change_panel_visibility(client)
      if client.screen == s then
         panel.ontop = not client.fullscreen
      end
   end

   client.connect_signal("property::fullscreen", change_panel_visibility)
   client.connect_signal("focus", change_panel_visibility)

   local function toggle_maximize_top_panel(is_maximized)
      if s == awful.screen.focused() then
         panel_bg.visible = is_maximized
      end
   end

   client.connect_signal("property::maximized", function(c)
      toggle_maximize_top_panel(c.maximized)
   end)

   client.connect_signal("manage", function(c)
      if awful.tag.getproperty(c.first_tag, "layout") == awful.layout.suit.max then
         toggle_maximize_top_panel(true)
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
         toggle_maximize_top_panel(false)
      elseif awful.tag.getproperty(t, "layout") == awful.layout.suit.max then
         for _ in pairs(t:clients()) do
            return
         end
         toggle_maximize_top_panel(false)
      end
   end)

   tag.connect_signal("property::layout", function(t)
      if awful.tag.getproperty(t, "layout") == awful.layout.suit.max then
         for _ in pairs(t:clients()) do
            toggle_maximize_top_panel(true)
            return
         end
         toggle_maximize_top_panel(false)
      else
         toggle_maximize_top_panel(false)
      end
   end)

   tag.connect_signal("property::selected", function(t)
      if awful.tag.getproperty(t, "layout") == awful.layout.suit.max then
         for _ in pairs(t:clients()) do
            toggle_maximize_top_panel(true)
            return
         end
         toggle_maximize_top_panel(false)
      else
         for _, c in pairs(t:clients()) do
            if c.maximized then
               toggle_maximize_top_panel(true)
               return
            end
         end
         toggle_maximize_top_panel(false)
      end
   end)
end

return top_panel
