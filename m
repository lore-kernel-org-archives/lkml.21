Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797121089;
	b=CFFZ9/2CFMu5wPeTo++RafVUIfmECCznA59F5fw08hjPS89za4fMKyHscg66ixjZ5Dz4
	 kQc7eBhjT0ilrldfA5FABs2rqsCyjsfisgwZhSrlhsz5C/jpci5xtmz3ub4CXDSsZoLyg
	 Enii6kRYq80v6g+1iFC+lEeKW59WE8FQya/uFU5JiRrwtgkDGRcua2B09bJrXdgFhjYLS
	 fVuHDhWOAabd/FSJwAr81Clp4KgWbjXonCpZu993lTbvDTe0IRsYk+m1TvleLteIY/7Wx
	 hu/AhuaffaN4ujTw31GkGnZs5TJomIjpMpoPmgEb/K1Mx4Xq4ITpKPYget0mT1b4Lsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121089;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F7m9ULFBoEnqDi+VjYcuTHKC/cGhJClBVHerZQkZ9o4=;
	b=laSRfnU7R/hzk/gEq0jDTlAxyeiYkNdfnh1wZ6jAh5B7FYg6nBbqKePfWBSiF0Mr4QsL
	 dAMBapD9i2C6Swz8LnQcvknPYxQk3XbG7aZGrqd+flp+X/Gmpstt6zRG3w+DaUPJ9wUnB
	 mOoJAYlBkHV6dvBlUQjoNskwT+veuUY3WzHd+qydIE0X9WBB0HlQ2i2qJPnzGHp5zdECg
	 SSYFaaEICKykMDkfjoklKtRmhRUmpglT2ly7jcrZ/Y/Go6YvMtKeZQ/oQ+UTeq1cOb1uH
	 gz9+yQ5g240B/hEca36ktWy2ojbokzPCQJBeBDrvVOl6jarrZd4I3zSLBrzWwxJj3Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYVyOqtR;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BBD606A69F;
	Sun, 13 Dec 2026 00:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYVyOqtR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797121089;
	b=A24nV9nh4zpPaFhhIjcfBRN1CBfa/jna7jgrdmgea5/87aj4u8aSXHlTw9etX6SQ1ATR
	 U9cV2+SJUJdMlY8uA4LnJUmRCWlpaDSu9w9gvLBOkH1BoOPDPaJp6OpPwyJTlBUBjvbY/
	 2SavMrpRNYNui9d+HsIy0ucQS9Zg9ufE6LHGwEBhLkET9B6NYhNLZyKUhKnS+M58oR0aS
	 v1YhsAq9kYGAqimeWt0C8tKegnM7pTOC7ZCEKwzUtBxgKRDfaHcOW22LiaItJ/IEAmhSF
	 vftDx6Mluiyxc87gmuP8NRJRwNbzD7rzQ68FbsQGJtM7Ry5JkOLcwzFrDV7SAuXtDLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797121089;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F7m9ULFBoEnqDi+VjYcuTHKC/cGhJClBVHerZQkZ9o4=;
	b=doSGspICZpDScTPwin1LBpN8qi+ezsVACLL21AkpwVVDPsVYQ1ouF3Z/kvkTxvOPYf32
	 vHlhWhHxk6VQ+df4535bY908oNORWXK9mFCXrtSnwoDUYoWLlvdJMrsthKCIdPYE+lNrh
	 etD/5yhp/X50cdPAF09wiissvMfN1DJ3ivdfw+McUzNQN/1V8o/bUkdcv2AmtGJBkEWtg
	 VrWGhziwvdcVWPoS5C7Ldqh0Ok9107l40yqlluYDHurf/yOy8wtTiOD52jgTkx3QJ3UBL
	 XSCHcgLrJCpOPj+7vxSSyuhZXlnnifAQ3ta8um73+8zz4+xrmy68NyhSxfF+QvZk2Aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C946B1F00936;
	Sun, 13 Dec 2026 00:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121089;
	bh=F7m9ULFBoEnqDi+VjYcuTHKC/cGhJClBVHerZQkZ9o4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JYVyOqtRnxKBX71HU96rCzHKqOyq9lyTA1dk4AnrC78BB0h8EGMxvaNlJ4aIa37fh
	 BGg15Bvu20gWNJaKu+pAa+JsqpH96xuKNk708dcdtFCKvupZW5UIl4FPmT8+AH8Ayp
	 xkSaClJDekw1mouXezzB0NiXZz7addk8y8ZfHjtLsqA7I/cG7hR/EFXe/bFkF1B7Ku
	 7qQ2WayZepB++nrtETg0c8oAYCDBwEvne9IMrdigPeYZk2dqgGql8vkyEK5N8Vohrk
	 0B2K2uUkMB+4PyJ1TlnIbqZdc+tvT4FSfwoGkeZ3jaWpqqA2i7xKHbbKu7C55RqJOD
	 t0s+cKzSd9NYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E47E5314B;
	Sun, 13 Dec 2026 00:18:07 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 00:17:59 +0000
Subject: [PATCH RFC net-next v5 3/6] net: ethernet: mtk_eth_soc: unregister
 the MACs together on removal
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
Message-Id: <20261213-mt7620-ethernet-rfc-20261208-v5-3-a301d5ab45d2@gmail.com>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
In-Reply-To: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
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
 linux-mediatek@lists.infradead.org, 
 Nelson Chang <nelson.chang@mediatek.com>, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797121085; l=6312;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=pZ+P7zoBU2h4g86pI3TqAv1JjsacLM3piwhk8+bvSTk=;
 b=RrKiHqQ2uzhrjIizcJesY86V7LvaZ/1nUs11jHygqhIUrTjukZ9suXm4IM8NWJmwKT3kccvuS
 iQnfcBn8262APbMWJ4Sb+fPsFtHI/bFXoV2xPbWAbTJyjri8DyQLPIH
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

Unregister all registered MACs together, including on partial probe
failure. The last close stops the shared DMA and releases outstanding
TX buffers. Unregistering one MAC at a time could otherwise mask the
shared IRQs in ndo_uninit and wait for device references before the
last MAC has a chance to close.

Disable and drain the monitor and reset work before taking RTNL.
Release the IRQs before deleting NAPI, shut WED down before freeing
the MACs and keep the clocks enabled through the last register access.

Found by code inspection with OpenAI Codex. Sashiko identified the
multi-MAC ordering problem in the previous RFC. A host test of the
unregister loop with a model of netif_close_many() checked that all
running MACs close before the first uninit. With the full series on
a ZBT WE826-T2 (MT7620A), I unbound the switch, unbound and rebound
the FE with the interface up and down, and checked traffic after
rebinding. No pre-fix hang was reproduced. No multi-MAC hardware
test or kernel selftest was run.

Fixes: 79e9a4143852 ("net: ethernet: mediatek: fix issue of driver removal with interface is up")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 79 ++++++++++++++---------------
 1 file changed, 37 insertions(+), 42 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index c68e64d2102c..6267e3b67f33 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4516,6 +4516,8 @@ static int mtk_free_dev(struct mtk_eth *eth)
 			unregister_netdevice_notifier(&mac->device_notifier);
 		phylink_destroy(mac->phylink);
 		free_netdev(eth->netdev[i]);
+		eth->netdev[i] = NULL;
+		eth->mac[i] = NULL;
 	}
 
 	for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
@@ -4527,21 +4529,35 @@ static int mtk_free_dev(struct mtk_eth *eth)
 	return 0;
 }
 
-static int mtk_unreg_dev(struct mtk_eth *eth)
+static void mtk_free_irqs(struct mtk_eth *eth)
 {
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SHARED_INT)) {
+		devm_free_irq(eth->dev, eth->irq[MTK_FE_IRQ_SHARED], eth);
+	} else {
+		devm_free_irq(eth->dev, eth->irq[MTK_FE_IRQ_TX], eth);
+		devm_free_irq(eth->dev, eth->irq[MTK_FE_IRQ_RX], eth);
+	}
+}
+
+static void mtk_unreg_dev(struct mtk_eth *eth)
+{
+	LIST_HEAD(unreg_list);
 	int i;
 
-	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
-			continue;
+	/* The monitor and TX watchdog can both queue a reset. */
+	disable_delayed_work_sync(&eth->reset.monitor_work);
+	disable_work_sync(&eth->pending_work);
 
-		if (eth->netdev[i]->reg_state != NETREG_REGISTERED)
-			continue;
+	/* Stop all users of the shared DMA before the first ndo_uninit. */
+	rtnl_lock();
+	for (i = 0; i < MTK_MAX_DEVS; i++) {
+		struct net_device *dev = eth->netdev[i];
 
-		unregister_netdev(eth->netdev[i]);
+		if (dev && dev->reg_state == NETREG_REGISTERED)
+			unregister_netdevice_queue(dev, &unreg_list);
 	}
-
-	return 0;
+	unregister_netdevice_many(&unreg_list);
+	rtnl_unlock();
 }
 
 static void mtk_sgmii_destroy(struct mtk_eth *eth)
@@ -4552,17 +4568,6 @@ static void mtk_sgmii_destroy(struct mtk_eth *eth)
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
@@ -5313,6 +5318,8 @@ static int mtk_probe(struct platform_device *pdev)
 		err = devm_request_irq(eth->dev, eth->irq[MTK_FE_IRQ_RX],
 				       mtk_handle_irq_rx, 0,
 				       dev_name(eth->dev), eth);
+		if (err)
+			devm_free_irq(eth->dev, eth->irq[MTK_FE_IRQ_TX], eth);
 	}
 	if (err)
 		goto err_free_dev;
@@ -5321,7 +5328,7 @@ static int mtk_probe(struct platform_device *pdev)
 	if (!MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628)) {
 		err = mtk_mdio_init(eth);
 		if (err)
-			goto err_free_dev;
+			goto err_free_irqs;
 	}
 
 	if (eth->soc->offload_version) {
@@ -5406,18 +5413,15 @@ static int mtk_probe(struct platform_device *pdev)
 err_unreg_netdev:
 	mtk_unreg_dev(eth);
 err_deinit_ppe:
-	/* A netdev opened while probe was still registering can have queued
-	 * the frame-engine reset worker, which takes rtnl and drives the
-	 * hardware; cancel it before anything below is torn down.
-	 */
-	cancel_work_sync(&eth->pending_work);
+	mtk_ppe_deinit(eth);
+	mtk_mdio_cleanup(eth);
+err_free_irqs:
+	mtk_free_irqs(eth);
 	if (eth->dummy_dev) {
 		netif_napi_del(&eth->tx_napi);
 		netif_napi_del(&eth->rx_napi);
 		free_netdev(eth->dummy_dev);
 	}
-	mtk_ppe_deinit(eth);
-	mtk_mdio_cleanup(eth);
 err_free_dev:
 	mtk_free_dev(eth);
 	mtk_hw_deinit(eth);
@@ -5430,26 +5434,17 @@ static int mtk_probe(struct platform_device *pdev)
 static void mtk_remove(struct platform_device *pdev)
 {
 	struct mtk_eth *eth = platform_get_drvdata(pdev);
-	struct mtk_mac *mac;
-	int i;
-
-	/* stop all devices to make sure that dma is properly shut down */
-	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
-			continue;
-		mtk_stop(eth->netdev[i]);
-		mac = netdev_priv(eth->netdev[i]);
-		phylink_disconnect_phy(mac->phylink);
-	}
 
+	mtk_unreg_dev(eth);
 	mtk_wed_exit();
-	mtk_hw_deinit(eth);
-
+	mtk_free_irqs(eth);
 	netif_napi_del(&eth->tx_napi);
 	netif_napi_del(&eth->rx_napi);
-	mtk_cleanup(eth);
+	mtk_free_dev(eth);
+	mtk_sgmii_destroy(eth);
 	free_netdev(eth->dummy_dev);
 	mtk_mdio_cleanup(eth);
+	mtk_hw_deinit(eth);
 }
 
 static const struct mtk_soc_data mt2701_data = {

-- 
2.53.0


