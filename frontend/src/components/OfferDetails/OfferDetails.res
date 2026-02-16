module Query = %relay(`
  query OfferDetailsQuery($id: ID!) {
    offer(id: $id) {
      id
      title
      company {
        name
      }
      category {
        name
      }
    }
  }
`)

@react.component
let make = (~id: string, ~onBack, ~onEdit) => {
  let queryData = Query.use(~variables={id: id})

  <div className="container mx-auto px-4 py-6 max-w-lg">
    <button
      className="text-blue-500 hover:text-blue-700 mb-4"
      onClick={_ => onBack()}>
      {React.string("← Back to list")}
    </button>
    {switch queryData.offer {
    | Some(offer) =>
      <div className="border rounded-lg p-6">
        <h1 className="text-3xl font-bold mb-4">{React.string(offer.title)}</h1>
        <div className="space-y-2 text-left">
          <p>
            <span className="font-semibold">{React.string("Company: ")}</span>
            {React.string(offer.company.name)}
          </p>
          <p>
            <span className="font-semibold">{React.string("Category: ")}</span>
            {React.string(offer.category.name)}
          </p>
        </div>
        <button
          className="mt-6 bg-yellow-500 text-white px-4 py-2 rounded hover:bg-yellow-600"
          onClick={_ => onEdit()}>
          {React.string("Edit Offer")}
        </button>
      </div>
    | None =>
      <p className="text-gray-500">{React.string("Offer not found.")}</p>
    }}
  </div>
}
