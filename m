Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051350;
	b=CYoqTZEyZ+N1yDbA5WxPPzX6qVUAJ7Ch1xM8z2PfW9HCYV6yuQg4G/iaLf7xUMj1k5bY
	 3ZQHVeO/EcjO9EoB4E3VG6Kkv3DNGn8uFMx9Jxtd4Hx1XqYWAZk+zH6ViCUs1V7w9tBZO
	 uKF7bMpG9myhR+7UKsUtWCsJyLpn46AD8s9XgEgE4HKNdoV0+FfhpkG0TGc8RfhO7LIbV
	 jJFBXwbJxtaT7fHEQbjWhcXVz+TOSPYYEg7vtvUBfPy7FM4yNFO+vPDEwbkvKAnf242KD
	 xoF34Ob5U/P7bToID6Sxz8L5eoiDn35+gxH+gq8cv2RPkEINeR75Cvd9Ip31cbqpUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=;
	b=bRKqSPigx3IBtc4qlshrDGUHwrvj7LCdPREYRXGgkcaHKsc5QHnlPV6PED6csg9Dhn40
	 w1CGFKNa0xzWoL2yQkqo+R77F2dXisagQJxwbNZ2VXzYbLDv5E/YpiJmdJn78fWqbXVTU
	 puum2w1Ratg9GwA+jxwPeg7MjZEIHXlP5cdkOb7rs50f0yM57yx/RcmKg2b9Fkp+H40Cq
	 8uorT5vOxcJF8Q96jGNEM0gIxYtE9+JEzRXlJdNg/R35xXU9v8JsnJxhWwwK4qvXr1FSd
	 WH3zgmyraT183+X5nu1sAt5ZsOTvqSB3tDn2iZ93GbC2LXm4spQsTXnMrCHivp9/adQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nWXO5ELx;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A5960A261C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A5960A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nWXO5ELx
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f47a869962so6694005ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051349; x=1797656149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=;
        b=nWXO5ELxiN+VGD3NoFFCimPxkNPnKnV5aFHsIm4JbD0roABVr7BPt6sN1s32hIsxWy
         Oh/dj+pq8dV9QXhinUQ5A3eHjCWKROOjELm4unuVPX+S0gbTIdmnFWrXDANuZwdw5kmq
         3IO65GBSjEBVmwwKN0AyHV3mSGn2/i+4kiZYllQbApOOWoKmCBxT3wzpaJSzEAhlHhkr
         wRRg4noEOr9xmvIE6tca5NgJT4KPDZCY7NcmbWy8dJuYSNPLk1DTqgO0ZpbsMkHTxzBA
         MohwaePcryYbmSsvvrxNTaWkVdSyBi2C18//LFcyINHR59p/y0yMP04eM1IChPam6c//
         u/hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051349; x=1797656149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=;
        b=yFcHgSaW+WrAznS4B6egZLoLMWnNCxDNiS22aX26n1SSntH6PP64awAj85ZvvNJhR3
         79W0SFZLdPiHkRBflapy8KfhbGN/PbrPFBfd5zwT+hd5eYFoBBHdTu/w8ZK5g1NE/q8z
         PTGyQEanK4oVqdk0q+vL8EtC7eYC2m+2/7Ph6qyYdQGrwzuB8Tx3it5aFl3qB0YoS1sQ
         HxPW8H48CyGjuuFbnt034xgjfrMqm9UjQtRGKwbz8UukOHzMaG5ixV8Zkn9imA/u8YG2
         ESqm60HHTKIxCFwBWJaHtveeyhc2OsO7SORHIJH8w/xpUMeT+nI2H/mNRW1HWTImDhOA
         Yrsw==
X-Forwarded-Encrypted: i=1; AL+hErEwwX9i67oKx6LgYz8WM4TjSqBrD9ibxgGLcf2rs0XTYLmgDldDPtAltR7loOdc+rUJGXPU4whHKd431+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgBDuQSaDVNtpu72aEa/qS4CCuI+bjh8kT+DPazx2ByWUe/wPW
	5Z7JKAPoBYKN3GcXpsYJRPBwxyfZ6LkJvzl9YYrrv3jRETBmLi7Bu9wg
X-Gm-Gg: AZFdTZfWuNg2pNxG8MdyOMnxN1eZZnnTGit424uC95hkockpUoOSBd+9NZu3NjREC+V
	ZYI5bGynw0GH1zfHxB9UHyTJfKwzJq6+ZOJbfRTXWyVKk5AM6YDTNV6ttz9KUaIgz/FU8qfvDTr
	it3e3ZIsw23xWlTNx2DciKjqzupzX3WzOy4GnsBWz2kSMxQuRNE+eVgiL4ABmpkmSeISCwmoaeS
	neA2Qxga6Y3WBotLWnLlto7LH6taotNmCbwMRvykm7DXhZTNkqo2JxDP/vNP7lR6RaT2K+V5paa
	1GWrzp8vz9RFH30IMYbr+y7KkQEZClcRsFvKzEEVBU5JJmaSE6lDxzBcBGTsZbpo1ncoKMANwO+
	rk1zcc8AWh/oaBehMiEY3m7K7TQ9Ml2ESsWHG40yxAejfXVxhPdWoZtvfQfivZTkMJWMKmj3KqD
	ICx41af7mS5gAfHbPTmJTzjhHcwjtvHJ9RVsqVcX+b7GGiXQQcJXWi8S9CbzNSLbMCRicbohxj1
	MJwy3woXGqm1fER0EBcAaKZBLYb+VYTpQMQV1KVDF3Pn/cStk+1fxurj/WT3h0c84szBsCrtkRi
	bt2xazfdCw+kJG1LGGsN3L0EB8Qhn4/J/s7lt4Ez7uz5ZxV9bGH/2JWvm7O4qJq1hbVZpVBoiAj
	HByMBGflMzGvF7vcaXLleD3mp5/7NC5mZqGYaRIl+U4W8A0tz6NU50CeNeEom3mwCrlNM8vBbOy
	AayqlUDA8FCigF3QlEZFn/vXJCGdT6II+TbvhclOmM60/iXmGUDcat/lyyXX0=
X-Received: by 2002:a17:903:3890:b0:2f4:659:860c with SMTP id d9443c01a7336-2f4a92993f7mr101715ad.12.1797051349189;
        Fri, 11 Dec 2026 20:55:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:48 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 10/10] wifi: mt76: mt76x02: do not send a CCMP PN of 0
Date: Fri, 11 Dec 2026 20:55:27 -0800
Message-ID: <20261212045527.1437149-11-rosenp@gmail.com>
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

mt76x02_mac_wcid_set_key() seeds the WCID's hardware IV with the key's
tx_pn, which is 0 for a new key. The hardware sends the IV it holds and
increments it afterwards, so the first frame encrypted in hardware with
a new key carries PN 0. A PN starts at 1, and a receiver that checks it
drops PN 0 as a replay: mac80211 counts it as RX_DROP_U_REPLAY. The
first unicast frame from an MT7612U AP after each association is lost,
usually an ARP reply or the frame that answers one, and the station
waits a second for the ARP retry. The software IV path takes
atomic64_inc_return() and starts at 1 already.

Seed the hardware with the PN after tx_pn. A restart, which reads the
hardware IV back into tx_pn first, now skips one PN.

Tested with an MT7612U (mt76x2u) AP and a BCM4331 station, WPA2-PSK on
channel 36: the first ping after association was lost or a second late
in 8 of 8 reconnects before and answered at once in 6 of 6 after, and
the AP's first unicast CCMP frame carries PN 1. WPA2, PMF, SAE and PTK
and GTK rekeys pass with the MT7612U as AP and as station.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x02_mac.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index de6c7be49ef1..63210b4f2f63 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -123,7 +123,8 @@ int mt76x02_mac_wcid_set_key(struct mt76x02_dev *dev, u8 idx,
 		mt76_rmw_field(dev, MT_WCID_ATTR(idx), MT_WCID_ATTR_PAIRWISE,
 			       !!(key->flags & IEEE80211_KEY_FLAG_PAIRWISE));
 
-		pn = atomic64_read(&key->tx_pn);
+		/* The hardware sends the IV it holds and then increments it */
+		pn = atomic64_read(&key->tx_pn) + 1;
 
 		iv_data[3] = key->keyidx << 6;
 		if (cipher >= MT76X02_CIPHER_TKIP) {
-- 
2.56.1

