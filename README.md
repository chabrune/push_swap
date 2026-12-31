# Push_swap

Le programme reçoit des entiers distincts et écrit les opérations qui permettent de les trier. Les petites piles ont leurs propres routines. Le [tri des séries plus longues](sort_other_and_radix.c) travaille sur les bits des rangs attribués aux valeurs.

## Compiler

Placer les dépôts [libft](https://github.com/chabrune/libft) et [printf](https://github.com/chabrune/printf) à côté de `push_swap`, sous les noms `libft` et `printf`. Avec GCC et Make, lancer les commandes suivantes depuis `push_swap`.

```sh
make
./push_swap 3 2 1
```

Le résultat est une suite d’instructions, une par ligne. `sa` échange les deux premières valeurs de la pile A, `pb` transfère une valeur vers B et `ra` fait tourner la pile A.
