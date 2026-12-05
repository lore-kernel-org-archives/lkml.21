Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491406;
	b=mb2SUfF9MnyYl1Z2XAa1vInSIIZcv3IEJW+DOfEKMfUzrZ4q/Q90P5rOeSKjzHITOB4C
	 7IuQDjffZev/81ROuHInukkxzJobOYfyh/2qZGWDexazq2/oLmepJuBczbGDFM+m8FgX5
	 nUuPUiKRyZDNumb7pIfPEbnK4WaUKC5XcKBV5a/Yt0XkF3L6qHB+lKH0doNQqZtoO+w4h
	 3eaqO0u9SEAhMxfOgQwFzZPV9Jeu/bgPBq22shtjpg/6kpy+d3WG70TZsOLUzrYf3CQuI
	 cINud9u9YlBr2n3kCwQpqlDyccS8aTKSxT+HQOt2F5SPLEauIaSWzimpodiHSzZix6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=;
	b=vgv3tLtIqOBD0o48BsImFXkzphX0FqlFrOQomyU0pUrmkqBgjMPdnkXF6Hd/YIgPrUJ5
	 2LmPV1FVRDMuKylFwfNd2Wct8JOLJh+ghoHvanaeGiKYM5TKFEuZN19CbIy9O8dzLyxFc
	 /AJsEB+7XYYJGW9bdN2FlP9LtRfJnbV3/z83Hbiw1Shk8U/MnvbFWaZU5NN0tAAXuRIjj
	 kFn+OHknLf+Ui+31lsBs4LrkpcGB0P+zD9alQh/i3wqU6Ny3fHPFBnHePgP0lWAf/yJ6+
	 QaXa80MjkmTypLEj54zWq6LJ5Lzsi1CCQyyTkl+XGliL1VD4oHkZMY1oVDMYyVDK74Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi72ws1y;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130B7606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 130B7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi72ws1y
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1283778a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491405; x=1797096205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=;
        b=hi72ws1yG05zTQRdAT2wmhHQ+U72WsIV6gMYBE+cCoqdHFCQUFe617Y5uEyj/gFuRe
         W3UWKtmPVxW90l+bb6N+1O+IkFOFkx/lMN+WlAJh2qZ4Vekc/S7QojxgKDeSXhhuMeMp
         eNZm1HcJruEazLveWsPXR8wIHSUNgwhkevzu+3RGrjGPSwty3mzmkYCcHZVQZusGxxLS
         UbsEpE/8wlYrSraPdr1YpJhw8NXLm7CGsBX2TuutDKd9CGDEHQDKJAzAtPBPi/6x61+Q
         JPuU0cUXp9odUx40iU+z/7Up2OoBnY+3eDIIhzpCXEy1L77H4Bih18CrcUmnBjpWF39/
         5igQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491405; x=1797096205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=;
        b=CnF3/NkUCiAD6kCOkGltOqX9AnxcF6+4CUDqtYFRTH1Qo1HyPaFp22gkQskw700Hpg
         MZZ9jVL7Xb5K+EZQxhQ953K/RIehDQkB0UTy9uos7J+BHIUFnZ0gDO0sD5s2gAgm/pMA
         82agik4TrarPQ/Wy9ps20Z2M+KzWAZVBJow+SKJETfF2DTNI+6di4PWckhfZqqNNxQwK
         u7X19kI0zTki2nypHiUV4LQsabFI0wyPnCPxq2Iercmud/l6ZIkfDUJQXlM5ejNEno4m
         OIA+Bx9wef0CENldJmh6TIz4F8X/A5HtPrpyvehii5aw2ZKsDv7DwwwbxOTBVK9rL+cq
         Mz3w==
X-Forwarded-Encrypted: i=1; AL+hErHDZmzuW//H/P12W6YpiXHdKzMNjhJCvy6ZhkaqjFrLxM9T1zM0tKB/Yarq8kfQcfbL41rsL88EXeB0gd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbp7Q/W7KFTFfyrySU8ggLxeSCyb9pJgvoo3ICOKd0HvW6AXw7
	MGCGqQBmjM7/8Goz+GN+zdNTW59UPKnJiKsCrcmXNASKY2GMm+KRryck58+3wPuq
X-Gm-Gg: AZFdTZepzIGA2cr1dgE+cUZ1KExtvXp5rhGIiiRsU4RSivFcRFcw9YAooOrjlXtpm1l
	X8eHNuO3K8HWQ8GtHChs/B0OU6iO44IJF6DjNsF+7nHkGJ+O+zih7qIC2sfM7OzkrFgvzG9DuKj
	LEFOWyI/pkc3+3Q7dd6jiYUg6YFpp/nvtGlsEm7kXeMG45dg1fGLMpG0m5CfBUoCsnc9oINNX/Q
	+nvBiTfaKAun/1We8Rx6mlJ3r0lI8l9FkvomJ4yqBA1BV0qlpecW25qJSs9O2SRmTlqChC4d2ZY
	L4SWA16aKwvFrIHjzFmooJKIwTHM0A5WbVc8PLI/fxZ573AcwVGfpcmBRKr2zIvTuhHUi9Kg3uD
	DMUu5gYg1xE1auaHfBbhMzU1g80V3vxi1zcUgt5meCrkthqV0bSaQvBOtqi8TI7k8Zs6LJxXAqX
	IPcc8mrJFNz24UoACfwbeJYZDoZq5OmRq1kbYYJWmz+Wb3OLfSG1A8odwZWgWeGt98gg+9By79o
	lQ0e+PFnFQ5TD7HJBZBGoXf8MopXDwy7vosJodK4pV6iLDX9mPgOi5S/5ox34Syp0RsauuWAUel
	pI8mHGploxJ2ejKda+8VFUR21Rd3Np0vNMqzfirW+DUiH2ETPBgbIoBkD5ByffkhOBroMp4njb6
	Sol+T5dkBEk2rDrd/8gQmv7pxMfthKGWTBHfG3kkG+Hv5
X-Received: by 2002:a17:90b:4fc1:b0:3b5:32db:124 with SMTP id 98e67ed59e1d1-3b5e0549415mr5599828a91.9.1796491405488;
        Sat, 05 Dec 2026 09:23:25 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:25 -0800 (PST)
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
Subject: [PATCH net-next 13/13] net: ethernet: mtk_eth_soc: add RT305x support
Date: Sun,  6 Dec 2026 01:21:52 +0800
Message-ID: <20261205172152.3142989-14-hjf3108@gmail.com>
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

RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
single GMAC, which is wired to port 6 of the embedded switch. It has no
MDIO_CFG to force the link with, so use the MAC operations of MT7628.

Add support for the RT305x SoCs.

Build tested only, as no RT305x hardware was available.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 45 +++++++++++++++++----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  8 +++-
 2 files changed, 45 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index d442c33ee8..e71607feed 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -997,7 +997,7 @@ static void rt5350_mac_link_up(struct phylink_config *config,
 {
 }
 
-/* MT76x8 (rt5350-eth) does not expose any MAC control registers */
+/* RT305x and MT76x8 (rt5350-eth) do not expose any MAC control registers */
 static const struct phylink_mac_ops rt5350_phylink_ops = {
 	.mac_config = rt5350_mac_config,
 	.mac_link_down = rt5350_mac_link_down,
@@ -1050,7 +1050,7 @@ static void rt2880_mac_link_up(struct phylink_config *config,
 		RT_MDIO_RX_SKEW | RT_MDIO_TX_SKEW, val, RT_MDIO_CFG(mac->id));
 }
 
-/* RT2880 family GMACs force the link through MDIO_CFG */
+/* RT2880 family RGMII GMACs force the link through MDIO_CFG */
 static const struct phylink_mac_ops rt2880_phylink_ops = {
 	.mac_config = rt5350_mac_config,
 	.mac_link_down = rt2880_mac_link_down,
@@ -3673,7 +3673,7 @@ static void mtk_gdm_config(struct mtk_eth *eth, u32 id, u32 config)
 	val &= ~0xffff;
 
 	/* take frames up to 2 KB, the RX buffer size */
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880)) {
+	if (eth->soc->rt_jumbo) {
 		val &= ~RT_GDMA_JMB_LEN;
 		val |= RT_GDMA_JMB_EN | FIELD_PREP(RT_GDMA_JMB_LEN, 2);
 	}
@@ -4293,7 +4293,8 @@ static void rt2880_hw_init(struct mtk_eth *eth)
 		FIELD_PREP(RT_US_CYC_CNT, clk_get_rate(clk) / HZ_PER_MHZ),
 		RT_FE_GLO_CFG);
 
-	mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
+	if (eth->soc->pse_fq_cfg)
+		mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
 
 	if (eth->soc->hw_features & NETIF_F_IP_CSUM)
 		mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
@@ -5140,10 +5141,10 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 			  mac->phylink_config.supported_interfaces);
 	}
 
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628))
-		mac_ops = &rt5350_phylink_ops;
-	else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880))
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880 | MTK_RGMII))
 		mac_ops = &rt2880_phylink_ops;
+	else if (mtk_is_ralink(eth))
+		mac_ops = &rt5350_phylink_ops;
 
 	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_2P5GPHY) &&
 	    id == MTK_GMAC2_ID)
@@ -5191,6 +5192,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628))
 		eth->netdev[id]->max_mtu = MTK_MAX_RX_LENGTH - MTK_RX_ETH_HLEN;
+	else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880) &&
+		 !eth->soc->rt_jumbo)
+		eth->netdev[id]->max_mtu = ETH_DATA_LEN;
 	else
 		eth->netdev[id]->max_mtu = MTK_MAX_RX_LENGTH_2K - MTK_RX_ETH_HLEN;
 
@@ -5851,6 +5855,7 @@ static const struct mtk_soc_data rt2880_data = {
 	.required_clks = RT3883_CLKS_BITMAP,
 	.required_pctl = false,
 	.pse_fq_cfg = RT2880_PSE_FQ_128Q,
+	.rt_jumbo = true,
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
@@ -5869,6 +5874,30 @@ static const struct mtk_soc_data rt2880_data = {
 	},
 };
 
+static const struct mtk_soc_data rt3050_data = {
+	.reg_map = &rt2880_reg_map,
+	.caps = RT305X_CAPS,
+	.hw_features = MTK_HW_FEATURES_RT3883,
+	.required_clks = RT3883_CLKS_BITMAP,
+	.required_pctl = false,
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
+		.dma_l4_valid = RX_DMA_L4_VALID_PDMA,
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+};
+
 static const struct mtk_soc_data rt3883_data = {
 	.reg_map = &rt2880_reg_map,
 	.caps = RT3883_CAPS,
@@ -5876,6 +5905,7 @@ static const struct mtk_soc_data rt3883_data = {
 	.required_clks = RT3883_CLKS_BITMAP,
 	.required_pctl = false,
 	.pse_fq_cfg = RT3883_PSE_FQ_256Q,
+	.rt_jumbo = true,
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
@@ -5928,6 +5958,7 @@ const struct of_device_id of_mtk_match[] = {
 	{ .compatible = "mediatek,mt7986-eth", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-eth", .data = &mt7988_data },
 	{ .compatible = "ralink,rt2880-eth", .data = &rt2880_data },
+	{ .compatible = "ralink,rt3050-eth", .data = &rt3050_data },
 	{ .compatible = "ralink,rt3883-eth", .data = &rt3883_data },
 	{ .compatible = "ralink,rt5350-eth", .data = &rt5350_data },
 	{},
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index fbcdcbd849..716dac1536 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1180,6 +1180,8 @@ enum mkt_eth_capabilities {
 
 #define RT3883_CAPS  (MTK_RGMII | MTK_SHARED_INT | MTK_SOC_RT2880)
 
+#define RT305X_CAPS  (MTK_SHARED_INT | MTK_SOC_RT2880)
+
 struct mtk_tx_dma_desc_info {
 	dma_addr_t	addr;
 	u32		size;
@@ -1257,7 +1259,10 @@ struct mtk_reg_map {
  * @foe_entry_size		Foe table entry size.
  * @has_accounting		Bool indicating support for accounting of
  *				offloaded flows.
- * @pse_fq_cfg			PSE free queue config of the RT2880 family.
+ * @pse_fq_cfg			PSE free queue config of the RT2880 family,
+ *				0 keeps the reset value.
+ * @rt_jumbo			Bool indicating that the RT2880 family GDMA
+ *				has a jumbo frame limit.
  * @desc_size			Tx/Rx DMA descriptor size.
  * @irq_done_mask		Tx/Rx irq done register mask.
  * @dma_l4_valid		Rx DMA valid register mask.
@@ -1279,6 +1284,7 @@ struct mtk_soc_data {
 	bool		has_accounting;
 	bool		disable_pll_modes;
 	u32		pse_fq_cfg;
+	bool		rt_jumbo;
 	struct {
 		u32	desc_size;
 		u32	irq_done_mask;
-- 
2.53.0

