class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.23.0.tar.gz"
  sha256 "8c6bee9cfbdc1bd21948a1b6b1e5bf8e4daafa5b993cc668de00844743f6ad3a"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.22.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "82f11450651188b6e49c06a1f7687ee2fa633f86be461ec0661fe246d3f64c9f"
    sha256 cellar: :any,                 x86_64_linux: "59166737db2e7633c6c88f987c029b59a483d8517d039af06dceca27b5282d16"
  end

  depends_on "rust" => :build
  depends_on "gh"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge --version")
  end
end
