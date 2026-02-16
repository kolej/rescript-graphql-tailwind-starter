switch ReactDOM.querySelector("#root") {
| Some(domElement) =>
  ReactDOM.Client.createRoot(domElement)->ReactDOM.Client.Root.render(
    <RescriptRelayReact.Context.Provider environment=RelayEnv.environment>
      <App />
    </RescriptRelayReact.Context.Provider>,
  )
| None => ()
}
