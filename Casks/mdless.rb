cask "mdless" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.6"
  sha256 arm:  "cdaec749cc15198e626671c3e2f579e7bed24f13322fc56f4b5f97ea622d18c4",
          intel: "36fdfb05eef86c7fe5c37ce494b51a39287842a5603b89560cb6e19a1527a970"

  url "https://github.com/raykrueger/mdless/releases/download/v#{version}/mdless-macos-#{arch}",
      using: :curl

  name "mdless"
  desc "Terminal-based markdown file viewer"
  homepage "https://github.com/raykrueger/mdless"
  license "Apache-2.0"

  binary "mdless"

  test do
    system "mdless", "--version"
  end
end
