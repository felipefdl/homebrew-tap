cask "noberro" do
  version "0.10.0"
  sha256 "13fb3c5f24da780aead6d734d1428f8f1c273fe443914824dfb402a8b548eca1"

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
