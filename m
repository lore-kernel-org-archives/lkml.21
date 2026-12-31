Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798757571;
	b=Jl5PA05LHAIxB4b7mSvHT/x9NmoF2GP184P8+vv4q9hv3z59u/oauADYQ1Q7UKpkLg8J
	 dJPhR5/gEJ3u0o90qrt8cTIp1jiq3V3+BLbTGcH94KpNdqet+U9KBdA2EWBXrSVkKi3Og
	 ZtX7mU8fxSsWu6svve5xuo9X+dITME4C1ia/og1CXr4dYUfikvqOqiwQ3PyykAnsyJB9a
	 rBdo0vlX+dwvMdm8S/HcCr/Vb4jKpPsvr5m3BziY4yR1KE+toOqbfX1AAsGs4Kltj2dIS
	 CA+i3IgPvjM449G4CkMR9zgl6C4Nyw4Iu/2u/PJ33JnXfpJr0CV7XpQfw0MXdZxJeaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757571;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=HWwYGkr5ybFwTcyWfAZmcQijxvlHkYcGNCoUlyPp+Vs=;
	b=TVW5F3gnb4ugQUq7x66L92ue3Qww3cA2hn5rcjuvpqSKttIgdEnsrUBv3nPFiNVWWeh6
	 k7p77micUh/Ps/AXMl7uc1GED8A7VvgoUvHmSM9gItFZVgo9AfRSh0rBvNAq+IkbpR2Ex
	 S8LOu04jVlnc+6PfnqScTLuoV6nn3OZ/0EAFYkswJ7u031JUQ/vHQAH6axrCrw96xe40s
	 iPr3Cg8oE8zZDS7tJuAKERPOllvkYKfC+kYCmY6n3YmhtEJq2eoYLfvgAmYYwql/MD0di
	 K/E7hT7kdvMBhU9EQszNQR8FePqidInQqawHskpJtZ8xCsEZCwTf7piBcHtI7EAjd1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=fail reason="signature verification failed" header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=bckfWLlj;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F43D606A31F;
	Thu, 31 Dec 2026 22:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F43D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=bckfWLlj
X-UUID: dfa60780056c11f29e5d15cd09e9aa0c-20270101
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=5fsZgrya09nmZ1jrNyOjp70qjqrmCXQsDRiXLe7hj8M=;
	b=bckfWLlj0rPRPq09Zj5mpk+6pdZKH6bv3cwz0NNxlaWKwnfZR4wbj6zDsfsi6x7dwemmtQYJKJ6q3qgqhtHfNuh+k2lJjr0QLD0Wx5TOLAEOCf3SnC+Ja+5hJYioala2Uc5MFkusvd9/sxjVp4nhGuey9RfrtcFVZRQG2qwEQR4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:ddc25037-ce4d-4c85-88a4-9346b6fd76b0,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:ef0e0f29-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: dfa60780056c11f29e5d15cd09e9aa0c-20270101
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 428962468; Fri, 01 Jan 2027 06:52:36 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 1 Jan 2027 06:52:35 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 1 Jan 2027 06:52:33 +0800
From: Ryder Lee <ryder.lee@mediatek.com>
To: Felix Fietkau <nbd@nbd.name>
CC: Lorenzo Bianconi <lorenzo@kernel.org>, Shayne Chen
	<shayne.chen@mediatek.com>, Evelyn Tsai <evelyn.tsai@mediatek.com>, Chad
 Monroe <chad@monroe.io>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <linux-kernel@vger.kernel.org>, Ryder
 Lee <ryder.lee@mediatek.com>
Subject: [PATCH 3/4] wifi: mt76: mt7996: add PCIe error recovery
Date: Thu, 31 Dec 2026 14:52:15 -0800
Message-ID: <20261231225217.3932381-3-ryder.lee@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261231225217.3932381-1-ryder.lee@mediatek.com>
References: <20261231225217.3932381-1-ryder.lee@mediatek.com>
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
Content-Type: text/plain
X-MTK: N

A fatal PCIe error freezes the link, and the next register access aborts
the CPU. mt7996 has no PCIe error handler, so the AER core can not
recover the device.

Add the error handlers, to the main and to the second function:
- error_detected fences all register access and stops the WED. It asks
  for a slot reset if the module can be reset, else it gives the device
  up.
- slot_reset restores the config space of the function.
- resume restarts the chip with a full reset. The reset resets the
  module and lifts the fence.

The fence covers mt7996_{rr,wr,rmw}, memcpy, the DMA ring index and the
interrupt mask. A failed recovery keeps the phys in reset, so that no TX
runs without a link.

A chip fault does not always raise a PCIe error, only repeated MCU
timeouts, so a full reset also resets the module before it loads the
firmware again.

The module is reset with the optional "reset-gpios" of the device node.
The reset covers both PCIe functions of a chip with a second HIF. It is
skipped if another device sits below one of the ports, or if the module
has a second function that this device does not hold. GPIO 0 to 31 are
switched to input first, so that a pin driven by the firmware does not
change the A-die straps. Without the gpio, a PCIe error gives the device
up and a full reset resets only the WFSYS.

Co-developed-by: Chad Monroe <chad@monroe.io>
Signed-off-by: Chad Monroe <chad@monroe.io>
Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7996/dma.c   |   8 +-
 .../net/wireless/mediatek/mt76/mt7996/init.c  |  18 +-
 .../net/wireless/mediatek/mt76/mt7996/mac.c   |  95 ++-
 .../net/wireless/mediatek/mt76/mt7996/mmio.c  |  20 +-
 .../wireless/mediatek/mt76/mt7996/mt7996.h    |  18 +-
 .../net/wireless/mediatek/mt76/mt7996/pci.c   | 619 ++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7996/regs.h  |   2 +
 7 files changed, 758 insertions(+), 22 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/dma.c b/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
index 46d213c196a5..a0c99f3d706e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
@@ -980,7 +980,7 @@ mt7996_wed_int_agent_disable(struct mt7996_dev *dev,
 		dev_warn(dev->mt76.dev, "WED interrupt agent still busy\n");
 }
 
-void mt7996_dma_reset(struct mt7996_dev *dev, bool force)
+int mt7996_dma_reset(struct mt7996_dev *dev, bool force)
 {
 	struct mt76_phy *phy2 = dev->mt76.phys[MT_BAND1];
 	struct mt76_phy *phy3 = dev->mt76.phys[MT_BAND2];
@@ -1025,6 +1025,9 @@ void mt7996_dma_reset(struct mt7996_dev *dev, bool force)
 		mt7996_wfsys_reset(dev);
 	}
 
+	if (!mt7996_wed_start_lock(dev))
+		return -EIO;
+
 	if (dev->hif2 && mtk_wed_device_active(&dev->mt76.mmio.wed_hif2))
 		mtk_wed_device_dma_reset(&dev->mt76.mmio.wed_hif2);
 
@@ -1073,6 +1076,9 @@ void mt7996_dma_reset(struct mt7996_dev *dev, bool force)
 	}
 
 	mt7996_dma_enable(dev, !force);
+	mutex_unlock(&dev->wed_lock);
+
+	return 0;
 }
 
 void mt7996_dma_rx_napi_disable(struct mt7996_dev *dev)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index 794d642e474c..dcc0ec795070 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -335,6 +335,10 @@ static void mt7996_led_set_config(struct led_classdev *led_cdev,
 	mphy = container_of(led_cdev, struct mt76_phy, leds.cdev);
 	dev = container_of(mphy->dev, struct mt7996_dev, mt76);
 
+	/* a write to the LED registers during a full reset can raise an SError */
+	if (READ_ONCE(dev->recovery.hw_full_reset))
+		return;
+
 	/* select TX blink mode, 2: only data frames */
 	mt76_rmw_field(dev, MT_TMAC_TCR0(mphy->band_idx), MT_TMAC_TCR0_TX_BLINK, 2);
 
@@ -1325,15 +1329,21 @@ static void mt7996_stop_hardware(struct mt7996_dev *dev)
 	mt7996_wed_rro_free(dev);
 }
 
+void mt7996_set_afe_pll(struct mt7996_dev *dev)
+{
+	if (!is_mt7992(&dev->mt76))
+		return;
+
+	mt76_rmw(dev, MT_AFE_CTL_BAND_PLL_03(MT_BAND0), MT_AFE_CTL_BAND_PLL_03_MSB_EN, 0);
+	mt76_rmw(dev, MT_AFE_CTL_BAND_PLL_03(MT_BAND1), MT_AFE_CTL_BAND_PLL_03_MSB_EN, 0);
+}
+
 static int mt7996_init_hardware(struct mt7996_dev *dev)
 {
 	int i, ret;
 
 	mt76_wr(dev, MT_INT_SOURCE_CSR, ~0);
-	if (is_mt7992(&dev->mt76)) {
-		mt76_rmw(dev, MT_AFE_CTL_BAND_PLL_03(MT_BAND0), MT_AFE_CTL_BAND_PLL_03_MSB_EN, 0);
-		mt76_rmw(dev, MT_AFE_CTL_BAND_PLL_03(MT_BAND1), MT_AFE_CTL_BAND_PLL_03_MSB_EN, 0);
-	}
+	mt7996_set_afe_pll(dev);
 
 	INIT_WORK(&dev->init_work, mt7996_init_work);
 	INIT_WORK(&dev->wed_rro.work, mt7996_wed_rro_work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index bfe89ac35cd6..3b5f359122b8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -2345,14 +2345,44 @@ void mt7996_tx_token_put(struct mt7996_dev *dev)
 	}
 }
 
-static void
-mt7996_wed_stop(struct mt7996_dev *dev)
+void mt7996_wed_stop(struct mt7996_dev *dev)
 {
+	mutex_lock(&dev->wed_lock);
+
 	if (mtk_wed_device_active(&dev->mt76.mmio.wed_hif2))
 		mtk_wed_device_stop(&dev->mt76.mmio.wed_hif2);
 
 	if (mtk_wed_device_active(&dev->mt76.mmio.wed))
 		mtk_wed_device_stop(&dev->mt76.mmio.wed);
+
+	mutex_unlock(&dev->wed_lock);
+}
+
+/* The WED bypasses the register fence: test it under wed_lock before the WED
+ * is set up. Returns false, with the lock released, if the bus is fenced.
+ */
+bool mt7996_wed_start_lock(struct mt7996_dev *dev)
+{
+	mutex_lock(&dev->wed_lock);
+	if (!mt76_bus_is_hung(&dev->mt76))
+		return true;
+
+	mutex_unlock(&dev->wed_lock);
+
+	return false;
+}
+
+static void
+mt7996_phy_reset_clear(struct mt7996_dev *dev)
+{
+	struct mt7996_phy *phy;
+
+	spin_lock_bh(&dev->mt76.lock);
+	if (!mt76_bus_is_hung(&dev->mt76)) {
+		mt7996_for_each_phy(dev, phy)
+			clear_bit(MT76_RESET, &phy->mt76->state);
+	}
+	spin_unlock_bh(&dev->mt76.lock);
 }
 
 static int
@@ -2400,7 +2430,21 @@ mt7996_mac_restart(struct mt7996_dev *dev)
 	mt7996_tx_token_put(dev);
 	idr_init(&dev->mt76.token);
 
-	mt7996_dma_reset(dev, true);
+	/* a WFSYS reset alone does not bring every module back */
+	ret = mt7996_pci_chip_reset(dev);
+	if (!ret || (ret == -EOPNOTSUPP && !mt76_bus_is_hung(&dev->mt76)))
+		ret = mt7996_dma_reset(dev, true);
+	if (ret) {
+		mt76_for_each_q_rx(mdev, i) {
+			if (mtk_wed_device_active(&dev->mt76.mmio.wed) &&
+			    mt76_queue_is_wed_rro(&mdev->q_rx[i]))
+				continue;
+
+			if (mdev->q_rx[i].ndesc)
+				napi_enable(&dev->mt76.napi[i]);
+		}
+		goto out;
+	}
 
 	mt76_for_each_q_rx(mdev, i) {
 		if (mtk_wed_device_active(&dev->mt76.mmio.wed) &&
@@ -2429,11 +2473,18 @@ mt7996_mac_restart(struct mt7996_dev *dev)
 			mt76_wr(dev, MT_PCIE1_MAC_INT_ENABLE, 0xff);
 	}
 
+	mt7996_set_afe_pll(dev);
+
 	/* load firmware */
 	ret = mt7996_mcu_init_firmware(dev);
 	if (ret)
 		goto out;
 
+	if (!mt7996_wed_start_lock(dev)) {
+		ret = -EIO;
+		goto out;
+	}
+
 	if (mtk_wed_device_active(&dev->mt76.mmio.wed) &&
 	    mt7996_has_hwrro(dev)) {
 		u32 wed_irq_mask = dev->mt76.mmio.irqmask |
@@ -2460,6 +2511,8 @@ mt7996_mac_restart(struct mt7996_dev *dev)
 				     MT_INT_TX_RX_DONE_EXT);
 	}
 
+	mutex_unlock(&dev->wed_lock);
+
 	/* set the necessary init items */
 	ret = mt7996_mcu_set_eeprom(dev);
 	if (ret)
@@ -2497,8 +2550,7 @@ mt7996_mac_restart(struct mt7996_dev *dev)
 
 out:
 	/* reset done */
-	mt7996_for_each_phy(dev, phy)
-		clear_bit(MT76_RESET, &phy->mt76->state);
+	mt7996_phy_reset_clear(dev);
 
 	napi_enable(&dev->mt76.tx_napi);
 	local_bh_disable();
@@ -2621,6 +2673,13 @@ mt7996_mac_full_reset(struct mt7996_dev *dev)
 	mt76_abort_scan(&dev->mt76);
 
 	mutex_lock(&dev->mt76.mutex);
+
+	/* the restart stops the detector, abort the CAC before it ends with
+	 * success
+	 */
+	if (dev->rdd2_phy)
+		cfg80211_background_cac_abort(dev->rdd2_phy->mt76->hw->wiphy);
+
 	for (i = 0; i < 10; i++) {
 		if (!mt7996_mac_restart(dev))
 			break;
@@ -2629,9 +2688,6 @@ mt7996_mac_full_reset(struct mt7996_dev *dev)
 	if (i == 10)
 		dev_err(dev->mt76.dev, "chip full reset failed\n");
 
-	if (dev->rdd2_phy)
-		cfg80211_background_cac_abort(dev->rdd2_phy->mt76->hw->wiphy);
-
 	mt7996_for_each_phy(dev, phy) {
 		phy->omac_mask = 0;
 		phy->rxfilter |= MT_WF_RFCR_DROP_OTHER_UC;
@@ -2709,6 +2765,9 @@ void mt7996_mac_reset_work(struct work_struct *work)
 	dev = container_of(work, struct mt7996_dev, reset_work);
 	hw = mt76_hw(dev);
 
+	if (mt76_bus_is_hung(&dev->mt76) && !dev->recovery.restart)
+		return;
+
 	/* chip full reset */
 	if (dev->recovery.restart) {
 		/* disable WA/WM WDT */
@@ -2730,7 +2789,14 @@ void mt7996_mac_reset_work(struct work_struct *work)
 		mt76_set(dev, MT_WFDMA0_MCU_HOST_INT_ENA, MT_MCU_CMD_WDT_MASK);
 
 		dev->recovery.state = MT_MCU_CMD_NORMAL_STATE;
+
+		spin_lock_bh(&dev->mt76.lock);
 		dev->recovery.restart = false;
+		if (dev->recovery.restart_again &&
+		    mt76_bus_is_hung(&dev->mt76))
+			mt7996_mac_full_reset_queue(dev);
+		dev->recovery.restart_again = false;
+		spin_unlock_bh(&dev->mt76.lock);
 		return;
 	}
 
@@ -2779,7 +2845,8 @@ void mt7996_mac_reset_work(struct work_struct *work)
 	mt76_wr(dev, MT_MCU_INT_EVENT, MT_MCU_INT_EVENT_DMA_STOPPED);
 
 	if (mt7996_wait_reset_state(dev, MT_MCU_CMD_RESET_DONE)) {
-		mt7996_dma_reset(dev, false);
+		if (mt7996_dma_reset(dev, false))
+			goto abort;
 
 		mt7996_tx_token_put(dev);
 		idr_init(&dev->mt76.token);
@@ -2798,6 +2865,9 @@ void mt7996_mac_reset_work(struct work_struct *work)
 	if (!is_mt7996(&dev->mt76) && dev->mt76.hwrro_mode == MT76_HWRRO_V3)
 		mt76_set(dev, MT_RRO_3_0_EMU_CONF, MT_RRO_3_0_EMU_CONF_EN_MASK);
 
+	if (!mt7996_wed_start_lock(dev))
+		goto abort;
+
 	if (mtk_wed_device_active(&dev->mt76.mmio.wed)) {
 		u32 wed_irq_mask = MT_INT_TX_DONE_BAND2 |
 				   dev->mt76.mmio.irqmask;
@@ -2815,11 +2885,14 @@ void mt7996_mac_reset_work(struct work_struct *work)
 				     MT_INT_TX_RX_DONE_EXT);
 	}
 
+	mutex_unlock(&dev->wed_lock);
+
 	__mt7996_npu_hw_init(dev);
 
+abort:
+	/* a fenced bus skips the rest, the PCIe error recovery queues a full reset */
 	clear_bit(MT76_MCU_RESET, &dev->mphy.state);
-	mt7996_for_each_phy(dev, phy)
-		clear_bit(MT76_RESET, &phy->mt76->state);
+	mt7996_phy_reset_clear(dev);
 
 	mt76_for_each_q_rx(&dev->mt76, i) {
 		if (mtk_wed_device_active(&dev->mt76.mmio.wed) &&
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
index ff5687dd8ee2..39f07abc1577 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
@@ -392,6 +392,10 @@ void mt7996_memcpy_fromio(struct mt7996_dev *dev, void *buf, u32 offset,
 {
 	u32 addr = __mt7996_reg_addr(dev, offset);
 
+	guard(rcu)();
+	if (mt76_bus_is_hung(&dev->mt76))
+		return;
+
 	if (addr != INVALID_REG_ADDR) {
 		memcpy_fromio(buf, dev->mt76.mmio.regs + addr, len);
 		return;
@@ -408,6 +412,10 @@ static u32 mt7996_rr(struct mt76_dev *mdev, u32 offset)
 	struct mt7996_dev *dev = container_of(mdev, struct mt7996_dev, mt76);
 	u32 addr = __mt7996_reg_addr(dev, offset), val;
 
+	guard(rcu)();
+	if (mt76_bus_is_hung(mdev))
+		return 0;
+
 	if (addr != INVALID_REG_ADDR)
 		return dev->bus_ops->rr(mdev, addr);
 
@@ -423,6 +431,10 @@ static void mt7996_wr(struct mt76_dev *mdev, u32 offset, u32 val)
 	struct mt7996_dev *dev = container_of(mdev, struct mt7996_dev, mt76);
 	u32 addr = __mt7996_reg_addr(dev, offset);
 
+	guard(rcu)();
+	if (mt76_bus_is_hung(mdev))
+		return;
+
 	if (addr != INVALID_REG_ADDR) {
 		dev->bus_ops->wr(mdev, addr, val);
 		return;
@@ -438,6 +450,10 @@ static u32 mt7996_rmw(struct mt76_dev *mdev, u32 offset, u32 mask, u32 val)
 	struct mt7996_dev *dev = container_of(mdev, struct mt7996_dev, mt76);
 	u32 addr = __mt7996_reg_addr(dev, offset);
 
+	guard(rcu)();
+	if (mt76_bus_is_hung(mdev))
+		return 0;
+
 	if (addr != INVALID_REG_ADDR)
 		return dev->bus_ops->rmw(mdev, addr, mask, val);
 
@@ -650,6 +666,7 @@ static int mt7996_mmio_init(struct mt76_dev *mdev,
 	dev = container_of(mdev, struct mt7996_dev, mt76);
 	mt76_mmio_init(&dev->mt76, mem_base);
 	spin_lock_init(&dev->reg_lock);
+	mutex_init(&dev->wed_lock);
 
 	switch (device_id) {
 	case MT7996_DEVICE_ID:
@@ -713,7 +730,8 @@ void mt7996_dual_hif_set_irq_mask(struct mt7996_dev *dev, bool write_reg,
 			}
 		} else {
 			mt76_wr(dev, MT_INT_MASK_CSR, mdev->mmio.irqmask);
-			mt76_wr(dev, MT_INT1_MASK_CSR, mdev->mmio.irqmask);
+			if (dev->hif2)
+				mt76_wr(dev, MT_INT1_MASK_CSR, mdev->mmio.irqmask);
 		}
 	}
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index 0d478dfd23ff..4ceb28837bfb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -445,6 +445,11 @@ struct mt7996_dev {
 
 	struct mt7996_hif *hif2;
 	struct device *hif2_dev;
+	struct pci_saved_state *pci_state[2];
+	struct gpio_desc *reset_gpio;
+	struct list_head pci_list;
+	unsigned long pci_err;
+	struct mutex wed_lock;
 	struct mt7996_reg_desc reg;
 	u8 q_id[MT7996_MAX_QUEUE];
 	u32 q_int_mask[MT7996_MAX_QUEUE];
@@ -476,6 +481,7 @@ struct mt7996_dev {
 		bool hw_full_reset;
 		bool hw_init_done;
 		bool restart;
+		bool restart_again;
 	} recovery;
 
 	/* protects coredump data */
@@ -738,7 +744,7 @@ int mt7996_eeprom_get_target_power(struct mt7996_dev *dev,
 s8 mt7996_eeprom_get_power_delta(struct mt7996_dev *dev, int band);
 bool mt7996_eeprom_has_background_radar(struct mt7996_dev *dev);
 int mt7996_dma_init(struct mt7996_dev *dev);
-void mt7996_dma_reset(struct mt7996_dev *dev, bool force);
+int mt7996_dma_reset(struct mt7996_dev *dev, bool force);
 void mt7996_dma_prefetch(struct mt7996_dev *dev);
 void mt7996_dma_rx_napi_disable(struct mt7996_dev *dev);
 void mt7996_dma_cleanup(struct mt7996_dev *dev);
@@ -850,6 +856,7 @@ int mt7996_mcu_set_rro(struct mt7996_dev *dev, u16 tag, u16 val);
 int mt7996_mcu_wa_cmd(struct mt7996_dev *dev, int cmd, u32 a1, u32 a2, u32 a3);
 int mt7996_mcu_fw_log_2_host(struct mt7996_dev *dev, u8 type, u8 ctrl);
 int mt7996_mcu_fw_dbg_ctrl(struct mt7996_dev *dev, u32 module, u8 level);
+void mt7996_set_afe_pll(struct mt7996_dev *dev);
 int mt7996_mcu_fw_debug_set(struct mt7996_dev *dev, u8 type, bool load);
 int mt7996_mcu_trigger_assert(struct mt7996_dev *dev);
 void mt7996_mcu_rx_event(struct mt7996_dev *dev, struct sk_buff *skb);
@@ -895,6 +902,9 @@ static inline u16 mt7996_wtbl_sta_limit(struct mt7996_dev *dev)
 	return mt7996_dup_wtbl_base(dev);
 }
 
+void mt7996_wed_stop(struct mt7996_dev *dev);
+bool mt7996_wed_start_lock(struct mt7996_dev *dev);
+
 void mt7996_dual_hif_set_irq_mask(struct mt7996_dev *dev, bool write_reg,
 				  u32 clear, u32 set);
 
@@ -910,10 +920,7 @@ static inline void mt7996_irq_enable(struct mt7996_dev *dev, u32 mask)
 
 static inline void mt7996_irq_disable(struct mt7996_dev *dev, u32 mask)
 {
-	if (dev->hif2)
-		mt7996_dual_hif_set_irq_mask(dev, true, mask, 0);
-	else
-		mt76_set_irq_mask(&dev->mt76, MT_INT_MASK_CSR, mask, 0);
+	mt7996_dual_hif_set_irq_mask(dev, true, mask, 0);
 }
 
 void mt7996_memcpy_fromio(struct mt7996_dev *dev, void *buf, u32 offset,
@@ -959,6 +966,7 @@ void mt7996_mac_update_beacons(struct mt7996_phy *phy);
 void mt7996_mac_set_coverage_class(struct mt7996_phy *phy);
 void mt7996_mac_work(struct work_struct *work);
 void mt7996_mac_reset_work(struct work_struct *work);
+int mt7996_pci_chip_reset(struct mt7996_dev *dev);
 void mt7996_mac_dump_work(struct work_struct *work);
 void mt7996_mac_sta_rc_work(struct work_struct *work);
 void mt7996_mac_sta_ps_update(struct mt7996_dev *dev, struct mt7996_sta *msta);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
index e3a6a3fb2993..6c51f2678eb1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
@@ -3,6 +3,8 @@
  * Copyright (C) 2022 MediaTek Inc.
  */
 
+#include <linux/gpio/consumer.h>
+#include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/pci.h>
@@ -11,8 +13,17 @@
 #include "mac.h"
 #include "../trace.h"
 
+#define MT7996_PCI_RESET_ASSERT_MS	100
+#define MT7996_PCI_RESET_RELEASE_MS	500
+#define MT7996_PCI_LINK_WAIT_MS		1000
+#define MT7996_PCI_CONFIG_WAIT_MS	100
+#define MT7996_PCI_FUNC_WAIT_MS		1000
+#define MT7996_PCI_ERR_WAIT_MS		5000
+
 static LIST_HEAD(hif_list);
 static DEFINE_SPINLOCK(hif_lock);
+static LIST_HEAD(mt7996_pci_devs);
+static DEFINE_MUTEX(mt7996_pci_devs_lock);
 static u32 hif_idx;
 
 static const struct pci_device_id mt7996_pci_device_table[] = {
@@ -29,6 +40,65 @@ static const struct pci_device_id mt7996_hif_device_table[] = {
 	{ },
 };
 
+/* Returns the device that uses @pdev and the function index in @idx. A second
+ * function keeps the main device bound until mt7996_pci_owner_put().
+ */
+static struct mt7996_dev *
+mt7996_pci_owner_get(struct pci_dev *pdev, unsigned int *idx)
+{
+	struct mt7996_dev *dev;
+
+	if (pdev->dev.driver == &mt7996_pci_driver.driver) {
+		struct mt76_dev *mdev = pci_get_drvdata(pdev);
+
+		*idx = 0;
+
+		return container_of(mdev, struct mt7996_dev, mt76);
+	}
+
+	*idx = 1;
+	mutex_lock(&mt7996_pci_devs_lock);
+	list_for_each_entry(dev, &mt7996_pci_devs, pci_list) {
+		if (dev->hif2_dev == &pdev->dev)
+			return dev;
+	}
+	mutex_unlock(&mt7996_pci_devs_lock);
+
+	return NULL;
+}
+
+static void mt7996_pci_owner_put(struct pci_dev *pdev, struct mt7996_dev *dev)
+{
+	if (dev && pdev->dev.driver != &mt7996_pci_driver.driver)
+		mutex_unlock(&mt7996_pci_devs_lock);
+}
+
+static bool mt7996_pci_bar_valid(struct pci_dev *pdev)
+{
+	pci_bus_addr_t addr = pci_bus_address(pdev, 0);
+	u32 lo, hi = 0;
+
+	if (pci_read_config_dword(pdev, PCI_BASE_ADDRESS_0, &lo) ||
+	    PCI_POSSIBLE_ERROR(lo))
+		return false;
+
+	if ((lo & PCI_BASE_ADDRESS_MEM_TYPE_MASK) == PCI_BASE_ADDRESS_MEM_TYPE_64 &&
+	    pci_read_config_dword(pdev, PCI_BASE_ADDRESS_1, &hi))
+		return false;
+
+	return (lo & PCI_BASE_ADDRESS_MEM_MASK) == lower_32_bits(addr) &&
+	       hi == upper_32_bits(addr);
+}
+
+static bool mt7996_pci_mem_decoded(struct pci_dev *pdev)
+{
+	u16 cmd;
+
+	return mt7996_pci_bar_valid(pdev) &&
+	       !pci_read_config_word(pdev, PCI_COMMAND, &cmd) &&
+	       !PCI_POSSIBLE_ERROR(cmd) && (cmd & PCI_COMMAND_MEMORY);
+}
+
 static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx,
 					      struct device **hif_dev)
 {
@@ -38,6 +108,11 @@ static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx,
 	spin_lock_bh(&hif_lock);
 
 	list_for_each_entry(hif, &hif_list, list) {
+		if (!mt7996_pci_mem_decoded(to_pci_dev(hif->dev))) {
+			dev_warn(hif->dev, "second link not usable: no memory decode\n");
+			continue;
+		}
+
 		val = readl(hif->regs + MT_PCIE_RECOG_ID);
 		val &= MT_PCIE_RECOG_ID_MASK;
 		if (val != idx)
@@ -82,6 +157,7 @@ static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev,
 static int mt7996_pci_hif2_probe(struct pci_dev *pdev)
 {
 	struct mt7996_hif *hif;
+	int ret;
 
 	hif = devm_kzalloc_obj(&pdev->dev, *hif);
 	if (!hif)
@@ -91,6 +167,11 @@ static int mt7996_pci_hif2_probe(struct pci_dev *pdev)
 	hif->regs = pcim_iomap_table(pdev)[0];
 	hif->irq = pdev->irq;
 	pcie_bandwidth_available(pdev, NULL, &hif->speed, &hif->width);
+
+	ret = pci_save_state(pdev);
+	if (ret)
+		return ret;
+
 	spin_lock_bh(&hif_lock);
 	list_add(&hif->list, &hif_list);
 	spin_unlock_bh(&hif_lock);
@@ -99,6 +180,108 @@ static int mt7996_pci_hif2_probe(struct pci_dev *pdev)
 	return 0;
 }
 
+static int mt7996_pci_parse_reset(struct mt7996_dev *dev)
+{
+	struct gpio_desc *gpio;
+
+	gpio = devm_gpiod_get_optional(dev->mt76.dev, "reset", GPIOD_OUT_LOW);
+	if (PTR_ERR_OR_ZERO(gpio) == -EPROBE_DEFER)
+		return -EPROBE_DEFER;
+
+	if (IS_ERR(gpio)) {
+		dev_warn(dev->mt76.dev, "no module reset: %ld\n", PTR_ERR(gpio));
+		return 0;
+	}
+
+	dev->reset_gpio = gpio;
+
+	return 0;
+}
+
+static unsigned int
+mt7996_pci_devs_get(struct mt7996_dev *dev, struct pci_dev **pdevs)
+{
+	unsigned int count = 0;
+
+	pdevs[count++] = to_pci_dev(dev->mt76.dev);
+	if (dev->hif2_dev)
+		pdevs[count++] = to_pci_dev(dev->hif2_dev);
+
+	return count;
+}
+
+static void mt7996_pci_state_release(void *state)
+{
+	kfree(state);
+}
+
+static int mt7996_pci_state_store(struct mt7996_dev *dev)
+{
+	struct pci_dev *pdevs[ARRAY_SIZE(dev->pci_state)];
+	unsigned int i, count;
+
+	count = mt7996_pci_devs_get(dev, pdevs);
+	for (i = 0; i < count; i++) {
+		struct pci_saved_state *state;
+		int ret;
+
+		ret = pci_save_state(pdevs[i]);
+		if (ret)
+			return ret;
+
+		/* pci_save_state() succeeds on a link in reset and stores all ones */
+		if (!mt7996_pci_mem_decoded(pdevs[i]))
+			return -EIO;
+
+		state = pci_store_saved_state(pdevs[i]);
+		if (!state)
+			return -ENOMEM;
+
+		ret = devm_add_action_or_reset(dev->mt76.dev,
+					       mt7996_pci_state_release, state);
+		if (ret)
+			return ret;
+
+		dev->pci_state[i] = state;
+	}
+
+	return 0;
+}
+
+/* a failed module reset leaves BAR0 at its reset value */
+static int mt7996_pci_config_recover(struct pci_dev *pdev)
+{
+	if (mt7996_pci_bar_valid(pdev))
+		return 0;
+
+	if (!pci_device_is_present(pdev)) {
+		pci_err(pdev, "no answer to a config read\n");
+		return -ENODEV;
+	}
+
+	pci_restore_state(pdev);
+	if (mt7996_pci_bar_valid(pdev))
+		return 0;
+
+	pci_err(pdev, "BAR0 lost and not restored\n");
+
+	return -EIO;
+}
+
+static int mt7996_pci_hif2_recover(struct device *dev, void *data)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+
+	if (!pci_dev_trylock(pdev))
+		return 0;
+
+	if (dev->driver == &mt7996_hif_driver.driver)
+		mt7996_pci_config_recover(pdev);
+	pci_dev_unlock(pdev);
+
+	return 0;
+}
+
 static int mt7996_pci_probe(struct pci_dev *pdev,
 			    const struct pci_device_id *id)
 {
@@ -108,6 +291,10 @@ static int mt7996_pci_probe(struct pci_dev *pdev,
 	int irq, hif2_irq, ret;
 	struct mt76_dev *mdev;
 
+	ret = mt7996_pci_config_recover(pdev);
+	if (ret)
+		return ret;
+
 	ret = pcim_enable_device(pdev);
 	if (ret)
 		return ret;
@@ -133,12 +320,21 @@ static int mt7996_pci_probe(struct pci_dev *pdev,
 	    id->device == MT7990_DEVICE_ID_2)
 		return mt7996_pci_hif2_probe(pdev);
 
+	ret = driver_for_each_device(&mt7996_hif_driver.driver, NULL, NULL,
+				     mt7996_pci_hif2_recover);
+	if (ret)
+		return ret;
+
 	dev = mt7996_mmio_probe(&pdev->dev, pcim_iomap_table(pdev)[0],
 				id->device);
 	if (IS_ERR(dev))
 		return PTR_ERR(dev);
 
 	mdev = &dev->mt76;
+	ret = mt7996_pci_parse_reset(dev);
+	if (ret)
+		goto free_device;
+
 	mt7996_wfsys_reset(dev);
 	hif2 = mt7996_pci_init_hif2(pdev, &dev->hif2_dev);
 	dev->hif2 = hif2;
@@ -195,10 +391,18 @@ static int mt7996_pci_probe(struct pci_dev *pdev,
 		mt76_wr(dev, MT_PCIE1_MAC_INT_ENABLE, 0xff);
 	}
 
+	ret = mt7996_pci_state_store(dev);
+	if (ret)
+		goto free_hif2_irq;
+
 	ret = mt7996_register_device(dev);
 	if (ret)
 		goto free_hif2_irq;
 
+	mutex_lock(&mt7996_pci_devs_lock);
+	list_add(&dev->pci_list, &mt7996_pci_devs);
+	mutex_unlock(&mt7996_pci_devs_lock);
+
 	return 0;
 
 free_hif2_irq:
@@ -228,12 +432,30 @@ static int mt7996_pci_probe(struct pci_dev *pdev,
 static void mt7996_hif_remove(struct pci_dev *pdev)
 {
 	struct mt7996_hif *hif = pci_get_drvdata(pdev);
+	struct mt7996_dev *dev;
+	unsigned int idx;
+
+	dev = mt7996_pci_owner_get(pdev, &idx);
+	if (dev) {
+		clear_bit(idx, &dev->pci_err);
+		mt7996_pci_owner_put(pdev, dev);
+	}
 
 	spin_lock_bh(&hif_lock);
 	list_del(&hif->list);
 	spin_unlock_bh(&hif_lock);
 }
 
+/* the PCI core resets the link between error_detected and resume */
+static int mt7996_pci_err_wait(struct mt7996_dev *dev)
+{
+	unsigned long err;
+
+	return read_poll_timeout(READ_ONCE, err, !err, 20 * USEC_PER_MSEC,
+				 MT7996_PCI_ERR_WAIT_MS * USEC_PER_MSEC, false,
+				 dev->pci_err);
+}
+
 static void mt7996_pci_remove(struct pci_dev *pdev)
 {
 	struct mt76_dev *mdev;
@@ -243,15 +465,411 @@ static void mt7996_pci_remove(struct pci_dev *pdev)
 	mdev = pci_get_drvdata(pdev);
 	dev = container_of(mdev, struct mt7996_dev, mt76);
 	hif2_dev = dev->hif2_dev;
+
+	/* wait for a recovery of the second function */
+	mt7996_pci_err_wait(dev);
+	mutex_lock(&mt7996_pci_devs_lock);
+	list_del(&dev->pci_list);
+	WRITE_ONCE(dev->pci_err, 0);
+	mutex_unlock(&mt7996_pci_devs_lock);
+
 	mt7996_unregister_device(dev);
 	put_device(hif2_dev);
 }
 
+static int mt7996_pci_state_load(struct mt7996_dev *dev,
+				 struct pci_dev **pdevs, unsigned int count)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < count; i++) {
+		ret = dev->pci_state[i] ?
+		      pci_load_saved_state(pdevs[i], dev->pci_state[i]) :
+		      -ENOENT;
+		if (!ret)
+			continue;
+
+		dev_warn(dev->mt76.dev, "no stored config for a module reset: %d\n",
+			 ret);
+
+		return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
+static bool mt7996_pci_port_resettable(struct pci_dev *port)
+{
+	int type;
+
+	if (!port || port->is_hotplug_bridge)
+		return false;
+
+	type = pci_pcie_type(port);
+
+	return type == PCI_EXP_TYPE_ROOT_PORT ||
+	       type == PCI_EXP_TYPE_DOWNSTREAM;
+}
+
+static bool mt7996_pci_devs_resettable(struct mt7996_dev *dev,
+				       struct pci_dev **pdevs,
+				       unsigned int count)
+{
+	unsigned int i;
+
+	if (!dev->hif2 && pci_dev_present(mt7996_hif_device_table))
+		return false;
+
+	for (i = 0; i < count; i++) {
+		struct pci_dev *port = pci_upstream_bridge(pdevs[i]);
+
+		if (!mt7996_pci_port_resettable(port) ||
+		    !list_is_singular(&pdevs[i]->bus->devices))
+			return false;
+
+		if (i && port == pci_upstream_bridge(pdevs[0]))
+			return false;
+	}
+
+	return true;
+}
+
+static int mt7996_pci_cfg_lock(struct pci_dev **pdevs, unsigned int count)
+{
+	unsigned int i;
+
+	for (i = 0; i < count; i++) {
+		if (pci_cfg_access_trylock(pci_upstream_bridge(pdevs[i])))
+			continue;
+
+		while (i--)
+			pci_cfg_access_unlock(pci_upstream_bridge(pdevs[i]));
+
+		return -EBUSY;
+	}
+
+	for (i = 0; i < count; i++)
+		pci_cfg_access_lock(pdevs[i]);
+
+	return 0;
+}
+
+static void mt7996_pci_cfg_unlock(struct pci_dev **pdevs, unsigned int count)
+{
+	unsigned int i;
+
+	for (i = 0; i < count; i++)
+		pci_cfg_access_unlock(pdevs[i]);
+
+	for (i = 0; i < count; i++)
+		pci_cfg_access_unlock(pci_upstream_bridge(pdevs[i]));
+}
+
+/* a link that goes down without Link Disable raises Surprise Down */
+static int mt7996_pci_links_set(struct pci_dev **pdevs, unsigned int count,
+				bool disable)
+{
+	u16 set = disable ? PCI_EXP_LNKCTL_LD : 0;
+	unsigned int i;
+	int ret = 0;
+
+	for (i = 0; i < count; i++) {
+		struct pci_dev *port = pci_upstream_bridge(pdevs[i]);
+		u16 lnkctl;
+
+		if (!pcie_capability_clear_and_set_word(port, PCI_EXP_LNKCTL,
+							PCI_EXP_LNKCTL_LD,
+							set) &&
+		    !pcie_capability_read_word(port, PCI_EXP_LNKCTL, &lnkctl) &&
+		    (lnkctl & PCI_EXP_LNKCTL_LD) == set)
+			continue;
+
+		pci_err(port, "Link Disable not %s\n",
+			disable ? "set" : "cleared");
+		ret = -EIO;
+	}
+
+	return ret;
+}
+
+static int mt7996_pci_link_wait(struct pci_dev *port)
+{
+	u16 lnksta = 0;
+	int err;
+
+	if (!port->link_active_reporting)
+		return 0;
+
+	if (!read_poll_timeout(pcie_capability_read_word, err,
+			       err || (lnksta & PCI_EXP_LNKSTA_DLLLA),
+			       20 * USEC_PER_MSEC,
+			       MT7996_PCI_LINK_WAIT_MS * USEC_PER_MSEC, true,
+			       port, PCI_EXP_LNKSTA, &lnksta) && !err)
+		return 0;
+
+	pci_err(port, "link down after module reset: status 0x%04x\n", lnksta);
+
+	return -ETIMEDOUT;
+}
+
+static int mt7996_pci_func_wait(struct pci_dev *pdev)
+{
+	u32 expect = pdev->vendor | ((u32)pdev->device << 16);
+	u32 id = 0;
+	int err;
+
+	if (!read_poll_timeout(pci_read_config_dword, err,
+			       !err && id == expect, 20 * USEC_PER_MSEC,
+			       MT7996_PCI_FUNC_WAIT_MS * USEC_PER_MSEC, false,
+			       pdev, PCI_VENDOR_ID, &id))
+		return 0;
+
+	pci_err(pdev, "not ready after module reset: id 0x%08x\n", id);
+
+	return -ETIMEDOUT;
+}
+
+static int mt7996_pci_reset_pulse(struct mt7996_dev *dev)
+{
+	int ret;
+
+	ret = gpiod_set_value_cansleep(dev->reset_gpio, 1);
+	if (ret)
+		return ret;
+
+	msleep(MT7996_PCI_RESET_ASSERT_MS);
+	ret = gpiod_set_value_cansleep(dev->reset_gpio, 0);
+	msleep(MT7996_PCI_RESET_RELEASE_MS);
+
+	return ret;
+}
+
+static int mt7996_pci_module_reset(struct mt7996_dev *dev,
+				   struct pci_dev **pdevs, unsigned int count)
+{
+	unsigned int i;
+	int err, ret;
+
+	dev_info(dev->mt76.dev, "reset WiFi module\n");
+
+	err = mt7996_pci_links_set(pdevs, count, true);
+	if (!err)
+		err = mt7996_pci_reset_pulse(dev);
+	ret = mt7996_pci_links_set(pdevs, count, false);
+	if (!err)
+		err = ret;
+	if (err)
+		return err;
+
+	for (i = 0; i < count; i++) {
+		ret = mt7996_pci_link_wait(pci_upstream_bridge(pdevs[i]));
+		if (ret)
+			err = ret;
+	}
+	if (err)
+		return err;
+
+	msleep(MT7996_PCI_CONFIG_WAIT_MS);
+
+	for (i = 0; i < count; i++) {
+		ret = mt7996_pci_func_wait(pdevs[i]);
+		if (ret) {
+			err = ret;
+			continue;
+		}
+
+		/* pci_restore_state() does not report a failed write */
+		pci_restore_state(pdevs[i]);
+		if (mt7996_pci_mem_decoded(pdevs[i]))
+			continue;
+
+		pci_err(pdevs[i], "config not restored after module reset\n");
+		err = -EIO;
+	}
+
+	return err;
+}
+
+static void mt7996_pci_straps_release(struct mt7996_dev *dev,
+				      struct pci_dev *pdev)
+{
+	/* the pulse latches the A-die straps again: GPIO outputs driven by the
+	 * firmware would change them
+	 */
+	if (!mt76_bus_is_hung(&dev->mt76) && mt7996_pci_mem_decoded(pdev)) {
+		mt76_wr(dev, MT_GPIO_DIR0, 0);
+		mt76_rr(dev, MT_GPIO_DIR0);
+	}
+}
+
+static bool mt7996_pci_chip_resettable(struct mt7996_dev *dev)
+{
+	struct pci_dev *pdevs[ARRAY_SIZE(dev->pci_state)];
+
+	return dev->reset_gpio &&
+	       mt7996_pci_devs_resettable(dev, pdevs,
+					  mt7996_pci_devs_get(dev, pdevs));
+}
+
+int mt7996_pci_chip_reset(struct mt7996_dev *dev)
+{
+	struct pci_dev *pdevs[ARRAY_SIZE(dev->pci_state)];
+	unsigned int count;
+	int ret;
+
+	if (!mt7996_pci_chip_resettable(dev))
+		return -EOPNOTSUPP;
+
+	if (mt7996_pci_err_wait(dev)) {
+		dev_warn(dev->mt76.dev, "module reset busy: PCIe error recovery\n");
+		return -EBUSY;
+	}
+
+	count = mt7996_pci_devs_get(dev, pdevs);
+
+	ret = mt7996_pci_cfg_lock(pdevs, count);
+	if (ret) {
+		dev_warn(dev->mt76.dev, "module reset busy\n");
+		return ret;
+	}
+
+	if (READ_ONCE(dev->pci_err)) {
+		ret = -EBUSY;
+		goto unlock;
+	}
+
+	ret = mt7996_pci_state_load(dev, pdevs, count);
+	if (ret)
+		goto unlock;
+
+	mt7996_pci_straps_release(dev, pdevs[0]);
+
+	atomic_set(&dev->mt76.bus_hung, true);
+	synchronize_rcu();
+
+	ret = mt7996_pci_module_reset(dev, pdevs, count);
+	if (ret) {
+		dev_err(dev->mt76.dev, "module reset failed: %d\n", ret);
+		goto unlock;
+	}
+
+	spin_lock_bh(&dev->mt76.lock);
+	if (dev->pci_err)
+		ret = -EBUSY;
+	else
+		atomic_set(&dev->mt76.bus_hung, false);
+	spin_unlock_bh(&dev->mt76.lock);
+
+unlock:
+	mt7996_pci_cfg_unlock(pdevs, count);
+
+	return ret;
+}
+
+static pci_ers_result_t mt7996_pci_slot_reset(struct pci_dev *pdev)
+{
+	pci_restore_state(pdev);
+
+	return PCI_ERS_RESULT_RECOVERED;
+}
+
+static void mt7996_pci_resume(struct pci_dev *pdev)
+{
+	struct mt7996_dev *dev;
+	unsigned int idx;
+	bool reset = false;
+
+	dev = mt7996_pci_owner_get(pdev, &idx);
+	if (!dev)
+		return;
+
+	spin_lock_bh(&dev->mt76.lock);
+	clear_bit(idx, &dev->pci_err);
+
+	if (!mt76_bus_is_hung(&dev->mt76))
+		goto unlock;
+
+	if (!dev->recovery.hw_init_done)
+		reset = true;
+	else if (dev->recovery.restart)
+		dev->recovery.restart_again = true;
+	else
+		mt7996_mac_full_reset_queue(dev);
+
+unlock:
+	spin_unlock_bh(&dev->mt76.lock);
+
+	if (reset)
+		mt7996_pci_chip_reset(dev);
+
+	mt7996_pci_owner_put(pdev, dev);
+}
+
+static pci_ers_result_t
+mt7996_pci_error_detected(struct pci_dev *pdev, pci_channel_state_t state)
+{
+	pci_ers_result_t ret = PCI_ERS_RESULT_DISCONNECT;
+	struct mt7996_dev *dev;
+	struct mt7996_phy *phy;
+	unsigned int idx;
+
+	pci_err(pdev, "PCIe error detected, channel state %d\n", state);
+
+	if (state == pci_channel_io_normal)
+		return PCI_ERS_RESULT_CAN_RECOVER;
+
+	dev = mt7996_pci_owner_get(pdev, &idx);
+	if (!dev)
+		return state == pci_channel_io_frozen ?
+		       PCI_ERS_RESULT_NEED_RESET : PCI_ERS_RESULT_DISCONNECT;
+
+	/* a register access on a frozen link aborts the CPU */
+	spin_lock_bh(&dev->mt76.lock);
+	set_bit(idx, &dev->pci_err);
+	atomic_set(&dev->mt76.bus_hung, true);
+	spin_unlock_bh(&dev->mt76.lock);
+	synchronize_rcu();
+
+	wake_up(&dev->mt76.mcu.wait);
+
+	mt7996_wed_stop(dev);
+
+	if (state == pci_channel_io_frozen) {
+		if (mt7996_pci_chip_resettable(dev)) {
+			ret = PCI_ERS_RESULT_NEED_RESET;
+			goto out;
+		}
+
+		pci_err(pdev, "no module reset (reset-gpios %s), giving up\n",
+			dev->reset_gpio ? "set" : "missing");
+	}
+
+	/* the PCI core still resets a frozen link, and reports perm_failure after it */
+	if (state == pci_channel_io_perm_failure)
+		clear_bit(idx, &dev->pci_err);
+
+	mt7996_for_each_phy(dev, phy)
+		set_bit(MT76_RESET, &phy->mt76->state);
+
+out:
+	mt7996_pci_owner_put(pdev, dev);
+
+	return ret;
+}
+
+static const struct pci_error_handlers mt7996_pci_err_handler = {
+	.error_detected	= mt7996_pci_error_detected,
+	.slot_reset	= mt7996_pci_slot_reset,
+	.resume		= mt7996_pci_resume,
+};
+
 struct pci_driver mt7996_hif_driver = {
 	.name		= KBUILD_MODNAME "_hif",
 	.id_table	= mt7996_hif_device_table,
 	.probe		= mt7996_pci_probe,
 	.remove		= mt7996_hif_remove,
+	.err_handler	= &mt7996_pci_err_handler,
 };
 
 struct pci_driver mt7996_pci_driver = {
@@ -259,6 +877,7 @@ struct pci_driver mt7996_pci_driver = {
 	.id_table	= mt7996_pci_device_table,
 	.probe		= mt7996_pci_probe,
 	.remove		= mt7996_pci_remove,
+	.err_handler	= &mt7996_pci_err_handler,
 };
 
 MODULE_DEVICE_TABLE(pci, mt7996_pci_device_table);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/regs.h b/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
index 32d5795af34d..d966fa2e8a6c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
@@ -770,6 +770,8 @@ enum offs_rev {
 #define MT_PAD_GPIO_ADIE_COMB_7992		GENMASK(17, 16)
 #define MT_PAD_GPIO_ADIE_SINGLE			BIT(15)
 
+#define MT_GPIO_DIR0				0x70005000
+
 #define MT_HW_REV				0x70010204
 #define MT_HW_REV1				0x8a00
 
