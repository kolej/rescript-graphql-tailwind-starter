module Query = %relay(`
  query OfferCreateQuery {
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
  mutation OfferCreateMutation($title: String!, $companyId: ID!, $categoryId: ID!) {
    createOffer(title: $title, companyId: $companyId, categoryId: $categoryId) {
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
let make = (~onComplete, ~onCancel) => {
  let queryData = Query.use(~variables=())
  let (commitMutation, isMutating) = Mutation.use()
  let (title, setTitle) = React.useState(_ => "")
  let (companyId, setCompanyId) = React.useState(_ => "")
  let (categoryId, setCategoryId) = React.useState(_ => "")

  let handleSubmit = e => {
    ReactEvent.Form.preventDefault(e)
    if title != "" && companyId != "" && categoryId != "" {
      commitMutation(
        ~variables={title, companyId, categoryId},
        ~onCompleted=(_, _) => onComplete(),
      )->ignore
    }
  }

  <div className="container mx-auto px-4 py-6 max-w-lg">
    <h1 className="text-3xl font-bold mb-6">{React.string("Create New Offer")}</h1>
    <form onSubmit={handleSubmit} className="space-y-4">
      <div>
        <label className="block text-sm font-medium mb-1">{React.string("Title")}</label>
        <input
          type_="text"
          value={title}
          onChange={e => setTitle(_ => ReactEvent.Form.target(e)["value"])}
          className="w-full border rounded px-3 py-2"
          placeholder="Offer title"
        />
      </div>
      <div>
        <label className="block text-sm font-medium mb-1">{React.string("Company")}</label>
        <select
          value={companyId}
          onChange={e => setCompanyId(_ => ReactEvent.Form.target(e)["value"])}
          className="w-full border rounded px-3 py-2">
          <option value="">{React.string("Select company")}</option>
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
          <option value="">{React.string("Select category")}</option>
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
          {React.string(isMutating ? "Creating..." : "Create Offer")}
        </button>
        <button
          type_="button"
          onClick={_ => onCancel()}
          className="bg-gray-300 px-4 py-2 rounded hover:bg-gray-400">
          {React.string("Cancel")}
        </button>
      </div>
    </form>
  </div>
}
