class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.135.0.tar.gz"
  sha256 "199ba591d45c7e35094e74f2e850c84bc9eac61b129e5c2ffded97062dc056a9"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.135.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "dc073e896fe8931a2b0b259a6efeb37695c5a3ccf94f47a5c63046b137d8985f"
    sha256                               x86_64_linux: "62a8e959fd0e2c62bcf36140c340220416e2e1d51c8a02043eca5e008a25e3d6"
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
