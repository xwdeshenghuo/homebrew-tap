class ShukaPrice < Formula
  desc "AI subscription price checker CLI and MCP server (ChatGPT Plus, Claude Pro, Gemini)"
  homepage "https://shukaplanet.com/developers/mcp/"
  url "https://github.com/xwdeshenghuo/shuka-price/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "847d0479d54d5e296fb9206590dc1b7e5b9f92a4b344433fc21bd8b06ba848a3"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"shuka-price").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/shuka-price.js" "$@"
    EOS
  end

  test do
    assert_match "ChatGPT", shell_output("#{bin}/shuka-price list")
  end
end
