class Antiq < Formula
  desc "Your idle folders, kept like antiques"
  homepage "https://antiq.westhoffswelt.de"
  url "https://github.com/jakobwesthoff/antiq/archive/refs/tags/v1.10.0.tar.gz"
  sha256 "7ab185c76e4b330fb1d44d2289f29df25b5551875b971432a8007cae047683e0"
  license "MPL-2.0"
  head "https://github.com/jakobwesthoff/antiq.git", branch: "main"

  bottle do
    root_url "https://github.com/jakobwesthoff/homebrew-tap/releases/download/antiq-1.10.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "3c5e2470a7bb8278c9d03018eb6cd5cc949096a4490f4a810553220ac034127a"
    sha256 cellar: :any,                 x86_64_linux: "d18763546755ffa1d77253b7f9beed07a962c0d0853f16e7ce287bd4a66cb13b"
  end

  depends_on "rust" => :build
  # `antiq push` needs rsync 3.2.4 or newer and passes over the openrsync
  # that macOS ships.
  depends_on "rsync"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/antiq --version")
    assert_match "Your idle folders", shell_output("#{bin}/antiq --help")
  end
end
