# ReCompiled Steel — Preparação e Build VER40

## Base / preservação
- Upstream: `tokeneffortports/ReCompiledSteel`, base 0.3.0, commit d16444f.
- Fork público: https://github.com/v39192503-ux/ReCompiledSteel
- Branch: `ver40-android-prep`; `origin` continua upstream e `ver40` aponta ao fork.
- Original do RealSteel em `projetos/RealSteel` preservado. Game/TU/saves/config/logs não foram apagados nem enviados ao GitHub.
- Dados privados copiados somente para `work/game` e `work/tu`, caminhos ignorados pelo Git. Shader cache também é privado/ignorado.

## Fork VER40 — concluído
- Skin VER40 Neon: paleta cyan/púrpura/laranja; selector Classic / VER40 Neon em Settings > Controls > Touch controls skin.
- Aparência apenas: layout, hitboxes, input e funções dos botões permanecem; cores personalizadas de Arrange têm prioridade.
- Android README e source-check CI atualizados.
- CI source-check manual passou: https://github.com/v39192503-ux/ReCompiledSteel/actions/runs/46747184838

## Preparação e ferramentas — concluídas
- WSL Ubuntu 24.04 instalado e inicializado.
- Android SDK cmdline-tools, platform 35, build-tools 35.0.0, NDK 29.0.14206865 e JDK 17 instalados.
- SDK ReXGlue Android ARM64 compilado no GitHub Actions e baixado localmente.
- XenosRecomp Linux compilado; shader cache gerado: 406 shaders (96 vertex/310 pixel), 497 containers; `generated/shader_cache.cpp` 1,818,574 bytes.
- Scripts de provisionamento/build: `android/dev/setup_wsl_toolchain.sh`, `setup_wsl_build_deps.sh`, `build_host_sdk_wsl.sh`, `build_wsl_apk.sh`, `package_apk_wsl.sh`.
- CI host SDK run 4 passou: https://github.com/v39192503-ux/ReCompiledSteel/actions/runs/46754904659. O artefato Ubuntu 26 tinha GLIBC 2.43 e não roda no WSL Ubuntu 24; workflow atualizado para Ubuntu 24 + Clang 19/GCC 14 e flags compatíveis. Run 5 está em andamento: https://github.com/v39192503-ux/ReCompiledSteel/actions/runs/46758252974.
- Source checks no commit final passaram (run 17): https://github.com/v39192503-ux/ReCompiledSteel/actions/runs/46758252514.
- SDK host codegen local ReXGlue 0.10.0-dev.g509ed5bf compilado e testado.

## Build nativo — concluído
- ReXGlue codegen: sucesso, 127 arquivos gerados; 0 unchanged/deleted na primeira geração.
- TU aplicado: XEX base 0.0.0.5 -> versão 0.0.3.5, Title ID 584111E0.
- Codegen mostrou alguns avisos de branches/funções não resolvidas, mas terminou sem erro.
- `libmain.so` Android arm64 compilada com sucesso; arquivo antes de strip: 63,090,760 bytes. APK inclui versão stripped de 21,616,248 bytes.
- Build usa Android platform 30/NDK 29, ABI arm64-v8a.

## APK — compilado, assinado e verificado
- APK local: `release/ReCompiledSteel-android-arm64-0.3.0.apk` (não incluído no Git).
- Package: `com.recompiledsteel.app`; versionName 0.3.0; versionCode 300.
- APK: 15,652,211 bytes; SHA-256 `0a00a612f0dd1020df7526849c91760f6a26a9a4cb1145e888d0dfbd2a04335b` (rebuild final).
- Assinatura verificada com apksigner: v3, RSA 2048, certificado Android Debug; 1 signer.
- Inclui libs arm64: `libmain.so`, `librexruntime.so`, `libc++_shared.so`, `libadrenotools.so`, `libhook_impl.so`, `libmain_hook.so`, `librscrash.so`, `librssetup.so`.
- Manifest/launcher verificados. APK contém código/recursos, não game data privado.
- javac path-space issue corrigido no script; APK foi empacotado desde um path WSL sem espaços.

## Teste no aparelho — pendente
- `adb devices` no WSL retornou lista vazia; POCO F5 não está conectado/autorizado via ADB nesta sessão.
- APK ainda não foi instalado/testado em dispositivo: launcher, file installer, skin touch, controles, gameplay, estabilidade, FPS/frametime e logs permanecem pendentes.
- Não publicar release APK nem declarar runtime final até teste no POCO F5.

## Próximas etapas
1. Conectar POCO F5 por USB, ativar USB debugging e autorizar o PC; confirmar que aparece em `adb devices`.
2. Instalar APK e validar primeira inicialização, permissões, menu e instalação dos arquivos privados.
3. Testar Classic/VER40 Neon, controles, combate, Vulkan/Turnip, estabilidade e performance; capturar logcat/native logs.
4. Resolver eventuais erros runtime; somente então preparar publicação release.

## Preservação / privacidade
- Game/TU original, saves, logs e configs preservados; nada disso foi enviado ao GitHub.
- `work/`, shader cache, SDK baixado e APK release estão ignorados pelo Git.
- APK local está assinado com debug keystore de side-load; não é assinatura de produção.
