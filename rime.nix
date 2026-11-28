{ config, lib, ... }:

let
  rimeDir = "${config.home.homeDirectory}/.config/ibus/rime";
in
{
  # ibus-rime 的配置：default.custom.yaml 是 Rime 全局按键补丁（Ctrl+Space 切换
  # 中英文），ibus_rime.custom.yaml 是外观补丁（预编辑内嵌、直接显示拼音编码）。
  #
  # 这里刻意不用 xdg.configFile：它生成的是指向 /nix/store 的符号链接，而 Rime
  # 判断「配置有没有改动」只看文件 mtime（librime 的 DetectModifications 和
  # ConfigNeedsUpdate）。/nix/store 里文件的 mtime 恒为 1970-01-01（会被换算成
  # 时间戳 0），而 build/default.yaml 里记录的也是 0，两者永远相等，Rime 就认定
  # 配置从未变化——点多少次「部署」都不会重新编译 build/default.yaml，Ctrl+Space
  # 这类按键补丁自然一直不生效。
  #
  # 改成在 activation 里复制文件，mtime 就是每次 switch 的真实时间，下次部署
  # （首页左上角「部署」/ `ibus restart`）才会真正重新编译。注意必须复制而不是
  # 链接，改回 xdg.configFile 会重新引入这个问题。
  home.activation.rimeConfigs = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    rime_dir=${lib.escapeShellArg rimeDir}
    $DRY_RUN_CMD rm -f "$rime_dir/default.custom.yaml" "$rime_dir/ibus_rime.custom.yaml"
    $DRY_RUN_CMD install -D -m 0644 ${./config/default.custom.yaml} "$rime_dir/default.custom.yaml"
    $DRY_RUN_CMD install -D -m 0644 ${./config/ibus_rime.custom.yaml} "$rime_dir/ibus_rime.custom.yaml"
  '';
}
