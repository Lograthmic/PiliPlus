class BlockServer {
  final String owner;
  final String url;
  final String upstreamUrl;
  final String role;
  final String region;
  final String mode;
  final String provider;

  const BlockServer({
    required this.owner,
    required this.url,
    required this.upstreamUrl,
    required this.role,
    required this.region,
    required this.mode,
    required this.provider,
  });

  factory BlockServer.fromJson(Map<String, dynamic> json) {
    final rawUrl = json['url'] as String;
    return BlockServer(
      owner: json['owner'] as String,
      url: rawUrl.endsWith('/')
          ? rawUrl.substring(0, rawUrl.length - 1)
          : rawUrl,
      upstreamUrl: json['upstreamUrl'] as String,
      role: json['role'] as String,
      region: json['region'] as String,
      mode: json['mode'] as String,
      provider: json['provider']['name'] as String,
    );
  }
}
