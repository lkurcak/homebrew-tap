class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.19.0.tar.gz"
  sha256 "511c11a5621fdb6440c293f0bb88a08a7891575620d5ec4639421bd979b4f313"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.18.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "7b54bf5a934cd94f49a42a49f9b8ca5dc6617815c05d28011a197a3bba997316"
    sha256 cellar: :any,                 x86_64_linux: "d3beeb779c191128b56df321a9a2d679834fb419af0f00052d6b3d9e34c47ab0"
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
