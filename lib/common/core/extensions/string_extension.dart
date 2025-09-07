extension StringExtension on String {
  String toCapitalized() => length > 1
      ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}'
      : (length == 1 ? toUpperCase() : '');

  String toTitleCase() => replaceAll(
    RegExp(' +'),
    ' ',
  ).split(' ').map((str) => str.toCapitalized()).join(' ');
}
