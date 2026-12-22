class Albauth < Formula
  desc "MCP server for calling HTTP APIs behind an OIDC login proxy"
  homepage "https://dhanesh.github.io/albauth/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dhanesh/albauth/releases/download/v0.4.1/albauth_v0.4.1_darwin_arm64.tar.gz"
      sha256 "2986c8803dd35603aa53e5c9265e87d3cfcaffc135d5537a3a138a44869fc637"
    end
    on_intel do
      url "https://github.com/dhanesh/albauth/releases/download/v0.4.1/albauth_v0.4.1_darwin_amd64.tar.gz"
      sha256 "2eb9004eb7307e8c06391947a65dd422f945efb63c94beb3985536037656e860"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dhanesh/albauth/releases/download/v0.4.1/albauth_v0.4.1_linux_arm64.tar.gz"
      sha256 "42f25fa3aeaff4a7855d78f969b09514d3e022817c2968223d4dc23d73f59122"
    end
    on_intel do
      url "https://github.com/dhanesh/albauth/releases/download/v0.4.1/albauth_v0.4.1_linux_amd64.tar.gz"
      sha256 "bca778a554ae4dbd17b6d38159f9da4893eac6afdaff05735dcc237a879a6ec9"
    end
  end

  def install
    bin.install "albauth"
    pkgshare.install "config.example.toml"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/albauth version")
    assert_match "config.toml", shell_output("#{bin}/albauth --config #{testpath}/config.toml config path")
  end
end
