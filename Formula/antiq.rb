class Antiq < Formula
  desc "Your idle folders, kept like antiques"
  homepage "https://antiq.westhoffswelt.de"
  url "https://github.com/jakobwesthoff/antiq/archive/refs/tags/v1.10.1.tar.gz"
  sha256 "44e25855cfe284ee099d53e33e46e9cc22a67c4cef25da83fa1d4f08e088adbc"
  license "MPL-2.0"
  head "https://github.com/jakobwesthoff/antiq.git", branch: "main"

  bottle do
    root_url "https://github.com/jakobwesthoff/homebrew-tap/releases/download/antiq-1.10.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "32d91e0e1421426d91e58d56c66ffa690ce0ada3f990bbe4e2d69485bf5e2d65"
    sha256 cellar: :any,                 x86_64_linux: "cfd25d2924fb5bac88342eca456bea0af4fedebc3443796f785f930b66e5bd58"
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
