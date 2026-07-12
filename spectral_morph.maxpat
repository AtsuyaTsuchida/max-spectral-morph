{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 8,
			"minor" : 5,
			"revision" : 0,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 100.0, 100.0, 720.0, 560.0 ],
		"bglocked" : 0,
		"openinpresentation" : 0,
		"default_fontsize" : 12.0,
		"default_fontface" : 0,
		"default_fontname" : "Arial",
		"gridonopen" : 1,
		"gridsize" : [ 15.0, 15.0 ],
		"gridsnaponopen" : 1,
		"objectsnaponopen" : 1,
		"statusbarvisible" : 2,
		"toolbarvisible" : 1,
		"lefttoolbarpinned" : 0,
		"toptoolbarpinned" : 0,
		"righttoolbarpinned" : 0,
		"bottomtoolbarpinned" : 0,
		"toolbars_unpinned_last_save" : 0,
		"tallnewobj" : 0,
		"boxanimatetime" : 200,
		"enablehscroll" : 1,
		"enablevscroll" : 1,
		"devicewidth" : 0.0,
		"description" : "",
		"digest" : "",
		"tags" : "",
		"style" : "",
		"subpatcher_template" : "",
		"assistshowspatchername" : 0,
		"boxes" : [
			{ "box" : { "id" : "obj-t", "maxclass" : "comment", "text" : "SPECTRAL MORPH  —  timbre A continuously morphs to B (pfft~ phase-vocoder)", "numinlets" : 1, "numoutlets" : 0, "patching_rect" : [ 30.0, 12.0, 520.0, 20.0 ], "fontsize" : 13.0 } },

			{ "box" : { "id" : "obj-3", "maxclass" : "message", "text" : "read", "numinlets" : 2, "numoutlets" : 1, "outlettype" : [ "" ], "patching_rect" : [ 30.0, 60.0, 44.0, 22.0 ] } },
			{ "box" : { "id" : "obj-1", "maxclass" : "newobj", "text" : "buffer~ srcA", "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "signal", "bang" ], "patching_rect" : [ 30.0, 92.0, 90.0, 22.0 ] } },
			{ "box" : { "id" : "obj-ca", "maxclass" : "comment", "text" : "source A (click read)", "numinlets" : 1, "numoutlets" : 0, "patching_rect" : [ 86.0, 62.0, 150.0, 20.0 ] } },

			{ "box" : { "id" : "obj-4", "maxclass" : "message", "text" : "read", "numinlets" : 2, "numoutlets" : 1, "outlettype" : [ "" ], "patching_rect" : [ 260.0, 60.0, 44.0, 22.0 ] } },
			{ "box" : { "id" : "obj-2", "maxclass" : "newobj", "text" : "buffer~ srcB", "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "signal", "bang" ], "patching_rect" : [ 260.0, 92.0, 90.0, 22.0 ] } },
			{ "box" : { "id" : "obj-cb", "maxclass" : "comment", "text" : "source B (click read)", "numinlets" : 1, "numoutlets" : 0, "patching_rect" : [ 316.0, 62.0, 150.0, 20.0 ] } },

			{ "box" : { "id" : "obj-10", "maxclass" : "newobj", "text" : "loadbang", "numinlets" : 1, "numoutlets" : 1, "outlettype" : [ "bang" ], "patching_rect" : [ 470.0, 60.0, 64.0, 22.0 ] } },
			{ "box" : { "id" : "obj-8", "maxclass" : "message", "text" : "loop 1", "numinlets" : 2, "numoutlets" : 1, "outlettype" : [ "" ], "patching_rect" : [ 470.0, 95.0, 50.0, 22.0 ] } },
			{ "box" : { "id" : "obj-9", "maxclass" : "message", "text" : "0", "numinlets" : 2, "numoutlets" : 1, "outlettype" : [ "" ], "patching_rect" : [ 528.0, 95.0, 32.0, 22.0 ] } },
			{ "box" : { "id" : "obj-7", "maxclass" : "newobj", "text" : "sig~ 1.", "numinlets" : 1, "numoutlets" : 1, "outlettype" : [ "signal" ], "patching_rect" : [ 580.0, 95.0, 48.0, 22.0 ] } },

			{ "box" : { "id" : "obj-5", "maxclass" : "newobj", "text" : "groove~ srcA", "numinlets" : 3, "numoutlets" : 3, "outlettype" : [ "signal", "signal", "signal" ], "patching_rect" : [ 30.0, 150.0, 95.0, 22.0 ] } },
			{ "box" : { "id" : "obj-6", "maxclass" : "newobj", "text" : "groove~ srcB", "numinlets" : 3, "numoutlets" : 3, "outlettype" : [ "signal", "signal", "signal" ], "patching_rect" : [ 260.0, 150.0, 95.0, 22.0 ] } },

			{ "box" : { "id" : "obj-17", "maxclass" : "slider", "numinlets" : 1, "numoutlets" : 1, "outlettype" : [ "" ], "size" : 128.0, "orientation" : 1, "patching_rect" : [ 470.0, 160.0, 160.0, 24.0 ] } },
			{ "box" : { "id" : "obj-18", "maxclass" : "newobj", "text" : "scale 0 127 0. 1.", "numinlets" : 6, "numoutlets" : 1, "outlettype" : [ "" ], "patching_rect" : [ 470.0, 195.0, 110.0, 22.0 ] } },
			{ "box" : { "id" : "obj-11", "maxclass" : "flonum", "numinlets" : 1, "numoutlets" : 2, "outlettype" : [ "", "bang" ], "patching_rect" : [ 470.0, 228.0, 60.0, 22.0 ] } },
			{ "box" : { "id" : "obj-cm", "maxclass" : "comment", "text" : "MORPH  0 = A   …   1 = B", "numinlets" : 1, "numoutlets" : 0, "patching_rect" : [ 540.0, 230.0, 170.0, 20.0 ] } },
			{ "box" : { "id" : "obj-12", "maxclass" : "newobj", "text" : "pak 0. 50", "numinlets" : 2, "numoutlets" : 1, "outlettype" : [ "" ], "patching_rect" : [ 470.0, 262.0, 64.0, 22.0 ] } },
			{ "box" : { "id" : "obj-13", "maxclass" : "newobj", "text" : "line~", "numinlets" : 2, "numoutlets" : 2, "outlettype" : [ "signal", "bang" ], "patching_rect" : [ 470.0, 295.0, 44.0, 22.0 ] } },

			{ "box" : { "id" : "obj-14", "maxclass" : "newobj", "text" : "pfft~ morph~ 2048 4", "numinlets" : 3, "numoutlets" : 1, "outlettype" : [ "signal" ], "patching_rect" : [ 30.0, 340.0, 150.0, 22.0 ] } },
			{ "box" : { "id" : "obj-15", "maxclass" : "newobj", "text" : "*~ 0.7", "numinlets" : 2, "numoutlets" : 1, "outlettype" : [ "signal" ], "patching_rect" : [ 30.0, 390.0, 48.0, 22.0 ] } },
			{ "box" : { "id" : "obj-19", "maxclass" : "toggle", "numinlets" : 1, "numoutlets" : 1, "outlettype" : [ "int" ], "patching_rect" : [ 150.0, 392.0, 24.0, 24.0 ] } },
			{ "box" : { "id" : "obj-co", "maxclass" : "comment", "text" : "audio on", "numinlets" : 1, "numoutlets" : 0, "patching_rect" : [ 180.0, 394.0, 80.0, 20.0 ] } },
			{ "box" : { "id" : "obj-16", "maxclass" : "newobj", "text" : "ezdac~", "numinlets" : 2, "numoutlets" : 0, "patching_rect" : [ 30.0, 435.0, 56.0, 36.0 ] } }
		],
		"lines" : [
			{ "patchline" : { "source" : [ "obj-3", 0 ], "destination" : [ "obj-1", 0 ] } },
			{ "patchline" : { "source" : [ "obj-4", 0 ], "destination" : [ "obj-2", 0 ] } },

			{ "patchline" : { "source" : [ "obj-10", 0 ], "destination" : [ "obj-8", 0 ] } },
			{ "patchline" : { "source" : [ "obj-10", 0 ], "destination" : [ "obj-9", 0 ] } },

			{ "patchline" : { "source" : [ "obj-7", 0 ], "destination" : [ "obj-5", 0 ] } },
			{ "patchline" : { "source" : [ "obj-7", 0 ], "destination" : [ "obj-6", 0 ] } },
			{ "patchline" : { "source" : [ "obj-8", 0 ], "destination" : [ "obj-5", 0 ] } },
			{ "patchline" : { "source" : [ "obj-8", 0 ], "destination" : [ "obj-6", 0 ] } },
			{ "patchline" : { "source" : [ "obj-9", 0 ], "destination" : [ "obj-5", 0 ] } },
			{ "patchline" : { "source" : [ "obj-9", 0 ], "destination" : [ "obj-6", 0 ] } },

			{ "patchline" : { "source" : [ "obj-5", 0 ], "destination" : [ "obj-14", 0 ] } },
			{ "patchline" : { "source" : [ "obj-6", 0 ], "destination" : [ "obj-14", 1 ] } },

			{ "patchline" : { "source" : [ "obj-17", 0 ], "destination" : [ "obj-18", 0 ] } },
			{ "patchline" : { "source" : [ "obj-18", 0 ], "destination" : [ "obj-11", 0 ] } },
			{ "patchline" : { "source" : [ "obj-11", 0 ], "destination" : [ "obj-12", 0 ] } },
			{ "patchline" : { "source" : [ "obj-12", 0 ], "destination" : [ "obj-13", 0 ] } },
			{ "patchline" : { "source" : [ "obj-13", 0 ], "destination" : [ "obj-14", 2 ] } },

			{ "patchline" : { "source" : [ "obj-14", 0 ], "destination" : [ "obj-15", 0 ] } },
			{ "patchline" : { "source" : [ "obj-19", 0 ], "destination" : [ "obj-16", 0 ] } },
			{ "patchline" : { "source" : [ "obj-15", 0 ], "destination" : [ "obj-16", 0 ] } },
			{ "patchline" : { "source" : [ "obj-15", 0 ], "destination" : [ "obj-16", 1 ] } }
		]
	}

}
