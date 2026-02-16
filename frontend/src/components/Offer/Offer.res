@react.component
let make = (~id: string, ~title: string, ~companyName: string, ~categoryName: string, ~onView, ~onEdit, ~onDelete) => {
  <div className="border rounded-lg p-4 flex justify-between items-center hover:shadow-md transition-shadow">
    <div className="flex flex-col text-left">
      <h2 className="text-xl font-semibold">{React.string(title)}</h2>
      <span className="text-gray-600">{React.string(companyName ++ " · " ++ categoryName)}</span>
    </div>
    <div className="flex gap-2">
      <button
        className="bg-gray-100 text-gray-700 px-3 py-1 rounded hover:bg-gray-200 text-sm"
        onClick={_ => onView(id)}>
        {React.string("View")}
      </button>
      <button
        className="bg-yellow-100 text-yellow-700 px-3 py-1 rounded hover:bg-yellow-200 text-sm"
        onClick={_ => onEdit(id)}>
        {React.string("Edit")}
      </button>
      <button
        className="bg-red-100 text-red-700 px-3 py-1 rounded hover:bg-red-200 text-sm"
        onClick={_ => onDelete(id)}>
        {React.string("Delete")}
      </button>
    </div>
  </div>
}
