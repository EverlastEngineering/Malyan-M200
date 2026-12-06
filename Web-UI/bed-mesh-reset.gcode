; Initialize a flat, enabled mesh for paper-free bed calibration.
; This changes RAM only and makes no movement or temperature changes.
; Run once before the first bed-mesh-test.gcode pass, or to restart from zero.

M420 S0
M421 X0 Y0 Z0
M421 X1 Y0 Z0
M421 X2 Y0 Z0
M421 X0 Y1 Z0
M421 X1 Y1 Z0
M421 X2 Y1 Z0
M421 X0 Y2 Z0
M421 X1 Y2 Z0
M421 X2 Y2 Z0
M420 S1
M118 Mesh reset to zero; start the bed mesh line test.
M400
