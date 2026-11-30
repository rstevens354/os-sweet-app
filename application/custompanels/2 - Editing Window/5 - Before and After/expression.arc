// Returns voter counts, showing the difference between the edited
// and un-edited versions of the wards.
// It does this by comparing the currently selected wards against 
// unedited versions from another layer.

// Get the selected wards
var currentWards = FeatureSetByName($selection,"Electoral Boundaries - Wards")
if (count(currentWards)==0){
    return null
}
// Get a set of wards that are not being edited,
// this is used to compare the impact of edits against
// the original state
var unchangedWards = FeatureSetByPortalItem("ffdebffdd36146c5ad711819f1f6f5d8", 0)

// Create a featureSet with all the residences in the Borough
var bexProps = FeatureSetByPortalItem("154024f24d9147c2839fb73286bff1a7", 1, ["Voters"], true)

// returns a count of voters in an unchanged ward 
function unChangedCount(feat) {
    var fid = feat.NAME
    // Create a featureSet with one record, that contains only the <ward>
    // passed in to the funciton
    var unchanged = filter(unchangedWards, "NAME=@fid")

    // get the properties that intersect the unchanged ward
    var properties = intersects(bexProps, geometry(first(unchanged)))
    
    // If something is selected then calulate the number of registered
    // voters, otherwise return 0
    IIF(count(unchanged)>0,round(sum(properties,"Voters")/feat.NumCouncillors),0)
}

// Returns voter counts for a ward
function propCount(feat) {
    round(sum(intersects(bexProps, geometry(feat)),"Voters")/feat.NumCouncillors)
}

// Returns a trucated ward name, for readability on the chart
function shorten(feat) {
    return left(feat.NAME,6)
}

// Add a field to the selected wards showing the new voter count
var result = addField(currentWards,"afterCount", propCount)

// Add a further field with the previous voter count
var result2 = addField(result,"beforeCount", unchangedCount)

// Add the shortened ward name to the result featureSet
addfield(result2,"SHORTNAME", shorten)
