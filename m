Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721141;
	b=OsxjLXAC61wBJbX9Hz0azJBDr59ZY0AYcGw3c9CrRPk55S8y6LQPR5cByBXSN9pzS7G+
	 HNiDduSQ/b3FkTqntO6QbETb3s9bxySTdRAJuzrK557CQNHhCpPB8lKkYYVjMyeUQCaIW
	 RIpdq3JfRs6ZdYtLRh5G+SFxhHI9JDJSWU1RG16ybfKe3EbuNnT+WlW4CQmjNn3ouuPLX
	 S0i91Hx8e9kxZOX/RBbjwc3bPN/l9ViUA5t/NI9fN56w2KBZpPbkRMn4B5xjchnLOTuXt
	 r2zJvH8T2tOhJ9sBdK9Ld+ZivqcE+LM3mcCRpqhHeHkhUd0zCLV0q4Ld1Np1qYInPeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721141;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:From:
	 To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=sWVfuao9j7x4IRUO5CDKYT+Hu8/BHG/BAMWGJeJJq8s=;
	b=5VrE3nYAxLcCZalp9n+k5xq2i3zG+jRIgKg7sWbfQYRqcVQVtlHtZCw2GBgwIXMt5wJI
	 sV/4JRV3bv4weQogOPsD1UGM9dvDK3S2nr1a2UB2HwZwEinVqnNLMzC8hZsrf1H6CsFph
	 M1WCDeonDQroCsrkHYVbkQJkUN9c15j86iOQAw6GQufyACp88oXGKQc3kN//eiC37P3ZE
	 qUKTAXNxa14IvZ6OYLWKw8abMYQ73w/2fcp9epP3wmdnlY+P4JcgXk3AsBuv7KJGtVwHW
	 hakAvdmEvySksqJ0yus1Txwc7zSA+QyibprVDQ9JWaqTweKdfKdxq36cOt81AAF32KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=HeWX9pvZ;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B5A606A31F;
	Thu, 31 Dec 2026 12:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=HeWX9pvZ
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 593F183305;
	Thu, 31 Dec 2026 13:45:39 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8tpCq8kaheUN; Thu, 31 Dec 2026 13:45:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1798721138; bh=Yg5izBl0S/vFRTP7qlJpaSQVkENPbEkraigGrBIlp1w=;
	h=From:To:Cc:Subject:Date;
	b=HeWX9pvZsnciJX4ysueqPKJXpP9PCtoPeJijIf9T/bNxV0rVzIDsYfpubpoO9CV1W
	 AUU6oTM3a+GBO82qwYs925EMnWPIHgAz3wiTr6fHbrZ7VS3CtlwmgQ356b/JL31vvb
	 2jsUBwBvdIUg5PnmHkaChT7uWyF9gKZF4VMvevtDtClzFGheRCjzOC2wzn5cgr1cp6
	 ysOSao1TEd6SOEOBxGvgpxHtw2NYmwHqYEeOm+vqq4FLps2czK7K4ZC6XlH9gqACVg
	 zcBN3mXrMn9WFbK7Y1WpmQu2/dCKCR5jApCNpgp7IBvt25uQM04NftcrfP/+NXlC4g
	 faSJgr1xcxNUA==
From: Florian Maurer <fmaurer@disroot.org>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Florian Maurer <fmaurer@disroot.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sven Eckelmann <sven@narfation.org>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76] wifi: mt76: mt7996: fix A3 of mesh management frames
Date: Thu, 31 Dec 2026 12:45:20 +0000
Message-ID: <20261231124521.2001069-1-fmaurer@disroot.org>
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

mac80211 leaves the BSSID of a mesh interface zero. The address
translation, which is no longer disabled for all frames, copies that
BSSID into A3 of management frames sent to a station entry. Mesh peering
frames then have A3 = 00:00:00:00:00:00. ath11k drops them, so no peer
link is established.

Use the interface address as BSSID of mesh interfaces. mac80211 puts the
same address into A3 of mesh management frames.

Fixes: f0b0b239b8f3 ("wifi: mt76: mt7996: rework mt7996_mac_write_txwi() for MLO support")
Link: https://github.com/openwrt/mt76/pull/1132
Tested-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Florian Maurer <fmaurer@disroot.org>
---
A reviewer of the pull request linked above confirms that this change
fixes mesh between mt7996 and ath12k devices.

Tested with this change on openwrt/mt76 467ae2e3, on a Gemtek W1700K
(MT7996) meshing with a Xiaomi AX3600 (ath11k): the peer links on 2.4
and 5 GHz came up and stayed up during 30 minutes of iperf3.

 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 79772fc3b94b..14cbe150fad9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -1358,7 +1358,11 @@ mt7996_mcu_bss_basic_tlv(struct sk_buff *skb,
 		return 0;
 	}
 
-	memcpy(bss->bssid, link_conf->bssid, ETH_ALEN);
+	/* a mesh has no BSSID, but the TX address translation copies it to A3 */
+	if (vif->type == NL80211_IFTYPE_MESH_POINT)
+		memcpy(bss->bssid, link_conf->addr, ETH_ALEN);
+	else
+		memcpy(bss->bssid, link_conf->bssid, ETH_ALEN);
 	bss->bcn_interval = cpu_to_le16(link_conf->beacon_int);
 	bss->dtim_period = link_conf->dtim_period;
 	bss->phymode = mt76_connac_get_phy_mode(phy, vif,

base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.47.3

