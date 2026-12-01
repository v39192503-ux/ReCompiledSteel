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

## Build Android — ainda bloqueado
- SDK local tem Build Tools 35.0.0; Android Platform 35 e NDK 29.0.14206865 não encontrados.
- WSL instalado, mas sem distribuição Linux configurada.
- Clone não contém work/game/default.xex. Dados do jogo estão na pasta RealSteel local, preservados e não copiados para o fork.
- Actions está configurado para source checks, não para APK: build completo requer game e TU do usuário, SDK ReXGlue e ambiente Linux.
- APK não foi compilado nem instalado.

## Próximas etapas
1. Revisar visual da skin e fazer ajuste fino, se necessário.
2. Preparar toolchain Android/Linux (avaliar espaço disponível antes de instalar distro/NDK).
3. Build APK local ou runner privado/self-hosted, sem enviar game/TU ao GitHub.
4. Instalar/testar no POCO F5: launcher, instalação de arquivos, controls skin, layout, combate, estabilidade, FPS/frametime.
5. Coletar log nativo completo e comparar heap/driver.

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
