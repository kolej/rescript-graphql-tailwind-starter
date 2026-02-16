module Query = %relay(`
  query OfferSectionQuery {
    offers {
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

module DeleteMutation = %relay(`
  mutation OfferSectionDeleteMutation($id: ID!) {
    deleteOffer(id: $id)
  }
`)

@val external confirm: string => bool = "confirm"

@react.component
let make = (~onView, ~onCreate, ~onEdit, ~onRefresh) => {
  let queryData = Query.use(~variables=())
  let (commitDelete, _isDeleting) = DeleteMutation.use()

  let handleDelete = id => {
    if confirm("Are you sure you want to delete this offer?") {
      commitDelete(
        ~variables={id: id},
        ~onCompleted=(_, _) => onRefresh(),
      )->ignore
    }
  }

  <div className="container mx-auto px-4 py-6">
    <div className="flex justify-between items-center mb-6">
      <h1 className="text-3xl font-bold">{React.string("Offers")}</h1>
      <button
        className="bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600"
        onClick={_ => onCreate()}>
        {React.string("+ New Offer")}
      </button>
    </div>
    {switch queryData.offers {
    | Some(offers) =>
      <div className="space-y-4">
        {offers
        ->Array.map(offer =>
          <Offer
            key={offer.id}
            id={offer.id}
            title={offer.title}
            companyName={offer.company.name}
            categoryName={offer.category.name}
            onView
            onEdit
            onDelete={handleDelete}
          />
        )
        ->React.array}
      </div>
    | None => <p className="text-gray-500">{React.string("No offers found.")}</p>
    }}
  </div>
}
