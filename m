Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951113;
	b=3zbpik4Uyt3Eta2/ghgNUXDcd+ZKXJCj/cESfQFbS5694KYPT/3/kPf9a5vPmx5U62p4
	 r42MWydA+DvVIZ/KEdhQOvYQ62T0a625veNf2R0MhZJTpOqz+OICaOIjhIhnyEidH26/G
	 ix8eZ1sIIYDLAvHnZk0Q4Ss2D63xgOV3tDmVKf3lHfd3Wil+iIhfrTfAP2rL1WvPIBBfY
	 fSlFLE+lUTe1JbIxLREEqkhB7qrdRxzGcGe8kwJgvbpS2a9fR+/jbInyqezidNVx+pa/R
	 6AtnJUiK0SL2k0LlEWONXu5V22vH6TbPTIctfTxxv2QBiOIrFLJTcNL7UaRY1IoR0Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Yhf9e64Tuuex9+n8fq0/CD0nTXr9WKgLGbUzrZvy2Q=;
	b=A2FXukLOrYDDJfnadknNMTQhCoOXCuA4WvAYK37f3i6zH42Q11WsHoxAUBGSlnEGHy5H
	 ZqqZMwQFllhVvb4+8p/LJUYgMXIzwGehYsJACwHRrOQ4KmYC65S4bZjfyH6h7DKCARm8s
	 On/cECW+QBH+BIGBuH4iXVCv4J9m03G4bwqh82WCuhGn3oQP1cHhfgQ8nqT2me5Eq59Di
	 5GPF4svMJ1BXmyYIqDSS+L6okoecPMyg/BLLNpLsmvei62OESOURX8QKIrqY20pulDsw0
	 ITUZHo5Th1yJaCZGDz5fohORONb6PgwrtRg4A0WdOcvR9AkofnKqKlfgrs00eIs9hCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxdBx4jo;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4773A606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4773A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxdBx4jo
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14634f546so39239a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951113; x=1797555913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Yhf9e64Tuuex9+n8fq0/CD0nTXr9WKgLGbUzrZvy2Q=;
        b=gxdBx4jobZtgwxFMtY4UHA1F+b89EsZn37zXzEf176vycnEHHwF0+rr+w/iSY5MwMd
         hgPjh8UFxPecSl5iIwCKT1MoR9ZYphcHo/Lq7bTzaWz/zuMp+xgEQmlfO77TEaq13/Vn
         NWGNqR7XS1cQEHGjxYKkC+XP4QTDW+TNC+zWjcVMMUDygM8eXWU9GgReQE1ubdvysfti
         8yAuhgTj096Ay9eqEEqzuEmYSA4rDJbGLZkQEMi7xkAlzyIOi0IRBj/NYeRaRrJ1KpKY
         /ReCczKazrLY7fXD8kMG2911IIJcrfKaNs/stCVz0oUIxFAG71rIEQ6Uvhvilh1GbaJ0
         6/Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951113; x=1797555913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Yhf9e64Tuuex9+n8fq0/CD0nTXr9WKgLGbUzrZvy2Q=;
        b=tIY0SDt2qjP7arcdO6RSt2+UoWa3YUSqLZic3feMPFTKsy75gxyt/wXPIUeqmUzTXM
         A8vfhAjfpRnVEV7YX/0/6fTOTzMmlfeJAuYAyOZkdfAdtegVh3rkIXRrFuKo/jTLkCeE
         hMuEyStCS3DMKEb/yC5fZEbXLQZel/oRfyYyU5A0IOmlXXbBrbhkzngqooXYslS1i7Mi
         SRvNO59zDd52/5Z3ljl6Zdp+tiyXLfTqn3vuJkboMS0a383YCp2eJ2vpPx3yuM6HEc02
         8vkjIowv7jFbUOtlrezeWlSvdyZJakGkfwpvXuBN7A0VZhswgbTe70R9JjPBExnils4v
         E5cg==
X-Forwarded-Encrypted: i=1; AL+hErETEARh7MfkjLw2fZdF5wqNntDuZNuyNeRXn3jlQivq6KKlYuycBVpkYeugvHfp2dXeXwockibpP/u2uWY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vxUfiPbPAzRm0bMIEOWvZYNrXpjJP6XUYlCXaaPFFKNRyWUVI
	PzM6+j5E5huuiR3iMmb/HNRAF5p6f18E6LN5CY0PcjZc6zgUs8qzrN+w
X-Gm-Gg: AZFdTZdUyVvRXjJEv8RGr4YMJLwVjw1QrGpOMkCIb6zbCxu9dZXWJMYW6zuOm08HSZl
	8nXausOKiBQmTHq4VnqFAJ3DeLrFrijPIekYJE+6wT1gB2p8P0gaIEFNL3/fqsAeCKAUTNBVs13
	z/KsF1xVuqzwUMsKCwcIkWXVgF41embYkj/RbIs0hexJiIvskDJuiuvcb+XtH4Uo6IYj/KfcBQU
	g9G1vk4FWlYul5AsDNX9vz7mYdf7NxJIX3ndn1uxTL9KZwMV9y81n03rgnaWN74GH448dHwy/BZ
	cki9oxVDjTxr0RWPFg24BrvZtcNLdgqHGE0Xro6hgCrnmfWnZ9miSgu8HmEjVgCcUpbrj+ieuzL
	KedwxU9aT6LIfooycbhGW4IMLCGL07oFRKjemhlDDus963jQS733+cRtEmOImflqULE9HSkz5OH
	ygc2CcIhsmSoiwLgZaY0HkJ+p/H2wvdBmUWML797Y9c87y3v6qy8mjR/b6+n7kriNghr9xlRjh2
	N3HJ2jP5FeTPfGNbL0JcxjhuhjU6StYGzT9YeKNrioYm5Cq08QVgcJBUceQQIJFga9axDZypLjs
	jtO7asp2Xe/Q6UGTXC/jS5yxXGPNzHVQo/iu38hO4fzIaSgO6GkV6gFDPgq0ypO3aSEwbmPGlsz
	krYwvN8qo/kwCnqQPhGso4mB8CO2CwrY6GJO78SARi2LaBkDs71VJb++iglWAXC+QY1IuqvTJaF
	9u6D2sTmBRIfSuoiVU0etvahh+8PnLie5u3DZgqBo=
X-Received: by 2002:a05:6a20:7491:b0:3f9:20d7:984a with SMTP id adf61e73a8af0-41f2ed7c86cmr949626637.13.1796951112482;
        Thu, 10 Dec 2026 17:05:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:12 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 1/8] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Thu, 10 Dec 2026 17:04:58 -0800
Message-ID: <20261211010505.625785-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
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
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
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

