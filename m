Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491397;
	b=Nj41HyQ9JA/3d/3Np2lADtQ+/3iSGuGzDpKfKWEDYxX3q4i8jQzRzS/OrfCleFeKro4q
	 huzz0mA6ivHHaVhxetBiTeMddWU4RZ4tk+QGBa8RpCQejQjZfOeMvpxzJN4zObsWDZp+w
	 wllDdq89lUbOebRO15bVyPcu1yAXXGf12O97bZbSstNtOxK6VdPzyzqb6DuC10OJ/m7Ps
	 lpDNNKc+bfJxgsHXogX1TdO0U6U+i4cq8HJaP07RrORnZZ2qRIuNNAQfB+eWSlvsfIDWV
	 dBYq+oXtjTDgXkG2wf8LzPIyVRFrXvXnwO8/UipfRd6/u74JrWAeIyrnXa0nKWguNrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QmERKC9f0+i9wU5JwZYUP0dx/2oTWp6klwZW+uhjZIk=;
	b=F1/4psjU6/KV6uS9//nP8OZykRLjTMiLxgnXc6KDoAfe15Y0oSFNG0P+4D0DJ26c3837
	 DS/9GhL1+L4mHRtXjKEPDM38+sHKgTdmUnoZKbEEXVqokPlfmfTztq9l+iQ7eKclq8p/t
	 yvAeQIk8Vbiqyrwj2L3Of/4j11CZF7dD99vgcSwgS/H0ua1ONQJg7fm7sy2dxdaJxSKOQ
	 Eo1WyXlY94n9PYLbI08tsujrbLor0Utbbm7ITqnf4Uy7vVwcEAzbTdK/+zrUvcmbOQvq/
	 wvpxLI2hjyhrUFWuwFdSAEDUlC7UdFMU97BjzCtYlGTFuaC9NZu+yVCK5CLMc4RIvYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFkpkehD;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AF9606A333
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AF9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFkpkehD
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so1317100a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491395; x=1797096195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmERKC9f0+i9wU5JwZYUP0dx/2oTWp6klwZW+uhjZIk=;
        b=GFkpkehDPBOqLCPUnbL/dl/FKukQANNmml04vTuVTEjIXm1VuWA86/gANVhwK6REjD
         DRhW18qc+XpBIpvVUQad7Rvf2nWsZVMQe/o2FBKT7PwVD7RsQXQz/SRCae1FoEjkyUnK
         Uw6GivFFTh17sJURwFDCOZC9LDPb0M/96a45P2ZhoyzzATAff54FDBEZkQ4HCC9x4ZJW
         /SeCP0wMIWB7GrNKv9cwIForbHWme5bXeOB/N/sAzL/bXon0mTDDK/7BWnthPa1s4uzo
         bUMIoCJb2yA71sjWNtQVfSea1OsjKgO3FyiL+zK39unrkV1qE8GuJCI8Y66nhchdv0Vc
         bk+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491395; x=1797096195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmERKC9f0+i9wU5JwZYUP0dx/2oTWp6klwZW+uhjZIk=;
        b=CXiMVbqd9aMUMQJHJHjcf4FVupPkY4xxJ/PACq6AgtIyXq6Q9rMNdMVIlydIcmpJpw
         rRhpJUkOpuhMZaP/Bu7wzbHYr2E3x0kdZU4nf5JuSEii6zSMvFyLRBmVVmNbaJ2XIQwc
         x1ntKqiDvim3DHPhVfPw2N8EdCTi9lKQovA7s3IiMtNdJ4Sq7N8pibQ5v6R2908EOsV1
         x8ZhQEB/HqyqPDi18JL4YlGpcVsF7PWUpBS5qPRfaoEh5Q5NpeM1c5WZ8bm5hYhSsEJ9
         xYGngZeo1hCD4Yf/zdmJutpLCJnDrDxQP2aevONSiyRYUAqFVE//wUjfxRMTsaCVCOlJ
         tX0Q==
X-Forwarded-Encrypted: i=1; AL+hErFClj+weMDh2K2UgaQR2RFxKkUbes4pWAgq3Wv2AT6Ql7szKVo3JRnC0x8I4aXWk8mF4cMT4tBySMd6w+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa8kNTasIfLNidQLhWjS5W4uWXde7nsIQCpZVokeHOnXlsdvub
	T2p5v50jYzLqiIepZAKR3gRk7N3b2b6HZiQq+xbWWasuN6PTulxxEJCT
X-Gm-Gg: AZFdTZcZLo32YxHfHg63jHxpyifH85KVLuwFKl2Oexz5QRYHLtF6QOeMhCVNPKLEcMd
	Q+DXW3mzJas9CIye46L02gBl3ZCsksQPaagm5NcUBMUepDDYkBAaFfkVBQs+dr6qKa1mBJvxVT2
	4qGPAtAh1apMiYFxsatxmVRff0WcBfPlG1JfU3mCukcWpYAvgQCHs2VVVPIoCGUhrWifY7c1V9u
	kwVwrAdHt4ih880/GRNC9gfPQ2frtIyouOyXpKht+9mkpS+gX3CFHYbmxG/lJIzKtLCJa2LcIxA
	icYjigyUo9Ma3Yp8DhenhesQZislxpRlA5m3RGJyieV2cwqE5uu6uNpbM5yOQC19K7M+0MnqTHG
	l67cBD3mp5IxPnf/16VwFIu1VzvDTsnrdWVhCUNzywr653uuuePfS9VGng/bVLmOcHfbgnD47xm
	p/sLtAfVrKflnhw580FuXotkMGmNJda/SysBETsMNmpkBhc3pO5ZjsBxRNwKqN5+p8V5n9vsjcM
	Wwd1q4Wg7V0av8nS57ZTF4oNnxlkR0EtEnHz7EmPwDOhMU3BakupvqbUL3QVktxFqKMWbwOEWOA
	JZ0liQ8pJ9UnfP+dDM0mxCHfzzdrLmnPaHiTJoUiLDPAAEv/rQJrvhD9xPBjc7GurMNyNjH1gK2
	hX5dRbR9a6QfPiwiNsjJ1b7z7xxxDjP3k/olg0/7L3RgF
X-Received: by 2002:a17:90b:54c3:b0:3b0:ae41:2706 with SMTP id 98e67ed59e1d1-3b5e0553c02mr5062086a91.4.1796491395070;
        Sat, 05 Dec 2026 09:23:15 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:14 -0800 (PST)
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
Subject: [PATCH net-next 11/13] net: ethernet: mtk_eth_soc: add RT2880 support
Date: Sun,  6 Dec 2026 01:21:50 +0800
Message-ID: <20261205172152.3142989-12-hjf3108@gmail.com>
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

The RT2880 frame engine is the one RT3883 has, with a single RGMII
GMAC. Its checksum offload should work according to the datasheet, but
the OpenWrt driver found that it doesn't, so leave it off.

Add support for RT2880.

Build tested only, as no RT2880 hardware was available.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/Kconfig       |  2 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 38 ++++++++++++++++++---
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  3 ++
 3 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/Kconfig b/drivers/net/ethernet/mediatek/Kconfig
index 15a6468c57..48e9f72dc3 100644
--- a/drivers/net/ethernet/mediatek/Kconfig
+++ b/drivers/net/ethernet/mediatek/Kconfig
@@ -2,7 +2,7 @@
 config NET_VENDOR_MEDIATEK
 	bool "MediaTek devices"
 	depends on ARCH_MEDIATEK || ARCH_AIROHA || SOC_MT7621 || SOC_MT7620 || \
-		   SOC_RT3883 || SOC_RT305X || COMPILE_TEST
+		   SOC_RT3883 || SOC_RT305X || SOC_RT288X || COMPILE_TEST
 	help
 	  If you have a Mediatek SoC with ethernet, say Y.
 
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 33750f6b54..d442c33ee8 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3678,8 +3678,11 @@ static void mtk_gdm_config(struct mtk_eth *eth, u32 id, u32 config)
 		val |= RT_GDMA_JMB_EN | FIELD_PREP(RT_GDMA_JMB_LEN, 2);
 	}
 
-	/* Enable RX checksum */
-	val |= MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN;
+	/* Enable RX checksum, else clear the checks that are on by default */
+	if (eth->soc->hw_features & NETIF_F_RXCSUM)
+		val |= MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN;
+	else
+		val &= ~(MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN);
 
 	val |= config;
 
@@ -4292,8 +4295,9 @@ static void rt2880_hw_init(struct mtk_eth *eth)
 
 	mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
 
-	mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
-		RT_CSG_TCS_GEN_EN, RT_CDMA_CSG_CFG);
+	if (eth->soc->hw_features & NETIF_F_IP_CSUM)
+		mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
+			RT_CSG_TCS_GEN_EN, RT_CDMA_CSG_CFG);
 
 	mtk_w32(eth, RT_PSE_RESET, RT_FE_RST_GL);
 	mtk_w32(eth, 0, RT_FE_RST_GL);
@@ -5840,6 +5844,31 @@ static const struct mtk_soc_data mt7988_data = {
 	},
 };
 
+static const struct mtk_soc_data rt2880_data = {
+	.reg_map = &rt2880_reg_map,
+	.caps = RT3883_CAPS,
+	.hw_features = MTK_HW_FEATURES_RT2880,
+	.required_clks = RT3883_CLKS_BITMAP,
+	.required_pctl = false,
+	.pse_fq_cfg = RT2880_PSE_FQ_128Q,
+	.version = 1,
+	.tx = {
+		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = RT_INT_TX_DLY,
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+	.rx = {
+		.desc_size = sizeof(struct mtk_rx_dma),
+		.irq_done_mask = RT_INT_RX_DLY,
+		/* no .dma_l4_valid, the GDMA doesn't check the checksums */
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+};
+
 static const struct mtk_soc_data rt3883_data = {
 	.reg_map = &rt2880_reg_map,
 	.caps = RT3883_CAPS,
@@ -5898,6 +5927,7 @@ const struct of_device_id of_mtk_match[] = {
 	{ .compatible = "mediatek,mt7981-eth", .data = &mt7981_data },
 	{ .compatible = "mediatek,mt7986-eth", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-eth", .data = &mt7988_data },
+	{ .compatible = "ralink,rt2880-eth", .data = &rt2880_data },
 	{ .compatible = "ralink,rt3883-eth", .data = &rt3883_data },
 	{ .compatible = "ralink,rt5350-eth", .data = &rt5350_data },
 	{},
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 72d0a9566e..fbcdcbd849 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -55,6 +55,8 @@
 				 NETIF_F_HW_TC)
 #define MTK_HW_FEATURES_MT7628	(NETIF_F_SG | NETIF_F_RXCSUM)
 #define MTK_HW_FEATURES_RT3883	(NETIF_F_SG | NETIF_F_IP_CSUM | NETIF_F_RXCSUM)
+/* checksum offload doesn't work on RT2880 */
+#define MTK_HW_FEATURES_RT2880	(NETIF_F_SG)
 #define NEXT_DESP_IDX(X, Y)	(((X) + 1) & ((Y) - 1))
 
 #define MTK_PP_HEADROOM		XDP_PACKET_HEADROOM
@@ -665,6 +667,7 @@
 
 #define RT_PSE_FQ_CFG		0x40
 #define RT3883_PSE_FQ_256Q	0xff908000
+#define RT2880_PSE_FQ_128Q	0x80504000
 
 #define RT_CDMA_CSG_CFG		0x80
 #define RT_CSG_ICS_GEN_EN	BIT(2)
-- 
2.53.0

