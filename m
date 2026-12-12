Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051339;
	b=tYa0wanLzo7UalQMzDTYG6+oPXijrzYOVLDGsyPrNb2PpQfcgLG7cv1J0OiEwS7tXiqg
	 qUcAkHuATlYFDf4rkxbpgfDk/5aHHrjN8mH+a6Z/XotIsJrhrjXpQZ2cgK43tggb66DBz
	 iwWd+1AETlecTIrZNCZJaVw0lCGhRqbyQFyUGQokXaOpLMggGx7IzKAPsphMiSDz5FKye
	 aQrNBZYF2n125PYPdwyCYwDsLxLqm3PLVcyGUoy5Ow4ZAfsr0qZWzOMkinpgeRa7QtgDr
	 5W3uzV41cYw2NKq3yjjdSqyQngYtwbnqiC1Enf2kMHAmT4MDb0lzWH//VQTxqq6t7eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=;
	b=tnv7PMm4QskuDIUVfdR8Y4r/AEawFBg7TXGgEEu4qsKG9JcCPnXvRb7sviczOmdJWJuo
	 JrIFHAwVdO9BwVd0Xg15RmzwbH6CB0Tjp/MmK7GsTUEOrKgGyjXv5M5YnT1k9ZixanCsq
	 6ALLFJKWC6iiJynv7d8ck/kua23bP8yjCKNAOAaw0cVh4PQV1fw428v/sdZvGmFVj5yaZ
	 VbCAQrhzd3uhKUlhZuidlBmGw4Q6jooEVpDIt9W21UHDa/oke+FhC5JwOwPsGw3koPewH
	 GyC0x3+LWiCxU0wBCPn7jv2P/2O4lbZyftT6h8iJ93tW1ej3p9C72vKJMGV2n34PjKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aP2LTyMq;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7DB606A338
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7DB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aP2LTyMq
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0481b35c9so9083345ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051338; x=1797656138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=;
        b=aP2LTyMq9ohIgeqiZ6xTr3g56blmAXNGdFQk6B3FIahEy8enTXphJjHV7LudztRikt
         oNaddU66NsTp1T0ravRoGhA/yzXF1VkWmL2mIot83ONmULbFdnIlZCfN/hm6ww++WJs8
         tO/pGOYLBTM4ptSEWyfiDZxxynbknTVze8HPq9337h0OhhbtoKqNPra+21qY75VTUV6M
         CeyyEckFHvYCTLI5QzswdDZ+sv7/O3k93NrmfbMzkU+yXgvS4MyqB6I3Uil0VXXZht5P
         MkGmEGY0ekA56HDO165wDRLm+Hw8sU8ZZ5OzAtphD/MgiU7aMDW14zFYsnnGqpvQRVUL
         FZ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051338; x=1797656138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=;
        b=YJOhcbrgcO6p8Wj6npxt+YdtqJqYsaPgOw6extrQ/bHT2zQ6PoEFGisA/ikzS/ShxV
         LcdYNML1FetqdRoR7osDQpVP32vx2NQMR9qufH0lUeCT3hgJZOcwodUMdQKOjt53QWoy
         n6sbsSwo+s+4XEazzmbQvicA0Xjb8bTI1vBJGt37D9pLa2FrPofyQIC88iAxtnsPEriY
         6ztuMdHbXo7Stznz6Gtv56N6tQmFeHJIYODLdpJCUdONljqtDzm/N6EDzKUBbF4Q486Y
         ANFSouvGNZYGjrPDc0KUA0b4i6QrCxc7jeUpkQi/tZiR2bIXY5cC1FMZQeUVAPgSSV6m
         1yqA==
X-Forwarded-Encrypted: i=1; AL+hErEJ5CXKIl5qwhDGoGYm26nVztlkUOkIjur2n+ivzarL3EObRF0oVmAfAsHCJEPPYM5AgA8X45we4q1B+yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHalFkFKRSd9kSjai3PDHNwxz5fpksfDYAgTi6hGhAR6OeRIKLs
	iupqbvd8SyrGZXpUEaKQbej7gJ8oVz1gQ6/W1DlztTxotoYs07VG2kmduO4Yew==
X-Gm-Gg: AZFdTZfNAfQtdpHm0oHJH8QC8HoXmQPtDgN5F+ENkM3Fng/OAi5clb2JSSJU7Vixhcf
	xxn/dAPY5dvIwWr0G29aXY7L/Vt8bgji44Ju2GpLuClQgxx7brrU3dxu8cy4MZaLBp9ZwLN9byi
	vBYanCF4rMzv/rCZgvjqtQvIqI1pipFtvgcx8myQxPu10SZoKH+D5gfNx909j3jDfV7aUvhadCf
	BsUvl6aaMcoP1LE+XnrnC5S0//Z0AY+89fWNGSSSFlGDOeE+sKUplBf3dukJ9CNZdcQDe+WdrkG
	rpO2fT81wiiBmdeO8vJ5Tg7r+/ORpu+e8CWIlGAGIZBqK87ARZ8EiNtu5rl7anm/2/tXlFL9b8D
	5clDT2XGMnQhP9N5bpbgwNWSc/Ov7DUhGn7EkvMyfHIjVLb6Ck2qXwpATEYVVueQNZX9e8UrOUg
	eVcxRMps5xCq3tK5M2018J2xC6XXNoYU5jY4locDPxfYvTTwcy698T9ZL9ngXp3EAifGpfc3Lx+
	tUC96idQ/c+Iu7nBJGaY+81LjIaJ68/vhmv15X44b6svZTCYTdaQE6s9LPJlsyNJCYSu+TJcBMj
	VEqVvr64eFnYm8Q+R4jxnO30Fnh9oJ5T8zO76zB80WI8syBuBUuiAeV75B4TpMLnW8lTlRQfmUt
	T9vdjvl7vPMULyUqqoz4/5tKoyeYuR2NxiqnJJD2LBgm22kWGCawsb42xQqeFuHeHeK7X71RNys
	08p0QTvCp5QJltM27ldw7qhL1hwfyTJVb5oNqT5qF2o6PObWAkmDMqeu1SVwg=
X-Received: by 2002:a17:902:dac4:b0:2e9:7dda:bfce with SMTP id d9443c01a7336-2f49f59736dmr5718155ad.74.1797051338421;
        Fri, 11 Dec 2026 20:55:38 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:37 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 02/10] wifi: mt76: don't let frames with a bad FCS update station state
Date: Fri, 11 Dec 2026 20:55:19 -0800
Message-ID: <20261212045527.1437149-3-rosenp@gmail.com>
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
for them (FIF_FCSFAIL), and mt76_rx_poll_complete() passes them to
mt76_check_sta() like any other frame. Even when the driver doesn't
assign them to a station, mt76_check_sta() looks up the transmitter of
a PS-Poll by its address, so a corrupted frame that looks like a PS-Poll
from an associated station updates its RSSI and inactivity counter, and
in AP mode makes mac80211 release a buffered frame to it. Frames whose
corrupted receiver address matches the device's also count as BSS
airtime.

None of the contents of such a frame can be trusted. Return early from
mt76_check_sta() for them.

Tested with an MT7612U (mt76x2u) AP, a BCM4331 station and a monitor
interface on the AP that asks for frames with a bad FCS, under iperf3
for 30 s each way. Before, all of the 24227 bad-FCS frames went through
the BSS airtime accounting, 2 through the PS-Poll station lookup, and
1431 of 14936 received A-MPDUs were not charged to the station, because
a subframe with a bad FCS came first. After, none of the 23177 bad-FCS
frames got past the new check, every A-MPDU was charged to the station,
and the monitor interface still received all of them.

Fixes: d71ef28636e4 ("mt76: implement AP_LINK_PS")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mac80211.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index 92e29c089b99..e7c82cb12b5f 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -1485,6 +1485,14 @@ mt76_check_sta(struct mt76_dev *dev, struct sk_buff *skb)
 	int signal;
 	bool ps;
 
+	/*
+	 * Frames with a bad FCS are only received for monitor interfaces,
+	 * and none of their addresses can be trusted: don't let them
+	 * update the state of a station or the BSS airtime.
+	 */
+	if (status->flag & RX_FLAG_FAILED_FCS_CRC)
+		return;
+
 	hw = mt76_phy_hw(dev, status->phy_idx);
 	if (ieee80211_is_pspoll(hdr->frame_control) && !wcid &&
 	    !(status->flag & RX_FLAG_8023)) {
-- 
2.56.1

