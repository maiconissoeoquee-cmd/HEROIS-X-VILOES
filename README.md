# HERÓIS × VILÕES

Projeto de jogo de luta para Android. Direção definida: combate lateral 2D com personagens 3D, visual cinematográfico e elenco masculino.

> **Estado atual:** repositório público criado, estrutura inicial e auditoria publicados. Ainda não é uma versão jogável e ainda não existe APK.

## Situação dos modelos

Os 10 arquivos GLB do ZIP enviado foram verificados estruturalmente como glTF 2.0. **Os arquivos binários ainda não foram adicionados ao GitHub**; a pasta `assets/characters/` contém apenas um marcador. O inventário e a auditoria já estão no repositório.

| Personagem | Arquivo original | Tamanho | Esqueleto (skins) | Animações |
|---|---|---:|---:|---:|
| Batman | `batman.glb` | 10,6 MiB | 0 | 0 |
| Capitão América | `captain_americatexturedrigged.glb` | 4,1 MiB | 1 | 0 |
| Deadpool | `deadpool_-_high_3d_ploy_ready_for_games.glb` | 21,0 MiB | 0 | 0 |
| Gavião Arqueiro | `hawkeye_-_marvel_rivals.glb` | 21,7 MiB | 1 | 0 |
| Hulk | `hulk_rigged.glb` | 15,5 MiB | 3 | 1 |
| Coringa | `joker_textured_rigged.glb` | 2,3 MiB | 1 | 6 |
| Superman | `superman_textured_rigged.glb` | 1,5 MiB | 1 | 13 |
| Homem-Aranha | `the_amazing_spider-man_2_spider-man.glb` | 27,5 MiB | 1 | 0 |
| Flash | `the_flash_rigged_hatchxr.glb` | 1,5 MiB | 1 | 12 |
| Thor | `thortexturedrigged.glb` | 2,1 MiB | 1 | 0 |

**Atenção:** ter um objeto `skin` não garante que o rig esteja pronto para o nosso sistema de luta. Batman e Deadpool vieram sem skin e precisarão de rigging. Vários modelos com skin não incluem clips de animação.

## Personagens ainda ausentes do ZIP

- Homem de Ferro
- Wolverine
- Aquaman
- Pantera Negra

## Estrutura inicial

- `assets/characters/` — destino dos modelos 3D (os binários ainda não foram enviados ao GitHub).
- `docs/asset-audit.md` — auditoria estrutural dos arquivos.
- `docs/roadmap.md` — etapas até o primeiro beta.
- `scenes/`, `scripts/`, `tests/` — áreas reservadas para a implementação.

## Próximas etapas

1. Transferir os modelos para `assets/characters/`.
2. Abrir cada GLB num renderizador para conferir aparência, escala, orientação e materiais.
3. Corrigir rigging e retargeting dos personagens que precisarem.
4. Criar arena lateral, câmera, animações de combate, hitboxes, HUD e controles Android.
5. Testar o projeto e configurar exportação APK.

## Licenças e uso

Os arquivos foram fornecidos no ZIP pelo usuário. A licença de cada modelo e a autorização para redistribuir personagens de Marvel/DC não foram verificadas. Antes de publicar ou monetizar o jogo, confirme as licenças dos modelos e os direitos necessários sobre os personagens.
