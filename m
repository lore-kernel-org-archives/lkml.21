Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658209;
	b=oxWs9eQrLEjRM+qHfTmP9aDsfOqI/T7zRRlXjQiX13nUjykyW5Dnhi/bNywhXTgefJdy
	 3ODO+Mh0sU7VT6a/vAYuqm3PwYJNHxNmgN+pXjgJnYmn9ZARSBb1kf0BGIFfwtWyS5ics
	 A4JJnO7zhyqHmC7e1bSfy6d8IhMoofVaRf08zKe6so1C6sIHzY/ty1QtdP6ZblMKabYRD
	 0UkwWOcYMHPpPcUoeQySbY2k9ISy18hSgJzS1g5jlS2PXP76s4MeTf1xK8fP89mMwOCUQ
	 SR4TvkVZfcGJiu9R/Buvz3hyhG8pKJPC44qsdX0tFZBC5McNBfEknx+zwaNQlF9JqNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=;
	b=2nWB82nlTHR8zcGEzkMKsNr2j0mBHjoox/4ga+w4Tq1R5CvqpMGtgez3LlROBv6wImn3
	 8Bs8PMIC8ryVoHEgumhZ2lOxy4cbQT0cTRdYdFTXfHb72nl4Qt/FTZYMeY3X2Vp3gV6eZ
	 ksrBXBxMkFwEJc0egLlCqh1h/Ihxhq9VSTKnESPX9wS4wo+3bu7OjDoNyCIpF+Znf/hY7
	 rcReRGTSIRObsD7qwYFb5Kga7x4HhEaYzNYP/FW80DoN5FFeAl/v/3vLCajdjp5Bs7HWH
	 FfUXBuapxx3bqxsDJRTvqbVJ91+4PZjh7+wTCoxkeW0Lr2eNAVMVR8Plx81D73NjuzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whoGirXx;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FDE606A688
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FDE606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whoGirXx
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-8651b609064so1078142a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658208; x=1798263008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=;
        b=whoGirXxz9EQVnWN/vwDfKKCHddrtUpsImtknH1E3hZU1d62K+PriaDWbfNEXUkRVx
         vcXZQVCY7IzGNyiQkSqKRMw3oHe1tDgdhnbg/ln5BRwMRogqy8t+n0tHq+cbMaT9AKBm
         NPnCtWe78x2BBIdi2g+R5ZL79WYnxURG1CiSpVD9rKEYylx2qspNJkpTnI/73mh1OG8j
         myY0x9mUWtglQXBk6fBCRtQJItzoVUX7+N09HAMuZP5RZRApHA1Is/MYi0CFMMEhXR6s
         tWzqZZR1aeIEUtgdedlUyfIBJwcVsxtVxeJJR2E+f9MHGuRfxeKv06DZ/hlh6BcVLvUe
         LYpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658208; x=1798263008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=;
        b=MlZA7RugLoY2d0yv+QgLqDbgaonn1IRv7kMo43pL1VJuFAGSicS7UBKe688E0fuCV/
         SKy9dGll86K7e7KKXx1ltY8o0lO+Tc55+wKrHH1DtxP71Y80SwIj1me2VR+yE/Wyc13x
         lau6XIYMKWAV3ghLZ8dq0L9hPFVKgtl8ORXh+CxRQ89arZid71gNwws+rvx+oRh3C4U1
         fcKhTre97rcRc2ETYhQsKvygB54JuLTkEtvvUQtru0OH0Av2h3GGPHsQD5yriUMXVGZi
         5xpflA/fFrhCczISZGDj4FG9Ywn6jf9RzKt/lgZQB3VWNxn9PYWeK6IPbDbxaI2DJklJ
         CQ1Q==
X-Forwarded-Encrypted: i=1; AL+hErFB+PuJba+m0sjrUp/G6aAH4Zmm9XgBIFnx03E0ZC4T+rVFt8AOGa52d3z8fYGrRgBC9qobrflqNWSQ9N0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/a7ikvMhvQaUFdwE9h2e9KLSfaUpGgLedM+LyiAJxYhXYzd8n
	tj0Gwu5dgnf0yObOMY5kqVUwI/vevCVpsZ94BZ83ImWLXxRUfGl1ctoL
X-Gm-Gg: AZFdTZdrv9Dm9E1UW+kBlV3tE571ZSmknC8YGVPfNc1bT5BBREVHdU82/3Z08gtxGpO
	d4myersBeZjrZMkpqZ+Fkfflb1MIC8dhQVHnW3CANq4pcZRlXvWu+kBW2W+PZqNwGZBHrNEXHne
	OqC1I01ODHAGiS7aOh6qb508eyJyFkQt+TbppWnPbuNtaIW805NVJWVfql7jEcSyKvoUmI/JnC5
	byyqnyHGOtFgUozRKhvznM9N7bbw2SJY0C2bp2VEM/9uWHfnyC8p9uYbnrdqeUg1eTMQHZ0J/nU
	sSntlOLzVqlmcAHwnhdWMfrzJ0tiMGLIY1xvtBhejUwemYXfEOiz804FPiZc1pro91koGlkS395
	/lxvHNrx6YML7nCOF89eWe7H3Yxq9OJ99wjqK74+izPSkqNNqy8A9qc/SE9wtZjj3L1FfkE/B9a
	fK7Cv5TqnY8+mCxFwg6pwDTanW5VT+uthVmqQ4pO/ZRfFAZAqL5xt6vqQID12Ub5uDD2QLcU0Fk
	GgUCacdVqyL2VfZru/8jqtgvBHLZFGx8jP0gNws7M5VJQWu4iWNgalRuwrMhVdesH8gT0gbuljE
	HY+0RJf/5IWb4AjYhnORKgjbiEDAmckir8MnSvpNIMWVeA==
X-Received: by 2002:a05:6820:1356:b0:71a:e7ba:8aef with SMTP id 006d021491bc7-72ebd12d446mr398410eaf.13.1797658208576;
        Fri, 18 Dec 2026 21:30:08 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:08 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:29:58 -0600
Subject: [PATCH 2/4] wifi: mt76: mt7663s: park the TX worker across suspend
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
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-2-096e614051a9@gmail.com>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=2062;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=IVZlCbmujJGQqUuAcJaehYMvnLIig3+M9MhUx9M8p3E=;
 b=JttQUdY83oZgcSMvNPEioJyZ3L9x6N2UCRLCJGc8my8opPVdVxc+ky2MyFTEf5Uzzw+oVPc7P
 +42ldA6kbhKAZ8YvIJfSlLkt5iUPuxlvW/z4cD9QucS1Hxd0uzUpZKS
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
index 51cfd5951cc5..3b40c4be089b 100644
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
@@ -239,6 +245,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
+	mt76_worker_enable(&mdev->mt76.tx_worker);
 	if (err)
 		return err;
 

-- 
2.56.1

