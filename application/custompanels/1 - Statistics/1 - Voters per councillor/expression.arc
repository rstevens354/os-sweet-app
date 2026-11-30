// This script is used to populate a graph with a property count
// per ward in a borough

// Get the wards layer from the webmap
var currentWards = FeatureSetByName($map,"Electoral Boundaries - Wards")


// Get a featureSet with details of the properties in the ward
var beProps = FeatureSetByPortalItem("154024f24d9147c2839fb73286bff1a7", 1)

// Create a function to return the number of properties in a ward
function voterCount(feat) {
    sum(intersects(beProps, Geometry(feat)), 'Voters')
}

function percouncillor(feat) {
    feat.voterCount/feat.NumCouncillors
}

// returns a short version of a ward name
function shorten(feat) {
    return left(feat.Name, 6)
}

// Add a new field to the wards table,
// using the propCount function to return a property count for each ward
var result = addField(currentWards,"voterCount", voterCount)
var result2 = addField(result, "percouncillor", percouncillor)
result2 = orderby(result2,"NAME")
    
// Add another field to the table with a shortened version
// of the ward name, to make it easier to present as a table
var result3 = addfield(result2, "SHORTNAME", shorten)

result3