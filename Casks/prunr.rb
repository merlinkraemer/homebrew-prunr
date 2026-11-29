cask "prunr" do
  version "0.1.5-alpha.27,28"
  sha256 "7203273daf05cb1823c8d53224c616d52d88b80fe7e59446a9d89f01f8a5af63"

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
