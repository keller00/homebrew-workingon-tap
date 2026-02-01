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
    root_url "https://github.com/keller00/homebrew-workingon-tap/releases/download/workingon-1.3.0"
    sha256 cellar: :any,                 arm64_tahoe:  "2aeae9352f4aad8360aebcff48947da54ce5f5e2287f3229b1c5b8c7d92da92c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a8477007e4700ad1f1e27cf0f65f5bd4f3ae715c1a2b23fd4ce7a3fba63eb4d3"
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
