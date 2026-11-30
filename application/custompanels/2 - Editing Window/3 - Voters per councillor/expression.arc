// get selected ward
var currentWard = FeatureSetByName($selection,"Electoral Boundaries - Wards", ['Voters'])
if(count(currentWard)==0){
    return null
}
var voters = sum(currentWard, 'Voters')
var councillors = sum(currentWard, 'NumCouncillors')

var voterspc = round(voters/councillors)

var boundary = first(FeatureSetByName($map,"Electoral Boundaries - Borough"))
var wards = FeatureSetByName($map,"Electoral Boundaries - Wards")

var sumwards = sum(wards, 'NumCouncillors')
var formattednum= round(boundary.NumElectorate/sumwards)

var htmlContent = `
    <h1 style="
          width: -moz-fit-content;
          width: fit-content;
          border-radius:8px;
          background-color: var(--color-theme-button-primary-bg);
          color: var(--color-theme-button-primary-text);
          margin: auto;
          padding: 8px 32px;
          font-size:48px;
    "
    >${voterspc}</h1>
`
return {
    content: htmlContent,
    display: "embed"
}
  
  