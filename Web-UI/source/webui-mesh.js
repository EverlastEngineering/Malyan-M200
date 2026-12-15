window.startup = function() {};

$(document).ready(function() {
	$("#mesh-start").click(function() {
		if ($("#stat").text() == "Printing") {
			feedback("Cannot start manual mesh probing during a print.");
			return;
		}
		setPositioning = false;
		sendCmd("G29 S1", "Start manual bed mesh probing");
	});

	$("#mesh-next").click(function() {
		setPositioning = false;
		sendCmd("G29 S2", "Capture mesh point and move to the next point");
	});

	$("#mesh-cancel").click(function() {
		setPositioning = false;
		sendCmd("G29 S4", "Cancel manual mesh probing");
	});

	$("#mesh-save").click(function() {
		sendCmd("M500", "Save mesh and printer settings");
	});

	$("#mesh-report").click(function() {
		sendCmd("G29 S0", "Report mesh");
	});

	$("#mesh-enable").click(function() {
		sendCmd("M420 S1", "Enable mesh compensation");
	});

	$("#mesh-disable").click(function() {
		sendCmd("M420 S0", "Disable mesh compensation");
	});

	$("#mesh-z-down").click(function() {
		sendCmd("M290 Z-0.025", "Lower nozzle 0.025 mm");
	});

	$("#mesh-z-up").click(function() {
		sendCmd("M290 Z0.025", "Raise nozzle 0.025 mm");
	});

	$("#mesh-z-down-coarse").click(function() {
		sendCmd("M290 Z-0.25", "Lower nozzle 0.25 mm");
	});

	$("#mesh-z-up-coarse").click(function() {
		sendCmd("M290 Z0.25", "Raise nozzle 0.25 mm");
	});

	$(document).on("click", ".mesh-adjust", function() {
		var x = $(this).attr("data-x");
		var y = $(this).attr("data-y");
		var z = $(this).attr("data-z");
		sendCmd("M421 X" + x + " Y" + y + " Z" + z + " R1", "Adjust mesh point X" + x + " Y" + y + " by " + z + " mm");
	});
});
