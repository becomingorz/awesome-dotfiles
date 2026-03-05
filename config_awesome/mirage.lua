--      ███╗   ███╗██╗██████╗  █████╗  ██████╗ ███████╗
--      ████╗ ████║██║██╔══██╗██╔══██╗██╔════╝ ██╔════╝
--      ██╔████╔██║██║██████╔╝███████║██║  ███╗█████╗
--      ██║╚██╔╝██║██║██╔══██╗██╔══██║██║   ██║██╔══╝
--      ██║ ╚═╝ ██║██║██║  ██║██║  ██║╚██████╔╝███████╗
--      ╚═╝     ╚═╝╚═╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝

-- ===================================================================
-- Initialization
-- ===================================================================


local awful = require("awful")
local gears = require("gears")
local beautiful = require("beautiful")

local mirage = {}


-- ===================================================================
-- Mirage setup
-- ===================================================================


mirage.initialize = function()
   -- Set Wallpaper
   gears.wallpaper.maximized(gears.filesystem.get_configuration_dir() .. "/wallpaper/lain-1.png")

   -- Import components
   require("components.exit-screen")
   require("components.volume-adjust")
   require("components.mirage.titlebar")

   -- Import panels
   local top_panel = require("components.mirage.top-panel")
   local lp = require("components.mirage.left-panel")
   local left_panel = lp[1]

   local icon_dir = gears.filesystem.get_configuration_dir() .. "/icons/tags/mirage/"
   -- Set up each screen (add tags & panels)
   awful.screen.connect_for_each_screen(function(s)
      for i = 1, 7, 1
      do
         awful.tag.add(i, {
            icon = icon_dir .. i .. ".png",
            icon_only = true,
            layout = awful.layout.suit.tile,
            screen = s,
            selected = i == 1
         })
      end

      -- Only add the left panel on the primary screen
      if s.index == 1 then
         left_panel.create(s)
      end

      -- Add the top panel to every screen
      top_panel.create(s)
   end)

   -- set initally selected tag to be active
   local initial_tag = awful.screen.focused().selected_tag
   awful.tag.seticon(icon_dir .. initial_tag.name .. ".png", initial_tag)

   -- updates tag icons
   local function update_tag_icons()
      -- get a list of all tags
      local atags = awful.screen.focused().tags

      -- update each tag icon
      for i, t in ipairs(atags) do
         -- don't update active tag icon
         if t == awful.screen.focused().selected_tag then
            goto continue
         end
         -- if the tag has clients use busy icon
         for _ in pairs(t:clients()) do
            awful.tag.seticon(icon_dir .. t.name .. "-busy.png", t)
            goto continue
         end
         -- if the tag has no clients use regular inactive icon
         awful.tag.seticon(icon_dir .. t.name .. "-inactive.png", t)

         ::continue::
      end
   end

   -- Update tag icons when tag is switched
   tag.connect_signal("property::selected", function(t)
      -- set newly selected tag icon as active
      awful.tag.seticon(icon_dir .. t.name .. ".png", t)
      update_tag_icons()
   end)
   -- Update tag icons when a client is moved to a new tag
   tag.connect_signal("tagged", function(c)
      update_tag_icons()
   end)


   beautiful.border_width  = 4
   beautiful.border_normal = beautiful.bg_normal
   beautiful.border_focus  = beautiful.bg_focus
   beautiful.border_marked = "#bf616a"

   return {
      show_lp = lp.show,
      hide_lp = lp.hide,
      timer = lp.timer
   }
end

return mirage
