class VaultCli < Formula
  desc "CLI for BlindKeep — end-to-end encrypted secret management"
  homepage "https://blindkeep.com"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-x86_64-apple-darwin"
      sha256 "7bb8b3690e0e0568ab67008ca38fd8330051287e87b6bbb42ca36aaddece316f"
    end
    on_arm do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-aarch64-apple-darwin"
      sha256 "c5c6c045789bd6f27ea4e950b444451af3850d83da055a26610e820fc19dced0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-x86_64-unknown-linux-gnu"
      sha256 "8b117684eab52464c3e0ee0de0e02c9ff6b6c1b2fa84b2290200f542e7fc67ae"
    end
    on_arm do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-aarch64-unknown-linux-gnu"
      sha256 "81ee4be2726d6b07cefcd2c1b5a29df80a302b2fb3860c8f50646b3d3d6df0e1"
    end
  end

  def install
    binary = Dir["vault-cli-*"].first || "vault-cli"
    bin.install binary => "vault-cli"
  end

  test do
    assert_match "vault-cli", shell_output("#{bin}/vault-cli --help")
  end
end
