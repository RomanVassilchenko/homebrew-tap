cask "fortibar" do
  version "1.8.2"
  sha256 "4eedc26fb19c2cd7a093a26b09a89d1d5ca7bfb3ab886897d8e6a889cfcf1f96"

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
