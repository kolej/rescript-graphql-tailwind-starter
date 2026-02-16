module Query = %relay(`
  query OfferEditQuery($id: ID!) {
    offer(id: $id) {
      id
      title
      company {
        id
      }
      category {
        id
      }
    }
    companies {
      id
      name
    }
    categories {
      id
      name
    }
  }
`)

module Mutation = %relay(`
  mutation OfferEditMutation($id: ID!, $title: String, $companyId: ID, $categoryId: ID) {
    updateOffer(id: $id, title: $title, companyId: $companyId, categoryId: $categoryId) {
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
let make = (~id: string, ~onComplete, ~onCancel) => {
  let queryData = Query.use(~variables={id: id})
  let (commitMutation, isMutating) = Mutation.use()

  let initial = queryData.offer
  let (title, setTitle) = React.useState(_ =>
    switch initial {
    | Some(o) => o.title
    | None => ""
    }
  )
  let (companyId, setCompanyId) = React.useState(_ =>
    switch initial {
    | Some(o) => o.company.id
    | None => ""
    }
  )
  let (categoryId, setCategoryId) = React.useState(_ =>
    switch initial {
    | Some(o) => o.category.id
    | None => ""
    }
  )

  let handleSubmit = e => {
    ReactEvent.Form.preventDefault(e)
    if title != "" && companyId != "" && categoryId != "" {
      commitMutation(
        ~variables={
          id,
          title,
          companyId,
          categoryId,
        },
        ~onCompleted=(_, _) => onComplete(),
      )->ignore
    }
  }

  <div className="container mx-auto px-4 py-6 max-w-lg">
    <h1 className="text-3xl font-bold mb-6">{React.string("Edit Offer")}</h1>
    {switch initial {
    | None => <p className="text-gray-500">{React.string("Offer not found.")}</p>
    | Some(_) =>
      <form onSubmit={handleSubmit} className="space-y-4">
        <div>
          <label className="block text-sm font-medium mb-1">{React.string("Title")}</label>
          <input
            type_="text"
            value={title}
            onChange={e => setTitle(_ => ReactEvent.Form.target(e)["value"])}
            className="w-full border rounded px-3 py-2"
          />
        </div>
        <div>
          <label className="block text-sm font-medium mb-1">{React.string("Company")}</label>
          <select
            value={companyId}
            onChange={e => setCompanyId(_ => ReactEvent.Form.target(e)["value"])}
            className="w-full border rounded px-3 py-2">
            {switch queryData.companies {
            | Some(companies) =>
              companies
              ->Array.map(c => <option key={c.id} value={c.id}>{React.string(c.name)}</option>)
              ->React.array
            | None => React.null
            }}
          </select>
        </div>
        <div>
          <label className="block text-sm font-medium mb-1">{React.string("Category")}</label>
          <select
            value={categoryId}
            onChange={e => setCategoryId(_ => ReactEvent.Form.target(e)["value"])}
            className="w-full border rounded px-3 py-2">
            {switch queryData.categories {
            | Some(categories) =>
              categories
              ->Array.map(c => <option key={c.id} value={c.id}>{React.string(c.name)}</option>)
              ->React.array
            | None => React.null
            }}
          </select>
        </div>
        <div className="flex gap-2 pt-2">
          <button
            type_="submit"
            disabled={isMutating}
            className="bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600 disabled:opacity-50">
            {React.string(isMutating ? "Saving..." : "Save Changes")}
          </button>
          <button
            type_="button"
            onClick={_ => onCancel()}
            className="bg-gray-300 px-4 py-2 rounded hover:bg-gray-400">
            {React.string("Cancel")}
          </button>
        </div>
      </form>
    }}
  </div>
}
