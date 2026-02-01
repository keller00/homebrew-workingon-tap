class Workingon < Formula
  desc "CLI to track what you're working on"
  homepage "https://github.com/keller00/workingon"
  url "https://github.com/keller00/workingon/archive/refs/tags/v1.4.1.tar.gz"
  sha256 "4851dc9967316c07711364e434c15abccaf1f922b4e08b4911ed8ba0863aa44d"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/keller00/homebrew-workingon-tap/releases/download/workingon-1.4.1"
    sha256 cellar: :any,                 arm64_tahoe:  "3ee1eb744bf1ff69e683ed0049829ef50bb0824661c9e0c1cab010abb22f5d47"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bc231bf4640c6471a96528131b4e59ddccb182190f9bacaaa014485ee92fd22a"
  end

  depends_on "rust" => :build
  depends_on "sqlite"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system bin/"workingon", "--help"
    system bin/"workingon", "ls"
  end
end
