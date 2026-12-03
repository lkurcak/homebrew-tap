class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.121.0.tar.gz"
  sha256 "f2f49d48c8919b5dd4e490fd3a62909703a579e9ad60402a8658971799f3b23e"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.121.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "3326dec14e40103b8b7c5f426eb4a3a7ca5f6fe7e848fe172b9dd919ce85f842"
    sha256                               x86_64_linux: "c9092cbe2639b2f0dcdcc4232247d5034985b81f4075f79b6640e69d076130c6"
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
