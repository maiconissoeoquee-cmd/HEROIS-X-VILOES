# Direção técnica — HERÓIS × VILÕES

## Engine

Godot 4.8 Standard, GDScript e GLB/glTF 2.0. A escolha permite importar os personagens 3D e montar a apresentação lateral sem uma dependência de engine .NET.

## Plataforma e renderização

- Renderer Compatibility.
- Alvo Android com renderização OpenGL ES 3.
- Orientação de jogo: paisagem.
- Resolução lógica inicial: 1280 × 720 com canvas scaling.
- Lutadores no eixo X/Y, com profundidade Z travada em 0.
- Câmera 3D em perspectiva, enquadramento lateral.
- A qualidade e o custo real de GPU precisam de medição em aparelho físico.

## Arquitetura inicial

- project.godot: configuração da engine.
- scenes/main.tscn: cena de entrada.
- scripts/game.gd: arena, HUD, input, CPU, round e resolução dos golpes.
- scripts/fighter.gd: corpo físico, carregamento do GLB, movimento, defesa, ataques e dano.
- assets/characters/: modelos GLB e manifesto roster.json.
- tests/smoke_test.gd: teste headless da cena e dos dois modelos do primeiro confronto.
- .github/workflows/validate.yml: importação e smoke test no GitHub Actions.

## Primeiro vertical slice

1. Arena 3D com piso físico, skyline, luzes e câmera.
2. Superman como jogador e Hulk como CPU.
3. Movimento, salto, defesa, soco, chute e especial.
4. Resolução de acerto por alcance e direção, vida e round.
5. Controles de toque e teclado.
6. Importação automatizada e smoke test; depois inspeção visual e teste Android.

## Limitações do primeiro núcleo

Os ataques atuais resolvem o dano por alcance/direção e usam uma pose procedural simples. Isso valida o ciclo de jogo, mas não equivale a animações de luta completas, hitboxes por frame, combos avançados ou finalizações.

## Próximos sistemas

- AnimationTree/AnimationPlayer dirigido por estados de combate.
- Rig validation e retarget de cada GLB.
- Catálogo e seleção dos nove personagens.
- Hitboxes/hurtboxes dedicadas, combos, stun, knockback e cancelamentos.
- Poderes, partículas, efeitos de impacto e áudio.
- Arenas adicionais e sistema de rounds.
- Preset de Android, APK debug e teste em aparelhos reais.
