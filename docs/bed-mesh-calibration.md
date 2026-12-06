# Paper-Free Bed Mesh Calibration

The primary calibration method for the Monoprice Select Mini V2 / Malyan M200 V2 uses only filament and visual inspection. It does not measure nozzle contact or require paper: the operator adjusts each software mesh point until its printed line adheres and looks right.

## Filament-only print workflow

1. Upload [bed-mesh-reset.gcode](../Web-UI/bed-mesh-reset.gcode) and [bed-mesh-test.gcode](../Web-UI/bed-mesh-test.gcode) to the printer's SD card.
2. Run `bed-mesh-reset.gcode` once to initialize a zero-valued mesh in RAM. It does not heat the printer or move the axes.
3. Start `bed-mesh-test.gcode` from the Web UI's SD file list. It heats the bed/nozzle and homes the printer, then prints a short line at each of the 3x3 mesh locations, reports the current `Xn Yn` point in the console, and pauses for 30 seconds.
4. During each pause, use the matching mesh-point buttons in the Web UI. `-` applies a small negative correction and lowers the nozzle; `+` applies a positive correction and raises it. Lower it if the line is not adhering because the nozzle is too high; raise it if the line is excessively flattened or the nozzle is too close. If no filament comes out, first check extrusion/temperature, then raise the nozzle if it is visibly too close.
5. After the tuning pass, a verification pass prints the lines using the adjusted mesh. If the result is acceptable, choose **Save Mesh** to persist it with `M500`. Otherwise, run `bed-mesh-test.gcode` again; it preserves the in-memory corrections so you can refine them. Run `bed-mesh-reset.gcode` again only if you want to restart from zero.

The reset file changes the mesh in RAM but does not save it to EEPROM. A power cycle before **Save Mesh** restores the previously saved settings. Mesh coordinates are 15, 60, and 105 mm on each axis; the Web UI labels points with zero-based indexes.

During a tune window, the equivalent commands for adjusting a point are:

```gcode
M421 X1 Y1 Z-0.025 R1
M421 X1 Y1 Z0.025 R1
```

`X` and `Y` are zero-based mesh indexes. A positive correction raises the nozzle locally; a negative correction lowers it. The relative adjustment is limited to 0.25 mm per command and each point is limited to +/-2 mm. The command synchronizes queued motion before changing a point so the new correction applies to subsequent moves.

## Optional paper-based wizard

The Web UI's **Paper Probe Wizard** is a separate alternative to the filament-only test. It is sensorless and does require paper (or a feeler gauge): at each point, adjust Z until the paper has consistent light drag, then choose **Capture / Next Point**. Do not start this wizard while an SD print is running. It uses a snake order across the 3x3 grid and normalizes measurements against the first point. Use **Cancel** to restore the prior mesh or **Save Mesh** to persist the result.

The `M290 Z...` controls make fine Z moves during this wizard; during a print, `M290` changes the global Z babystep instead. Each command is limited to 0.25 mm.

## G-code interface

- `G29 S1`: start the optional paper-based sensorless wizard; homes and moves to point 1.
- `G29 S2`: capture the current point and move to the next point. The ninth call completes and enables the mesh.
- `G29 S0`: report the mesh.
- `G29 S3 Xn Yn Zvalue`: set one point absolutely using 1-based X/Y indexes.
- `G29 S4`: cancel probing and restore the prior mesh.
- `M420 S1` / `M420 S0`: enable / disable mesh compensation.
- `M421 Xn Yn Zvalue`: set one point absolutely.
- `M421 Xn Yn Zdelta R1`: adjust one point relatively.
- `M290 Zdelta`: fine Z movement during probing or babystepping during a print.
- `M500`: save the mesh and other settings.

Do not save settings or change mesh state during an active paper-based probing session. The filament-only workflow uses the line-test file and `M421` point adjustments instead.

## Build and firmware scope

The change is in Marlin configuration and Web UI source only. It does not modify the bootloader, update procedure, or IAR device target. The printer's Web UI uploader accepts one HTML file, so [build-webui.ps1](../Web-UI/build-webui.ps1) embeds only the mesh-specific CSS and JavaScript from `Web-UI/source/` into `Web-UI/webui.html`; the base UI assets remain on jsDelivr, as in the original page, to keep the upload small. Run `.\Web-UI\build-webui.ps1` from the repository root after editing those source assets, then upload only the generated `webui.html`. This requires the browser to have Internet access for the existing CDN-hosted UI assets. The page does not send G-code automatically when the WebSocket connects; use the SD refresh control to list files. The checked-in IAR project targets STM32F072CB; verify the correct F070-compatible project/toolchain for your board before building or flashing.
