class TelegramBot < Formula
  desc "TikTok Telegram Bot in Rust"
  homepage "https://github.com/alevelazcode/rust-telegram-tiktok-bot"
  url "https://github.com/alevelazcode/rust-telegram-tiktok-bot/releases/download/v0.1.0/telegram-bot-macos.tar.gz"
  sha256 "PEGA_AQUI_EL_SHA256"
  version "0.1.0"

  def install
    bin.install "telegram-bot"
  end

  service do
    run [opt_bin/"telegram-bot"]
    keep_alive true
    log_path var/"log/telegram-bot.log"
    error_log_path var/"log/telegram-bot.err.log"
  end

  test do
    system "#{bin}/telegram-bot", "--help"
  end
end
