class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.130.0.tar.gz"
  sha256 "381a3aeadbf879daf016a8167b05e2955476df7ca00a61b03b1afd7037423f5f"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.130.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "13e36fcee2f157e3897d9f0e17f694d2cdc7600df21aaeb6ec4b4e6ccc34ec40"
    sha256                               x86_64_linux: "252edda612c94ca1eb382c0c068603ba3362e774f4ff91bba1fdf3937bab4972"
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
