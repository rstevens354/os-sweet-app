var population = FeatureSetByPortalItem("154024f24d9147c2839fb73286bff1a7", 1)

var wardPop = Intersects($feature, population)

var popCount = sum(wardPop, 'Voters')

var councillors = DefaultValue($feature.NumCouncillors,3)

return round(popCount/councillors)