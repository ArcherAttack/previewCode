 Widget _buildBubble(BuildContext context) {
  final hasMedia = message.hasMedia;
  final content = message.content;
  final hasText = content != null && 
      content.isNotEmpty && 
      !_isSystemContent(content);

  return Container(
    decoration: BoxDecoration(
      color: isMe ? const Color(0xFF2B5278) : const Color(0xFF182533),
      borderRadius: BorderRadius.only(
        topLeft: const Radius.circular(16),
        topRight: const Radius.circular(16),
        bottomLeft: Radius.circular(isMe ? 16 : 4),
        bottomRight: Radius.circular(isMe ? 4 : 16),
      ),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: const Radius.circular(16),
        topRight: const Radius.circular(16),
        bottomLeft: Radius.circular(isMe ? 16 : 4),
        bottomRight: Radius.circular(isMe ? 4 : 16),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Медиа контент
              if (hasMedia) _buildMediaContent(context),
              
              // Текст и время
              if (hasText || !hasMedia)
                Padding(
                  padding: EdgeInsets.only(
                    left: 12,
                    right: 12,
                    top: hasMedia ? 4 : 8,
                    bottom: 6,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (hasText)
                        Text(
                          message.content!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        ),
                      const SizedBox(height: 2),
                      _buildTimeAndStatus(),
                    ],
                  ),
                ),
              ],
            ),
            // Время поверх медиа (только если нет текста)
            if (hasMedia && !hasText)
              Positioned(
                right: 8,
                bottom: 4,
                child: _buildTimeOverlay(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _routeWithAddresses(
    BuildContext context,
    String routeFrom,
    String routeTo,
    TextStyle routeTextStyle,
  ) {
    const gutterW = 8.0;
    const betweenDotsH = 10.0;
    final from = routeFrom.isEmpty ? '—' : routeFrom;
    final to = routeTo.isEmpty ? '—' : routeTo;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: gutterW,
              child: Center(
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: _etrnAccentYellow,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(child: _hScrollText(context, from, routeTextStyle)),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 0),
          child: Row(
            children: [
              SizedBox(
                width: gutterW,
                child: Center(
                  child: Container(
                    width: 2,
                    height: betweenDotsH,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(child: SizedBox(height: betweenDotsH)),
            ],
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: gutterW,
              child: Center(
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: _etrnAccentYellow,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(child: _hScrollText(context, to, routeTextStyle)),
          ],
        ),
      ],
    );
  }