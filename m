Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253386;
	b=Wr4SSEMmW2Wia3Gy9F0Ga2AH5dRfxtTkt7A0pmPUBlKN0DDlXesn0P6Kx4GMb1t4hviD
	 Viag5h2mIQmor6mXdN9VJS3TJf063B8kQEhwHIDgjJ+zEnJeWE+dteTPTGN7ce9B5a3a3
	 hNGBUwjvPBZjTwU3dosBBjiwBMMwxKbtOyw8CGiOBH+RTz61t9NTgMQQFCVwTDRbBegtv
	 G1NDc9Vp/U+sP/XU++wWnMk3yGDIBoHLTTUzMJLrgDFEIy7QRYNsy4dw/GPSGp5UynAts
	 kRSSyTMCR12N8duspeRB5W94HeDiBexmYmcBK1r/OZ1qaHixv71vmmdGoeshegI90ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
	b=ad4cOGqd0Tu6zNCsvkwr8XSvHl602reGlLyKDcvWXISupbkNWakOFXZY1y4noch69sop
	 qqu2a+AT181NUed4Rb2+tMzYYXMw4tVBgE64fHGngxgNp6kXQlvrI2Fl66FLMEwXgJI3y
	 k+2SnNK+hNabZkxBO0kAZ8LOxJCm9IkaIoIab90s326sBlaVnFldEWsOFGtJrca540nLp
	 QpiJP7ndfiNOyXkiSciEVJaYYu0v17csY+76kagWEGQNr+OGDFr+kEc8kL78WQ6ACGZMP
	 CstytSWzw2+h4YRBZ0CI2mQ5kYB7eLeAU4JBOXRjh3VtNDhORs5v2cDphVE/xKBAABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZ4IfY2f;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B348606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B348606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZ4IfY2f
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1824113a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253384; x=1797858184; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
        b=KZ4IfY2fX3xfd7Vh5XLoNMlGMvfq+pC27xWXiKw+eVYMozQ4z4c8FyHQOUr2kur5mc
         hvrLe8eq9MqWxCe7fSCQXxjIEmaCEonQlP0WaL5qXNBx2ZUV0kARMUJ39R1NKyzWthQr
         +nUxreJL3NmFvXyfQostox2A9ZW++DMtm3JrVXmVnQE+PclMObALPVquxPm8EvECXdJo
         jB7rF03hVGegPkSCiVWE6ecYA82BWrWsJAv4rpG6Y74Zld9CZ5yp/LxeV84GvqO6kFPC
         nvOuVi2RhyED9ZzDpSX0cABUUE8x1ICt2u/pM8JkYoNOjLxa/pX9pmM2pmqvo8aKaPin
         s0jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253384; x=1797858184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
        b=Ej5pWvJ7RN3A3Hu1vK3MixLWElbjvE/79W1iaLxB1waJ6KhGA/N+0Unv9gvRoSxGsk
         1+cTarHzt3IuNFYZFWTPOWk+IpDmONy5F2vdgfeuO0jYm+kGaW8o/Fg80dyW1eL+3HuS
         kBGcmnzYzn08NkTCZ805/oh/R13crS11pMXc51FLFhRMRGIVyYs6sJd5qPnty/tCCNz7
         euvmUaL42AH0mF2+F71oPO2+ZPrJtfr9NPwdnyVVzJL8fG8hpYopeKZGLFQns3NOt4US
         58t+AMJnoMAehdMtNePvQqNYCWCSFz+nqOspwrda7BJGdBP4DEbsG9CkQ8dbdINn3GBb
         ls+w==
X-Forwarded-Encrypted: i=1; AL+hErH4qPhNi1yn9eihW2tT8JeeLKkMZrwTqTUN1tFV3Gpk4HxyKbYSr5vlcaBAUyA84soHJwJNMzcRqVQJJz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6XeMNmPsq84YHQnNhCjyvg/u4AtipvSrw8nqC5N5Z/3882pfP
	k4NVKswgOmvLoyiMldm8nW/ALyxBRjgm00p2/L9B2TuU/VAdSPDNI5Vb
X-Gm-Gg: AZFdTZfgAlg8mUrlSz/H3VGeg4tOTbmOHd6epXJxCnnAWCdHQMkgTLpe6aM6vd7xJuh
	d/+fTVcdK0iE/NmK7+UioKOULLOxFHzd69bw/n01hhs/igoQ7XygOj6s1sx4d70fBEvkMrh5pAT
	nI5IB84WLi/GXAAHW4kYyuxT+4lu3WMVk9e2EzAleuFY/JelAob3YiztOkmeyCul1SzyHm9ifzd
	ImbyG2mC3d5POct0Bn9jzijyjYKrFubIhKc7gDempJqSv9bf5pOqJ0CuPSqZ97e5e4jgxd5BoLD
	rXN4iDgIDvRAFABdsUkwDVP5x9PzuEn5AaNaQbdeUOxBRSTHsbiC/ibpngbdyg2dLv+vrdUdQoM
	W+rjYkyaCehzgqRBevSoIfxjB+TOF0CEx+P7S6FBJFPTu4BE5ZL7K1K79f/ede2n1ulGamNoHAz
	ZcmS1cvH3r8JJCIZQIDzJBkP+Z/ZlmTxD3q3FHWS2CI/oiCRZ3rdmOFER9Z08ESGmQeervygRak
	GhRup5yQisdHsRZGm4OKrBzewAZxHhrUPdL432JDt7vxTJ8YbH1XIg6lMtj5fBkgTgtpDWwSmmt
	25VIBhNgltXR51E7wzEG5pHr4BI=
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5561158a91.63.1797253383404;
        Mon, 14 Dec 2026 05:03:03 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:02 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:47 +0900
Subject: [PATCH 2/6] scsi: ufs: exynos: Read lane counts before Auto v9 PCS
 setup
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-2-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

The v9 pre-link callback now runs before PHY initialization. On the
first link startup both cached lane counts are still zero, so PCS
programming skips every lane.

Read the available RX and TX counts before the v9 lane loops and
reuse them when setting the PHY bus width. Publish both counts only
after both reads succeed and the values fit the UniPro lane range.

Fixes: 3d101165e723 ("scsi: ufs: exynos: Ensure pre_link() executes before exynos_ufs_phy_init()")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 48 +++++++++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 11 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 3c2ed9b67e80..8883dab17a7a 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -267,12 +267,44 @@ static u32 get_mclk_period_unipro_18(struct exynos_ufs *ufs)
 	return div_u64(16ULL * NSEC_PER_SEC, ufs->mclk_rate);
 }
 
+static int exynos_ufs_get_available_lanes(struct exynos_ufs *ufs)
+{
+	struct ufs_hba *hba = ufs->hba;
+	u32 rx, tx;
+	int ret;
+
+	if (ufs->avail_ln_rx && ufs->avail_ln_tx)
+		return 0;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILRXDATALANES), &rx);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILTXDATALANES), &tx);
+	if (ret)
+		return ret;
+
+	if (!rx || rx > PA_MAXDATALANES || !tx || tx > PA_MAXDATALANES) {
+		dev_err(hba->dev, "invalid available lanes (rx:%u, tx:%u)\n", rx, tx);
+		return -EINVAL;
+	}
+
+	WARN(rx != tx, "available data lane is not equal(rx:%u, tx:%u)\n", rx, tx);
+	ufs->avail_ln_rx = rx;
+	ufs->avail_ln_tx = tx;
+	return 0;
+}
+
 static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
-	int i;
+	int i, ret;
 	u32 tx_line_reset_period, rx_line_reset_period;
 
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
+
 	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 
@@ -1035,17 +1067,11 @@ static int exynos_ufs_phy_init(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
 	struct phy *generic_phy = ufs->phy;
-	int ret = 0;
+	int ret;
 
-	if (ufs->avail_ln_rx == 0 || ufs->avail_ln_tx == 0) {
-		ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILRXDATALANES),
-			&ufs->avail_ln_rx);
-		ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILTXDATALANES),
-			&ufs->avail_ln_tx);
-		WARN(ufs->avail_ln_rx != ufs->avail_ln_tx,
-			"available data lane is not equal(rx:%d, tx:%d)\n",
-			ufs->avail_ln_rx, ufs->avail_ln_tx);
-	}
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
 
 	phy_set_bus_width(generic_phy, ufs->avail_ln_rx);
 

-- 
2.43.0

