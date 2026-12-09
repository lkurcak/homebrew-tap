class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.138.1.tar.gz"
  sha256 "b56a70b664428685af7348678132c0f0948a2b3c4d563f287c6b106342644ec1"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.138.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "d5258eccbde41e4d27cebc6393cffefdccb4581d1d7e17b75d7cbc7b63e46378"
    sha256                               x86_64_linux: "a0cb2814ed4f7569f92affb9c3af90b07d57d2cdb1f069af95458d26fc127953"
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
