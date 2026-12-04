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
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.127.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "32e58fd48b9edd475f031f32583884f53f4b9d37ce0f36b61f5debd8b998fa2f"
    sha256                               x86_64_linux: "a8b9e93a6be7a58735a7c70c130f45955724fc872f1a0a332442734d98526ec9"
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
