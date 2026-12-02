cask "hydragram" do
  version "0.1.2"
  sha256 "1d1830211cd363f1edd370cfec496577a9a2828bf2c6eafb0e3f57bc4142936e"

  url "https://github.com/mogui/hydragram/releases/download/v#{version}/Hydragram-#{version}.zip"
  name "Hydragram"
  desc "Editor di diagrammi testuali con anteprima live"
  homepage "https://github.com/mogui/hydragram"

  depends_on macos: ">= :tahoe"

  app "Hydragram.app"

  # Ad-hoc signed, not notarized: drop quarantine so Gatekeeper lets it open.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Hydragram.app"]
  end
end
