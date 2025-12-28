import 'package:get/get.dart';

/// Un contrôleur GetX pour gérer l'état de l'affichage des informations supplémentaires.

class ExtraInfoController extends GetxController{

  /// La magie de GetX réside dans le ".obs".
  ///
  /// [RxBool] signifie "Reactive Boolean". Le préfixe "Rx" vient de la programmation réactive.
  /// En termes simples, cela transforme une simple variable (comme un booléen, un entier, une chaîne de caractères)
  /// en une variable "observable".
  ///
  /// Le ".obs" est un raccourci fourni par GetX pour faire exactement cela.
  /// Ecrire `false.obs` est la même chose que d'écrire `RxBool(false)`.
  ///
  /// Pourquoi est-ce utile ?
  /// Lorsqu'une variable ".obs" change de valeur, tous les widgets de l'interface utilisateur (UI)
  /// qui "écoutent" cette variable sont automatiquement reconstruits pour afficher la nouvelle valeur.
  ///
  /// Pour que cela fonctionne, vous devez généralement envelopper votre widget dans un `Obx(() => VotreWidget())`.

  //bool isExtraInfoExpanded = false;

  // => will be
  //RxBool isExtraInfoExpanded = RxBool(false);
  RxBool isExtraInfoExpanded = false.obs;

  /// Cette fonction bascule la valeur de [isExtraInfoExpanded].
  ///
  /// Pour accéder ou modifier la valeur d'une variable observable, nous utilisons la propriété `.value`.
  ///
  /// Chaque fois que cette méthode est appelée :
  /// 1. La valeur de `isExtraInfoExpanded` est inversée (de `false` à `true` ou vice-versa).
  /// 2. GetX notifie tous les widgets qui observent `isExtraInfoExpanded`.
  /// 3. Ces widgets se reconstruisent pour refléter le nouvel état.
  void toggle(){
    isExtraInfoExpanded.value = !isExtraInfoExpanded.value;
  }

  /*--------- For Using GetBuilder => bool without .obs ---------*/

  bool isExtraInfoExpandedForGetBuilder = false; // Pas d'observable

  void toggleForGetBuilder() {
    isExtraInfoExpandedForGetBuilder = !isExtraInfoExpandedForGetBuilder;
    update(); // Update manuel pour GetBuilder
  }

}