cask "fortibar" do
  version "1.9.0"
  sha256 "6405005fa1de0cbcc5c38e19c718de454d3fa739a47da57a618dab188524254f"

  url "https://github.com/RomanVassilchenko/FortiBar/releases/download/v#{version}/FortiBar_v#{version}.dmg"
  name "FortiBar"
  desc "Menu bar client for FortiGate SSL VPN, built on openfortivpn"
  homepage "https://romanvassilchenko.github.io/FortiBar/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "openfortivpn"
  depends_on macos: :ventura

  app "FortiBar.app"
  binary "#{appdir}/FortiBar.app/Contents/MacOS/FortiBar", target: "fortibar"

  # Upgrades run the old version's uninstall: keep the sudo rule and helper here, only --zap removes them
  uninstall quit: "com.romanvassilchenko.FortiBar"

  zap delete: [
        "/etc/sudoers.d/fortibar",
        "/Library/PrivilegedHelperTools/com.romanvassilchenko.FortiBar",
      ],
      trash:  [
        "~/Library/Application Support/FortiBar",
        "~/Library/Logs/FortiBar",
      ]
end
