//@ pragma UseQApplication
//@ pragma RespectSystemStyle
//@ pragma Env QSG_RENDER_LOOP=threaded

import Quickshell
import qs.Modules.StatusBar
import qs.Modules.Settings
import qs.Modules.OSD

ShellRoot {
    StatusBar {}

    Settings {}

    // Volume {}
}
