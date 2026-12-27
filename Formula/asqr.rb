class Asqr < Formula
  desc "Answer questions an AI agent or a script prepared for you in the terminal"
  homepage "https://github.com/jakobwesthoff/asqr"
  url "https://github.com/jakobwesthoff/asqr/archive/refs/tags/v0.21.1.tar.gz"
  sha256 "7821aad22d4acc3762dece1f00f2e9bba4ad5ebd88c15e8abdd436a609a10cc0"
  license "MPL-2.0"
  head "https://github.com/jakobwesthoff/asqr.git", branch: "main"

  bottle do
    root_url "https://github.com/jakobwesthoff/homebrew-tap/releases/download/asqr-0.21.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "14eb83a1be3b5e919d52466a4993daa55ab9e27c04bdc69ae5df6e14571c2b56"
    sha256 cellar: :any,                 x86_64_linux: "459cc3e04d6dbd9555f52d7ddfdf9811174741bc51eb358308ed8105b98acc19"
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
