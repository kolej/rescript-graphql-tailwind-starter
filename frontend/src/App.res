type page = Home | ViewOffer(string) | CreateOffer | EditOffer(string)

@react.component
let make = () => {
  let (page, setPage) = React.useState(_ => Home)
  let (refreshKey, setRefreshKey) = React.useState(_ => 0)

  let goHome = () => {
    setRefreshKey(k => k + 1)
    setPage(_ => Home)
  }

  <div className="min-h-screen flex flex-col">
    <Header />
    <React.Suspense fallback={<div className="p-8 text-center">{React.string("Loading...")}</div>}>
      {switch page {
      | Home =>
        <main className="flex-1">
          <Banner header1="Come to work in the EU" header2="EU work visa in one click" />
          <OfferSection
            key={Int.toString(refreshKey)}
            onView={id => setPage(_ => ViewOffer(id))}
            onCreate={() => setPage(_ => CreateOffer)}
            onEdit={id => setPage(_ => EditOffer(id))}
            onRefresh={() => setRefreshKey(k => k + 1)}
          />
        </main>
      | ViewOffer(id) =>
        <OfferDetails id onBack={goHome} onEdit={() => setPage(_ => EditOffer(id))} />
      | CreateOffer =>
        <OfferCreate onComplete={goHome} onCancel={() => setPage(_ => Home)} />
      | EditOffer(id) =>
        <OfferEdit id onComplete={goHome} onCancel={() => setPage(_ => Home)} />
      }}
    </React.Suspense>
    <Footer />
  </div>
}
