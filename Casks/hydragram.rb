cask "hydragram" do
  version "0.1.0"
  sha256 "9232a302362f6a4f1473be523d804f25733457481aa9669415150ef4f3d1ec09"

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
