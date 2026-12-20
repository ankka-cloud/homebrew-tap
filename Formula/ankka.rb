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
  version "0.22.0"
  license "Apache-2.0"

  # One native executable per platform, needing no JVM.
  on_macos do
    on_arm do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-macos-arm64.tar.gz"
      sha256 "33ae1dc96658dde5865e4a8b7ec5ef73cd0a513c71fe2792b9013c1c1ae154e6" # macos-arm64
    end
    on_intel do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-macos-x64.tar.gz"
      sha256 "c7d2e5801bd89a898af235e1e607d8d21b4327b951088c1074610773ecd78757" # macos-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-linux-arm64.tar.gz"
      sha256 "5f27374adb04b50d41f9a49677edbd3540acd4499df2b6aeafd99145d728f7fe" # linux-arm64
    end
    on_intel do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-linux-x64.tar.gz"
      sha256 "4329f4509d98fed01ba5cd2eebf659eebf7722f48d1b8268edc2b31c93df68d6" # linux-x64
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
