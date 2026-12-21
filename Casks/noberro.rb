cask "noberro" do
  version "0.2.0"
  sha256 "742e93e0771a38bec1c2059fdebf19243564ffa4f991464fa6931be28b2ca602"

  url "https://github.com/felipefdl/noberro/releases/download/v#{version}/Noberro_#{version}_aarch64.dmg"
  name "Noberro"
  desc "Voice coworker for coding agents"
  homepage "https://github.com/felipefdl/noberro"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Noberro.app"

  uninstall quit: "git.felipefdl.noberro"

  zap trash: [
    "~/Library/Application Support/noberro",
    "~/Library/Caches/noberro",
    "~/Library/Logs/noberro",
  ]
end
