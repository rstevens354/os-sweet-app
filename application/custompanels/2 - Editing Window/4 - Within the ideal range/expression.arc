// bring in ward selection and borough boundary
var currentWard = FeatureSetByName($selection,"Electoral Boundaries - Wards")
var boundary = first(FeatureSetByName($map,"Electoral Boundaries - Borough"))

// count number of wards selected. If no wards selected, return null
var countWard = count(currentWard)

if (countWard==0) {
    return null
}

// generate ideal number of voters in a ward then generate upper and lower bounds of 10%
var idealVoters = round(boundary.NumElectorate/boundary.NumCouncillor)
var lowerIdeal = idealVoters * 0.9
var upperIdeal = idealVoters * 1.1

// sum the actual number of voters in the selected ward
var currentVoters = Sum(currentWard, 'Voters')
var councillors = sum(currentWard, 'NumCouncillors')

var voterspc = currentVoters/councillors

// create function: if x is between lower and upper bounds return yes, otherwise return no
// Works when multiple wards are selected by multiplying lower and upper bounds by number of wards selected
function ifideal(x){
    iif(x >= lowerIdeal*countWard && x <= upperIdeal*countWard, '👍', '👎')
}

//use function on actual number of voters
var result = ifideal(voterspc)

var htmlContent = `
    <h1 style="
          width: -moz-fit-content;
          width: fit-content;
          border-radius:8px;
          margin: auto;
          padding: 8px 32px;
          font-size:64px;
          color: hsl(0,0%,20%);
    "
    >${result}</h1>
`
return {
    content: htmlContent,
    display: "embed"
}