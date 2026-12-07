class Asqr < Formula
  desc "Answer questions an AI agent or a script prepared for you in the terminal"
  homepage "https://github.com/jakobwesthoff/asqr"
  url "https://github.com/jakobwesthoff/asqr/archive/refs/tags/v0.20.0.tar.gz"
  sha256 "0c5139a64f7cda562f26fa3cb7307fff4ccbc99dcabf4fb30992e33c97c36489"
  license "MPL-2.0"
  head "https://github.com/jakobwesthoff/asqr.git", branch: "main"

  bottle do
    root_url "https://github.com/jakobwesthoff/homebrew-tap/releases/download/asqr-0.20.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "d04d7396b5f4703397b991f99aea49be103f15e855e5b4f9d951200228e01ff3"
    sha256 cellar: :any,                 x86_64_linux: "08922e5c0ecc117de230fcab81d6100a18c17e9aa43e1a56a5c7afec53ccd54b"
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
