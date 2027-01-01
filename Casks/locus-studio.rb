cask "locus-studio" do
  version "1.4.10,35"
  sha256 "585266d38c272dfda956426710a9cb67f3713bd45296087b7a5966a14d4e1434"

  url "https://github.com/EnterLocus/locus-support/releases/download/locus-studio-v#{version.csv.first}-b#{version.csv.second}/LocusStudio-#{version.csv.first}-b#{version.csv.second}.dmg"
  name "Locus Studio"
  desc "Preview Locus Rooms, Views and Scenes for Apple Vision Pro"
  homepage "https://enterlocus.com/locus-studio/"

  livecheck do
    url "https://github.com/EnterLocus/locus-support"
    regex(/^locus-studio-v(\d+(?:\.\d+)+)-b(\d+)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["tag_name"]&.match(regex)
        "#{match[1]},#{match[2]}" if match
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Locus Studio.app"

  # Uninstalling keeps ~/Library/Containers/com.enterlocus.studio,
  # which holds the preview folder and saved feedback.
end
