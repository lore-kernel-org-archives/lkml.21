Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798757569;
	b=q5ptRV2XUgTZInH5+Ypgk2ndSE4l+xM2hRnLqT4NMQ1QbxNPfYUnFO98tVJgxUK3mfVF
	 9jm8laNVXLOvWv7I78PTd668bwonYF9ZQaQwXU0/GY2xIa4SaKFH8nxlOUcY2MS6St90D
	 gQ5Oo2p8vHzyrdtaU+esWNln/pgI7om+R0RpELqT9TPdIDV9zV2VGsvd8KapUJ7S+Dl2o
	 xkD8PVHm7TAr1+XuBNS1uBNgvlkTEkDNl8vGwv4FxquCGdvT4v84usc5+BOjA2yb/byxg
	 ev3ztPXXATXRB97OXTev16Z0wtZE9vyzd4nkGa+37KaPIwzP4mR6SCnVevu47FR4V+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757569;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=9rJQWXM4ouy6ASQt0iXR8guak2T62Z1UXUqYW4amSzw=;
	b=N554IfnkXXj8ITZ5eQwquRsaQxsetapP3HXDEE2cocY5gqb0Vijt6OW8BkYtj3oWr/1T
	 fl/QOpfUUzCilf0O3pFYONnWpQ1qYp4Sfny92h1JAfSYfg1VIDixGUhhZsPjD0CIvdXlj
	 0drjfhBKgCejewQLX/ulBWj2nJL5KIfzML79lsvTAQ6/bI73faQZO2q/DbI2LiNitgU6x
	 +qx8jArKrC9nUX2TQaJsnIUmp6gYElufVwAydY0mAL7RvCuG73D3kVSYLiTy0GwfKexaC
	 M51pu+GkDteR+Izu5kAhcSKMg9cz1jA07kdrj05aYKoHXpj4zcTA8SbnquDCwBN3zSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=T3I1y4GZ;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF84606A683;
	Thu, 31 Dec 2026 22:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF84606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=T3I1y4GZ
X-UUID: e129bd5e056c11f29e5d15cd09e9aa0c-20270101
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=9rJQWXM4ouy6ASQt0iXR8guak2T62Z1UXUqYW4amSzw=;
	b=T3I1y4GZuaYZnJ5VSnSWl8nIJmdJ1jgJ+X0cJOuCOqyOpGJ4N+ECcwExp0eFud97Iks7stepiuF/zrDsprZdoGGu8uEDJ0mMakVd5UZmZvl6qXf682CRFUQVMoohM38IPjGr6Xbo0O45nzjbuDapoVdhQ1+SYtwjSx42Qb90tNI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:5883131c-66fc-4926-8825-48aa1cb3a677,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:017cf6ae-948d-4265-9e20-dd2e93f645b7,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e129bd5e056c11f29e5d15cd09e9aa0c-20270101
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 224085911; Fri, 01 Jan 2027 06:52:39 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 1 Jan 2027 06:52:38 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 1 Jan 2027 06:52:36 +0800
From: Ryder Lee <ryder.lee@mediatek.com>
To: Felix Fietkau <nbd@nbd.name>
CC: Lorenzo Bianconi <lorenzo@kernel.org>, Shayne Chen
	<shayne.chen@mediatek.com>, Evelyn Tsai <evelyn.tsai@mediatek.com>, Chad
 Monroe <chad@monroe.io>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <linux-kernel@vger.kernel.org>, Ryder
 Lee <ryder.lee@mediatek.com>
Subject: [PATCH 4/4] wifi: mt76: mt7996: override wrong A-die straps from the EEPROM
Date: Thu, 31 Dec 2026 14:52:16 -0800
Message-ID: <20261231225217.3932381-4-ryder.lee@mediatek.com>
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

From: Chad Monroe <chad@monroe.io>

A module reset latches the A-die straps again. If the firmware drives a
strap pin as a GPIO output at that time, an MT7996 with three A-dies can
latch the straps of the variant with two, and a reboot keeps that latch.
The next probe then loads the wrong firmware variant and runs with fewer
antennas.

If the straps give two A-dies but the device tree EEPROM has more TX
paths than that variant, run as the variant with three A-dies. Also set
the force field of the trap register.

Suggested-by: Ryder Lee <ryder.lee@mediatek.com>
Signed-off-by: Chad Monroe <chad@monroe.io>
Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/eeprom.c   |  3 +-
 drivers/net/wireless/mediatek/mt76/mt76.h     |  1 +
 .../wireless/mediatek/mt76/mt7996/eeprom.c    | 42 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7996/init.c  | 29 +++++++++++--
 .../wireless/mediatek/mt76/mt7996/mt7996.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7996/regs.h  |  5 +++
 6 files changed, 77 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/eeprom.c b/drivers/net/wireless/mediatek/mt76/eeprom.c
index 2d490e3412cc..9dabb6b1f11a 100644
--- a/drivers/net/wireless/mediatek/mt76/eeprom.c
+++ b/drivers/net/wireless/mediatek/mt76/eeprom.c
@@ -151,7 +151,7 @@ int mt76_get_of_data_from_nvmem(struct mt76_dev *dev, void *eep,
 }
 EXPORT_SYMBOL_GPL(mt76_get_of_data_from_nvmem);
 
-static int mt76_get_of_eeprom(struct mt76_dev *dev, void *eep, int len)
+int mt76_get_of_eeprom(struct mt76_dev *dev, void *eep, int len)
 {
 	struct device_node *np = dev->dev->of_node;
 	int ret;
@@ -169,6 +169,7 @@ static int mt76_get_of_eeprom(struct mt76_dev *dev, void *eep, int len)
 
 	return mt76_get_of_data_from_nvmem(dev, eep, "eeprom", len);
 }
+EXPORT_SYMBOL_GPL(mt76_get_of_eeprom);
 
 static bool
 mt76_macaddr_taken(struct mt76_phy *phy)
diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 5704182c2791..d1533882934a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -1417,6 +1417,7 @@ void mt76_seq_puts_array(struct seq_file *file, const char *str,
 			 s8 *val, int len);
 
 int mt76_eeprom_init(struct mt76_dev *dev, int len);
+int mt76_get_of_eeprom(struct mt76_dev *dev, void *eep, int len);
 int mt76_eeprom_override(struct mt76_phy *phy);
 int mt76_get_of_data_from_mtd(struct mt76_dev *dev, void *eep, int offset, int len);
 int mt76_get_of_data_from_nvmem(struct mt76_dev *dev, void *eep,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/eeprom.c b/drivers/net/wireless/mediatek/mt76/mt7996/eeprom.c
index ec33521db564..d131804eb2ed 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/eeprom.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/eeprom.c
@@ -95,6 +95,48 @@ mt7996_eeprom_parse_stream(const u8 *eeprom, u8 band_idx, u8 *path,
 	}
 }
 
+static const u8 mt7996_233_tx_path[] = { 2, 3, 3 };
+#define MT7996_EEPROM_TX_PATH_MAX	5
+
+/* Returns 1 if the device tree EEPROM has more TX paths than two A-dies
+ * provide, 0 if not or if there is no MT7996 EEPROM.
+ */
+int mt7996_eeprom_of_exceeds_233(struct mt7996_dev *dev)
+{
+	u8 path, rx_path, nss, *eeprom;
+	int i, ret;
+
+	eeprom = kzalloc(MT7996_EEPROM_SIZE, GFP_KERNEL);
+	if (!eeprom)
+		return -ENOMEM;
+
+	ret = mt76_get_of_eeprom(&dev->mt76, eeprom, MT7996_EEPROM_SIZE);
+	if (ret) {
+		if (ret != -EPROBE_DEFER && ret != -ENOMEM)
+			ret = 0;
+		goto out;
+	}
+
+	if (get_unaligned_le16(eeprom) != MT7996_DEVICE_ID)
+		goto out;
+
+	for (i = 0; i < ARRAY_SIZE(mt7996_233_tx_path); i++) {
+		mt7996_eeprom_parse_stream(eeprom, i, &path, &rx_path, &nss);
+		if (path > MT7996_EEPROM_TX_PATH_MAX) {
+			ret = 0;
+			break;
+		}
+
+		if (path > mt7996_233_tx_path[i])
+			ret = 1;
+	}
+
+out:
+	kfree(eeprom);
+
+	return ret;
+}
+
 static bool mt7996_eeprom_variant_valid(struct mt7996_dev *dev, const u8 *def)
 {
 #define FEM_INT	0
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index dcc0ec795070..67f4771a2183 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -1224,17 +1224,40 @@ static void mt7996_wed_rro_work(struct work_struct *work)
 	}
 }
 
+/* The force field corrects only the pin level, not the latched bit */
+static int mt7996_variant_trap_correct(struct mt7996_dev *dev)
+{
+	int ret;
+
+	ret = mt7996_eeprom_of_exceeds_233(dev);
+	if (ret <= 0)
+		return ret;
+
+	dev_warn(dev->mt76.dev,
+		 "A-die straps do not match the EEPROM, using three A-dies\n");
+	mt76_rmw(dev, MT_PAD_GPIO, MT_PAD_GPIO_FORCE_VAL_2ADIE_TBTC,
+		 MT_PAD_GPIO_FORCE_EN_2ADIE_TBTC);
+
+	return 1;
+}
+
 static int mt7996_variant_type_init(struct mt7996_dev *dev)
 {
 	u32 val = mt76_rr(dev, MT_PAD_GPIO);
 	u8 var_type;
+	int ret;
 
 	switch (mt76_chip(&dev->mt76)) {
 	case MT7996_DEVICE_ID:
-		if (val & MT_PAD_GPIO_2ADIE_TBTC)
+		var_type = MT7996_VAR_TYPE_444;
+		if (!(val & MT_PAD_GPIO_2ADIE_TBTC))
+			break;
+
+		ret = mt7996_variant_trap_correct(dev);
+		if (ret < 0)
+			return ret;
+		if (!ret)
 			var_type = MT7996_VAR_TYPE_233;
-		else
-			var_type = MT7996_VAR_TYPE_444;
 		break;
 	case MT7992_DEVICE_ID:
 		if (val & MT_PAD_GPIO_ADIE_SINGLE)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index 4ceb28837bfb..841cba52891e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -743,6 +743,7 @@ int mt7996_eeprom_get_target_power(struct mt7996_dev *dev,
 				   struct ieee80211_channel *chan);
 s8 mt7996_eeprom_get_power_delta(struct mt7996_dev *dev, int band);
 bool mt7996_eeprom_has_background_radar(struct mt7996_dev *dev);
+int mt7996_eeprom_of_exceeds_233(struct mt7996_dev *dev);
 int mt7996_dma_init(struct mt7996_dev *dev);
 int mt7996_dma_reset(struct mt7996_dev *dev, bool force);
 void mt7996_dma_prefetch(struct mt7996_dev *dev);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/regs.h b/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
index d966fa2e8a6c..902f02c8d291 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
@@ -764,6 +764,11 @@ enum offs_rev {
 #define MT_ADIE_CHIP_ID_MASK			GENMASK(31, 16)
 
 #define MT_PAD_GPIO				0x700056f0
+/* [19:15] latched straps, [14:10] pin levels, [9:5] force value,
+ * [4:0] force enable
+ */
+#define MT_PAD_GPIO_FORCE_EN_2ADIE_TBTC		BIT(4)
+#define MT_PAD_GPIO_FORCE_VAL_2ADIE_TBTC	BIT(9)
 #define MT_PAD_GPIO_ADIE_COMB			GENMASK(16, 15)
 #define MT_PAD_GPIO_2ADIE_TBTC			BIT(19)
 /* for mt7992 */
