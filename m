Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584222;
	b=dYUtSqLbt4Xmhqj2f/5Lb7oKn1Bx4VMOsOSE0Xbu0piG6d4QsbEMLae6BoCIn6ToQImq
	 6XCtOHgXxDvmup2p6wpyV+0Dg99MgkR8ZwAiQBbx0fZGERU2VuHqO6KmqEo+wz7JxwUbl
	 0xTqs9S8nNEE4dDccTpYlRbL2S9LkqFjFqaG3TBn46y4Ms1L9KkvODGsTvM5zfTO9zKhP
	 xKpNt0PZUx3VneLxyxuw/mL3uX0gepgs4fGbd63NMC4a0jjHi61DOvigQHaorJoJFKpQH
	 /AavBqkfMYnXOpllieWBTlzKZXOw44tajv0KU+lZojugQ74G+T9QPRI5sA1MgKmPzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2PDjCPKBaTJKPHBEIqYuSG1wR4QP2upCWay1Z/dh9zw=;
	b=FSVLUs8SHdkz2eKWqxKznpuRQy7OA/58AwNS+aSafz9Tu8F3/2XxQzdSM6I9s4Q2WV6T
	 NeecrkM+ncb7MVCHd3M5WHu4Cd5AqfKibSjOgNMEUutE1lquoDVj2u4ehPLPbHCkz/m6N
	 GrCaoPbzDWxu5SLnsCl0HEpxQwBBaOoS+E7gkXMIkDqOByDj0d7vkaYoqbWE8TAfZ3yWl
	 bCyMK7azRW71a6YWFkhF79VwhGSk4s9C8ungV9SwDmTOUml7VWZJQgeJqtVpplz8TWrUk
	 5uSJX5m+710UEyNQpMNsDI882jBkJiFwmRRCAHiqhznSz8ItU3CZiaDg/H5ms/vVypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wc0XtsEt;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E12606A6B2
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E12606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wc0XtsEt
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so792594a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584222; x=1798189022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PDjCPKBaTJKPHBEIqYuSG1wR4QP2upCWay1Z/dh9zw=;
        b=wc0XtsEt0jrVleXTBA4MsrW4fp2F2gdk2Fv5QRVhKnYG3L2Ce2uJYXznEK1AuCUFII
         Dh8pRWR6alPHrwtxTzQw1JGgwyk5EzOcgmVUcdgDEeM2em+c9Pat78whh6skCTZ7ndkC
         SRvGnDmac0b+/fQT5YqeXE/Ky6j6JjMebrL10dK8Iz/2+J98cOsHeO8ccCvpJiaZ2QFd
         hKGjlcUWbvWyVdJ+KW/2BcQ0JRGihVllhMpreXbbmHNKPlpE0D8uJVKSdUF/BVCGeDAO
         Bcky2qYld37J43O0AWCxQxw7G6H7uudZdhWGwiEzUnet2NlQdIehzpP1RFt7QwHvmv0U
         sE2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584222; x=1798189022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2PDjCPKBaTJKPHBEIqYuSG1wR4QP2upCWay1Z/dh9zw=;
        b=GXM0zSubYoHlDzI9na5nbZMB914u6KDEtYmcdX3lR61kKiXmMZ78RsfDK86/18NrO2
         ls95G627war4z0Eq2D2fmgvVvpjFF6yLa3cHASmlLdoYW/q3KePWHpPaQjAUIkc0fXLk
         /Zsauoub3kIglCJAREmFuvbulN2hWX0/PM8tkHCL8ZEReU/yYrZ4Amw3nthL1QOhtfnC
         oP0NHnCcqPEXU/Y+Sf/XsUEwuaHv1TE5B9p1vrcu497/TIIu1u+/YrKuUkRarWnx8Kai
         9kRq0Z3tTaxNMhRXndD7JLOSgm5PUYLI9gDSzxdRFKYJoytOt/1Yy5L4gK8D4mwp2znb
         KBUA==
X-Forwarded-Encrypted: i=1; AL+hErFJXUbdpU1sv3vGizEJOTw0BnljVO4C4avMGRfNVj8zI+2oPeMoYzqRP3pEliR847VP2d3BdleaE97jqsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbIXGmdC91TNDJ8cGiRJlMtBY5LRCGlzdR/Md2O+MwN8ivXEvb
	MG3dyW8R2w79d2dgiEBwzMnvSvqbXRwvpnBB98R5V8rNAoCfsG0PPZjBC3VAYpPtmyg=
X-Gm-Gg: AZFdTZfRIlgn1eV4yr0CZ8l/sxeEnzeAsJ/VXn/ABa8aVGcxrcLHnF1hpsZuJjo8cxp
	XThwgJsAlvkuS7WJP8OB2RL+e/Zouk9BWuUy6mMAdpOwk4EvhIGhGvUOg7FHspIjxcs/J4r2LKM
	PtDZJlTzaFaetmrIAoAySg332KrRUaChy/x9tiMXR0ZeaxARI6GxLY951oWZddCh9pXjRy7Yg2t
	D598hkmWtnjROVFPnxhZlhGalJcvWE79WJgXYDvFWkW3eN26NZEdXkL+RbUM00mJVjQD22KxXq2
	iGjU1nTHwXqwZ6ekR55dMDbMvLyxcM4E8AGoAiqC/E2JFvJ6+cjDXuT/h9oBcZc0Gsavn6lUH0R
	Ug4w0Bk1jlyLLK1E5p97uyTrPAe6FaAB4Am+VormFtBR0uecmmf8O88URnFdKUWBQUiu89/nlUF
	9zJ1qbpEpJV8sE+ZpYZTS/d36IGO7GmpLGZ/hkMT/+EObEeJyn+y8S+WEiWrSADvRxiUl6pW3FJ
	8U3cggFsNSG2KwbNU+4F/flqHvf/QM5xXe0Vt5Ba4wjpm4UTH08lMa5fB+D99g17ClV7kcVAFNb
	9NfgkOwGttKpYWOFqixvDhoYIW/7pGD8DXH6+dqkPcVL99OOMkap6LOCaTX33a2h+B6SYiBjth4
	x9NForAsBS7t6vOZRhEPWMpvyZXNJ0FeY2y0=
X-Received: by 2002:a05:6a20:a11b:b0:3fa:10b3:c8f1 with SMTP id adf61e73a8af0-42b448d4ab1mr1518772637.41.1797584221695;
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 05/13] net: ftgmac100: Validate IP header before reading protocol in TX csum
Date: Fri, 18 Dec 2026 08:56:48 +0000
Message-ID: <20261218085656.3904602-6-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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
skb_network_offset(skb) and pull the IPv4 header with
pskb_may_pull() before reading ip_hdr(skb)->protocol, falling back to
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
2.98.0.rc1.299.g237ac43ce3-goog

