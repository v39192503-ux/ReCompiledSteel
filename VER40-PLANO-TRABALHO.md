# ReCompiled Steel — Preparação VER40

## Estado atual
- Fonte oficial clonada localmente em `projetos/ReCompiledSteel-Source`.
- Branch local criada: `ver40-android-prep` (branch limpa, sem modificações de código ainda).
- Projeto base verificado: upstream `tokeneffortports/ReCompiledSteel`, versão/commit local `0.3.0`, commit `d16444f`.
- Pasta `projetos/RealSteel` contém arquivos de jogo, TU, saves/configs e logs de diagnóstico; foi preservada sem alterações.

## Diagnóstico do teste Android de 01/12/2026
- Logcat identifica ReCompiledSteel 0.2.0, Android 15/API 35, Vulkan via driver custom Turnip v27.0.0-R3.
- Configuração registrada: resolução nativa 1280x720, cap 60 FPS, textura Full, crowd ligado, DOF ligado, MSAA+FXAA, anisotrópico 8x.
- No log nativo aparecem repetidamente `BaseHeap::Alloc failed to find contiguous range` e `PhysicalHeap::Alloc unable to alloc physical memory in parent heap` durante a inicialização.
- Apesar dos erros de alocação, o trecho posterior registra o renderer ativo e ~60 FPS sustentados em contadores sucessivos (120/240/360/480 frames). Portanto, estes logs não provam crash; mostram falhas de alocação que merecem investigação e podem estar ligadas a recursos/fragmentação ou configuração do driver.
- O log também registra `app in the background: window dropped`, indicando que a janela foi perdida ao app ir para segundo plano, não uma evidência isolada de crash.
- O ZIP de diagnóstico mais recente contém logcat, configurações e identificação do driver, mas não inclui o log nativo completo.

## Controles e skins — análise inicial
- O código de controles está em `src/realsteel_touch.cpp` e `src/realsteel_touch.h`.
- O port já suporta controles touch ajustáveis: mover, tamanho, formato, ângulo, cor e opacidade, além de modo automático/ligado/desligado.
- A implementação atual desenha controles por formas/vector; uma skin baseada em PNG/texturas requer adicionar caminho de renderização de textura e um seletor de skin, mantendo as regiões de toque/semântica de input independentes da arte.
- Próxima abordagem recomendada: criar skin VER40 separada, sem substituir o layout original; validar fallback e hitboxes antes de build.

## Fork e build
- Fork GitHub próprio ainda não criado: precisa confirmar nome/owner do repositório pretendido (sugestão de nome: `ReCompiledSteel-VER40`).
- Build Android requer WSL/Linux, JDK 17, Android SDK Platform 35, Build Tools 35.0.0, NDK 29.0.14206865, ReXGlue Android SDK e arquivos do jogo fornecidos pelo usuário. O PC não foi alterado para instalar/remover ferramentas.
- APK oficial atual (0.2.0) e dados do jogo não foram modificados. O clone da fonte é independente.

## Próximas etapas
1. Confirmar nome/owner do fork VER40 e então publicar fork/branch.
2. Implementar skin visual customizada e seletor (fallback padrão intacto).
3. Preparar build Android via GitHub Actions ou WSL, conforme SDK disponível.
4. Testar no POCO F5: launcher, instalar arquivos, controles touch, menu, combate, retorno de background, FPS/frametime.
5. Coletar diagnóstico completo de novo e comparar logs de heap/driver.

## Segurança e preservação
- Nenhum arquivo do diretório de jogo, saves, logs, APK instalado ou ferramentas foi deletado ou sobrescrito.
- Nenhum APK foi compilado/instalado e nenhuma publicação GitHub foi feita nesta etapa.
