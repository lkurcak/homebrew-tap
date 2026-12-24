class Gud < Formula
  desc "Interactive git helper"
  homepage "https://github.com/lkurcak/gud"
  url "https://github.com/lkurcak/gud/archive/refs/tags/v0.1.10.tar.gz"
  sha256 "f695606c51090da26c8aa73316bfdfff8bc593943aa06a3a6404beb8bf46bb1e"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/gud.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/gud-0.1.10"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "910acafa4a45de05fbd4ebf21a94f5a277e269fd052f45dff60ed88f927b4340"
    sha256 cellar: :any,                 x86_64_linux: "2479bfd1dad1032755eefe1de477cc56555e909b277ec66b1d74384c71994763"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system bin/"gud", "--help"
  end
end
