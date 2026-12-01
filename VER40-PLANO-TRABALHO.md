[Reading 44 lines from start (total: 44 lines, 0 remaining)]

# ReCompiled Steel — Preparação VER40

## Estado inicial
- Fonte oficial clonada localmente em projetos/ReCompiledSteel-Source.
- Upstream: tokeneffortports/ReCompiledSteel, versão-base 0.3.0, commit d16444f.
- Pasta projetos/RealSteel com game/TU/saves/config/logs foi preservada sem alterações.

## Diagnóstico Android de 01/12/2026
- Logcat identifica ReCompiledSteel 0.2.0, Android 15/API 35, Vulkan com driver custom Turnip v27.0.0-R3.
- Configuração: 1280x720, cap 60 FPS, textura Full, crowd ligado, DOF ligado, MSAA+FXAA, anisotrópico 8x.
- Logs nativos registram BaseHeap::Alloc failed to find contiguous range e PhysicalHeap::Alloc unable to alloc physical memory in parent heap durante inicialização.
- Posteriormente renderer ativo e contadores sucessivos de 120/240/360/480 frames em ~60 FPS. Não comprovam crash; mostram falhas de alocação a investigar.
- app in the background: window dropped indica perda da janela ao app ir para segundo plano, não prova isolada de crash.
- Diagnóstico zip não inclui o log nativo completo.

## Fork VER40 — realizado
- Fork público criado: https://github.com/v39192503-ux/ReCompiledSteel
- Branch de desenvolvimento publicada: ver40-android-prep
- Commits principais: 7dc0dfd (plano inicial), 1107c40 (skin e workflow), a6a77fe (ajuste CI).
- Remoto local ver40 aponta para fork; origin continua no upstream.
- Skin VER40 Neon implementada como paleta vetorial cyan/púrpura/laranja.
- Seletor Classic / VER40 Neon adicionado em Settings > Controls > Touch controls skin.
- Skin altera aparência apenas; hitboxes, layout, input e funções dos botões permanecem. Cores customizadas do Arrange têm prioridade.
- Android README documenta a nova skin.
- Workflow GitHub Actions .github/workflows/ver40-source-checks.yml valida sintaxe dos scripts bash, presença da implementação/documentação e whitespace dos arquivos modificados.
- CI manual passou: https://github.com/v39192503-ux/ReCompiledSteel/actions/runs/46747184838

## Build Android — preparação avançada
- CI compilou o SDK ReXGlue Android arm64 com sucesso; artefato `rexglue-android-arm64-sdk` (64,9 MB) baixado e extraído localmente, dentro de `android/local-sdk-artifact/` (ignorado pelo Git).
- O `work/game` e `work/tu/pac` foram preenchidos com cópia dos arquivos locais do RealSteel; hash dos dois `default.xexp` (game e TU) conferiu idêntico. A origem continua preservada.
- Ubuntu 24.04 WSL foi instalado e iniciou corretamente.
- Toolchain Linux/Android concluída: Ubuntu WSL, CMake, Ninja, Git, Python, clang 18, JDK 17, Android cmdline-tools, NDK 29, Platform 35, Build Tools 35. Script reutilizável `android/dev/setup_wsl_toolchain.sh` adicionado.
- XenosRecomp Linux arm64 shader tool compilado com sucesso em `/root/XenosRecomp/build/XenosRecomp/XenosRecomp`.
- Shader cache privado gerado: 406 shaders (96 vertex + 310 pixel), 497 containers; `generated/shader_cache.cpp` 1,818,574 bytes e ignorado pelo Git.
- Helper `android/dev/build_wsl_apk.sh` criado para executar compilação nativa e empacotamento APK local, sem publicar game/TU.
- Workflow CI `ver40-rexglue-linux-host-sdk.yml` adicionado para construir SDK host Linux no commit pinned 509ed5b. Run 1 falhou por usar GCC; corrigido para Clang e run 2 em andamento: https://github.com/v39192503-ux/ReCompiledSteel/actions/runs/46753346367.
- Também iniciou compilação host SDK diretamente em WSL `/root/rexglue-host-src` (submodules em andamento) para não depender apenas de Actions.

## Histórico do bloqueio inicial (atualizado)
- WSL, Android SDK/NDK, Build Tools, SDK ReXGlue Android, XenosRecomp e shader cache já estão instalados/compilados.
- Restam SDK ReXGlue host Linux para codegen, libmain.so nativa, APK assinado e testes no aparelho.
- APK ainda não compilado, assinado nem instalado.

## Próximas etapas em execução
1. Terminar o SDK ReXGlue host Linux (CI run 2 ou compilação WSL local).
2. Executar codegen ReXGlue com os arquivos staged em work e compilar libmain.so arm64.
3. Empacotar APK, verificar assinatura e transferir para aparelho.
4. Instalar/testar no POCO F5: launcher, instalação de arquivos, skin touch, layout, combate, estabilidade, FPS/frametime e logs.
5. Resolver erros de build/runtime antes de marcar como concluído; não publicar game/TU ou APK com game data embutido no fork.

## Preservação
- Nenhum game data, save, log, APK original ou ferramenta foi apagado/sobrescrito.
- Nenhum APK VER40 foi compilado/instalado até aqui.

[executed on device: DESKTOP-OJIG8SC (5667c8c9-d655-440f-95d9-f5bdd1127edc)]

## Continuidade de 01/12/2026 — CI ReXGlue SDK
- Workflow GitHub Actions `.github/workflows/ver40-rexglue-android-sdk.yml` foi corrigido para localizar sdkmanager e instalar pacotes Android diretamente.
- Run atual #4: https://github.com/v39192503-ux/ReCompiledSteel/actions/runs/46750376511 — status verificado: em execução.
- Etapas concluídas no runner: checkout, Android SDK packages, build tools, fetch pinned ReXGlue + patch e configuração CMake ARM64.
- Etapa atual: build/install SDK Android ReXGlue; package/upload ainda não começaram e nenhum artefato foi confirmado.
- Próximo bloqueio para APK: o build Android exige SDK Android ReXGlue, SDK host Linux-amd64 de code generation e arquivos do jogo/TU em `work/game` e `work/tu`. O clone local ainda não tem `work/game/default.xex`; os arquivos privados permanecem na pasta `RealSteel` local e não serão publicados.
- Não declarar APK concluído: ainda faltam build nativo do jogo, APK, assinatura, instalação e teste de runtime no POCO F5.
