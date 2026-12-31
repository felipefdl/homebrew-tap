cask "noberro" do
  version "0.13.0"
  sha256 "f55e9c4be05ab9b86c5ace4f4f8b32e6b72350625404d2e26609d5ca9676d527"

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
