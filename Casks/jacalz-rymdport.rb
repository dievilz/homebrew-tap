cask "jacalz-rymdport" do
  name "Rymdport"
  desc "Cross-platform application for easy encrypted file, folder, and text sharing between devices"
  homepage "https://rymdport.github.io/"

  version "v3.9.1"
  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "f1a492e9b024a6dd68fdc2a909965f40dc898b66b07b4de5be5204e83bac9a08",
         intel: "daa654871ced61303bd35824d85d3422e3031aa3592b2cb20757346392792d44"

  url "https://github.com/Jacalz/rymdport/releases/download/#{version}/rymdport-#{version}-macOS-#{arch}.zip"

  auto_updates true
  depends_on :macos

  app "Rymdport.app"

  uninstall quit: "io.github.jacalz.rymdport"

  zap trash: [
    "~/Library/Preferences/io.github.jacalz.rymdport.plist",
    "~/Library/Saved Application State/io.github.jacalz.rymdport.savedState",
  ]
end
