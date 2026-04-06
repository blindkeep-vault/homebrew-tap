class VaultCli < Formula
  desc "CLI for BlindKeep — end-to-end encrypted secret management"
  homepage "https://blindkeep.com"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-x86_64-apple-darwin"
      sha256 "8340a9cdbfd31ac0469101ff4566c223535fff88ab94189edb671b3685fb27ac"
    end
    on_arm do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-aarch64-apple-darwin"
      sha256 "130e4c0f07c3e6805498c6b6a420a3f7110579c6f45c64c95c018d067b2903c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-x86_64-unknown-linux-gnu"
      sha256 "5a5f550d1919cefc02aa5c628264d61d84dd53f5318091da98023aa636284110"
    end
    on_arm do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-aarch64-unknown-linux-gnu"
      sha256 "bccef8ac4057eda9031c2bac0886298abfef4d4698d001c98c55ffc856fb0646"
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
