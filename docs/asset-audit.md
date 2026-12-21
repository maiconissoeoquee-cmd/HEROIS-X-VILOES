# Auditoria dos modelos 3D recebidos

Verificação feita diretamente no conteúdo dos GLBs: assinatura `glTF`, versão 2 e tamanho declarado no cabeçalho compatível com o tamanho real. O inventário abaixo conta meshes, nodes, skins, animations, materials e images declarados no JSON glTF.

| Arquivo | Meshes | Nodes | Skins | Animações | Materiais | Imagens |
|---|---:|---:|---:|---:|---:|---:|
| batman.glb | 13 | 28 | 0 | 0 | 10 | 0 |
| captain_americatexturedrigged.glb | 8 | 196 | 1 | 0 | 8 | 7 |
| deadpool_-_high_3d_ploy_ready_for_games.glb | 11 | 25 | 0 | 0 | 10 | 30 |
| hawkeye_-_marvel_rivals.glb | 18 | 645 | 1 | 0 | 18 | 22 |
| hulk_rigged.glb | 115 | 3884 | 3 | 1 | 12 | 0 |
| joker_textured_rigged.glb | 1 | 67 | 1 | 6 | 1 | 1 |
| superman_textured_rigged.glb | 2 | 69 | 1 | 13 | 1 | 1 |
| the_amazing_spider-man_2_spider-man.glb | 7 | 80 | 1 | 0 | 7 | 8 |
| the_flash_rigged_hatchxr.glb | 2 | 78 | 1 | 12 | 2 | 2 |
| thortexturedrigged.glb | 5 | 132 | 1 | 0 | 5 | 4 |

## Limites desta auditoria

- A validação estrutural não substitui abrir cada modelo num renderizador.
- O número de skins indica estruturas de esqueleto no arquivo, mas não comprova que os pesos, nomes de ossos e proporções sejam compatíveis entre personagens.
- Os modelos sem skins precisam de rigging para animação esquelética convencional.
- Os modelos sem clips de animação ainda precisam de animações importadas, criadas ou retargeted.
- Materiais e imagens existem no arquivo, mas ainda precisam ser verificados visualmente no renderer de destino.
- Não foi feita verificação de licença ou titularidade dos modelos.

## Riscos a resolver no primeiro ciclo

1. Rigging do Batman e Deadpool.
2. Retargeting/produção de animações para Capitão América, Gavião Arqueiro, Homem-Aranha e Thor.
3. Conferência dos materiais e texturas embutidas, principalmente nos arquivos com imagens ausentes no JSON.
4. Padronização de escala, origem, eixo frontal e nomenclatura dos ossos.
