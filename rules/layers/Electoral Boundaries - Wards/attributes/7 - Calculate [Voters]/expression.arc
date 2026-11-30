var population = FeatureSetByPortalItem("154024f24d9147c2839fb73286bff1a7", 1)

function popCount (feat){
    sum(intersects(feat, population), 'Voters')
}

return popCount($feature)