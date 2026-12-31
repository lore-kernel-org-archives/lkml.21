Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798757560;
	b=E/BTKLfi5CpfH3Sgjc2HcLJnDi5PvcCOoUvzAJCtTn9S3lC/HVU1SxkceyICXJ9sXXwd
	 pWN/+5SX3tRB86iBKGNtBhdDKh9/lAyO39cjmnSls1VABHJPO3qWMjSgTBgc9uOUcIxOo
	 KAlbQhH6QbOxbTePdfSsHa22AFaLZJObLpI672FtmFfTDz675x1Ctm4fhC9Yh7fH20mKT
	 E3bYeo53oUZ0XwSuig/LXKIPHnz91PCcj6Lxox715ecpFcAorLI/gWkmPd9x0K+Ql21AY
	 sb8BxjPfxywwJ2ThX2+emK8ep12TxICqvBRv6UU4JV72Ww3NyDEC5JxcOP/R8N7W1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757560;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=IEv11rlWUAQpE1WgbpUrnR2aRAVhABhUEgF4k0qz+F8=;
	b=AsX/g+0gxEdtxcrMK4Hbzza1EDeHqb5bPX6Z1fsst2W5zCSC62wLy4wS4srbl33t6b2o
	 DL93z5QkFbb6q05hhzbqNLLevTIj/g7qkGo6XU3LmckI+931KiPM8Zr+HoPAnUv+4Z7A9
	 a/H+tTHjWuqUg0ft8JUNZhE7TniE6lUrg/VNd+ah8PeJTXDmRmlj2UFvxsHrVieabytio
	 LtpE06CI46b+rsew+ZfOHUfLS+GoalUuIf+24cum/MOm5M+ypduuEpp9TggezELVdwdm2
	 CwLwMAgH82u8mjTphLrdG/BoLGEwo1hF3j2wywMNVJmYBZeRQhJwTHarSGqomF2lM4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=m2s0lFt2;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F105D606A31F;
	Thu, 31 Dec 2026 22:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F105D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=m2s0lFt2
X-UUID: de0ad0b8056c11f29f0b0db6ee6ef15c-20270101
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=IEv11rlWUAQpE1WgbpUrnR2aRAVhABhUEgF4k0qz+F8=;
	b=m2s0lFt2cUyfyVsnX4zoGZJPt/EmisMPTyeQccw9dW2yOCXKWEWrCASE0sB8R2B+beacj/nGt7OPxzvFUlwUVuu4fQsmE5b0TivxK3hZE3heHzkq0VfRJTzF3a8WdUWh/jnMziOlZmW1DLKrzyHtbVNMvxjkCeuw6yqSx8LV6EE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:62de42ad-5cf4-4843-9a82-4c16fc6f9d55,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:e50e0f29-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: de0ad0b8056c11f29f0b0db6ee6ef15c-20270101
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1058834677; Fri, 01 Jan 2027 06:52:34 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 1 Jan 2027 06:52:32 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 1 Jan 2027 06:52:31 +0800
From: Ryder Lee <ryder.lee@mediatek.com>
To: Felix Fietkau <nbd@nbd.name>
CC: Lorenzo Bianconi <lorenzo@kernel.org>, Shayne Chen
	<shayne.chen@mediatek.com>, Evelyn Tsai <evelyn.tsai@mediatek.com>, Chad
 Monroe <chad@monroe.io>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <linux-kernel@vger.kernel.org>, Ryder
 Lee <ryder.lee@mediatek.com>
Subject: [PATCH 2/4] wifi: mt76: mt7996: fence the NPU ring setup
Date: Thu, 31 Dec 2026 14:52:14 -0800
Message-ID: <20261231225217.3932381-2-ryder.lee@mediatek.com>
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

The NPU ring setup writes the ring registers with writel() and sleeps
between the writes, so it bypasses the register accessors. Test
mt76_bus_is_hung() in an RCU section for each write, and skip the setup
while the bus is hung.

Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7996/npu.c   | 31 +++++++++++++------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/npu.c b/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
index 9703347d3be9..7e35acd2a131 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
@@ -239,6 +239,14 @@ static int mt7996_npu_offload_init(struct mt7996_dev *dev,
 	return 0;
 }
 
+static void mt7996_npu_ring_wr(struct mt7996_dev *dev, u32 val,
+			       void __iomem *addr)
+{
+	guard(rcu)();
+	if (!mt76_bus_is_hung(&dev->mt76))
+		writel(val, addr);
+}
+
 static int mt7992_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 {
 	u32 val;
@@ -251,7 +259,7 @@ static int mt7992_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan rx ring0 addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND0].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND0].regs->desc_base);
 
 	err = mt76_npu_get_msg(npu, 1, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
 			       &val, GFP_KERNEL);
@@ -260,7 +268,7 @@ static int mt7992_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan rx ring1 addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND1].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND1].regs->desc_base);
 
 	err = mt76_npu_get_msg(npu, 9, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
 			       &val, GFP_KERNEL);
@@ -269,7 +277,7 @@ static int mt7992_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan rxdmad_c ring addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_RXDMAD_C].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_RXDMAD_C].regs->desc_base);
 
 	return 0;
 }
@@ -286,7 +294,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan rx ring0 addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND0].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND0].regs->desc_base);
 
 	err = mt76_npu_get_msg(npu, 2, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
 			       &val, GFP_KERNEL);
@@ -295,7 +303,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan rx ring2 addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND2].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND2].regs->desc_base);
 
 	/* msdu pg ring */
 	err = mt76_npu_get_msg(npu, 10, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
@@ -305,7 +313,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan msdu pg ring addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND0].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND0].regs->desc_base);
 
 	err = mt76_npu_get_msg(npu, 11, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
 			       &val, GFP_KERNEL);
@@ -314,7 +322,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan msdu pg ring addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND1].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND1].regs->desc_base);
 
 	err = mt76_npu_get_msg(npu, 12, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
 			       &val, GFP_KERNEL);
@@ -323,7 +331,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan msdu pg ring addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND2].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND2].regs->desc_base);
 
 	/* ind_cmd ring */
 	err = mt76_npu_get_msg(npu, 8, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
@@ -333,7 +341,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan ind_cmd ring addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_IND].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_IND].regs->desc_base);
 
 	return 0;
 }
@@ -364,7 +372,7 @@ static int mt7996_npu_txd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 
 		phy_id = is_mt7996(&dev->mt76) ? band == MT_BAND0 ? 1 : 0
 					       : band;
-		writel(val, &dev->mt76.phys[phy_id]->q_tx[0]->regs->desc_base);
+		mt7996_npu_ring_wr(dev, val, &dev->mt76.phys[phy_id]->q_tx[0]->regs->desc_base);
 
 		err = mt76_npu_send_msg(npu, band,
 					WLAN_FUNC_SET_WAIT_TX_BUF_SPACE_HW_BASE,
@@ -522,6 +530,9 @@ int __mt7996_npu_hw_init(struct mt7996_dev *dev)
 	if (!npu)
 		return 0;
 
+	if (mt76_bus_is_hung(&dev->mt76))
+		return -EIO;
+
 	err = mt7996_npu_offload_init(dev, npu);
 	if (err)
 		return err;
