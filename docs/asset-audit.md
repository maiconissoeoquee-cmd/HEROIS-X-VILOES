# Auditoria dos modelos 3D recebidos

O inventário abaixo mantém os dados do ZIP original e reflete a decisão do usuário de não usar Homem-Aranha. Nove GLBs estão no diretório assets/characters/.

| Arquivo | Meshes | Nodes | Skins | Animações | Materiais | Imagens |
|---|---:|---:|---:|---:|---:|---:|
| batman.glb | 13 | 28 | 0 | 0 | 10 | 0 |
| captain_americatexturedrigged.glb | 8 | 196 | 1 | 0 | 8 | 7 |
| deadpool_-_high_3d_ploy_ready_for_games.glb | 11 | 25 | 0 | 0 | 10 | 30 |
| hawkeye_-_marvel_rivals.glb | 18 | 645 | 1 | 0 | 18 | 22 |
| hulk_rigged.glb | 115 | 3884 | 3 | 1 | 12 | 0 |
| joker_textured_rigged.glb | 1 | 67 | 1 | 6 | 1 | 1 |
| superman_textured_rigged.glb | 2 | 69 | 1 | 13 | 1 | 1 |
| the_flash_rigged_hatchxr.glb | 2 | 78 | 1 | 12 | 2 | 2 |
| thortexturedrigged.glb | 5 | 132 | 1 | 0 | 5 | 4 |

## Excluído por decisão do usuário

O ZIP também continha the_amazing_spider-man_2_spider-man.glb (7 meshes, 80 nodes, 1 skin, 0 animations, 7 materials, 8 images). O usuário pediu para não usar Homem-Aranha, portanto ele não faz parte do elenco nem da dependência do projeto.

## Limites e riscos

- A validação estrutural não substitui abrir cada modelo no renderizador.
- Ter uma skin não comprova pesos, nomes de ossos ou proporções compatíveis.
- Batman e Deadpool vieram sem skin e precisam de rigging para animação esquelética.
- Vários modelos com skin não incluem clips de combate.
- Materiais, texturas e direção frontal ainda precisam ser verificados dentro do Godot.
- Hulk tem 115 meshes e 3.884 nodes no inventário; o custo de importação e renderização precisa de medição.
- A licença e os direitos de redistribuição dos modelos/personagens não foram verificados.

## Ordem da conferência visual

1. Superman e Hulk, porque formam o primeiro combate.
2. Escala, origem, eixo frontal e materiais dos demais modelos.
3. Rigging de Batman e Deadpool.
4. Retarget/produção de animações de luta para o elenco.
