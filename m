Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253399;
	b=qIXjj8iSC4EK+/UMGIoSphQgK9T2FFvvpLbnmMvTixmCvJ+vXAxH5RnopJMujkon7uQj
	 vRGaKY5SbURR45Xq6pH+91gDr0iPY9R+aKrqum6q358Ljltz1yrd+oMhIJb8Y6oSMNJnk
	 yLrIJfiTj3ln9xXv4Bnu2PSaNXMFOo2mC2T9CH0a6uWjFSlrrcLP4BRjBmg5GqrH0lYak
	 w3p71xVOhVObuyDkI3GK2YMd7jotGPbwfh0TSMIXnqaU3PdKrOenJ4u5GXuqR4xodEb2L
	 X7Dz0IXywB7meZq/lNYixg0eC7luuYPSmgDzj0ux7TjZkzUu38L9mDDZ7mM4L0XkB3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
	b=B+bTZVwVt1lLseVCn078iwpwX3AlJ6l69Fa1qIdGTmfOj7VyzKte29itKR+5AKkk+RhA
	 taoHzugPoMem1HbevLkG1HtrzSn6LGMwph+qdxduqu8qAlIUcyfmyP6LjaQwpJO20Mlq/
	 iYjEdVaOxQR7b+MRR4uvzEVWg1GtCLzwDoJy8eQMMGrXD9fBR7qTLJlr9kJ9d6rdb/026
	 fPgHYgEIZi5htoxfxRmMXQdApGvsRWFDT/6xCNL1/AAZmhDSXicvQ2FuBYNnU6oWLUg7u
	 sg6iPCrlMBQmU1dNI8O4E/YzRmnXH1IoBAd62k+ECOv+IKZqx/UUiEC2BIV5wysxqrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSC1dugD;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FF7606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FF7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSC1dugD
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0481b35c9so17045575ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253398; x=1797858198; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
        b=iSC1dugD2FG9MHfgMop1NlpJ1HCP2l7+xvytpPTD/T295nKUv1e5cqTfjBM0VaYBH7
         rxuuzeaasQ0I/jL8CsK83vSRfYU7uFJwwJY9mRt6vccAY5RYc0uCUrLDjPvXBr8/JW0N
         RU3O0YCCaxUKckQYdMwOdzjle3gX/YW/MiJ/0EQzxGF5/KeSYuP+PhfwY+Lygv6WHycs
         wWhXir48SekJbjGlry8RfH43ooHL551uPYX7Jva8ezRuro409CRtoBQ218YtxBAsoYrV
         lvFQ7cDjvfu0E2g31/DtLvINmfDeKPSi7uNy9gSdhz3ElkgowVWkMoq3ntz/ZRvv1rHt
         gDPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253398; x=1797858198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
        b=wOq8nqRgeNYkQ0ns9hudtz7AYDUAYA/2XrGBeFiNKYgYoErHsIj/K/zeIS2Irm3sUG
         jvz8kGZww1AVvl8eIeV3ACgAowFq5JTzEk4+FuNFdFPBYnDNyL/qDo2V4zh3idaqVla1
         ZJffOOGoihrpC882s8CJU3ZvWeN2LV7RALvZFx/Wh5oxeKLIU+OEVKTxJo4ikFYQSsxd
         W1zF5ovAPs/r+ibPxN7AUWyHbdLnr/LCKELsCekn2nz5gqoaCgnP59sLkTE6oc6D7Q44
         NWvEUJEOG4Wr66JGlo6bMA612x8vLw0iZL22HZn97wCkHZmA4McxAqmXygeyqE+jno+t
         b3/Q==
X-Forwarded-Encrypted: i=1; AL+hErGuGm3YIG5pnhP/zO5SzhuFyC8nibuNqSxCsQxZUig7tLlrxAntYSaku0qbfw0bh1st1xefRWQoH5l0er8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOJudQ85Z0ST9iVhA8SZa8ObEKqPTxGM4JJ5q8otqBgAN6o69t
	RyWC2dxyfRw2ZKYxHthuvbGh/13IdS8tZJ69MgOhXG0W1gUsDnST7TW0
X-Gm-Gg: AZFdTZe/SpdaPd6S2B+tkeXph/YTOIWValbuugI8opAgnMMcOoX+G+li4MQm9vaT5Uc
	vHRbT79TPF+mJCgnA5H+VZT9lC7CaHPoR3RQy6zMexrAFCuAWDlhunvV5F6Zi6ht0VZyVeeLOE8
	cF9kc5MVQuR+4CmRPg3HrmmjcAgP1iIABeBvUkJY+pUcfBBvHzwdl4AZniSp7g1gF3LZyspCSis
	0X5UzIMKt6NAvudnZj3nhnp6WS/KsdnMPJ3DXpGBMagPLX7oEyTZBZJ9BRLZc3xx/wyqZSRgZGE
	MfAYGmQ+um2xK+hpgRvJS7IM92oMvHI5hyv9oFwC/fs1uvNQhPjhxoP9jw4F/G0E8q/Ou/17XW0
	q1N0NAqsncGiu1pAI0yRPq6OksueDD44OqhpNj51fwQIvysGsPkmo4PDmct6ZFVf2cpa/J1NfG1
	sKfN90TpOR1HKiSwtAeLElvWa6nUGWqzqSxR75Ii2MihKEoWk6fFQCtiO41uCyvS42DSf7eVwQM
	ll3yBFSSVeO69/X2gt3JEXDfpCcLLeRAkPQQwPB6i8DS9L2Y/fIJD77fDCnUigcDB4BlxedX+wh
	qB0QLG6GvZqFn0tmA1lV/ewIlRg=
X-Received: by 2002:a17:903:32c5:b0:2ef:e864:e0fe with SMTP id d9443c01a7336-2f49f528743mr50776435ad.25.1797253397709;
        Mon, 14 Dec 2026 05:03:17 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:16 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:51 +0900
Subject: [PATCH 6/6] scsi: ufs: exynos: Fix Auto v9 PCS lane programming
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-6-e191348a384b@gmail.com>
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

The physical Auto v9 host uses standard M-PHY selectors. With the
broken RX selector quirk set, the RX loop sends local DME_SET
commands with selectors 0 and 1 instead of 4 and 5 on a two-lane
link. Drop the quirk for this host so the existing lane loops select
the appropriate RX and TX lanes.

Round the PCS clock period to the nearest nanosecond, with ties
rounded down. At 166562500 Hz, rounding up programs 7 ns instead of
6 ns. Calculate the line-reset counts using 64-bit arithmetic.

The PCS override is shared by all lanes on the host. Link recovery
can run during resume, so hold the host's PHY lock while the
override is open. On a DME error, stop programming lanes, attempt
to close the override and return the first error.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 118 +++++++++++++++++++++++++++++-------------
 1 file changed, 81 insertions(+), 37 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 0424edede80d..030457e6365c 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -295,58 +295,103 @@ static int exynos_ufs_get_available_lanes(struct exynos_ufs *ufs)
 	return 0;
 }
 
-static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
+static int exynosauto_ufs_config_pcs(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
-	int i, ret;
-	u32 tx_line_reset_period, rx_line_reset_period;
-
-	ret = exynos_ufs_get_available_lanes(ufs);
-	if (ret)
-		return ret;
+	u32 tx_line_reset_period, rx_line_reset_period, period;
+	int i, ret, err;
 
-	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
-	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
-
-	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+	/* The V9 PCS period rounds half-nanosecond ties down. */
+	period = (NSEC_PER_SEC + (ufs->mclk_rate - 1) / 2) / ufs->mclk_rate;
+	rx_line_reset_period = div_u64((u64)RX_LINE_RESET_TIME * ufs->mclk_rate, USEC_PER_SEC);
+	tx_line_reset_period = div_u64((u64)TX_LINE_RESET_TIME * ufs->mclk_rate, USEC_PER_SEC);
 
-	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
+	/* Keep another link startup from closing the override mid-sequence. */
+	guard(mutex)(&ufs->phy_lock);
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
+	if (ret)
+		goto disable_override;
 	for_each_ufs_rx_lane(ufs, i) {
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
-			       DIV_ROUND_UP(NSEC_PER_SEC, ufs->mclk_rate));
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD_EN, i), 0x0);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
+				     period);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD_EN, i), 0x0);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE2, i),
-			       (rx_line_reset_period >> 16) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE1, i),
-			       (rx_line_reset_period >> 8) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE0, i),
-			       (rx_line_reset_period) & 0xFF);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE2, i),
+				     (rx_line_reset_period >> 16) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE1, i),
+				     (rx_line_reset_period >> 8) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE0, i),
+				     (rx_line_reset_period) & 0xFF);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x2f, i), 0x79);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x84, i), 0x1);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x25, i), 0xf6);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x2f, i), 0x79);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x84, i), 0x1);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x25, i), 0xf6);
+		if (ret)
+			goto disable_override;
 	}
 
 	for_each_ufs_tx_lane(ufs, i) {
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD, i),
-			       DIV_ROUND_UP(NSEC_PER_SEC, ufs->mclk_rate));
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD, i),
+				     period);
+		if (ret)
+			goto disable_override;
 		/* Not to affect VND_TX_LINERESET_PVALUE to VND_TX_CLK_PRD */
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD_EN, i),
-			       0x02);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD_EN, i),
+				     0x02);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE2, i),
-			       (tx_line_reset_period >> 16) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE1, i),
-			       (tx_line_reset_period >> 8) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE0, i),
-			       (tx_line_reset_period) & 0xFF);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE2, i),
+				     (tx_line_reset_period >> 16) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE1, i),
+				     (tx_line_reset_period >> 8) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE0, i),
+				     (tx_line_reset_period) & 0xFF);
+		if (ret)
+			goto disable_override;
 
 		/* TX PWM Gear Capability / PWM_G1_ONLY */
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x04, i), 0x1);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x04, i), 0x1);
+		if (ret)
+			goto disable_override;
 	}
 
-	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x0);
+disable_override:
+	err = ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x0);
+	return ret ? ret : err;
+}
+
+static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
+{
+	struct ufs_hba *hba = ufs->hba;
+	int ret;
+
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
+
+	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+	ret = exynosauto_ufs_config_pcs(ufs);
+	if (ret)
+		return ret;
 
 	ufshcd_dme_set(hba, UIC_ARG_MIB(PA_LOCAL_TX_LCC_ENABLE), 0x0);
 
@@ -2261,7 +2306,6 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
 				  UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING,
 	.opts			= EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
 				  EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR |
-				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
 				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK |
 				  EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK,
 	.iocc_mask		= UFS_EXYNOSAUTO_SHARABLE,

-- 
2.43.0

