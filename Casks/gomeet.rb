cask "gomeet" do
  version "0.1.0"
  sha256 "6d3e81158392c9886110a717c36c2db1d4d6cf2acc18a5902b1bfde38b6471bd"

  url "https://github.com/billysbar/GoMeet/releases/download/v#{version}/GoMeet-#{version}.zip"
  name "GoMeet"
  desc "Menu bar app for today's meetings, with alerts before each one"
  homepage "https://github.com/billysbar/GoMeet"

  depends_on macos: :sequoia

  app "GoMeet.app"

  # The app is ad-hoc signed and not notarised, so macOS would block it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/GoMeet.app"]
  end

  uninstall quit: "dev.gomeet.GoMeet"

  zap trash: "~/Library/Application Support/GoMeet"
end
