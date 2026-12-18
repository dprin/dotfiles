---@module 'hl'

-- maybe I should just declare everything in nix?

-- ######### Input method ########## 

-- See https://fcitx-im.org/wiki/Using_Fcitx_5_on_Wayland

hl.env("QT_IM_MODULE", "fcitx")

hl.env("XMODIFIERS", "@im=fcitx")

-- env = GTK_IM_MODULE, wayland   # Crashes electron apps in xwayland

-- env = GTK_IM_MODULE, fcitx     # My Gtk apps no longer require this to work with fcitx5 hmm  

hl.env("SDL_IM_MODULE", "fcitx")

hl.env("GLFW_IM_MODULE", "ibus")

hl.env("INPUT_METHOD", "fcitx")

-- ############ Themes #############

hl.env("QT_QPA_PLATFORM", "wayland")

hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")

-- env = QT_STYLE_OVERRIDE,kvantum

-- env = WLR_NO_HARDWARE_CURSORS, 1

-- ######## Screen tearing #########

-- env = WLR_DRM_NO_ATOMIC, 1

-- ############ Others #############

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")

hl.env("XDG_SESSION_TYPE", "wayland")

hl.env("XDG_SESSION_DESKTOP", "Hyprland")
