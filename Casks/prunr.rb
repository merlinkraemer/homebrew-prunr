cask "prunr" do
  version "0.1.5-alpha.26,27"
  sha256 "65eab25380ce57d2c40238e04612cf81579bf4b52115c37294ebf7fcf7da1375"

  url "https://prunr-web.vercel.app/api/download?src=brew&v=#{version.csv.first}&b=#{version.csv.second}",
      verified: "prunr-web.vercel.app/api/download"
  name "Prunr"
  desc "Menu bar app that shows what is filling your disk"
  homepage "https://github.com/merlinkraemer/prunr"

  livecheck do
    url "https://github.com/merlinkraemer/prunr"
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
  depends_on macos: :sonoma

  app "Prunr.app"

  zap trash: [
    "~/Library/Application Support/Prunr",
    "~/Library/Caches/com.prunr.app",
    "~/Library/HTTPStorages/com.prunr.app",
    "~/Library/Preferences/com.prunr.app.plist",
  ]
end
