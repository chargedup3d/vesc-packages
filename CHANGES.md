# Package changes

All seven packages use version 1.2 for this release.

## CU Dash 1.2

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

## CU Core ESC 1.2 and CU Wheelie 1.2

- Motor Wizard and calibration retain UART-only, ADC, or ADC + UART application
  settings. ADC setup supports Current and Current No Reverse Brake ADC2.
- Setup requires released controls and holds drive output until it ends.
- Motor Wizard transfers saved VALUES into the controller configuration before
  detection, so an old current override cannot replace the detected limit later.
- VALUES saves current limits with readback for the supported applications.

CU Wheelie's existing 3Shul CAN command addresses and telemetry layout are unchanged.
CU Express Core, CU Express Link, CU IO Link and CU IMU also move to version 1.2;
their behavior is unchanged in this release.
