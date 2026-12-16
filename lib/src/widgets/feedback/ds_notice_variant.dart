part of 'ds_notice.dart';

/// Tom visual da mensagem.
enum DsNoticeVariant {
  neutral(Icons.info_outline),
  highlighted(Icons.check_circle_outline);

  const DsNoticeVariant(this.icon);
  final IconData icon;
}
