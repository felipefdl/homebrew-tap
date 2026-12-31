cask "noberro" do
  version "0.15.0"
  sha256 "66748e42037f4410a2150ec46d7f55d2118fc2fe7e41b5eea2ceafa1c79565df"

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
