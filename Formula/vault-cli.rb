class VaultCli < Formula
  desc "CLI for BlindKeep — end-to-end encrypted secret management"
  homepage "https://blindkeep.com"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-x86_64-apple-darwin"
      sha256 "8d8cfde6aaf0946a06068d32392e04afbe1e7ac0dc281bc937d6446f79a8561c"
    end
    on_arm do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-aarch64-apple-darwin"
      sha256 "8dc477241bfa2d706a0943448cd0535a0578776f1238a511974590ab85b7b525"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-x86_64-unknown-linux-gnu"
      sha256 "1b9559dfa89b093d057725a971d84d39c4c1bd25f167bbf6814afb4851646f1d"
    end
    on_arm do
      url "https://github.com/blindkeep-vault/vault-cli/releases/download/v#{version}/vault-cli-aarch64-unknown-linux-gnu"
      sha256 "541227c9daca455aabe3a495af01f2b3bbee1aaa19694c1c45b92e2ad8c5032e"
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
