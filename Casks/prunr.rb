cask "prunr" do
  version "0.1.5-alpha.24,25"
  sha256 "676b04b64494cefce12f1fcd0e039bc2faf9bec97abdbccaf8b1b471cb24ac57"

  url "https://github.com/merlinkraemer/prunr/releases/download/v#{version.csv.first}/Prunr-#{version.csv.first}-build#{version.csv.second}-macos.dmg"
  name "Prunr"
  desc "Menu bar app that shows what is filling your disk"
  homepage "https://github.com/merlinkraemer/prunr"

  livecheck do
    url :url
    regex(/^Prunr[._-]v?(\d+(?:\.\d+)+(?:-[a-z]+\.\d+)?)[._-]build(\d+)[._-]macos\.dmg$/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Prunr.app"

  zap trash: [
    "~/Library/Application Support/Prunr",
    "~/Library/Caches/com.prunr.app",
    "~/Library/HTTPStorages/com.prunr.app",
    "~/Library/Preferences/com.prunr.app.plist",
  ]
end
