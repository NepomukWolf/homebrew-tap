class Mdglance < Formula
  desc "Keyboard-first Markdown and SVG previewer for terminal workflows"
  homepage "https://github.com/NepomukWolf/mdglance"
  url "https://static.crates.io/crates/mdglance/mdglance-0.3.0.crate"
  sha256 "4388033b5eff066b90a5cabe0c3416a3bdbcde01eae6be8ebea53d0f206f0add"
  license "MIT"
  head "https://github.com/NepomukWolf/mdglance.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/nepomukwolf/tap"
    rebuild 1
    manifest_sha256 "9b3a2540252ae3735105dd8ea3a76f544f43d9e21fd881b743ef413dd075ec92"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c88a19a826f2fe16714c065a6ea79d12dada649b88f347c6bc734857380a24cf"
  end

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdglance --version")
  end
end
