# Advent of Code 2026 en Dart

## Installation

```sh
dart pub get
```

## Chaque jour

1. **Créer le jour**

   ```sh
   dart run tool/new_day.dart      # crée le jour suivant
   dart run tool/new_day.dart 5    # ou un jour précis
   ```

   Ça crée `lib/days/dayNN.dart` (la solution), `test/dayNN_test.dart` (le test) et `inputs/dayNN.txt` (vide, pour l'input), et met à jour la liste des jours dans `lib/days.dart`.

2. **Tester sur l'exemple de l'énoncé**

   Dans `test/dayNN_test.dart`, colle l'exemple dans `example` et sa réponse dans `examplePart1`. Code ensuite `part1` dans `lib/days/dayNN.dart` jusqu'à ce que le test passe :

   ```sh
   dart test test/day05_test.dart
   ```

   Chaque test affiche son résultat. Une réponse laissée à `null` n'est pas vérifiée : le test tourne quand même et passe. Si la partie 2 donne un autre exemple, ajoute `example2: '''...'''`.

3. **Lancer sur le vrai input**

   ```sh
   dart run bin/aoc.dart      # dernier jour créé
   dart run bin/aoc.dart 5    # un jour précis
   ```

   Affiche les réponses des deux parties et le temps de calcul. Une fois la réponse validée sur le site, mets-la dans `inputPart1` : le test vérifie que tu ne la casses pas en codant la partie 2.

## Les inputs

Ils sont lus depuis `inputs/dayNN.txt` (dossier ignoré par git : Advent of Code demande de ne pas les publier). Deux façons de les avoir :

- **À la main :** colle l'input du site dans le fichier vide `inputs/day05.txt`.
- **Automatiquement :** récupère le cookie `session` sur adventofcode.com (DevTools → Application → Cookies), puis :

  ```sh
  export AOC_SESSION=ton_cookie
  ```

  Le runner télécharge alors l'input si le fichier est vide ou absent.

## Bon à savoir

- `part1` et `part2` renvoient `Object?` : tu peux renvoyer un `int` ou une `String`.
- L'input et l'exemple sont passés sans le retour à la ligne final : `input.split('\n')` marche directement.
- Ne modifie pas `lib/days.dart` à la main, il est régénéré par `tool/new_day.dart`.
