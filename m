Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051338;
	b=Td+U6fD+ysohemvILdkJCD6VZafJeoIHJaWQUa8veeVnFm1IDYbYzkp1ks1XlEwK4AZx
	 r0R5XnJDuGAbZwiUpL1n5BkpQp7e/Bo/W6XnGIDmsUpQgrsFSegRrVahWI3wnKgb/zBrn
	 G1acGbSwlEhHd2IqlaAAi/gVAduMAaroRNdBNSiQ6lkj4eY1uP3vkUcoltjJBuGC0595B
	 8otv5yBwh9zpJWMrvpxzekNo8Nk/d+ZH9uZh1f2l6BvoufdTJ6qhX52ddOC28fxpCJ8YG
	 JxZaFj9zxt9EFUjOhH6rgLKuK4Ta0KMAnF/smrXq8rUfCWlQpIFfllOX/ZLs2zsFgsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=;
	b=UeBsGMN0K9/XcTR/VQoQ/yOTL+c+mRjXVLona/JaKaMIr/1DhgIxTep0skorI0DYcRm4
	 2XHXm+JnCx4GuIskNFxK8g/KSClrArE6uZ+/e5kDyr/bicidRMmsW0mYD+3inMYjEk3Nr
	 64sdHh2RbSxbcQ5mZciNCF5E9iCIGah9PlXeZuzRCocinqfAs7JNhs734zYal/hEVyjzS
	 /frTzDTMjHsKFjgZgtPyWa6gZ4PClf02bT7uWLatEjSs/HkTS6FG2+RkF6T2d8SywA2Vf
	 3jXDRFgkwpYriPgThNoFwA31nQyq1rZUMvCqV0shdclnGVc+PY6BiB9odgvlN72mtPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hjLlGxb/";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6663606A331
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6663606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjLlGxb/
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f1a4443407so7184355ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051337; x=1797656137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=;
        b=hjLlGxb/lcRxQHJQ/HXjbrvVqS/1Ibut8K8heG3WPIIBCP4nG5QScDesi+oyty5Loy
         vCW8KOngKH7l4TfGnJMYuxgoDrViE85xzxKXL7z0KW9GiXAUdxfsKxlF3c5loWoobnMT
         wRWFK3T9Yj3DPDs7Xcv/38Y/zMa4DonX7MFrm+CEoCQO4WgRJCIvwRsgKANz7WD+7E8F
         iWpqDAPwVBddbDsHja+vM7QETCdKs9B8F8g1KsTEWDd9kDSShBjRkCnV4ndAQsobbd9W
         ZkIIDfgaqap3a+2iCQApIZWcR2UMoEQloSWDZLaIuk0AHElvFrBsEiT/yzUPWNmbmXzV
         ApeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051337; x=1797656137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=;
        b=GU8roQlnNhJ5OxcDFB2lksaPlRIm4dQuzOqQkO46h90jRx9ttRIAQjwSHXk0N8Dw9N
         bcnbLvvdAdd70UzVXBOSOzzDXsy9XQpC5VPnc7c3hmw+qgY1reTWRBaNjKVDveuO1ItI
         52uldeCti89haHDwAMpzmjuVEuOz+ejpt8FQAG2dOxribzgL/2m1bV+KC0kkRHSWqIT/
         tYMbgIK0dckopGKKODNPG/Hjak/z4/Xlm0YITiaBW3VMqtL0TCRLbWeK3n/qoIK3uF3G
         yRiIvGkG0/MrZpbhe3r81c4wTv7Ffcl3HvKYN3Q24/wucmixjP3k05gU89rqisYAERxl
         ImbA==
X-Forwarded-Encrypted: i=1; AL+hErEwNF+K2bklbtwa122+Go7b6UT9BXu9BAZs3pHw4bIi6V/8PL6P3IwiPq3TsqIKPNDvdEZmPiOBrgt19Nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYZquFjGwX0v9tLhaBTRfyTMljNkiwpN6wEVzvRKAaBoJlpRk6
	fNG6wfgPUBC5BSh0D3X4sJo4pDVLHLrrykU/JuDObh4fy8sraRLuQDv2
X-Gm-Gg: AZFdTZeE0abJ3uB6a91J/jg/YXXLq4WPmFkZP+UEsD2oNPkYRtn/R56FKQ3n1rvjNiJ
	2QFjRHvQcHw1LPVipej6OT7B7yEtY4wi2V4YzcdTlGHviAr3GofUhk0VOH4Y57YwE4NM71S/qqV
	VmziA2eDW7UI9KmR5GHuogqqNbUAZ9VvHG6WjQv+1g7OLdEbEroz75q/HEpht7yDiYruXKzoVzD
	izShNNP+4Q9YAmK/8uUHA6MJqTgRHvpnILrAyAKP35g+hePTE/mQvvPqgEk/nh7luxtEU4P1mFL
	hLANWUvBQDy5lvbggS73NVPYjPTJi7MwDkb/wE2YrpHRGGtlLbIfYq1iuSsPWr7B/dNtYzjxuKn
	cz0mBlj4GgIxR8FAtoOE6W3uWX8/Ex4l7t92sbhfyy8g/T7DpJciMAivxW/ji1LRQ8J24CoE9aI
	BhIDnR0NEoSjt8bVSgwg8sFnuWrbB+HOEp5yZk8S9Qa0jTQdreUXdgPRXUkzJsgxmak/p/W26dx
	GT7A5kNcbNFsyOs6x7Oyvgh4/srXIXs1ackNzzEcnJX3nLEWvheMbZjbwvYkFxCIWhsXM/8bF5T
	BvpLxkIZ/iY3LD1X6YAd3mfqcNSJIvo9DXVCJdkH2sLiM94NQb2BCywSgnG2gIUYAJxwWp95CIa
	e6ZRDI62HLrqb9HQg5/rcTpMY85K4+pzVWo09NqAWeWKkR3uUY/I/PZPFWvSe9M9pFE7mvdNext
	ctAEPnnlx0WS05YoxoIJT1343DsovNV+Nh2Kb/viY4vrUhfBzfAQjnDywIpSY=
X-Received: by 2002:a17:902:e882:b0:2f4:2a5:ddb2 with SMTP id d9443c01a7336-2f4a970c92fmr14265ad.60.1797051337035;
        Fri, 11 Dec 2026 20:55:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:36 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 01/10] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Fri, 11 Dec 2026 20:55:18 -0800
Message-ID: <20261212045527.1437149-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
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

Frames with a bad FCS are only received while a monitor interface asks
for them (FIF_FCSFAIL). mt76x02_mac_process_rx() flags them with
RX_FLAG_FAILED_FCS_CRC, but it still assigns them to the station of
their WCID and marks them for block ack reordering. mt76 reorders them
before mac80211 sees the flag, so a sequence number from a corrupted
frame moves the reorder window and makes the good frames after it look
old.

Don't look up the station for frames with a bad FCS, and don't mark
frames without a station for reordering. Clear status->wcid for them
explicitly: on PCIe, mt76_dma_rx_process() stores the DMA descriptor
info at the start of skb->cb, where status->wcid lives.

On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
interface with "flags fcsfail" made the AP lose 3.3% of the pings from
the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
3.3% of the UDP packets were lost, and none with this, while the monitor
still received about 3000 frames with the bad-FCS flag in every run.

Fixes: aee5b8cf2477 ("mt76: implement A-MPDU rx reordering in the driver code")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 158aa356b710..619b9afd160b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,9 +809,20 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
-	wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
-	sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
-	status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	/*
+	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
+	 * interfaces. Keep them away from the station and its block ack
+	 * reordering: a sequence number from a corrupted frame moves the
+	 * reorder window and makes the good frames after it look old.
+	 * status->wcid must still be cleared: on PCIe, the start of skb->cb
+	 * holds the DMA descriptor info that mt76_dma_rx_process() put there.
+	 */
+	status->wcid = NULL;
+	if (!(rxinfo & MT_RXINFO_CRCERR)) {
+		wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
+		sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
+		status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	}
 
 	len = FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
 	pn_len = FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
@@ -847,7 +858,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 
 	mt76x02_remove_hdr_pad(skb, pad_len);
 
-	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
+	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
+	    status->wcid)
 		status->aggr = true;
 
 	if (rxinfo & MT_RXINFO_AMPDU) {
-- 
2.56.1

