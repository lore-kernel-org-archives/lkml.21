Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755917;
	b=N3Rq+vSz+xOO+0V+cdzutcMO0b01jUumEJKiDN2N/TjlT95v/vq9HoNXHipcT+DOP7yT
	 VE0YWBaZ7N7ct78475Z3QoeiKav0d9HqCqHwJCtENkPTdqHpt0jBR9NuyMlTYdS9KOTXT
	 u0Gnu0yg1jEOM5trrsxlv7ROMhC6JH4tFd6LUe+ZitQ2n0ewlLL53aZE6ivk5RR1Kl2bt
	 RfoelI433jzrHjH1i47N4YrdS/l1jEdy/mOeZWTFQB99r0N2Kn1YgkiY6Ra5XAw4TuDUd
	 431tFMLN1C9daN2gN8rTgGsYS8H+Eeiacw2gabZGWX+1yOfJacqejFr+eusg6rP3X2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iVpur0N03Bt/7lhfq1MjP+aMmrwp3VW/+2uAz5p5tDU=;
	b=ef1D+IqWed1Iif6K5jNh5Vff8v8FBjG7dxqB7NnfbCHyN+n9jqOBiAIAE3YreVuw+Vtr
	 v/INjLerQtGXsktxrlstlT72/X957VfUkUOrT6PnEdBE7mgnvPYG6sujVapEjVsBRLAet
	 NAywdyP5nSHiUawj6TGmxktqyiMoKlNBsrk3UKHFcWAOO5OJWJ8ooKNwJ2UNFY/Gfw2zA
	 qu0X9yZlux36hKz/TC+d1h03Vsn8OcSNvrH6FyBYrc+PagOBM39E58Z+4EifiBuh3XkHc
	 kQdX4hhK4q3W/FKTrDvph31wNTvspUuPT1OlW73eP2B+28Q1U0WywLq10cXlbxrqIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=DlYKHkxJ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2769160A3802
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2769160A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=DlYKHkxJ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f402a5e13bso19310105ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755916; x=1798360716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iVpur0N03Bt/7lhfq1MjP+aMmrwp3VW/+2uAz5p5tDU=;
        b=DlYKHkxJcbTIZ3dtlM9qakuKcVXODfXe3bS+q7nLdZloboK9SWY/fNjULoVdXWSXpD
         Dwifr1hbBhmHHYrPOnw7gN3TvwFCSiL5hlydOHeg5sIAvr7o6NF0H5CxSo774kX/B3gC
         rKdx5WzSNaX5382DPM1kkr+zQU9pLzW4rafMvp0WPhYBr6uTDmItEzyIyH9pLhjGSY5w
         ImhQvlvVADbJgxwe89OyHef/aC3UkOfJqeTP1bbVzXBqM/Qp/J8fKO5bUTf7lgGZd3Bk
         EDmoS/5hfVdHB6RqA72EDdcqofWXnw/y8nVksQhkLQ1BA3z1ywhur9HLmBeBkGf+tx/P
         ZeAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755916; x=1798360716;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVpur0N03Bt/7lhfq1MjP+aMmrwp3VW/+2uAz5p5tDU=;
        b=zMhV9Ws1+K7vHTcUrVhs3B07fioefFc7TLzf4BMYbV2V2cpVduDY8+EGWXv5lqqoFF
         Px/0wsBgrk5QU5UHrhkSAo/QgJW+kn3OR/6/orAW1swr5P2sVOpZUCFMgmro9Q8++spk
         xlKIpRBW8rVQ05i0nkeVtVs/UxlVXMjsgaOiPXZpDojvr9wercSHfgYJO0o/iB+75+9e
         NdbLgMg2yaY+nJOdqbN8KG6L1RY9/nn9PicgLzzwnU7TBzGOhh/OVnV/m6kfba0LRp1S
         lHth6p7Zzm+KY1u1O6wEW+MvpTCuduXoopDBJ2upY3CaxLPUJaIvp64uRtE3kbxiczr+
         gnmg==
X-Forwarded-Encrypted: i=1; AL+hErEW6Jt9W9DrUwcB51BEX1WDhAEiyeIt1iIjvBDCuh/a6XnvZZecRoJnOT2t0MAlPM0l8V80Cxczj2Ls6hM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE0vhS1PzUeoQHRYVJ9X/6imHTkoAvAYBjZgzE/XZSD1X078HG
	ng7qw78RRt1R+z/Vno5Zspp3kGNomZkPdgUl4UjsSvLAPNzeLASv6mZnRVVt3uuQURI=
X-Gm-Gg: AZFdTZfUSaWYJ4L3qd710SWzfa4wiU/PZnuroFDdcDIOYE5xuvjWyzmaIn4n+t4gHO9
	+js7MyE+jKIs3pln9nDUpiWmmiY1Db+9L6eoUfVNWZytuebch2MtHJQgh7S4DOfCEBr5j75QBL+
	PuRDs3/0Ehl0Fw4KvLLFy1eYwbS96hCLEQd+Jl61YjIDirhoBh8QQ2Q2sTREhM+zUJz9s7FyMXF
	Iwa0kTHlECfNu97haHj+tAq8YnfCQWrt+lTIhCGYHlqEcMfyJ0qehCiMhvV1XoUi1giERKGt+qa
	73HA5REwMOHzKKroWvXRJnZwo5cBuW2UjbrIMob1/bo4HX55WHqwsA74mPq2mvQMimUo+c7rgaK
	aMKOdzWf5rlZAErcKU430tV670Y6TFEnhRy43uoXLrY8B7MRFKaj9q4PqbiZPeTuOpzymte/dNA
	vB1pMXuZF/6oCioPmz3PNkLqbm92yQXjy+RPi2u0UwXCF6flDrRwh0nLAVFWwt52FqEFGPPpacG
	ZKMfef0XjHoqLr8DWK6Gxn8tPyrF81cL/Ht1hVsg9Bi6hj55nENezTDg1Rzu2sDoXjv6As+m9/A
	WhmH/J6Bec9umWRCpN0r8eBj49wT7ULWD4rb1hSZWFGdQcqLaGna7Lz5KVWBQ6v0lTkJT62HVyQ
	EYt52cx/13QOEi7BFZ0AFXHatWeR9sVriXtA=
X-Received: by 2002:a17:902:fc4f:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f590d50c16mr32032825ad.28.1797755916566;
        Sun, 20 Dec 2026 00:38:36 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:36 -0800 (PST)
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
Subject: [RFC PATCH net-next 5/7] net: ftgmac100: Handle zero-length TX segments and use napi_consume_skb()
Date: Sun, 20 Dec 2026 08:38:30 +0000
Message-ID: <20261220083900.1-6-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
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

Avoid submitting zero-length DMA mappings or zero-length TX descriptors
when a paged skb has skb_headlen(skb) == 0 or contains zero-length
fragments (for example after TC/eBPF header pop):
- Pull up to ETH_HLEN into the linear head when skb_headlen(skb) == 0.
- Skip zero-length fragments in ftgmac100_hard_start_xmit(), mark LTS on
  the final actually-mapped descriptor, and unwind only mapped
  descriptors on DMA mapping failure.

Also switch NAPI TX completion from dev_kfree_skb() to
napi_consume_skb(skb, budget) so completed TX skbs use the per-CPU NAPI
recycle cache while non-NAPI cleanup paths keep dev_kfree_skb_any().

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 82 ++++++++++++++++--------
 1 file changed, 55 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index ba5afae03ff62..d65225b04dc96 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -707,7 +707,7 @@ static void ftgmac100_free_tx_packet(struct ftgmac100 *priv,
 				     unsigned int pointer,
 				     struct sk_buff *skb,
 				     struct ftgmac100_txdes *txdes,
-				     u32 ctl_stat)
+				     u32 ctl_stat, int budget)
 {
 	dma_addr_t map = le32_to_cpu(txdes->txdes3);
 	size_t len;
@@ -721,12 +721,16 @@ static void ftgmac100_free_tx_packet(struct ftgmac100 *priv,
 	}
 
 	/* Free SKB on last segment */
-	if (ctl_stat & FTGMAC100_TXDES0_LTS)
-		dev_kfree_skb(skb);
+	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
+		if (budget >= 0)
+			napi_consume_skb(skb, budget);
+		else
+			dev_kfree_skb_any(skb);
+	}
 	priv->tx_skbs[pointer] = NULL;
 }
 
-static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
+static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv, int budget)
 {
 	struct net_device *netdev = priv->netdev;
 	struct ftgmac100_txdes *txdes;
@@ -746,7 +750,7 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 		netdev->stats.tx_packets++;
 		netdev->stats.tx_bytes += skb->len;
 	}
-	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
+	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat, budget);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
 	/* Ensure the descriptor config is visible before setting the tx
@@ -759,13 +763,13 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 	return true;
 }
 
-static void ftgmac100_tx_complete(struct ftgmac100 *priv)
+static void ftgmac100_tx_complete(struct ftgmac100 *priv, int budget)
 {
 	struct net_device *netdev = priv->netdev;
 
 	/* Process all completed packets */
 	while (ftgmac100_tx_buf_cleanable(priv) &&
-	       ftgmac100_tx_complete_packet(priv))
+	       ftgmac100_tx_complete_packet(priv, budget))
 		;
 
 	/* Restart queue if needed */
@@ -813,9 +817,9 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 					     struct net_device *netdev)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
-	struct ftgmac100_txdes *txdes, *first;
-	unsigned int pointer, nfrags, len, i, j;
-	u32 f_ctl_stat, ctl_stat, csum_vlan;
+	struct ftgmac100_txdes *txdes, *first, *prev = NULL;
+	unsigned int pointer, end_ptr, nfrags, len, i;
+	u32 f_ctl_stat, ctl_stat, prev_ctl_stat = 0, csum_vlan;
 	dma_addr_t map;
 
 	/* Drop packets while hardware is quiesced after a failed MAC reset */
@@ -843,8 +847,15 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		return NETDEV_TX_OK;
 	}
 
-	/* Read fragment count after csum prep and padding, which may
-	 * linearize or pull fragments from the skb.
+	/* Ensure the linear head is non-empty so we never submit a
+	 * zero-length DMA mapping or FTS descriptor.
+	 */
+	if (unlikely(!skb_headlen(skb)) &&
+	    !pskb_may_pull(skb, min_t(unsigned int, skb->len, ETH_HLEN)))
+		goto drop;
+
+	/* Read fragment count after csum prep, padding, and head pull,
+	 * which may linearize or consume fragments from the skb.
 	 */
 	nfrags = skb_shinfo(skb)->nr_frags;
 
@@ -867,7 +878,8 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 
 	/* Grab the next free tx descriptor */
 	pointer = priv->tx_pointer;
-	txdes = first = &priv->txdes[pointer];
+	first = &priv->txdes[pointer];
+	txdes = first;
 
 	/* Setup it up with the packet head. Don't write the head to the
 	 * ring just yet
@@ -877,8 +889,6 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	f_ctl_stat |= FTGMAC100_TXDES0_TXDMA_OWN;
 	f_ctl_stat |= FTGMAC100_TXDES0_TXBUF_SIZE(len);
 	f_ctl_stat |= FTGMAC100_TXDES0_FTS;
-	if (nfrags == 0)
-		f_ctl_stat |= FTGMAC100_TXDES0_LTS;
 	txdes->txdes3 = cpu_to_le32(map);
 	txdes->txdes1 = cpu_to_le32(csum_vlan);
 
@@ -890,6 +900,8 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
 
 		len = skb_frag_size(frag);
+		if (unlikely(!len))
+			continue;
 
 		/* Map it */
 		map = skb_frag_dma_map(priv->dev, frag, 0, len,
@@ -897,23 +909,35 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		if (dma_mapping_error(priv->dev, map))
 			goto dma_err;
 
+		/* Flush the previous fragment's txdes0 now that we know it is
+		 * not the last descriptor, avoiding any uncached RMW.
+		 */
+		if (prev)
+			prev->txdes0 = cpu_to_le32(prev_ctl_stat);
+
 		/* Setup descriptor */
 		priv->tx_skbs[pointer] = skb;
 		txdes = &priv->txdes[pointer];
 		ctl_stat = ftgmac100_base_tx_ctlstat(priv, pointer);
 		ctl_stat |= FTGMAC100_TXDES0_TXDMA_OWN;
 		ctl_stat |= FTGMAC100_TXDES0_TXBUF_SIZE(len);
-		if (i == (nfrags - 1))
-			ctl_stat |= FTGMAC100_TXDES0_LTS;
-		txdes->txdes0 = cpu_to_le32(ctl_stat);
 		txdes->txdes1 = 0;
 		txdes->txdes3 = cpu_to_le32(map);
+		prev = txdes;
+		prev_ctl_stat = ctl_stat;
 
 		/* Next one */
 		pointer = ftgmac100_next_tx_pointer(priv, pointer);
 	}
 
-	/* Order the previous packet and descriptor udpates
+	/* Mark the final actually-mapped descriptor with LTS */
+	if (prev)
+		prev->txdes0 = cpu_to_le32(prev_ctl_stat |
+					   FTGMAC100_TXDES0_LTS);
+	else
+		f_ctl_stat |= FTGMAC100_TXDES0_LTS;
+
+	/* Order the previous packet and descriptor updates
 	 * before setting the OWN bit on the first descriptor.
 	 */
 	dma_wmb();
@@ -948,17 +972,21 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	if (net_ratelimit())
 		netdev_err(netdev, "map tx fragment failed\n");
 
-	/* Free head */
+	/* Free head and all mapped fragments up to end_ptr */
+	if (prev)
+		prev->txdes0 = cpu_to_le32(prev_ctl_stat);
+	end_ptr = pointer;
 	pointer = priv->tx_pointer;
-	ftgmac100_free_tx_packet(priv, pointer, skb, first, f_ctl_stat);
+	ftgmac100_free_tx_packet(priv, pointer, skb, first, f_ctl_stat, -1);
 	first->txdes0 = cpu_to_le32(f_ctl_stat & priv->txdes0_edotr_mask);
 
-	/* Then all fragments */
-	for (j = 0; j < i; j++) {
-		pointer = ftgmac100_next_tx_pointer(priv, pointer);
+	for (pointer = ftgmac100_next_tx_pointer(priv, pointer);
+	     pointer != end_ptr;
+	     pointer = ftgmac100_next_tx_pointer(priv, pointer)) {
 		txdes = &priv->txdes[pointer];
 		ctl_stat = le32_to_cpu(txdes->txdes0);
-		ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
+		ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat,
+					 -1);
 		txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 	}
 
@@ -1004,7 +1032,7 @@ static void ftgmac100_free_buffers(struct ftgmac100 *priv)
 		if (!skb)
 			continue;
 		ftgmac100_free_tx_packet(priv, pointer, skb, txdes,
-					 le32_to_cpu(txdes->txdes0));
+					 le32_to_cpu(txdes->txdes0), -1);
 	}
 
 	priv->rx_pointer = 0;
@@ -1439,7 +1467,7 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 
 	/* Handle TX completions */
 	if (ftgmac100_tx_buf_cleanable(priv))
-		ftgmac100_tx_complete(priv);
+		ftgmac100_tx_complete(priv, budget);
 
 	/* Handle RX packets */
 	while (work_done < budget) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

