class ShaderLanguageServer < Formula
  desc "Language server for HLSL, GLSL and WGSL shaders"
  homepage "https://github.com/antaalt/shader-sense"
  url "https://static.crates.io/crates/shader_language_server/shader_language_server-2.1.0.crate"
  sha256 "91b89a956fcc6fd428d36d65ff135342dccec8d21cd08290cbeb2bbe990bac8d"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shader-language-server --version")
  end
end
