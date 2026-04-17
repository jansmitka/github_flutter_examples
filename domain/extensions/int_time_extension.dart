extension IntExtenstion on int {
  String secondsTotime() {
    final duration = Duration(seconds: this);
    final parts = <String>[];

    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final secs = duration.inSeconds.remainder(60);

    if (hours > 0) parts.add('${hours}h');
    if (minutes > 0) parts.add('${minutes}m');
    if (secs > 0 || parts.isEmpty) parts.add('${secs}s');

    return parts.join(' ');
  }
}
