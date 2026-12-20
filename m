Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755886;
	b=IVRVrWY0REyYKIB180OXJWvbxA3Hg7Z4dkOpCdVcHxmRHvhUy9CwLvMI9D9dCFgY//Dx
	 6dDbW/0d1mufiwmp8AbhiA5o7eUg7s4NTrda4/NsYk2T8g8LZPakuK0lb5IJ8LEOfUljo
	 g+dfqiw7eQQfBC6anRS7XqzJzfh7ls67xgM+SOky02yy1v2lE5acpSfkym3eGJU7899cP
	 yt0JunUj1PKlhw2/hl4H2nzX8OQqVs16UK0ZWSZ8ePaILRjBwXQWI/FhXtS7EUNWofciJ
	 30DI+5Pzvca6K9v9sIoHp22ndlO3773Xw78RJVCUSDbS3gxZWdSymLN2IenEWoodr/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
	b=whPgFgkPD1ol0P1oNrNSXF2UUwNZVBzrmKINs9oRtZLk5nfqwWqM6KARD/eN6QkZnqf9
	 0NCtDW0l8RmUBJpeEdkm+IBdZSzAmPIzqWL8DqmTh+/7UtqGKGrWC3OvqaWSXJjE1JzCO
	 lfF/o4492jMyM/Ex6TU377arZQrSYtjbhD3c4nSXoxIEX7YNqiMWiiIIm2d3nZFllku8j
	 Pz7LiYcjOQXcKZf+Pl3fdMpJuA30D3g7UzUELmBErIsUHyg5kF2WEeGh5Zwwa0AyaVYHj
	 1NwwUvXXY5T6GP8hlsBjlFjsYDKzzCC+GvNUALpwlf6cU0Px6W7gOZZXAM2o8uqcVpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="ZDTw/Kqo";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83019606A6B8
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83019606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ZDTw/Kqo
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f71330bc20so3638105ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755886; x=1798360686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
        b=ZDTw/KqoeyfI3MCsNrEfkUE309AeYMZi/WzRBdxwQeyRBOBNX1hTsVHxE/57Ja1RDL
         QcYxa2LwWiGrwycYENj5+JaGVaAXKM0l4prAEdikgtenDmv9YEtdlvHSH5DpukrRJj6N
         YIrKxz7pmzaEGa/acIAeN9rwoqR6EBxlF5B0vzS7d8bxO7Svf5oJsGeCaxkUpEC3lnhb
         BGs4Oqr8fj1W0CzOCyYmvpQ8EvuGKAzv5SWvu2rG6yuRy+4znOkPejvED/ekEFwsttCB
         TJiUnnoihNsNL7nAQjhadW/jItMEHzI62bgO7HfxvE2sedQNE7C0VIt7KmNkMtAoHNRT
         1yVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755886; x=1798360686;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
        b=UiqR2QkNO/OCWUKRsq7i/Jd12YINzl0EtrhFvlIOPtWPx6pk3hrOIPGHiTHhyaujZn
         QhSjtqD4qlRQq3lM49sYQ9cmP3m5d72hg0qqe5L3KAuCQELsNS03Ux9s8ylfabkW4Wen
         lAJtIYtXO8K1gnoLTjTrP+hdFXWUReJTSBuP7AOC4X567kmWC8K0Vz5vkWUMZTY4jzoI
         TjeTmny4sXLCbpCHaWlhRpC/vCvASikjb2MaK+2iKk1UxAifKFY8s48soeGsPU6ZQfXz
         9FINppAXPxpbFJZ8rDpapZlcYem/+zLGurKkzNMIJisOXITlSXc2AUqLeNfIynhzLKcq
         Hhew==
X-Forwarded-Encrypted: i=1; AL+hErFe7pAKt92cZ0qQVFQVWichY5uQxcGbZDu++kenNPF1iGME/TUaM/YEzNNd8prlu7EzktvZe5BbtFr8UC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhE5hy3CmU85BPzC8J7wwHle+5mY/im8KpJuoxaHn93Ca4AVvS
	23jXJL4CMY69D0XHpkE0ljuPv84w4z/8F7jcyZY/qZkLBMrgsWhyUQOO3jWttW2NOio=
X-Gm-Gg: AZFdTZfsAovif79Vpr7nz8lyJ+Hh6jjiIterhihUSRqIUp+0aTV3l/21dy8U/Z1kOJb
	SQANdxq/lY4EEN2GErE32hzSiwzOH08gEJnODyJPf/jtbuKeVPyBhd6GJgA1dq1zxMH0yBZJg0f
	26LPDulH2w9Q3pA5RS7jzwoMR6J5QF0Qi50LIfHiruFW6KA7/3U/7tL9U4fYQ/XBiA920Lb9jhx
	LdN2yjxaruiXyOgARmwK+ZPIq5MPwvZk7a7GNcZLeAOMiLZdVfpZPROjE3O1oPTULZ2wNMChqMk
	kNbe7d1krvszfTceaDkSsEzK1UgqJGWINKQsFmQVTdOd7C418HeSwz0gXDI7+I+/m8LrK+buKFm
	vcP+CJd8g5lIrZWWCwaSlSzLTs1atf9OOacUbyxU1wmAMrm0O1HGwJzd8oycYKBROcoZeADx3rJ
	P+jm7Co73s1l9EqzpIxRkueTII8R1lilQshrTqax84/f6NSLldhZWMrzifhsxjX0JFdUTWQL4tj
	AehcIXqiB2Fo04ugiApEGZFqh7B5zMF4dtQZBVgrYIV+rMsRKn1o7EDbrjyR6JD8/dATsULo5S8
	ZMsuJZ6zClNOL9bE2occIR9Gjg1nD8jr3jJpSMFFIxc8KDPdskjYzXx5/BmxgWLZx6nMn1rHGuL
	9xzVTO7E1nRIqA6MtILDVnY7iV5upqpo1axk=
X-Received: by 2002:a17:902:cf05:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f58cb334d7mr28875905ad.3.1797755886001;
        Sun, 20 Dec 2026 00:38:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:05 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 05/11] net: ftgmac100: Validate IP header before reading protocol in TX csum
Date: Sun, 20 Dec 2026 08:37:56 +0000
Message-ID: <20261220083800.1-6-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_prep_tx_csum() reads ip_hdr(skb)->protocol directly without
checking that the network header offset is valid or pulled into the
linear head. On non-linear scatter-gather skbs whose IPv4 header lies
in paged fragments or on malformed frames, this can read past
skb_headlen(skb). In addition, ftgmac100_hard_start_xmit() ran
eth_skb_pad(skb) before ftgmac100_prep_tx_csum(), zero-extending short
frames to 60 bytes and hiding truncated IPv4 headers from
pskb_may_pull().

Run ftgmac100_prep_tx_csum() before eth_skb_pad(skb) (still reading
nr_frags and skb_headlen(skb) after both), and validate
skb_network_offset(skb) and pull the IPv4 header with pskb_may_pull()
before reading ip_hdr(skb)->protocol, falling back to
skb_checksum_help() otherwise.

Fixes: 69785b79ca9b ("net: add Faraday FTGMAC100 Gigabit Ethernet driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 28 +++++++++++++++---------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 86aaeb0b46a1e..4619678dac1d5 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -736,8 +736,14 @@ static void ftgmac100_tx_complete(struct ftgmac100 *priv)
 static bool ftgmac100_prep_tx_csum(struct sk_buff *skb, u32 *csum_vlan)
 {
 	if (skb->protocol == cpu_to_be16(ETH_P_IP)) {
-		u8 ip_proto = ip_hdr(skb)->protocol;
+		int nh_off = skb_network_offset(skb);
+		u8 ip_proto;
 
+		if (nh_off < 0 ||
+		    !pskb_may_pull(skb, nh_off + sizeof(struct iphdr)))
+			return skb_checksum_help(skb) == 0;
+
+		ip_proto = ip_hdr(skb)->protocol;
 		*csum_vlan |= FTGMAC100_TXDES1_IP_CHKSUM;
 		switch(ip_proto) {
 		case IPPROTO_TCP:
@@ -762,12 +768,6 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	u32 f_ctl_stat, ctl_stat, csum_vlan;
 	dma_addr_t map;
 
-	/* The HW doesn't pad small frames */
-	if (eth_skb_pad(skb)) {
-		netdev->stats.tx_dropped++;
-		return NETDEV_TX_OK;
-	}
-
 	/* Reject oversize packets */
 	if (unlikely(skb->len > MAX_PKT_SIZE)) {
 		if (net_ratelimit())
@@ -775,14 +775,22 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		goto drop;
 	}
 
-	/* Setup HW checksumming */
+	/* Setup HW checksumming before padding so header validation sees
+	 * the real unpadded packet length.
+	 */
 	csum_vlan = 0;
 	if (skb->ip_summed == CHECKSUM_PARTIAL &&
 	    !ftgmac100_prep_tx_csum(skb, &csum_vlan))
 		goto drop;
 
-	/* Read fragment count after csum prep, which may linearize
-	 * or pull fragments from the skb.
+	/* The HW doesn't pad small frames */
+	if (eth_skb_pad(skb)) {
+		netdev->stats.tx_dropped++;
+		return NETDEV_TX_OK;
+	}
+
+	/* Read fragment count after csum prep and padding, which may
+	 * linearize or pull fragments from the skb.
 	 */
 	nfrags = skb_shinfo(skb)->nr_frags;
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

