# 把默认写到 $HOME 根目录的工具数据收敛到 XDG 目录（~/.config、~/.cache、~/.local/share、~/.local/state）。
#
# 这些变量同时写进两处，缺一不可：
#   - home.sessionVariables：生成 ~/.nix-profile/etc/profile.d/hm-session-vars.sh，终端 shell 读到；
#   - systemd.user.sessionVariables：生成 ~/.config/environment.d/10-home-manager.conf，
#     由 systemd --user 启动的 GUI 应用（VS Code、GNOME 中启动的程序）读到。
#
# 修改后需要 `home-manager switch --flake ~/.config/home-manager` 并重新登录，
# systemd 用户管理器才会重新读取 environment.d。旧目录此时可以删除。
#
# 各工具的历史数据已从旧路径迁移到下面声明的新位置。
# 保持原状的：~/.ssh、~/.gnupg、~/.pki（工具硬编码或被信任路径引用，不建议挪）、
# ~/.nix-profile（Home Manager 的 profileDirectory，Qt 变量也指向它）、
# ~/.var（Flatpak 不支持 XDG 迁移）。
# ~/.vscode 和 ~/.minecraft 用软链接指向 ~/.local/share/，因为 VS Code 扩展目录和
# 官方 Minecraft 启动器都不支持通过环境变量改路径。
{ config, ... }:

let
  home = config.home.homeDirectory;

  vars = {
    # Codex CLI 的配置、会话与日志（默认 ~/.codex）
    CODEX_HOME = "${home}/.config/codex";

    # Claude Code（VSCode 扩展内置 CLI）的配置（默认 ~/.claude）
    CLAUDE_CONFIG_DIR = "${home}/.config/claude";

    # CUDA JIT 编译缓存（默认 ~/.nv）
    CUDA_CACHE_PATH = "${home}/.cache/nv";

    # bash 历史文件（默认 ~/.bash_history）
    HISTFILE = "${home}/.local/state/bash/history";

    # Android SDK / adb / 模拟器数据（默认 ~/.android）
    ANDROID_USER_HOME = "${home}/.local/share/android";
    ANDROID_AVD_HOME = "${home}/.local/share/android/avd";

    # npm 缓存（默认 ~/.npm）
    NPM_CONFIG_CACHE = "${home}/.cache/npm";

    # DSH（DeepSeek Harness）数据根：会话、凭据、storages、profiles（默认 ~/.dsh）
    # 旧目录用同仓库的 scripts/migrate-dsh-home.sh 迁移（需先停掉 DSH）。
    DSH_HOME = "${home}/.local/state/dsh";
  };
in

{
  home.sessionVariables = vars;
  systemd.user.sessionVariables = vars;
}
