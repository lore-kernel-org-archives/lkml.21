Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491348;
	b=20cLZg56Y+VDfQ14gFfB3DPWLN9P4CrBP0/zYPYzZI5fFdmkNozgsP+L/VEvED3YHhjU
	 YQpySr3PnF4KtiPmccdknBw4ZxLyjNsaiVJM9EwjgCsvJsYvpCdDpNNZNmkmTPMKobWnr
	 5atOFRTcm6ZBWFnjP7xjXKz5BYiWZtcI15RTYIPfVaabfaFqXp0TqBO1JulUajF+ObjXc
	 hh7cSGXT8bQGcw68Pqy4ZZQ7CVoAp7+zFlId5SitZST1tvC5NSiAEOm/DOO/JdB29dVPs
	 oUiLZDMR9QBgMQlm7wKwJqCWfNsiHexIj4jddONNSKpnnnMqJX6VydLwca9mexZ/8JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
	b=rqQKbGLltRePghiu+MpVLFrVh3Q4sJZ0wbd1c0suO5rtcLDyXJ1qeTk7IwSSrZLoYFgU
	 RYPbfyzV/NtPBzuakwoIlmZLefYGAXtFOuB9OdLwv4fV6dPwU8cgWw5o0eA25IxMD5BOW
	 jPSl5LA3Y2FtmabBVztIxUZ4P7j27gMPubj24Yf82r7tkQQG/ralzklvtTO9fQ6JPdxQ0
	 aJcGR1uaMtPl9GCwNWsPGxaP6DMmZl0PWF2+q7pXR5VMZ06RSBR20smBSglT59GuSdLxU
	 NEMl+ysGgSJCwuLI8+ND6H37T/1BHdL1cnJHigPCosvRVT5Gs2i3ycZM2oNv0LlNBZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRBSRRze;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D83606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D83606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRBSRRze
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04ad2c46dso10844455ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491347; x=1797096147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
        b=XRBSRRzeXRbk/BXPzCeemKo+7SidE2MJnM/ofoy5XQs4HgyFCNEZxix5oAEEwBB1b5
         oSNv5yNQ6M5uqEtvJ3cjsCnxMmRGZBP5p5wJzmwh8nyzEBnjhRdCht6Wr8RPqDno3kc1
         taGmisoNmE45r2AgU3HIajbvWkdXzDEKQvWn8rX+C/3+DrNHax1dh+tLyjqGNWDcxvv/
         nXSyvKSe6H87nCjfn/1yoW1JEUmU6LegLSeB9FmCSQb4WM+ELKDe9jmIDgyWSMa+dsfO
         FV4xt1fBvzSclLVdFAprpg0L68fOEMSL3tHiNh9YFfyNfOTou+HniWMeOuSQPIVMFzym
         VOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491347; x=1797096147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
        b=Q2OjCoJdRaC10cdVAsm6xJC7E/o9REmi0RhgcnT23bxs8perNU/EqbsvtIImhq1KzN
         5u1l4+y9j7AGxfwilm7/XSlLJC/PIN1ObkWC0lXnz41iZ6wpjcxBjlicPlw5zowchN2t
         DuWdbiK7WonyClQYxOZ9anBLhPBTeXEYdbbm/FIc3JZtMkgtw30hNfbAlUeu4jDpz/Vl
         KVi1r+LMoYSe++IsO3fVuwowQZMDoQ08GMnZIYLG3t99qli+ci/AV3Psu/QU10K8fmmZ
         +F2+jtHt0oB6CfRxWet+Ai9f6US9S0A6qs4yFY3myFFNYK8tdVs/41Ia6Gc7jlrnYEzG
         ZMnQ==
X-Forwarded-Encrypted: i=1; AL+hErFdJJf17obNIn6u6rIjX/juTLGRAjc/KjtAbKgExibmFKmrLAz8rjU5BkpWDPbz5adUIYrGr0gOFBoJaJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwhNR3m1Q2bYMQJ72voE1a+nQ8WrDDBulA2GNJ17nIcpaSr4bW
	QQWqllqr/lT7d6y/W7HGFJsJlcX/UaBkj37pm9Vwa0UWdzAFwr9Wp/41
X-Gm-Gg: AZFdTZdb4eyDR2OLL4M3FdDVegLiBzXp1l0fdNGcFxskDUZW10IKdNpX7ea+gFNFojD
	NVO1uWKqx2e0Jd/rGYCaP/TwbzolI6uu+ZKSetXYhXpsuyBr2/SEKeeGUnXWrNduhCXnFMwm/8Z
	x/YtGfOShW3wXbvAHo+ilXOls5MpFB3i+9urUmhaF+3b1JOjjzM7yF4eGVRxkgifTjXMRZG+/4u
	QTYAIGANJrKQQzHHc3ATKWiXCpP95xMnboe/SW3Sr3+dhMle8x7W5v55eC5PyKJBLzZXvHtQfDW
	v/5+n2QIDWT8ovh7/Ie7gDT8vS0wjX9jxEWOJIePgELcjpCqOE9kjwHetqJP/Iti0lUwuS+Dq6I
	kqwsrlTMWX+JXdJXg/jd8LbdxBoLOegMwaf4j/FVr0ynlvb6Olx1graCRGwOXjxt8toLswfP30y
	KzytLF4Ohc4y8cuDGWxC18fmCugTpVX4gjlYNAHQ0isnDu7qeJwHKgv+3WyXQF+0H01fuITJAIp
	Uy9Kb9Bo4rR9GZGXlSXqRcxKsL+6zqczYAY0FLOiswT+rffNOQYwTbXOqxV/K8c4BsNyG6tdRUA
	gOXV9D//I7OxZ9VhtNAXMyEnDuSzLueEOuIuKydbNAGTv4nZqwCuOw4PtUZXtmTHPkBUj2cT4W9
	INnYfCr7pOM0kgn57QLP4mRzew+MV+XoYY/qGktYfkolq
X-Received: by 2002:a17:90b:3a4d:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b5e0693f13mr5037573a91.19.1796491347392;
        Sat, 05 Dec 2026 09:22:27 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:26 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 02/13] net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the register map
Date: Sun,  6 Dec 2026 01:21:41 +0800
Message-ID: <20261205172152.3142989-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

Prepare for RT3883, where the PDMA registers are at other offsets.

Add the TX ring registers to the pdma part of struct mtk_reg_map, next
to the RX ones, and use them instead. No functional change.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 18 +++++++++++-------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  6 +++++-
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index e4b703a79d..20f6566a84 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -98,6 +98,10 @@ static const struct mtk_reg_map mt7628_reg_map = {
 	.tx_irq_mask		= 0x0a28,
 	.tx_irq_status		= 0x0a20,
 	.pdma = {
+		.tx_ptr		= MT7628_TX_BASE_PTR0,
+		.tx_cnt_cfg	= MT7628_TX_MAX_CNT0,
+		.pctx_ptr	= MT7628_TX_CTX_IDX0,
+		.pdtx_ptr	= MT7628_TX_DTX_IDX0,
 		.rx_ptr		= 0x0900,
 		.rx_cnt_cfg	= 0x0904,
 		.pcrx_ptr	= 0x0908,
@@ -1709,7 +1713,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 
 		next_idx = NEXT_DESP_IDX(txd_to_idx(ring, txd, soc->tx.desc_size),
 					 ring->dma_size);
-		mtk_w32(eth, next_idx, MT7628_TX_CTX_IDX0);
+		mtk_w32(eth, next_idx, soc->reg_map->pdma.pctx_ptr);
 	}
 
 	return 0;
@@ -2083,7 +2087,7 @@ static int mtk_xdp_submit_frame(struct mtk_eth *eth, struct xdp_frame *xdpf,
 
 		idx = txd_to_idx(ring, txd, soc->tx.desc_size);
 		mtk_w32(eth, NEXT_DESP_IDX(idx, ring->dma_size),
-			MT7628_TX_CTX_IDX0);
+			soc->reg_map->pdma.pctx_ptr);
 	}
 
 	spin_unlock(&eth->page_lock);
@@ -2527,7 +2531,7 @@ static int mtk_poll_tx_pdma(struct mtk_eth *eth, int budget,
 	u32 cpu, dma;
 
 	cpu = ring->cpu_idx;
-	dma = mtk_r32(eth, MT7628_TX_DTX_IDX0);
+	dma = mtk_r32(eth, eth->soc->reg_map->pdma.pdtx_ptr);
 	xdp_frame_bulk_init(&bq);
 
 	while ((cpu != dma) && budget) {
@@ -2750,10 +2754,10 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
 		ring->cpu_idx = 0;
-		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
-		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
-		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);
-		mtk_w32(eth, MT7628_PST_DTX_IDX0, soc->reg_map->pdma.rst_idx);
+		mtk_w32(eth, ring->phys_pdma, soc->reg_map->pdma.tx_ptr);
+		mtk_w32(eth, ring_size, soc->reg_map->pdma.tx_cnt_cfg);
+		mtk_w32(eth, 0, soc->reg_map->pdma.pctx_ptr);
+		mtk_w32(eth, MTK_PST_DTX_IDX0, soc->reg_map->pdma.rst_idx);
 	}
 
 	return 0;
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 88a9b3b23b..1291c324a8 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -203,6 +203,7 @@
 #define MTK_RX_CFG_SDL_OFFSET	16
 
 /* PDMA Reset Index Register */
+#define MTK_PST_DTX_IDX0	BIT(0)
 #define MTK_PST_DRX_IDX0	BIT(16)
 #define MTK_PST_DRX_IDX_CFG(x)	(MTK_PST_DRX_IDX0 << (x))
 
@@ -621,7 +622,6 @@
 #define MT7628_TX_MAX_CNT0	(MT7628_PDMA_OFFSET + 0x04)
 #define MT7628_TX_CTX_IDX0	(MT7628_PDMA_OFFSET + 0x08)
 #define MT7628_TX_DTX_IDX0	(MT7628_PDMA_OFFSET + 0x0c)
-#define MT7628_PST_DTX_IDX0	BIT(0)
 
 #define MT7628_SDM_MAC_ADRL	(MT7628_SDM_OFFSET + 0x0c)
 #define MT7628_SDM_MAC_ADRH	(MT7628_SDM_OFFSET + 0x10)
@@ -1145,6 +1145,10 @@ struct mtk_reg_map {
 	u32	tx_irq_mask;
 	u32	tx_irq_status;
 	struct {
+		u32	tx_ptr;		/* tx base pointer */
+		u32	tx_cnt_cfg;	/* tx max count configuration */
+		u32	pctx_ptr;	/* tx cpu pointer */
+		u32	pdtx_ptr;	/* tx dma pointer */
 		u32	rx_ptr;		/* rx base pointer */
 		u32	rx_cnt_cfg;	/* rx max count configuration */
 		u32	pcrx_ptr;	/* rx cpu pointer */
-- 
2.53.0

