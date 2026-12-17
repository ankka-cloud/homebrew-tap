# The ankka CLI, for `brew install ankka-cloud/tap/ankka`.
#
# Generated. In the ankka repository the version and the checksums are placeholders; the release
# workflow's `homebrew` job reads the checksum published beside each native build on the tag's GitHub
# release, writes the tag's version and those checksums in here — each checksum by the platform named
# in the comment on its line — and pushes homebrew/ to ankka-cloud/homebrew-tap. Changes go to
# the ankka repository, not to the tap.
class Ankka < Formula
  desc "Command-line client for ankka, a serverless platform for agentic AI"
  homepage "https://docs.ankka.cloud/"
  version "0.21.0"
  license "Apache-2.0"

  # One native executable per platform, needing no JVM.
  on_macos do
    on_arm do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-macos-arm64.tar.gz"
      sha256 "6cf1f50cdb37a2fda92792a668a91c0fe7d4bb2e86f0285e495fe4af16a1928c" # macos-arm64
    end
    on_intel do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-macos-x64.tar.gz"
      sha256 "242cde0380851432b3d6d17a41dbfa1c3a74b4c3a51d45070e45fd87fdfc1e5f" # macos-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-linux-arm64.tar.gz"
      sha256 "54b2ef0a8227fd0881130b2e842275b7c82f0e5765824b9e029034b45e16519a" # linux-arm64
    end
    on_intel do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-linux-x64.tar.gz"
      sha256 "f0f6d68176fbd55e2337c14bb61bd19527b05541e5f9cbbdcd7e225276086f9d" # linux-x64
    end
  end

  def install
    bin.install "ankka"
  end

  def caveats
    <<~EOS
      `ankka init` creates a Scala service from the template by running `sbt new`, so it needs sbt:
        brew install sbt
      Every other command works without it.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/ankka version").strip
  end
end
