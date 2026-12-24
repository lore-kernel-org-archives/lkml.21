Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137826;
	b=2gk5P/qcGDFc58UHmi/Qp0gHo1qmG9trdWo0CyZEGeE+q8EW61fdxSgPtB2lVZ7eaffH
	 wbU/YNMxzUjWHBZLZ8oEYL6usNGWWiLgyp/Vpc6c7W4HrQJSGxo1XCdh6OtbU/2QlTa15
	 wa7tFakHM54n96BDz+AJ040fotBt2hTTy15hVtZw1X1Q6+p6GZfijZxX9UaBd2HuUkDI1
	 DLWqzLSJcG+G5REjbrKgOpd8z+DvxHybjtKYeJpl+4MsBqf7XQhCOwm+jfC9Ou9l3t78k
	 y1Z9XWTjC2A2HeWWp8RbVQ4A5cjh9iNYgYgv97QYBoZlnxK5su1vLqLizvrjVgU+C9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iw9QtHADjtkFGawzTmBraZwDM4a752yML0I1nNVZjlM=;
	b=OqQ86/nzFXcgHlQ6sUMpImv6RoNqNW1Sxss54MRWmm0aSDn2s8XxEf0GJabU2QGkujmI
	 d94hl60FVAiNw78Ny/oJ4zATQYee/15BeEGUssG4TrpqGnk0KSPo08YEHCMC+fG/TmsEn
	 BohD+EKo6qbu9l0IXJ3V0hDxu2e/BGlviIbJ+4FlDVDj86McOfzQmMZCiwbfKNdTJjD05
	 80DmKr9fMDCbmXdDDvcvVhMO3pTB1LHt2q9jwFWzAWHqDzcNSIsdSpe9uHFPTo3SzaCPZ
	 1MfOB8pJJapJ7b44x0dXeWt9iE5psMyzRN3Z/XUfqmIvD7Yghz9It0Zt0Jp2P/G3AiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSNwNqS4;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B924D606A699
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B924D606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSNwNqS4
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-86628f432easo1225724a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137824; x=1798742624; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iw9QtHADjtkFGawzTmBraZwDM4a752yML0I1nNVZjlM=;
        b=QSNwNqS4+n9OubNzhhxWi23/oww4VItwJ7Lnb8mAl0XRoQC3PMKYHFspt7mi0q2I7R
         vLkQzVmZoaJE61jzHyHzsHN/T9fRH46He3EdTzmeJTe06hXzKIQfHi5AmtIHytX0/Kv/
         n05VVKmxH/blsz6zdO/zg3BR+xuzxHsN+oN07H5/R/euWasxSxwrU5QEUk1Qb6a9ykXZ
         xF06rmwJ6e6tINt5V7had++GxK+lzsdezEG+Nc8bn7vppIshUVJgMhBH+DK9NDJrXLlf
         s/HLkgCkPPKJVndBjJXaLV67n6bWCD6loxbOI48n7kLd9HXGiJB9Xr9ziQKVi4Lez+b0
         WEyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137824; x=1798742624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iw9QtHADjtkFGawzTmBraZwDM4a752yML0I1nNVZjlM=;
        b=sYLn5egvTpkmeJ+aWcQocH3gCA41G0Qf58KnT208bENH6edxwTJqWnsWU+5Nh1U3FV
         PfSMMgMEdHTpYqAnW/d6x5nJxCzFju0zNIttrxfCJNR3poibSH3X07XTz8rZfCgYiKn0
         745XWGfsEawAuqWlSGQtRRdijnVkAv+0ZpkOjfjHoG2qdDYDM8QMPw5yWeEAQeglgGaW
         PzSyw8IDOlBtfZOSLdr+AVbWzswuArd27WO3Zm2Y9cXk0AU/MPPhB8STZPn5ywki9BvZ
         cBDMI6x+BRccQV3yKgwwwXEA8ew43CpAVPo6EP9QbdiS/6YyEvSYL3uKedJqxdTorP7Z
         sxvw==
X-Forwarded-Encrypted: i=1; AL+hErG+pmwF/x04pqzKxB1ohBROq1YHECuh8M5/oyUyrP13JKFlqqwSUQWBMOkSVAnyA0m4p+CfGcF4i24kDdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcs/BlbpkTqUzLh+sJZ5UKYO8W8UO98TyOHi7Rqf7X/RkVkbS0
	4iLMugRZB6w5Yuzp2hCsAIoLoA1N/7tSp1u6ZZ/1bT4RPCNqy4dWoiGvkCpCXD4uBkS7mQ==
X-Gm-Gg: AZFdTZewumOUlsdoXeDdkmzk6ZFhpavatvRD9ljDwzjQ/nCiewcs35UZWA2W0u/vxwo
	KblNhspkc+3YDQ95gLtvz8dFOkl6+6j4lF5eR0pIm7465EZFo1pedDbuSNBhln1PP+zQgb1bmLY
	yn9SV/ucwaBGCfdHxoa4CxBfnrfStKW+WseuQntqhRcAPefYKzfQOejXTRelWIICWs1EwxpLxiH
	mwlRnaO4p/k2+xHST5aEAsyhESKget48smapq8iJFpxZ5H6CJQnLgYWHIN0nXXnqWpvbEqTw6br
	Whp8XNXzYEWjkr8pXwxH+jBMJ8PGeCGor+Irnv6LeLzU31C8c/mLo6RJpgO2at9Jy97EQ7nbcYj
	rEv4yNZwxOHbcWmPYfnkkpU0iEnRQtx8d+wgc/fFc0uAzETFcxXK/HHsB7c6I1KG2YwgcBF1ssB
	0JmYL1xJ7orUAY/tB1aFK43ed1PpuJ4xEsAbiLJ2hT+bG51KeQ2VOqUltIrp0z2y6wqSIacQaRS
	8rmqmTfvsaKqoYaiEX749YiDikKAyYFvVFqDpgDGMRi1aQkW4l5w01EdAc4/pi80tOC+AtJZ4bq
	Y+3umv6WVVkyiShDsiy764+h9D9cU4JTvOt04mAOpLy9QXCro+6ZoLs3uqMwJPDJ1ieHLVBtRSi
	ESg==
X-Received: by 2002:a05:6830:264b:b0:866:7a1a:fd72 with SMTP id 46e09a7af769-86684003509mr8654452a34.11.1798137823779;
        Thu, 24 Dec 2026 10:43:43 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:43 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:35 -0600
Subject: [PATCH v2 3/4] wifi: mt76: mt7615: keep the rate and stats works
 off a suspended chip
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
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-3-1ee107d895d8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=3696;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=3Oad8E4QxNIVFE6Qls51QsKpzYb1VAZ72vHJt5UAix0=;
 b=hoesa6UFI0tvB9m30Sosn0fDt13A5G9fC/qrc1/tlB7H8wbCy1ckszVEa95PdnQsNN+agSYse
 KHhZD7JgqGYAFS+iNt8u6eelnX9ZZbohPPOZXJrsN1LtKGWRS9BMxiy
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

The firmware doesn't answer MCU commands during a WoWLAN suspend, but the
rate work and the SDIO stat worker can still send some. Each waits 20 s
with the driver mutex held, which blocks the resume. Skip both while
suspended, and clear the flag if the suspend or the resume fails, so that
they don't stay off.

Taking the mutex also wakes the chip up, so set pm.suspended on mt7663s
to prevent that, as mt7921s does.

Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/main.c     | 6 +++++-
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c     | 4 ++++
 drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c | 6 ++++--
 3 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index b79de84b80d5..afda931fe945 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1289,8 +1289,11 @@ static int mt7615_suspend(struct ieee80211_hw *hw,
 					    mt76_connac_mcu_set_suspend_iter,
 					    phy->mt76);
 
-	if (!mt7615_dev_running(dev))
+	if (!mt7615_dev_running(dev)) {
 		err = mt76_connac_mcu_set_hif_suspend(&dev->mt76, true, true);
+		if (err < 0)
+			clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
+	}
 
 	mt7615_mutex_release(dev);
 
@@ -1323,6 +1326,7 @@ static int mt7615_resume(struct ieee80211_hw *hw)
 
 		err = mt76_connac_mcu_set_hif_suspend(&dev->mt76, false, true);
 		if (err < 0) {
+			clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
 			mt7615_mutex_release(dev);
 			return err;
 		}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index c4806723892f..e5708a66af76 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -201,6 +201,8 @@ static int mt7663s_suspend(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	mdev->pm.suspended = true;
+
 	/* The TX worker would take the chip back from the firmware. */
 	mt76_worker_disable(&mdev->mt76.tx_worker);
 
@@ -230,6 +232,7 @@ static int mt7663s_suspend(struct device *dev)
 
 restore_tx_worker:
 	mt76_worker_enable(&mdev->mt76.tx_worker);
+	mdev->pm.suspended = false;
 
 	return err;
 }
@@ -246,6 +249,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
+	mdev->pm.suspended = false;
 	if (err)
 		return err;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
index 9525d8062b44..7187535e2686 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
@@ -146,7 +146,8 @@ static void mt7663_usb_sdio_rate_work(struct work_struct *work)
 		list_del(&wrd->node);
 
 		mt7615_mutex_acquire(dev);
-		mt7663_usb_sdio_set_rates(dev, wrd);
+		if (!test_bit(MT76_STATE_SUSPEND, &dev->mphy.state))
+			mt7663_usb_sdio_set_rates(dev, wrd);
 		mt7615_mutex_release(dev);
 
 		kfree(wrd);
@@ -158,7 +159,8 @@ bool mt7663_usb_sdio_tx_status_data(struct mt76_dev *mdev, u8 *update)
 	struct mt7615_dev *dev = container_of(mdev, struct mt7615_dev, mt76);
 
 	mt7615_mutex_acquire(dev);
-	mt7615_mac_sta_poll(dev);
+	if (!test_bit(MT76_STATE_SUSPEND, &dev->mphy.state))
+		mt7615_mac_sta_poll(dev);
 	mt7615_mutex_release(dev);
 
 	return false;

-- 
2.56.1

