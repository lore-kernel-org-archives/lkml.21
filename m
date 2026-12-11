Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028121;
	b=pfquHN9aahwHaGlFY4lsdhWKUUf32rFe/BMfmi4DuJICehwELqpTSp77m2Rs6bfYpUa4
	 l6/h8BDiXEav2YQ3FQekRdLZ/ZS6iT3WBqfETXqrLocg4I5MzvZ3O99eDH0FX7WjT+M/n
	 aEVU1KRVHz3zU7MTEfeylt3kF4rRMO28Z3KSWzXpIls67Vc969PLp6r4KHrLBrpzpS/Z2
	 J4iPeHHdq2xuHBzwOpN3gJtI5qqEbQmORZWmLVLrfDfGp3fyS5LIbGmWDiLoJZsli8Bss
	 4aISkxgQHaZmP+2b8t6GAr+pDbBUME1r2oeg/zwyyTg2znVcLncrqPBojInB+MlwFgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028121;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0P9w5xrz7bskkL9kbzAaTFuvVC+32jxCOSJTtFG9Eyg=;
	b=HJum/e+2ojZLM2C3Vbw7odhQgONl9gfFlYsZkZDo9FhcOgTnBgQpyO6XkpM8bL0amt+C
	 7Hg097ZwuDdzoCZZGs4H01K0HVwu3cbocwkc6odwIUlbFQ3H3Y2dQwBE8brhqQe6140he
	 v3ZQ5tGD6D1R3L5F7BKW0IzOhTMKccjpA1I8c8kRLlgzbMOO1ct0bVKAQXkqwXFwoBJ2/
	 kuorQHhOy26MBW9V4Bp0hW8MbQil8Qd8eFxjvg090Ai0wi51ku9jBJSb1LunnuSnKSEbZ
	 q6FFnCzuGUHn/nXEzZw+477WZwQA8+fGmP0CooUVzHGoP/jSNe5R+Lqc667PdPxdFIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnLjya41;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAD6606A33B;
	Fri, 11 Dec 2026 22:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnLjya41
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797028120;
	b=062NHDovEGbewl9y2y0fcV/Uh8cp7CR9miCd0Xrp4ZJWYK3Syrt3EqQF1vVGKp3vhLdp
	 Gx0WydAZatnaKPaP4MC/nVO8x2XiAWmtZInrCLsoeZ+7LFWUOqHG6kXdOM1sgFFIZgVZP
	 ceocmDVCXZ7SVbalvpJpk2OXm+z4UUPguCpctSWH5Af4eDonqOGFaFijG4cn1C2BUETeG
	 /AFLuAeiTIwMMlOc4k+0yp8r5vWbL+BdWZtqXbXedSfH69T15lnweuOiMyb2CUAqTAuqL
	 qflwR8n7kayRQnPqi3Rq/ngXlubYN/9ixX7AyUNBDZe0CxywCLNUQ5ECS1iqJWT4W8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028120;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0P9w5xrz7bskkL9kbzAaTFuvVC+32jxCOSJTtFG9Eyg=;
	b=pNmjL74sAoi7TKipd8iTasxhvsmAnqVymbbqkoBl4Gu0RrdiEyQXUfn0cWJZedo8RTC2
	 nrlH/EXkMgPhsQmA1YWvFfxEfUEBTt1fH8V/fDTcn+TSIKBSZ6g8t5VbMaaEHAsQNZy/v
	 l0skfS0H/otjNg6Nsnsc4P57oMhsadNKW39RyuQJQonqqIwwZwm+47jNt/yNvQNOKFufG
	 3ClaQjZXg67sCjEkgXE5wx9YnkzUUQ7c+QUwFSxA4OIRAzjC0iSZnV+vQh68YyHZaqHXR
	 Np2eVLbsgcm7DsT76ixVclBgcWN9YnQsAE8GZZa8wZw2R8p+OU51h2gxwylrAfsmUcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 090771F01562;
	Fri, 11 Dec 2026 22:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028120;
	bh=0P9w5xrz7bskkL9kbzAaTFuvVC+32jxCOSJTtFG9Eyg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NnLjya41N2KKj1EmqpkWj0pnHQO9E95slH4DUqbKguvPEewvF/Y5+P7s7TnTXgdHA
	 A6ojlTdCEvoP/Bp73mcLOthsZjNZ6Rv+iccq24E0Q1jZG0WOgbbD4HkHuFZwUrOrPe
	 uTW3Izr5ZOoBvWMEBYSyK2UVZX/9amn9QGvJFsEEhIO/HeuOwZvlxgv2yc8nUm07u4
	 chXoUmNWPm0/e6Z6k0xC39XFs6Z+DMYDXGFa2EmCDIr694om7QyuUDPbTnvRWnMWZ2
	 vzI7/k+GhJL2feAyfGY1Soob+yI2uVo69+k7hsBu98UUrbWSLmBTJBvCv09qqRD4SM
	 MghqG+LzqkwCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8532552B36;
	Fri, 11 Dec 2026 22:28:39 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:28:38 +0000
Subject: [PATCH RFC net-next v4 2/5] net: ethernet: mtk_eth_soc: let
 unregister_netdev() stop MACs on removal
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-mt7620-ethernet-rfc-20261208-v4-2-9c7c415f278f@gmail.com>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
In-Reply-To: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>, Sean Wang <sean.wang@mediatek.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797028117; l=3278;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=Y04dtZNYGIZtThKMz0VaF8axTS2A62FPP04Wwl8e9+8=;
 b=OEmknTceCNFl8jTfPrKfoG81ZTukWjUzEZ2GHlGmAJUpGt7KD7dMYt1OB4JROw05IyotmBsNT
 71WJTcS7KSWD+516IMCmFeNSeF2hHR7iyP+k95X4r+QhbQVAvBealxJ
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_remove() calls mtk_stop() on every MAC, open or not, and then
unregisters the net_devices, which runs ndo_stop once more for those
that were up. A closed MAC gets a phylink_stop() and a dma_refcnt
decrement that no open ever matched, and an open MAC is stopped twice.
The hardware is also deinitialised and the NAPI instances deleted
before the net_devices are unregistered, while the reset work and the
interrupt handlers can still run.

Disable the monitor first, then disable and drain reset work before
unregistering the devices. The TX watchdog can also queue reset work
while the devices are registered. Let unregister_netdev() stop each
running MAC, release the interrupt handlers before deleting NAPI, and
keep the FE clock enabled until the last register access is complete.

Found by code inspection. Driver unbind and rebind were tested on
MT7620A hardware with an out-of-tree port that shares this path; other
MediaTek SoCs were not tested.

Fixes: 79e9a4143852 ("net: ethernet: mediatek: fix issue of driver removal with interface is up")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 38 +++++++++++------------------
 1 file changed, 14 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 4d2baee8a645..17cd8062b2be 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4554,17 +4554,6 @@ static void mtk_sgmii_destroy(struct mtk_eth *eth)
 		mtk_pcs_lynxi_destroy(eth->sgmii_pcs[i]);
 }
 
-static int mtk_cleanup(struct mtk_eth *eth)
-{
-	mtk_sgmii_destroy(eth);
-	mtk_unreg_dev(eth);
-	mtk_free_dev(eth);
-	cancel_work_sync(&eth->pending_work);
-	cancel_delayed_work_sync(&eth->reset.monitor_work);
-
-	return 0;
-}
-
 static int mtk_get_link_ksettings(struct net_device *ndev,
 				  struct ethtool_link_ksettings *cmd)
 {
@@ -5433,26 +5422,27 @@ static int mtk_probe(struct platform_device *pdev)
 static void mtk_remove(struct platform_device *pdev)
 {
 	struct mtk_eth *eth = platform_get_drvdata(pdev);
-	struct mtk_mac *mac;
-	int i;
 
-	/* stop all devices to make sure that dma is properly shut down */
-	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
-			continue;
-		mtk_stop(eth->netdev[i]);
-		mac = netdev_priv(eth->netdev[i]);
-		phylink_disconnect_phy(mac->phylink);
-	}
+	/* The monitor and TX watchdog can both queue a reset. */
+	disable_delayed_work_sync(&eth->reset.monitor_work);
+	disable_work_sync(&eth->pending_work);
+	mtk_unreg_dev(eth);
 
-	mtk_wed_exit();
-	mtk_hw_deinit(eth);
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SHARED_INT)) {
+		devm_free_irq(eth->dev, eth->irq[MTK_FE_IRQ_SHARED], eth);
+	} else {
+		devm_free_irq(eth->dev, eth->irq[MTK_FE_IRQ_TX], eth);
+		devm_free_irq(eth->dev, eth->irq[MTK_FE_IRQ_RX], eth);
+	}
 
 	netif_napi_del(&eth->tx_napi);
 	netif_napi_del(&eth->rx_napi);
-	mtk_cleanup(eth);
+	mtk_free_dev(eth);
+	mtk_sgmii_destroy(eth);
 	free_netdev(eth->dummy_dev);
+	mtk_wed_exit();
 	mtk_mdio_cleanup(eth);
+	mtk_hw_deinit(eth);
 }
 
 static const struct mtk_soc_data mt2701_data = {

-- 
2.53.0


