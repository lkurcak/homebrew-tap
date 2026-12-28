class Gud < Formula
  desc "Interactive git helper"
  homepage "https://github.com/lkurcak/gud"
  url "https://github.com/lkurcak/gud/archive/refs/tags/v0.1.11.tar.gz"
  sha256 "159c8c1e6b07538cefce53fc631c7586b2e6d55887a144e73508dafcaf98cc40"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/gud.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/gud-0.1.11"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "d5b4c821ca50341e3d1f04c380a7f6b5c4b51337c2cea1bd1eee43304def1623"
    sha256 cellar: :any,                 x86_64_linux: "6358a61b5ce82937c355305f7ad24fff1ddaa556710d8abfa21728808f8170ea"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system bin/"gud", "--help"
  end
end
