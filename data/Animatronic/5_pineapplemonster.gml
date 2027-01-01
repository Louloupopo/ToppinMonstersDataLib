Name: "Pineapple Monster",
Key: "pineapplemonster",
Mechanic: "Will spawn waves of Piraneapples that travel across your screen, draining power if your cursor touches them. Find him on the cameras and flash him with your flashlight if they become too numerous",

Tags: ["HasSP", "SupportsSkins"],

SalvageSprite: #s("PineappleMonster_SalvageLoc"),
Tile: #s("Tile_PineappleMonster"),

Lethality: "Negligible",
ScheduleType: 0,
DefenseProcedure: ["Cameras", "Flashlight"],
SalvageValue: 800,

Object: #o("PineappleMonster"),

ExtrasRender: #FB("PineappleMonster"),
ExtrasDesc: ["TBA", "[iforgor]\nTBA\n\n[LoulouPopo]\nTBA"],

Voicelines: 
{
	Selection: #voc("Cheese_Selection"),
	DeathQuips: [#voc("Cheese_Deathquip1")],
	Deathcoin: #voc("Cheese_Deathcoin")
},

Colors: ["Orange", "Green", "White"],
Species: "Unknown",
Gender: "Male",
Debut: { Name: "Pizza Tower", Year: 2023.0126 },
VA: "N/A",
AnimatronicSet: "Pizza Tower",
SalvageHeight: 80