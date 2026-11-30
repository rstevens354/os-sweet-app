// wards feature
var wards = FeatureSetByName($map,"Electoral Boundaries - Wards")

// borough feature
var borough = first(FeatureSetByName($map,"Electoral Boundaries - Borough"))

if($session.councilStatus == "false"){
    return null
}

if(borough == null){
    return null
}

// total number of councillors and total number of electorates
var boroughcounc = borough.NumCouncillor
var boroughelec = borough.NumElectorate

// ideal number of people per councillor in a ward
var lowerpop = (boroughelec/boroughcounc) *0.9
var upperpop = (boroughelec/boroughcounc) *1.1

// filter to show only wards more or less than 10% outside ideal number of electorates
var newf= filter (wards, "PopPerCouncillor> @upperpop OR PopPerCouncillor < @lowerpop")

return newf