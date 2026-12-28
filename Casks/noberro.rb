cask "noberro" do
  version "0.12.1"
  sha256 "f4e9648635d1cf5d730c80829b3a47a402af64b4fbf91571f499fb19096c0b9b"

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
