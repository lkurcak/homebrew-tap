class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.128.0.tar.gz"
  sha256 "c8682f775e1f016ecced74458b6674f1bdf85934036114b1908495cd0aad2c70"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.128.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "30ef232d090cf30f6fa1d64177a9fe2612d9a4026b4c522beeda55e0d83adc75"
    sha256                               x86_64_linux: "aa14269a8f1d3045d100a93a8773ee33ed0e4e97038baf81e8dc3e3b7fd8876d"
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
