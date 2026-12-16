# Regressão: botão em tela estreita

O fuzz identificou overflow de 129 px nas duas stories de `ParcelTrackingPage`, com largura de 320 px e texto em escala 2. O texto do `DsButton` não tinha limite de largura dentro da linha.

O teste `fits the journey button on narrow screens with large text` reproduziu o overflow antes da correção e passou depois que o texto passou a respeitar o espaço disponível. Outro teste verifica a largura natural do botão e a quebra do texto ao lado de um ícone em espaço limitado. Execute `flutter test test/parcel_tracking_page_test.dart` para prevenir a regressão.
