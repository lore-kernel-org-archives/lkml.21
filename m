Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053565;
	b=4DWkuFt0uL9F8VM6MwhmUVoMjtYlftkRMd0UedPjG0yICEbNESJSRgOEs0dsMjR2+ELO
	 2mV7xMr5G/M1AES162KYYDQVJlgN1S9/TIWyBLzFe0jyR7Op//uh07noA5RWMcRuGCBS+
	 CeRb/hELof0/hknB/myx2o8jMYFx7ta7IDfbVeiqbh0jJ93a+tKmo7KHd30Vpse09U5MF
	 WBjjTR5IzG5eyR1X8fcXtjeDNjP6MnmRjgvuKv0y2wD3nZLP/Cba8PXE5bdYCkvfUGVDM
	 C1KKLhHRRb4QimTkOvg8TcI6GFoeiAfVIE9I+GtXFiGeTlX3bHt9+FYV2ZPXt/v3kyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQoH16w/7VGAok+tYxkRabFMqui2zLT6wj6ULA8FhDM=;
	b=NqATcczLtr6gmHaJoxjzDlVSwUfSWNTUkBBFlNElP5r17yU6NtZ8ctU0Pl65Sgf5AQtK
	 2CqHC2WWr5alL61XgrvNUQ9hxuOzFTMhUDaiZ23yn7SwQXT+R4T+4XxeWd16kF0XAeDGH
	 Yl45uSozSWDOfoX5bsk/iPZkYdVvnNomrPvcvzY7fX61CDdGu0ENATz5u1nSwvjaB2A/l
	 fXS8J+mE26SnOmiJTU0QRaUPJqChMjqFjneSxdP33+ZXBbmEiDaWUDpYJyZEBA0kyYBwD
	 Y/0bVjbc3rPHc6xm1HpBbYhpI/T7NwPDkanaS1EwdgmnSfwa494xUe9HuXTPoAP9CEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dy0ZGEM9;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008EB606A339
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008EB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dy0ZGEM9
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so807013eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798053564; x=1798658364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQoH16w/7VGAok+tYxkRabFMqui2zLT6wj6ULA8FhDM=;
        b=Dy0ZGEM9qQVncyoCyL2YiWmIWvWtkjzb018u43fdExg9kxc9vWs3ZDJ2a9MbWvy2je
         7Rxiiu0MWbShjyfK/oCTkYIPbYdy5bN2JX4wfsVxKjn7zD1CYW+FxYkbdon3eFi/qIoM
         H9EVXNfqLLqoM9thTU5b7w8mKmHCCPEH5ibw6Ube522PMnwrNTJmh8tuZjKjhrRBAO1s
         c/ccNSwlwdOPkKv+R8OXHk6ba9pQnf7xxAB0znXdbcd01Q5AifH26o/0JHG7v9cdEZRI
         6vqsKM1qOmLri5OLXovOMA16iDPQ/RsUcAyV/rhSML5UKAlxe7mwEw5Y5bNYKWFeBiAv
         cHtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053564; x=1798658364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQoH16w/7VGAok+tYxkRabFMqui2zLT6wj6ULA8FhDM=;
        b=DiQUHwyY0Xp3AMofhPqLyXPMyWHDFmt6efGUDARTPD2s700h6e7nfqC8WL+3vUGVLy
         iVPdrXyVPciZYcwyT8/gAOm5upxL0N08Mc7CNQFgQZHK1ekOTtkkcn8QxHNEeTmEzVAg
         psP3AsofYynPSG6ljN+wtGWwAwzSJJuA4cicjDOqyZSvUIkvk2FSz2qqYvnt7Mcv/eic
         yGDgSSsXT7LxrnC7+NaXzEoV0HandBP/kAuY6X2YvBzD1NEYCi3F2Trm3ocTbIw2L+mo
         p4IdqsMsNTZaLV8cNe0GyluNLHnZdNziziVpy4R9YOh5bHoF1tetWawMa6uiEu8Bmpts
         LCZA==
X-Forwarded-Encrypted: i=1; AL+hErEuMfRYSKG0b62ZDAFJqRFwKmUKrf7ORYnhvecf4bnwa9TYzSb7rHGAHQ0K/lKYPfwoyjWgmjmhDUgItQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVFrMdwELZxRY777vRuJ0/irvnhLLvd6i0etqTSkBdYWsXMeoY
	ACfVu7NwGYTTtEY6wm1YEjtDZWL98YYfWriraIMwjJgWKzten70axKAOr8oLhIyCJUk=
X-Gm-Gg: AZFdTZcHCStwKQRz2Q5OtYh61RU9NyE2j+ZG0e9nnCHgpXd0Y2rZExplFhqt5rykbE+
	KPVPxKJ2JzIB2YGi+OhQBGmlhAEzbY8zVUjiYjG4qX3NjvMUq4kouHxknHyFo18rFd8qMQzSYI5
	9tHWHKDZBQD5925nroUoBHJf1Qj+shmfcrt4Z5BaDmNUn5OHg+qO4IVLPnZbYqc1RX3RM60oI+2
	VIqDYUlOOGtf40A9tz7u2qCmYBiTEuXO10zAs+lusCWOYgF8lg4EBn44QLIyfPVpFm1qRW9AXea
	dX3b3KSUrK3F8KDkiQMHv80P/SFeOs8DSq34PJkthWeWZwJQzZhfwEFb6kwhaYYG3ZgHW7M5rUv
	jBTzDD/is9PrO/pcK6DW97ESSbcSgpwmdY91nGo4CKO6WCb6AxDnNTT5iJaoKigB9g6lNbL3sj4
	UH2V57P3J/7hxy18BRDql7ZDfzVwU4hsLztubDoAEXeEEyDGNkqqHuwuhKCVvNXXDKbXiIgvV9P
	hYtJ2gHY8YKkCkbhqXvofKDtxaCanFoaEVHnI3SUylNNZ7eq5cCYCYDLZuW11sabW5tuoOwz8X1
	USPMJfU7dHJI0RuTk8B8aPBYuQeaArmJEzyNrLUQ+SlxII5OMdp4CTubFKB00t18w+4JTOudAKA
	dFqgYXZru0a8kjf8NrlzCLyLD
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr8689178eec.12.1798053564109;
        Wed, 23 Dec 2026 11:19:24 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm13712366eec.0.2026.12.23.11.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:19:23 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+b3e1928dd33a1bd6@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: mpls: keep transport offsets valid across label changes
Date: Wed, 23 Dec 2026 11:19:05 -0800
Message-ID: <20261223191903.2113888-3-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

skb_mpls_push(), skb_mpls_pop() and mpls_forward() move
skb->network_header across MPLS label changes without updating a
transport_header that sat at or before the affected network header.
Commit 35d2d6e5ac0d ("net: reject a negative TCP header offset in
qdisc_pkt_len_segs_init()") stopped the negative-offset TCP read there,
but stale transport offsets still fall behind network_header or
skb->data and underflow unsigned header-length calculations in non-TCP
qdisc_pkt_len_segs_init() and skb_gso_network_seglen(). In addition,
skb_mpls_pop() and mpls_forward() accepted encapsulated GSO skbs even
though simultaneous tunnel and MPLS GSO is unsupported.

Align outer transport headers at or before the affected network header
with its new position while preserving valid later L4 offsets, refresh
mac_len in skb_mpls_pop(), and reject encapsulated GSO skbs in
skb_mpls_pop() and mpls_forward() without dropping non-GSO encapsulated
MPLS packets.

Fixes: 0189197f4416 ("mpls: Basic routing support")
Fixes: 48d2ab609b6b ("net: mpls: Fixups for GSO")
Fixes: 8822e270d697 ("net: core: move push MPLS functionality from OvS to core helper")
Fixes: ed246cee09b9 ("net: core: move pop MPLS functionality from OvS to core helper")
Cc: stable@vger.kernel.org
Reported-by: <co+b3e1928dd33a1bd6@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Apply the same transport_header and encapsulated-GSO adjustments in
    mpls_forward() (Sashiko).
  - Narrow the encapsulation check in skb_mpls_pop() and mpls_forward()
    to skb->encapsulation && skb_is_gso(skb) so non-GSO encapsulated MPLS
    packets are not dropped (Sashiko).
  - Rebase onto net/main and update the commit message after commit
    35d2d6e5ac0d ("net: reject a negative TCP header offset in
    qdisc_pkt_len_segs_init()").
  - v1: https://lore.kernel.org/netdev/20261011041436.1424222-2-bestswngs@gmail.com/
 net/core/skbuff.c  | 13 +++++++++++++
 net/mpls/af_mpls.c | 12 ++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..82f861f064cb 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7105,6 +7105,7 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
 		  int mac_len, bool ethernet)
 {
 	struct mpls_shim_hdr *lse;
+	bool trans_update;
 	int err;
 
 	if (unlikely(!eth_p_mpls(mpls_proto)))
@@ -7123,11 +7124,15 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
 		skb_set_inner_protocol(skb, skb->protocol);
 	}
 
+	trans_update = skb_transport_header_was_set(skb) &&
+		       skb->transport_header <= skb->network_header;
 	skb_push(skb, MPLS_HLEN);
 	memmove(skb_mac_header(skb) - MPLS_HLEN, skb_mac_header(skb),
 		mac_len);
 	skb_reset_mac_header(skb);
 	skb_set_network_header(skb, mac_len);
+	if (trans_update)
+		skb->transport_header = skb->network_header;
 	skb_reset_mac_len(skb);
 
 	lse = mpls_hdr(skb);
@@ -7162,6 +7167,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
 	if (unlikely(!eth_p_mpls(skb->protocol)))
 		return 0;
 
+	/* Networking stack does not allow simultaneous Tunnel and MPLS GSO. */
+	if (unlikely(skb->encapsulation && skb_is_gso(skb)))
+		return -EINVAL;
+
 	err = skb_ensure_writable(skb, mac_len + MPLS_HLEN);
 	if (unlikely(err))
 		return err;
@@ -7173,6 +7182,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
 	__skb_pull(skb, MPLS_HLEN);
 	skb_reset_mac_header(skb);
 	skb_set_network_header(skb, mac_len);
+	if (skb_transport_header_was_set(skb) &&
+	    skb->transport_header <= skb->network_header)
+		skb->transport_header = skb->network_header;
+	skb_reset_mac_len(skb);
 
 	if (ethernet && mac_len >= ETH_HLEN) {
 		struct ethhdr *hdr;
diff --git a/net/mpls/af_mpls.c b/net/mpls/af_mpls.c
index e2e5da8d757b..24f500e4f86b 100644
--- a/net/mpls/af_mpls.c
+++ b/net/mpls/af_mpls.c
@@ -400,6 +400,9 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
 	if (skb->pkt_type != PACKET_HOST)
 		goto err;
 
+	if (unlikely(skb->encapsulation && skb_is_gso(skb)))
+		goto err;
+
 	if ((skb = skb_share_check(skb, GFP_ATOMIC)) == NULL)
 		goto err;
 
@@ -425,6 +428,9 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
 	/* Pop the label */
 	skb_pull(skb, sizeof(*hdr));
 	skb_reset_network_header(skb);
+	if (skb_transport_header_was_set(skb) &&
+	    skb->transport_header <= skb->network_header)
+		skb->transport_header = skb->network_header;
 
 	skb_orphan(skb);
 
@@ -465,10 +471,16 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
 		if (!mpls_egress(net, rt, skb, dec))
 			goto err;
 	} else {
+		bool trans_update;
 		bool bos;
 		int i;
+
+		trans_update = skb_transport_header_was_set(skb) &&
+			       skb->transport_header <= skb->network_header;
 		skb_push(skb, new_header_size);
 		skb_reset_network_header(skb);
+		if (trans_update)
+			skb->transport_header = skb->network_header;
 		/* Push the new labels */
 		hdr = mpls_hdr(skb);
 		bos = dec.bos;
-- 
2.56.1

