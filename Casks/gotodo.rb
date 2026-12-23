cask "gotodo" do
  version "0.1.0"
  sha256 "e402da40ee3b4e80dc031ec1ee34c33abc28245ad89abae171570cfa6175caab"

  url "https://github.com/billysbar/GoTodo/releases/download/v#{version}/GoTodo-#{version}.zip"
  name "GoTodo"
  desc "Small to-do list for the menu bar"
  homepage "https://github.com/billysbar/GoTodo"

  depends_on macos: :sequoia

  app "GoTodo.app"

  # The app is ad-hoc signed and not notarised, so macOS would block it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/GoTodo.app"]
  end

  uninstall quit: "dev.gotodo.GoTodo"

  zap trash: "~/Library/Application Support/GoTodo"
end
