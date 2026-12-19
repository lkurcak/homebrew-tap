class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.144.0.tar.gz"
  sha256 "c04501dea6b48120bdf96d8448e80e8c03d27f0db564013ea3b7d4d0d9b7d3da"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.144.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "98997ddf2cda99271274f4b9dd7f87d707f5cc325ce08112531233bd529812b4"
    sha256                               x86_64_linux: "251ee8b9076d12f7532095e04b19ef60b954c8caf8801ac3b2d9251f08caff33"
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
