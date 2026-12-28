class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.23.0.tar.gz"
  sha256 "8c6bee9cfbdc1bd21948a1b6b1e5bf8e4daafa5b993cc668de00844743f6ad3a"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.23.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "f299ae4954cdadab3635ffc0f47ba50e3df11b8c24589ab0ecb4604b49abdcd7"
    sha256 cellar: :any,                 x86_64_linux: "522afe6cb77354cc057708f8efb278002ed2946fcea2da9ba0f834e4aa6304ed"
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
