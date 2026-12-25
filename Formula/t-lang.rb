class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.149.0.tar.gz"
  sha256 "6e04d424794fcc37c9400995912bc39fb0449eab9f65c983fc1ad2840359c87f"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.148.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "b3bcc796529f6828046274eca45796338fcd406d0a93f6d207b8dcee6358ab75"
    sha256                               x86_64_linux: "4794ac4b11952484e49b6c266fe59fcc5866b77d8d5213929ba73771ec2fad93"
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
