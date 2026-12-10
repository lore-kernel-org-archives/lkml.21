Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861805;
	b=Mgc1hRjVs4OxsvjBUTC+4ryZA1UBu+KVZzOjC71sM9ZK6Xs2OwfrNa4guOEL+xPIEPJC
	 S2Rrtuakfy9yKLdz+o9NzhryMR/Qq7FLr8XkWThhjH2oc9ZOt6JFLK4OHiW6uSbydV3E6
	 z7a+zxnAEcLOSkeNt0EiIIQRJKkF2J1jSn1eSfbtccUgeX5NI5KkhSbWfOey9n6e1vbum
	 YZBM2jpBAZ1/54WPmcMco6VVfI8byoP8I7Ftv43VjCX9+cvitHvBYYQkFeZnWRlblWCjF
	 1fSDyyR9dHMakKMy84XzKMhPllDFANsNBPR5VgzLA6M8VsCEtBLvDZ5C6Pu4ikSLSlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=;
	b=qbR01KL3UN78ED0kuAkZTK5YlWhN5u0XG/ydqudOQu31kqKyDkyXXlgEekH5LeXXGmlG
	 LAiQetlOFnHUA6vqkAB2hs7wvzS1PUhBwixbd2hBRrV4Cl9zRJOmhxgjpySZUC0/vmp89
	 9QZQEKhK10++gAJm8KMoyJVDyYvFa5h3PNq5Eo6LIp9KbEE57x8Z/bC9kdjozGMwV+++p
	 Hey8TURSL8FM334YL9tbdhvUfnbFgajzczwVMnBoNTpMhr+TME9zJYs1RjEV1BjqvjbBG
	 CyQlDzdHTwuhzicu5AjxzeBlDsnfEarsM261dS8KJ+pbahxj4iX/I3CuSy9EyvddZYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtNSdyHw;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF7E606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF7E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtNSdyHw
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387609bc451so388553eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861804; x=1797466604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=;
        b=vtNSdyHw063hD3Q7KIxJ5gNux86b2CHeLp4LOYweI8eYrCz/0rMBk1dqnQQMiTBNxM
         RfdQzHMbsI5fYFYfg5Rrabuw6SPP5LIeu5tUMSrPIFyls3Zo/6g1Ab3cZ32g1++wQcQs
         sMprLk80XxRkYdk4+fs1EUABqse8aJxeWJkNjW49tnaYNIZYjzAA6s3eDQB4/4VzZSKe
         Jkh5EXqha7FfNfR51v1irrGWWr5Ez08RfzboXa55Ffy5cMZ6vg8ZP/9Nu34Hrg9ALcyt
         GGumD8M9ZlUff/057PZJNUt9gVMFnGM+s6oui00+mqtTwCGF3WZ6EnjFLgPHjHjPPAJe
         hUlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861804; x=1797466604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=;
        b=qrwy6BdslKfF4WVvHDXoJ1eOCWt1JXFQhHC4MheHVWg109QMZVDK9zFDVBINxMbyR4
         Urv8n7IV9+vjARfVtr7qSHEJrGt4OLE8gcQ07syHo9+JkK0YZSip6qltV0NXrQqaUEWG
         J49jqxyQtUa0vzu/zfVG5tjAW/ihHNRf33HgxgV7cMWb4tOIKp4FklbXWfES62xTW9xe
         RamLoXF28vm+T+laVrRnjl/fofqIDu68AGFiiaX2RyNwlOlzHL15DaRCePqPRjGbUbQn
         m2hFBUnd4GdXIdoC96/JFoEEwshMnkIns09xx7U9b4oAckxjvUh4/SKEOLZLzsUIxl/f
         v/XQ==
X-Forwarded-Encrypted: i=1; AL+hErEwm+dD5xXYMpawjZNOoKBwAbUtbfzD/y0udHFbANJz52kxStIoIqB3LpVTxIoCpBIVggD1r9ZP5PRTrps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgH28evF2lIS/CtlHf9MQQMiItEVimciGkMrDgfWg3Yk4d0bJ6
	wrjioqxX3QS6jccWWgCZl0Zgx3/1KtxyPOxDJVQHiqS7c5UPwIokxIX9
X-Gm-Gg: AZFdTZfs8RDrzV+JC414IMZt21kNZHbcVCFnZ/xxTM38gMpiK2o2GJsATMlK+2Q//vr
	cAmBK3gFsUvXpy8WK7wuLR6KE4SARm3ajYDV7hAoPlnR48inNOSCvG9U/6Dbxpd6UfOGx/kqa1V
	iuupezifJPKP3t9kPXCwV72/SpPur1Dv6Nl9g+Nh0sLDrZxweQ3gppb2E+UWagax08pm9godBXm
	XyF0hBTrrbY88PA+imURKXEZQYsd1fIhkF6LEB4ZwGjJIjQM1mH9F/pFeGkS8tklYcNKTCxO6Hj
	78Nuy+d7iXfygHBwV35QchDGkTJpnnHDrf6TCN8JssUYXQ1NpbsD/1iLMbgsMmMYVhXLKQmTNni
	tXbx8gKGr4naU4+W4qZIBKaNN2EgIfGHlR7xn4lYJnjr5eUusEW7X9zCzMIlNcmekgO5mRFLYX8
	R83N+YSg//Ceb/y1vbz53GpVmmogHnDNaENh6IrdXSCAkUniguM12E5qktfT9K5Bxc0ULr4s5Fd
	sty9lUmy1Ep2kLJFuGh0Wyh/v17hes9MAq//Qo+Jwo0C5CkZ+4zK8vXBVKGLH3G3ARJa5cT8vC6
	Zp5ziDLA4q1bwMa5C9G64QVkRBTa4cMXVM0c+LoV53YM2ohEMayLHBDMZppZ7GUSjfls7l0uaGx
	NWGUe/1krEd9fKNx42Vew5rpDE7oTkUXYNW0SmI2/k61vlg3GmQdozRRSpEte7TK3IEkgFiPD7P
	icQDYFLxvAkKhqAoFQ3/BXpQU=
X-Received: by 2002:a05:7301:f30:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-389cc94a3bamr1087891eec.0.1796861803764;
        Wed, 09 Dec 2026 16:16:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:43 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 3/9] wifi: mt76: mt76x02: don't send rate probes ahead of the queued frames
Date: Wed,  9 Dec 2026 16:16:13 -0800
Message-ID: <20261210001619.110708-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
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

mt76x02 puts frames with a tx status packet id that belong to a block
ack session, in practice the rate control probes, on the management
queue instead of the EDCA queue, so that they aren't aggregated with
other traffic and go out at the probing rate. They then overtake the
frames queued before them, which was meant to be fixed up by the
receiver's reordering.

That only works while a probe overtakes fewer frames than the receiver's
block ack window. At low rates, and in particular on USB with its deep
hardware queues, a probe goes out more than 64 sequence numbers ahead of
the oldest queued frame. The receiver moves its window to the probe and
drops the frames that arrive after it as old, answering their A-MPDUs
with empty block acks while the hardware retries them until it gives
up. TCP sees every one of them as lost.

On an MT7612U AP sending TCP to an Intel AC 3168 at 5 GHz, HT20 MCS 7,
an air capture showed a single frame at a higher MCS (a probe) every
few hundred frames, 80 or so sequence numbers ahead, followed by up to
half of the block acks being empty. The same client got 53 Mbit/s with
no retransmissions from a b43 AP in the same place, and 7-15 Mbit/s with
400-650 retransmissions from the MT7612U, with 0.5 s ping latency under
load.

Keep the probes on the EDCA queue. The TXWI already sets a block ack
window of 0 for them, which stops the hardware from aggregating them,
and their TXWI carries the probing rate either way.

With this, on the same setup:
- HT20 to the Intel client: 38-41 Mbit/s, 0-1 retransmissions, ping
  p95 under load 49-69 ms instead of 270-600 ms
- VHT80 to the Intel client: 124-151 Mbit/s instead of 35-68 Mbit/s,
  ping p95 15-29 ms instead of 300-1100 ms
- HT20 to a b43 client: no retransmissions instead of 300-430
- as a client of an ath11k AP (VHT80): unchanged throughput (255-272
  Mbit/s TCP up), with no retransmissions instead of 60-130

Only the USB variant was tested; mt76x02_tx_prepare_skb() for MT76x2e
and MT76x0e had the same condition and gets the same change.

Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c     | 4 ----
 drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c | 3 +--
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c b/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
index 301b43180006..3b40a8ff587a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
@@ -142,7 +142,6 @@ int mt76x02_tx_prepare_skb(struct mt76_dev *mdev, void *txwi_ptr,
 	struct mt76x02_dev *dev = container_of(mdev, struct mt76x02_dev, mt76);
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)tx_info->skb->data;
 	struct mt76x02_txwi *txwi = txwi_ptr;
-	bool ampdu = IEEE80211_SKB_CB(tx_info->skb)->flags & IEEE80211_TX_CTL_AMPDU;
 	int hdrlen, len, pid, qsel = MT_QSEL_EDCA;
 
 	if (qid == MT_TXQ_PSD && wcid && wcid->idx < 128)
@@ -163,9 +162,6 @@ int mt76x02_tx_prepare_skb(struct mt76_dev *mdev, void *txwi_ptr,
 
 	txwi->pktid = pid;
 
-	if (mt76_is_skb_pktid(pid) && ampdu)
-		qsel = MT_QSEL_MGMT;
-
 	tx_info->info = FIELD_PREP(MT_TXD_INFO_QSEL, qsel) |
 			MT_TXD_INFO_80211;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index 3a28a8cc1338..a2e54a9abf4e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -69,7 +69,6 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 	struct mt76x02_dev *dev = container_of(mdev, struct mt76x02_dev, mt76);
 	int pid, len = tx_info->skb->len, ep = dev->mphy.q_tx[qid]->ep;
 	struct mt76x02_txwi *txwi;
-	bool ampdu = IEEE80211_SKB_CB(tx_info->skb)->flags & IEEE80211_TX_CTL_AMPDU;
 	enum mt76_qsel qsel;
 	u32 flags;
 	int err;
@@ -91,7 +90,7 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 
 	txwi->pktid = pid;
 
-	if ((mt76_is_skb_pktid(pid) && ampdu) || ep == MT_EP_OUT_HCCA)
+	if (ep == MT_EP_OUT_HCCA)
 		qsel = MT_QSEL_MGMT;
 	else
 		qsel = MT_QSEL_EDCA;
-- 
2.56.1

