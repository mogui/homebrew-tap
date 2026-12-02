cask "hydragram" do
  version "0.1.1"
  sha256 "f54a13261d9b556620e2704a6f5272cfe56ce8420a1148eab92175cf50b570e8"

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
