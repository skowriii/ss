//@ pragma UseQApplication
//@ pragma RespectSystemStyle
//@ pragma Env QSG_RENDER_LOOP=threaded
//@ pragma ShellId ss

import Quickshell
import qs.Modules.StatusBar
import qs.Modules.Settings
import qs.Modules.OSD
import qs.Modules.PowerMenu

ShellRoot {
	StatusBar {}

	Settings {}

	Volume {}

	PowerMenu {}
}
