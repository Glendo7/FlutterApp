import 'package:flutter_test/flutter_test.dart';

Map<String, List<double>> alunos = {};

void resetAlunos() {
  alunos = {
    'Maria': [8.0, 9.0],
    'Bruna': [7.0, 7.0],
    'Carla': [10.0, 9.0],
  };
}

void main() {

  test('Adicionar elemento', () {
    resetAlunos();

    alunos.putIfAbsent('Elena', () => [9.0, 8.0]);
    expect(alunos.containsKey('Elena'), isTrue);
    expect(alunos['Elena'], [9.0, 8.0]);
  });

  test('Adicionar outro dicionário', () {
    resetAlunos();

    alunos.addAll({
      'Elena': [9.0, 8.0],
      'Luiza': [8.0, 9.0],
    });

    expect(alunos.containsKey('Elena'), isTrue);
    expect(alunos.containsKey('Luiza'), isTrue);
  });

  test('Remover elemento', () {
    resetAlunos();

    alunos.remove('Bruna');
    expect(alunos.containsKey('Bruna'), isFalse);
  });

  test('Atualizar elemento', () {
    resetAlunos();

    alunos.update('Carla', (value) => [9.0, 8.0]);
    expect(alunos['Carla'], [9.0, 8.0]);

    alunos['Carla'] = [8.0, 9.0];
    expect(alunos['Carla'], [8.0, 9.0]);
  });

  test('Testar percorrer dicionário', () {
    resetAlunos();

    alunos.remove('Bruna');
    alunos.addAll({
      'Elena': [9.0, 8.0],
      'Luiza': [8.0, 9.0],
    });

    alunos['Carla'] = [8.0, 9.0];

    expect(alunos.keys, ['Maria', 'Carla', 'Elena', 'Luiza']);

    expect(alunos.values, [
      [8.0, 9.0],
      [8.0, 9.0],
      [9.0, 8.0],
      [8.0, 9.0],
    ]);

    double soma = 0;

    alunos.forEach((key, value) {
      for (double nota in value) {
        soma += nota;
      }
    });

    expect(soma, 68.0);
  });

  test('Calcular médias', () {
    resetAlunos();

    alunos.remove('Bruna');
    alunos.addAll({
      'Elena': [9.0, 8.0],
      'Luiza': [8.0, 9.0],
    });

    alunos['Carla'] = [8.0, 9.0];

    Map<String, double> medias = {};

    alunos.forEach((key, value) {
      double soma = 0;

      for (double nota in value) {
        soma += nota;
      }

      medias[key] = soma / value.length;
    });

    expect(medias, {
      'Maria': 8.5,
      'Carla': 8.5,
      'Elena': 8.5,
      'Luiza': 8.5
    });
  });

}