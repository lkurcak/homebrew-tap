class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.129.1.tar.gz"
  sha256 "7c97d2a3ca63db50417500068aa6d13e21692c6db8b42966d377c9b4664e2764"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.129.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "e6a45981d00a2330d6b2a17cd269324e4a82c7dab8b8f81135b81870a183fcde"
    sha256                               x86_64_linux: "0963eceba5038fa51f2a24f4a2024da2819e80111bc45340a050d07acef132f8"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    # The test's program is t-lang's own, so its tests keep it working.
    pkgshare.install "examples/brew.t"
  end

  test do
    assert_equal "3628800\n", shell_output("#{bin}/t run #{pkgshare}/brew.t")
  end
end
