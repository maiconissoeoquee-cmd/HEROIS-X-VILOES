# Roadmap

## Fase 0 — Repositório e inventário
- [x] Criar repositório público.
- [x] Auditar os GLBs do ZIP.
- [x] Receber nove modelos no GitHub.
- [x] Respeitar a exclusão do Homem-Aranha.
- [x] Definir Godot 4.8 e Renderer Compatibility.

## Fase 1 — Primeiro núcleo jogável
- [x] Criar projeto Godot 4.8 e cena principal.
- [x] Construir arena 3D e câmera lateral.
- [x] Ligar os GLBs de Superman e Hulk ao primeiro confronto.
- [x] Programar movimentação, pulo, soco, chute, especial e defesa básica.
- [x] Programar CPU, dano, barras de vida, cronômetro, vitória e reinício.
- [x] Adicionar controles touch e teclado.
- [x] Criar workflow de validação headless.
- [ ] Passar smoke test no GitHub Actions.
- [ ] Conferir visualmente os GLBs, materiais, escala e orientação.
- [ ] Testar a luta em Android físico.

## Fase 2 — Combate e apresentação
- [ ] Criar estados e animações dedicadas de luta.
- [ ] Implementar hitboxes/hurtboxes por frame, combos, stun e knockback.
- [ ] Efeitos de impacto, poderes e áudio.
- [ ] Seleção dos nove lutadores.
- [ ] IA com níveis de dificuldade e defesa.
- [ ] Menu, pausa, configurações e rounds.

## Fase 3 — Conteúdo
- [ ] Arenas adicionais e elementos de cenário.
- [ ] Golpes especiais únicos por personagem.
- [ ] Finalizações cinematográficas.
- [ ] Modo arcade/campanha e progressão.

## Fase 4 — Android
- [ ] Configurar preset de exportação Android.
- [ ] Gerar APK debug via GitHub Actions.
- [ ] Testar em dispositivos físicos e corrigir problemas.
- [ ] Definir perfis gráficos após medir a GPU.
- [ ] APK release assinado quando as credenciais forem configuradas com segurança.

## Critério do primeiro beta

Luta repetível Superman vs Hulk, com os GLBs renderizados corretamente, controles responsivos, dano, HUD, arena e APK instalável. Não marcar como pronto antes de passar testes visual e físico.
