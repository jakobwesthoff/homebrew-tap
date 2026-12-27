class Asqr < Formula
  desc "Answer questions an AI agent or a script prepared for you in the terminal"
  homepage "https://github.com/jakobwesthoff/asqr"
  url "https://github.com/jakobwesthoff/asqr/archive/refs/tags/v0.21.0.tar.gz"
  sha256 "1b8901630ea37bbf4ffac0ac48e2b1d95efc2065aae165f8cceeb98f0e63e115"
  license "MPL-2.0"
  head "https://github.com/jakobwesthoff/asqr.git", branch: "main"

  bottle do
    root_url "https://github.com/jakobwesthoff/homebrew-tap/releases/download/asqr-0.21.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "20b571f897a4486292c6a844e18b8fb2170839b998d05320f7a400e4c728abeb"
    sha256 cellar: :any,                 x86_64_linux: "d5d02bb757afa6dbbead010efd0aa7a63040f53263b7ed677df89e0f23e21304"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asqr --version")
    (testpath/"session.json").write shell_output("#{bin}/asqr new")
    assert_match "valid", shell_output("#{bin}/asqr validate #{testpath}/session.json")
  end
end
