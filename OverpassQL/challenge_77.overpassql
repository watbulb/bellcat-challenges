// @watbulb
// 77: On the Right Track
// https://challenge.bellingcat.com
// https://overpass-turbo.eu/s/2n4R
[out:json];

// What `Country`?
{{geocodeArea:Latvia}}->.Country;

// Stations:
// (specifically public transport ones within the country)
// 
// Tip: look at the `nodes` in your target country to understand
// their format and keys used. 
// Place a "out meta" after this `node` line to see (data tab).
node(area.Country)
  [train="yes"]
  [public_transport="station"]
  [railway="station"] // NOT railway=halt (intermediate stops)
-> .Stations;

// `Supermarkets` surrounding the `Stations`
node(around.Stations:500)
  [shop="supermarket"]
-> .Supermarkets;

// Union (downcasting)
// "WaterTowers" (of all shapes) around the `Supermarkets`
// Required as not all `WaterTowers` are a single shape.
(
  node(around.Supermarkets:500)
  	[man_made="water_tower"]; >;
   way(around.Supermarkets:500)
  	[man_made="water_tower"]; >;
   rel(around.Supermarkets:500)
  	[man_made="water_tower"]; >;
)-> .WaterTowers;

// What matched `WaterTower`s are witin a local "suburb"?
node(around.WaterTowers:500)["name:lv"][place="suburb"];
out;
