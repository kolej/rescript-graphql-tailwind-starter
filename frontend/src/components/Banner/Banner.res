@react.component
let make = (~header1: string, ~header2: string) => {
  <div
    className="w-full bg-red-500 bg-cover bg-center px-10 py-5 text-white text-left bg-[url('/assets/images/banner.jpg')]">
    <h1 className="text-4xl">{React.string(header1)}</h1>
    <h2 className="text-2xl">{React.string(header2)}</h2>
  </div>
}
