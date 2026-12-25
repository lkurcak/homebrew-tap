class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.18.0.tar.gz"
  sha256 "ad3cec65e0f41d441258758e61d96f7b43f0d1fd8a9991757a7b05955f58c973"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.17.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "8cf8033a28472ff97cadd8129b57e4344c5246e9368b84d1ad62f93f35d5411f"
    sha256 cellar: :any,                 x86_64_linux: "41d70aa31eff520cdbcc3504af0fb358333aa72e561c0d47f6b70b40a7a82052"
  end

  depends_on "rust" => :build
  depends_on "gh"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge --version")
  end
end
