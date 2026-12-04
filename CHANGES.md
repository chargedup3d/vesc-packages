# Package changes

## 1.3

All seven packages move to version 1.3. Each package's build ID now follows
its `version` file.

### Package icons

- Every package has an icon for the VESC Tool 8.00 Package Store, for the dark
  and light themes.

### VESC Tool pages

- All package pages work in VESC Tool 7.00 and 8.00, on phones and on desktop.
- CU Wheelie and CU IMU are readable in VESC Tool's light theme.
- CU IO Link, CU Express Link and CU Wheelie pages fit a phone screen; no
  control runs off the right edge.
- CU IO Link and CU Express Link show when the settings have been read and how
  many batteries a scan found.

### CU Core ESC 1.3

- Supports controller firmware 6.00 as well as 7.00; the package detects the
  firmware and loads the matching runtime. On 6.00 it provides Power Modes,
  saved limits, Neutral, Reverse and kids limits. Motor Wizard, calibration,
  VALUES and cruise still require 7.00.

### CU Dash 1.3

- Kids mode no longer turns itself on when hardware buttons are enabled on a
  screen with no buttons wired. It can be turned off on the settings page under
  Hardware, Advanced.
- A mode picked as the controller's Bluetooth drops always ends up the same on
  the screen and the controller, with Kids mode on too.
- Forgetting the paired controller in VESC Tool now ends the Bluetooth link
  right away instead of at the next restart.
- The controller package is no longer reported as present in the first
  seconds after power-up, before it has answered.
- Motor setup and Hall check keep running after a single failed step.
- The battery connects sooner after power-up, and looking for it no longer holds
  up the controller. The two Bluetooth links and the device lists take turns
  instead of stopping each other's search.
- After the controller's Bluetooth drops, speed is back in about 11 seconds
  instead of 20.
- The Bluetooth code runs from flash, which frees more than half of the screen's
  working memory that was in use.
- The device lists no longer miss a controller or BMS because the screen was
  searching for another one at the same time.
- The BMS list always includes the BMS the screen was just reading.
- A BMS connected through a CU link board now fills in the Cells and charging
  pages. Update the link board to 1.3 as well.
- The Dual, upright Moto and upright Scoobi layouts show the BMS charge like
  every other layout.
- Fault names match the VESC firmware's fault codes and fit the fault
  box, so an overcurrent fault no longer shows as "FAULT 4".
- A reading with no data shows `--` in the large centre number too, with its
  ring or meter empty.
- The upright Tacho layout uses the same mode colours as the other layouts.
- Leaving the BMS list without choosing one no longer leaves BMS switched on.
- Regenerative braking no longer brings up the charging page while riding. The
  page waits until the vehicle has been stopped for 20 seconds.

### CU Wheelie 1.3

- With the controller's own IMU selected, CU Wheelie checks that the sensor is
  really there and alive. It does not arm on a missing or frozen one, and fades
  out if it stops while riding.
- A hard bump no longer counts as losing the controller IMU in Auto.
- Pull-down fades out between 3.4 and 1.1 mph, so it cannot push the wheel
  backward as the bike stops with the front up.

### CU Express Link, CU IMU and CU IO Link 1.3

- Power Modes can be read and edited through these links.
- CU IO Link sends motor setup and Hall check commands to the controller.

### All link packages 1.3

- Walk assist lets the motor coast when it ends instead of braking.
- The four link packages share one identical `cu_link_core.lisp`.
- Current from an ANT BMS read by a link board now has the direction VESC Tool
  expects; charging was shown as discharging.

## 1.2

All seven packages use version 1.2 for this release.

### CU Dash 1.2

- Power Modes in VESC Tool and on the touchscreen share the controller's saved
  power and speed limits. Saves wait for readback, and edits made elsewhere
  require a reload before overwriting them.
- Screen preferences refresh in VESC Tool without replacing an edit in progress.
- Hardware settings are grouped by purpose. Physical buttons are off by default.
- The QML page can acquire the VESC interface after it opens.
- Bluetooth forwarding keeps dashboard data fresh during controller APPUI reads,
  handles 256-byte replies, and protects requests when the selected route changes.
- Lost telemetry reads can be retried once. Configuration writes and motor
  commands are never automatically replayed.
- ANT reconnects after a confirmed link loss. On compatible screen firmware it
  can reconnect while VESC Tool remains connected to the screen.

### CU Core ESC 1.2 and CU Wheelie 1.2

- Motor Wizard and calibration retain UART-only, ADC, or ADC + UART application
  settings. ADC setup supports Current and Current No Reverse Brake ADC2.
- Setup requires released controls and holds drive output until it ends.
- Motor Wizard transfers saved VALUES into the controller configuration before
  detection, so an old current override cannot replace the detected limit later.
- VALUES saves current limits with readback for the supported applications.

CU Wheelie's existing 3Shul CAN command addresses and telemetry layout are unchanged.
CU Express Core, CU Express Link, CU IO Link and CU IMU also move to version 1.2;
their behavior is unchanged in this release.
