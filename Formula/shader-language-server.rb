class ShaderLanguageServer < Formula
  desc "Language server for HLSL, GLSL and WGSL shaders"
  homepage "https://github.com/antaalt/shader-sense"
  url "https://static.crates.io/crates/shader_language_server/shader_language_server-2.1.1.crate"
  sha256 "b952c7dcac7437ad6ad88255571a1a9c5f8814adca10a4d8a36c89316c4b6be3"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shader-language-server --version")
  end
end
