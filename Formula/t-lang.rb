class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.136.1.tar.gz"
  sha256 "02426cac7669dd92995330510f20314711a48997f786814e3e99c9b42e9572d8"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.136.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "88c20f5ba670f42d36dcfc7a87b95e8da301c3210dbbe2f52df0d52f2dee9065"
    sha256                               x86_64_linux: "2b61b47c9656c39185ace1b74c41ef6bf4615495dcf4f8e3c3af35fab7b798d2"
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
