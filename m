Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137826;
	b=Vfzatnc96BIbpl/M7PS4Ewa+/y4cMWf+hZ46hFo6n8cJz5EUm4l5ouv/VMgHhj/qNYCQ
	 +vLhjVpFiFzDLfQJCxNwUvtITlbPSb/JLsaIWgPVkE2JER+KZz8vYS+4vICiqt/PyVtOX
	 /VS/fJgB/skgIxd54vSSAXwePdH7SO+fCgo1K5cDnmMXtq1/ONtFH2kd2RIL/xx9Bz33Q
	 1erBlnA7aBkn2RZujQcPlt25tn6p5H9NLQ/ssDZjJaCWEB+rhVoNDbAen3/+U+S0QWZBM
	 BuNnvlXLV2fIjpONE6yK0vhpB3EPQ7rJ93jwuQ5uImzuYqdMQTqOEuY4/i0arwcX+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=;
	b=r3/ehK3KIoMwbw8X9fBaooit1k/M91WhuxravbrWQkl1JFsBBFMW0Ddez7NunYyjYTpD
	 Tzw5ZEehLbqbj3qXpscI2FUQ3vQBDf/4ZONjkMdCFQi9Nb2gtWXNc9HEo+/19D16UFsS9
	 Odc/ZLungw1OgsJlyrrhPSL8SxlJHy8d7iSLKS6s6A4adXpu318kMdZCSwbLvYDRqx62S
	 VEtDoDnKcblYkr2Cb355AzyBQEVSfTbyy0F3PLFNyRWyqygBJM25eDoUbG/AammY5n7KY
	 ckqd5FCiYLQH/rN5fGTCSKYpB917/p9nwBjWk2K52/Olakjaw1CoMGzEqtTxzsG4kuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Id1zm8Pa;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A774606A6A1
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A774606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Id1zm8Pa
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8654beabcaaso1490631a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137822; x=1798742622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=;
        b=Id1zm8Pa/NNPFwwrCvPhWgytqWojXYVEmgO+/9hSSa7ADNKfHnMh+wALnl4Cdjva20
         cUY0cv22RvcPjzJ92K08xyc3g/WHGZ9mgXKLAcdrfQ8RN+6d/xB6ujP/R1+uDxxbmSgv
         a8CU3OMhgLlk29olfljem1Nep6bdEeE4O7uFCN5H65pNVgmL0wb2a7ngUm5kpyjeCuXr
         /9UjWcgqoDA5H9iQ3QvSv7Au/9mTUPy7xLNyAe+o2dCQf+Qi6ad3J3Pk40ZOiUq3ro5o
         rwFOPg4LyaVeNJWuzSc+soct/69xJJNn3SK8qM6T4rIyg3D8uYwYSd0Rlai5zmQ9CNMa
         ns/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137822; x=1798742622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=;
        b=F8b+gySymI9rLnRWzVVt+rl8CKQa/2NQkwoGUyMsuUg/DKc/ztvDcyIie3fixWX7zz
         m8wvIlRH/6Gkf5VKO4YfvZEyCG2icIzjeHtDOng91Q9yXlRBiXJ4UBDFT/6rsKh7goJ0
         ghT/0ecJyprX1fDyKpCfP7QXmFvtqe/KvAwwi2azttICj4UAY1gSxIamCqvjPgYNP6No
         DlMLmYV25zq3xqyxiLlzi2IpenGq+bi/nU1hDTL8DYQaN7jGHGP+4EPaXZyHlTA1pe5+
         kmSDH3OFUgjnn/5RELR+MEWuv3AkvdrrriaksmQ/SZyjLNleRuwkoXYOGo8iiY0lRruV
         gBGw==
X-Forwarded-Encrypted: i=1; AL+hErEVQ/jAL7nRAs7u7xgHghvDvn0WfQnQz4LLk2/P/x8SoXYmPmqD95GTe+7IjoZmvYzlwEe43I8qKPBiNsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUJd5Z25rNz8slcyKatWM6lc32k1+F1bCMja9g0THRRXiV4rD5
	DRTZ4w/LvXVcMgPMleuS6Y2Tk5BaVLWAcSZs1eEV/N+PfIH3OEK2SdFO
X-Gm-Gg: AZFdTZfg5Um5r/ymnhppBv3KzqqF9RyQ7UbftXsSBoDH3kIdXw+7JeVWkErCc9yWSFY
	hMAq1p5iYZ87f0SxfpnzPDotin7ZEOhNlO3vRyG3ZjL/kRfYKNw2npcyvOv99x8gqsmfzHYptaP
	l//IixnOa9m5/dJ9+UYL+xIXW+6jZ6GQtJlgJ25IYfAQsZXLs7k9i8LTEIQXMUIGqdUT3u34RCy
	pEewoSHNhho0gk9d3LJCWTLgclw1uy4ozLH5BxFWYagOD/Nk7NU+SeWp+hQmR5g3x+56K/YgGmr
	DkGreZJvwZho8VukQMWffSee2qpvneNB6kSf83Jcdq+bRfm71LMCMLdAabIHzHYnMxgGHeoMX9a
	wBuIRwePDR5dmA/yS0K9DU2ScxCSjpzz+FrmuDYfqvF8MbUXMEPg8oE6ImRh5HCg2A5BdZD2/w6
	4JCuTU/d+PCXok3YRuLzqfOHmFl5NkmBeDX8If7e2aua5QI03XsfVZN1urFeWXHmsRvhzfGKcYU
	8cos8KiqPopcqUrNpnGWsgRs/m6ZbAsDYco6ImlRK6PEhbxM6BjUVlQ9tm6ERm0z74mHF9nK5EU
	yR7wTYia2x51M9KhmzRCwCueI6qh7qi6hPwMIZrTeBNpOk4Z17futUPi
X-Received: by 2002:a05:6830:25c2:b0:866:1217:169c with SMTP id 46e09a7af769-8668402647dmr8367697a34.5.1798137822263;
        Thu, 24 Dec 2026 10:43:42 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:41 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:34 -0600
Subject: [PATCH v2 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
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
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-2-1ee107d895d8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=2164;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=CS0E25tj0qZPEjtbXNIhf0HA6BHkeBLTZ7Q31PhuuZg=;
 b=1MDA1TJak5wuaaMsDsnTXvH/BVx5b8Lc4MX9CptTZVlnzmZopC6/NGUkxBa5xmkls/mwOJN7h
 64QRvCiIAY/B0zdGTt+T0x4Eky6ANTOJQYLutTiQ4w9hSxFO1Cpt5sy
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

During a WoWLAN suspend the TX worker keeps running and takes the chip
back from the firmware. Every MCU command in mt7615_resume() then times
out after 20 s, and the resume hangs. Park the worker across suspend, as
the mt7615 PCIe driver does.

Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index 51cfd5951cc5..c4806723892f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -201,20 +201,21 @@ static int mt7663s_suspend(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	/* The TX worker would take the chip back from the firmware. */
+	mt76_worker_disable(&mdev->mt76.tx_worker);
+
 	if (!test_bit(MT76_STATE_SUSPEND, &mdev->mphy.state) &&
 	    mt7615_firmware_offload(mdev)) {
-		int err;
-
 		err = mt76_connac_mcu_set_hif_suspend(&mdev->mt76, true, true);
 		if (err < 0)
-			return err;
+			goto restore_tx_worker;
 	}
 
 	sdio_set_host_pm_flags(func, MMC_PM_KEEP_POWER);
 
 	err = mt7615_mcu_set_fw_ctrl(mdev);
 	if (err)
-		return err;
+		goto restore_tx_worker;
 
 	mt76_worker_disable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_disable(&mdev->mt76.sdio.status_worker);
@@ -226,6 +227,11 @@ static int mt7663s_suspend(struct device *dev)
 	mt76_tx_status_check(&mdev->mt76, true);
 
 	return 0;
+
+restore_tx_worker:
+	mt76_worker_enable(&mdev->mt76.tx_worker);
+
+	return err;
 }
 
 static int mt7663s_resume(struct device *dev)
@@ -234,6 +240,7 @@ static int mt7663s_resume(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	mt76_worker_enable(&mdev->mt76.tx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);

-- 
2.56.1

