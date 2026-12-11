class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.139.0.tar.gz"
  sha256 "e60d9f1c6d88f0f920bf30378b3d7b33bae2127de359ad0b34686455df3922e2"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.139.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "e89c7e04299821a85c1f20702704b9de32a6d70b3e3c6d3795e8dd7ad3117bf1"
    sha256                               x86_64_linux: "0f98a636b4b816ad96ab5dd01e6039ab314312c368517b57f77e26ba9fae6fd2"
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
