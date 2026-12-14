class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.140.0.tar.gz"
  sha256 "252f3cdf8734c6b27ee9bc2126f56417476b437dd1255fcf33af1b4216b3ff16"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.140.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "61770a8957db15296330d9bcf8dc3866bc48403d97d301fb6f62800eef2c54e6"
    sha256                               x86_64_linux: "623297b9d8c36204792e6a7b0c3ae89ab5935fc26f2c79ec9009c89ae2782960"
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
