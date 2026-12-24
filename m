Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137824;
	b=mZ7o774ka57EV1mktWzyttMpKZ3Sjs7RBhrGrqOYFdyO3xGLsF9QB5rBsK6IpLCkCqk/
	 GtI7YM8duyVK6vzrcMC4laryGpDb3Dah3jK3nkVqXHtm1NX2UhZXVunQyes58P548i418
	 M2jmEH38jkcYZTROR8xi19lDSjIXB89faLUDMEmFZ003ctUkcayk1iIYvcxKiUZnEMTv2
	 +iqTxAporDFW+VGDqpwzQmVDIkYXqdyfTWSeWjYf4dcYr9GRLswSaqgRzXxHgEwcSgoNv
	 dxZZKXNu4zpVAMLPbHTTyjXdxcVWG3y5baMil2ksXRucnlhMHlIBYXd81Kv+AW9fT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EA/varn2hGjRfd9eGrDxSNiW3WqXvbc+SeCOwbBKmsw=;
	b=EWFemKovorvDfv01W/8DzMTvplJRnUlLBqdAoKdbD4z8PkikIuet9n93WBaqeLxBZayj
	 0vojMFf8MB07RNegFFlqqTifb//RElXlVj9uKNouV4b6CxVVciZpCFMh8pa7zqfV06P3p
	 gS69avYzjq5PV+hKWsWxTHkh2vZs2Lqi7r1mfJK0w+li3FVdH1W/YqjZpBEyt/K8UU91S
	 DSwXUfyTtBhQ/QDZYZxHbKbtD2dhqRgW5ShWEtleDguHa4scMMLoFgMiPAXKd5nlTDV79
	 EHTJxUstu6KTAKHRYzOoxGVWYG6UQn3SCCnLeqtJXGovCjsAGUXsPyrz88v6gxrekNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilEKvC66;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063CD606A327
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 063CD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilEKvC66
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8668acf2465so311177a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137820; x=1798742620; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EA/varn2hGjRfd9eGrDxSNiW3WqXvbc+SeCOwbBKmsw=;
        b=ilEKvC66bRSrI6hIhA9ADLtFY4SgMbx1QmgKPEUd3gofIVWag3wxgUV/K/bKBfu91+
         6yYWDsoqs+tZ14tuz8jYtxzcQ/I8NGAy1Nt0I8cCFYrCnVRuYj+/a0C6LwVgfyOqtIsC
         TzEZHm6k5PEPuCTTGNT2hIP1Q33KU4nc8sLCc/c71wLGusfG5OXNYZUfQNN5NqAGR5ab
         cTJVLaW0CmQFS3g6e95Q53DeYByWS+uMskFKOIbioBZj0DK/3y+XmLuM2qGoElrKDPmo
         YsOqW3N0pRmAw0X+p/1xKk67s7n8wPRlQL33sgJ4E37rO5Ar3719UqnO5MlHLDcY64Qm
         YmPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137820; x=1798742620;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EA/varn2hGjRfd9eGrDxSNiW3WqXvbc+SeCOwbBKmsw=;
        b=Q9jE179m+VecIk0UeJA752uiJdJ8Cx/nJ/NJyTmX9Y41aNggxd1I4C+9i5IfsyiJxa
         8FYY2dX1wLIt6A8GDXdwdvls/XdfKCmUEfPaA1jsnpddaaFdLl/K8PQkI6OQXCn0o1f/
         OhM4Enk4Vw+vF1h5GONwIDBd149g15uPm6IKdxZ0qpAPWKfUMvRJ+92TM56D/37USlZZ
         P2U35ZPkNSH3z7auxLxMzOy/vrFn3bRQLZo462OIidBridtsQ0tavlXGZEe8ar6S50vx
         8IWkHiLl8DBzCBvGLQWEK3BS5m1uKKo1MlB0hKn/d5PeZ+8gimL1EXovOhatHwus+nRP
         aEPw==
X-Forwarded-Encrypted: i=1; AL+hErHjs5N1dUH0J3E6Dfe7kCerBsDSkUsIiqBdP5xxTzFs3V4MMmtRq+hUWNULQFVWSj1Uzl7Mbxpys+peE5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3ce2N1K2G/8Z34CJf/lPBUfL1drhxOZW2VGZ+HmCwmpo6EZlQ
	2qzROlI+8nb7eKPwvXi8Y4g14ETK/x1YVtUzznWjI7YLQoTDT3ZUHcpw
X-Gm-Gg: AZFdTZete9m1HRwOvwaxM6xOdIo08erijdAHxWzAkpHc/bs2J97iBNH/sJSuC4NNTA4
	TXAuq2HGgMKtuvkzcMd/s4iJaGJCvkTzhrXZbUP2BM9B8ESCgSWwUdCYuzuCvKYh2wUJEgQZOML
	EwXplfVDgFS++HkmmGNtIcQhKluugi1/IMWCfWrsIzYZ625wSrka4r3ZNouqRM1EIraSm65FZIf
	XoXSzU74ysoG8HLJiwkuBTCbRr8EpC4QMuheUK9I2G7SaPzQ8/SF4K01w/2UygpETLR9x3kVnjb
	wErw66HQzvYC8ibGQTcHQ7/lkvXWzgC6gbpxih2+3JF+bOeLFBrGV8RmsZ8eHdC4rf7EDBFEY8F
	OMg/6r29od6i3O5EoJVf4OuoRM1m98R30FyHjvyof2jn42+D4M6LwrGMs3Zgdl3VfOH682AHJjD
	JXZQuo8DWgZwX71XZsenwdn1itGXWKrzG1BJo3LuDwMhyP/Z1wcUVxwkCdl3gPledoyKH9dQdi1
	bPH5kGgFmwAOq15fRnSvA9QhrirPXNEHG8rs8R4WXnrpsK16kqdI5bHr0Z6GHYz1Ll4o6n53vVD
	8lQR8fl+40BCaOYRn6H2zLAmmORUVRoyeG1ahjveq/kpdr2YvgF8VdzA
X-Received: by 2002:a05:6830:6782:b0:866:c784:27f7 with SMTP id 46e09a7af769-866c78486b3mr330080a34.7.1798137820032;
        Thu, 24 Dec 2026 10:43:40 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:38 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:33 -0600
Subject: [PATCH v2 1/4] wifi: mt76: sdio: initialize the wait queue for all
 SDIO drivers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-1-1ee107d895d8@gmail.com>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1754;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=9v2pGhJ7+C64meKKn8t5l0vi0wGCSXHI+UsEWHRZFvY=;
 b=i2j/yl9C2RzsnIo9316WCYaz5tI32IqpZS2nzikH5uzQcbhpwtOycnw2fJW3FakSDvgGIvJ1A
 gA3jeJXyVTAA0mEQ4i5X4TXoi0P/wtM1aK5aW7FGVED4134enI8Tk1c
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

mt76s_txrx_worker() wakes up sdio->wait while the chip is suspended, but
only mt7921 initializes that wait queue, so a WoWLAN suspend crashes
mt7663s in __wake_up(). Initialize it in mt76s_init() instead.

Fixes: ca74b9b907f9 ("mt76: mt7921s: add reset support")
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7921/init.c | 2 --
 drivers/net/wireless/mediatek/mt76/sdio.c        | 2 ++
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/init.c b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
index 2a33c8f2a156..0c3d2f13df7f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
@@ -219,8 +219,6 @@ int mt7921_register_device(struct mt792x_dev *dev)
 	mutex_init(&dev->pm.mutex);
 	init_waitqueue_head(&dev->pm.wait);
 	init_waitqueue_head(&dev->wait);
-	if (mt76_is_sdio(&dev->mt76))
-		init_waitqueue_head(&dev->mt76.sdio.wait);
 	spin_lock_init(&dev->pm.txq_lock);
 	INIT_DELAYED_WORK(&dev->mphy.mac_work, mt792x_mac_work);
 	INIT_DELAYED_WORK(&dev->phy.scan_work, mt7921_scan_work);
diff --git a/drivers/net/wireless/mediatek/mt76/sdio.c b/drivers/net/wireless/mediatek/mt76/sdio.c
index 3aab588eb87f..e37f1531ced0 100644
--- a/drivers/net/wireless/mediatek/mt76/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/sdio.c
@@ -656,6 +656,8 @@ int mt76s_init(struct mt76_dev *dev, struct sdio_func *func,
 	u32 host_max_cap;
 	int err;
 
+	init_waitqueue_head(&sdio->wait);
+
 	err = mt76_worker_setup(dev->hw, &sdio->status_worker,
 				mt76s_status_worker, "sdio-status");
 	if (err)

-- 
2.56.1

