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
- Toolchain Linux está sendo instalada (CMake, Ninja, Git, Python, clang, JDK 17, Android cmdline-tools, NDK 29, Platform 35, Build Tools 35). Script reutilizável `android/dev/setup_wsl_toolchain.sh` criado para esse setup.
- Workflow CI `ver40-rexglue-linux-host-sdk.yml` adicionado para construir SDK host Linux no commit pinned 509ed5b; run 1 em andamento: https://github.com/v39192503-ux/ReCompiledSteel/actions/runs/46752475046.
- XenosRecomp Windows falhou na configuração por falta de compilador de recursos RC; a tentativa Linux/WSL está em andamento em `/root/XenosRecomp`.

## Histórico do bloqueio inicial (atualizado)
- Esses impedimentos foram parcialmente resolvidos: WSL Ubuntu 24.04 está instalado, arquivos privados estão staged em work (Git Ignore) e SDK ReXGlue Android foi compilado no CI e baixado.
- Android NDK e plataformas estão em instalação; ainda falta SDK host de codegen, shader cache e compilação nativa/APK.
- APK ainda não compilado, assinado nem instalado.

## Próximas etapas em execução
1. Finalizar instalação NDK/Android SDK no WSL.
2. Aguardar artefato host ReXGlue Linux e instalar em WSL.
3. Compilar XenosRecomp Linux e gerar shader cache a partir dos arquivos privados locais.
4. Executar codegen ReXGlue com o jogo/TU em work e compilar libmain.so Android arm64.
5. Empacotar APK, verificar assinatura e transferir para aparelho.
6. Instalar/testar no POCO F5: launcher, instalação de arquivos, skin touch, layout, combate, estabilidade, FPS/frametime e logs.
7. Resolver erros de build/runtime antes de marcar como concluído; não publicar game/TU ou APK com game data embutido no fork.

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
