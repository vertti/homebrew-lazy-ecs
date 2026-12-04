class LazyEcs < Formula
  desc "Interactive terminal UI for navigating AWS ECS clusters"
  homepage "https://github.com/vertti/lazy-ecs"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/vertti/lazy-ecs/releases/download/v1.0.0/lazy-ecs-aarch64-apple-darwin.tar.gz"
      sha256 "72bf6dd746e2ab5c6ed0164c606b094a919e810ea901812c5d1067fbe685076d"
    end
    on_intel do
      url "https://github.com/vertti/lazy-ecs/releases/download/v1.0.0/lazy-ecs-x86_64-apple-darwin.tar.gz"
      sha256 "9b2d9f0c543f36ead0d3603a80b649312ac4a7887bbd0d09d8f983bce785bed3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vertti/lazy-ecs/releases/download/v1.0.0/lazy-ecs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "81f8c3f81449de4f33f59051a0bb5524a86d24aa599b03abd9e9c2c979101955"
    end
    on_intel do
      url "https://github.com/vertti/lazy-ecs/releases/download/v1.0.0/lazy-ecs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5e91313303d67df1df8c302282dc7760224a5562797da191621b4dff1f53d218"
    end
  end

  def install
    bin.install "lazy-ecs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazy-ecs --version")
  end
end
