Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253388;
	b=uUjiM23aVZzll4FYpsH5SZyFkssvreKF0Qv5flaAG5vEC2Enn6q8u8B+5Tf3+nJKcKFp
	 D9BiSjY2+v09VBLlphAf6m9b8rgZehHOa719mn1Fxacz6SHqky9Cn7W5hIEvOtXgunbzi
	 KTmZD/b5nI4pgfTjaHkuW4+Etc60uYZ4GpK9v+GB/vG/lcoyIt2/2GKv4syfxwohdQ1nM
	 JKYkFBZkDCupFoYptK26GfkxEBEkNY5c+iPE8z9rsD6qYtivyDF8qG8NOx3NTRk174S4M
	 n9vtKADjthCLuXSEzwAqeOdCOdbt/J631UiursIAk7B2vP9Vs6BCwKbOQ1DQERtbvHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
	b=pJT0hgqIXeI9ulPGoMV5K3kLd3b9V1sI1BIZa89Plts+ri0TwYGDX1EOtReCSZFAUl84
	 rXdp/gTzii8wK7Fu0OXSD32JL7f1KntCkOFheUZMXf2LJ0XzAJikQlL4YfPK37jEvdOtj
	 Z8eq7w2jsoPuKitiKLR5EevNIxd3yPN91VOcOHO7GiFm5SllbdK8KPRHwYhaYVafSAPwL
	 dqon4kZ6LQwmF+hLAyGPoH/trpEYnDVDbiMxbLUypyV7EBntgo6oOEZPv5bYC5/F94R24
	 /YHYcuvk/MKOeVLTZN2nnwxaw+LCW+eN8Kon3yyI6LyXwar6zGw4nELWDPq1+anUiPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDmOsFit;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB05606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB05606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDmOsFit
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f49818eabfso23127895ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253387; x=1797858187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
        b=NDmOsFitRey9nnAld5o0+psFAbDhDf5og2sQ+z2BaIsx1fLpOCRObtPWCajZ5RXbAQ
         GG9ARlJvNeTILUsnhj2rNYdq71zjkpNPxtNw6lT1p4JgpXFaPVZFhN7i1AtK2Fr4yydz
         8eJny+uRYVWzZj72Q0nvD3YXloQAkQXV3cOefz/z4QkOAc248KrTWWHWe55uR3ubgr/c
         L5J9GGK2f2yRV13Do5b+vrxFbWZ1sXmHJy14o+PVqjPfTtg1YIeZfZbGoe8nUIQZQp1h
         NRsYqj0ZVg2BkQ8AnOxCKoiXTL4WFIalnyLy4tqH/5Tie2DahJuhQUhBLgribAK/sUvf
         ZFrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253387; x=1797858187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
        b=MNmRYnDHg+8tVNQcPIj4LlkDPeXF+USH5Ovcz4yyjrwColw9le543ph4XA81/OWJV8
         GuqLexqmSWibnRT09Bf4IzkY4+3DxVFDQT6cqnHN/JbC6IOUE+y3RgXqPBG4TQlH5dI5
         65mM+l8tiTDPlFVMo/a9Oa10qcMNknAeF2TXDG8eoRnlwnhiW5Lnq7yYJq0H51686cj3
         KogEQ7HL0QRjIgK9co+Vj8FPP7NySV68nYI+rgyBBX85jJMDvCC9M5DPmhB7TyJ6wLT7
         JUs95CnLLj/E3tLPluU6D65UIoicqB7YTKoJ3ZK5twDeLN3yaL2n2owo/UpyntCRGHAd
         HmPg==
X-Forwarded-Encrypted: i=1; AL+hErHvJ9+hros5UjS7MdfZJBe9/6rN4lf9oCLSdcpQiOmTWFoG1w5nFO3vb43vaNKa6/pw9RmNWMPjvSLS+Uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9PV9o4AIgV6AEofHCz2kbEIeu5SZ8ius3fi7B5vcZqGBHTUU7
	5sAFXFJpcqI7CU5z9VQr8B2wsgN/sHBP9vHDxw6QyrAYWpeV4W79L/gV
X-Gm-Gg: AZFdTZeMQ/lZukgmwanRakcOkKFXXpihk06fh7zaGcceLLrYrWd8Z90OMny8UZWrjaa
	5M3nNA3lL1dZ9LsB8DkmJ2OcZXdoAJum18gHrW5jeiMFWiE3y8BZIjLhZzifX7Z15a/q54yrYHv
	2kAJ8GfrgP1Ja0gyGsQl71hbP7wKajK987gb4bpSQD7AxG6W4WySVyp/LR5MmOQSdJ/rW30m2SH
	7fzJQ7USHZbtahgWVj1vjN1VExXtl2cnBMZ8AuT8cCLFJwwaHKVhMDzR0/KBTLNExk3RDCl1gkE
	Mr05DfAzKZijlGyBjH295G2RIAI7ig3juGPlvGQM7tE46ES05Glf+3t+DcIc82mARjOlaDBhYOB
	WIu/1HZt3U44EQTMkDi5BFX4rKjsIMLBMZx41keCQy9bHOWzkkRSYwoRW4THRT8dI00tDPAA4pV
	lXwEBXZeAi04bbzuyYZOeuKIjDA+qAmpuQ1H3rN6tmKVAU0kpyVFkTjVcx8TNWEWg3gRuR9Tal9
	Xvp2oRNUBkENHu80hmgDOsO9M0p/fB1ZjsiX2+uKK9+uw47YTb6m37rwQbDPPMmjPTJQVsCg58g
	7BgG1NqHN6DT/VtTAOVv+2JjoF0=
X-Received: by 2002:a17:902:d512:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f4a973d410mr50934245ad.45.1797253386909;
        Mon, 14 Dec 2026 05:03:06 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:06 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:48 +0900
Subject: [PATCH 3/6] scsi: ufs: exynos: Skip RX sync mask programming on
 Auto v9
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-3-e191348a384b@gmail.com>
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

On a two-lane ExynosAuto v9 link, the HS gear change reports four
failed local DME writes, two to PA_DBG_OV_TM (0x9540) and one per
lane to RX_SYNC_MASK_LENGTH (0x0321). The v9 HS calibration
sequence does not use these attributes.

Skip the RX sync mask sequence for the physical v9 host. Keep PHY
calibration on the HS transition.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 6 ++++--
 drivers/ufs/host/ufs-exynos.h | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 8883dab17a7a..7aaabc5183c0 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -966,7 +966,8 @@ static int exynos_ufs_pre_pwr_mode(struct ufs_hba *hba,
 		ufs->drv_data->pre_pwr_change(ufs, dev_req_params);
 
 	if (ufshcd_is_hs_mode(dev_req_params)) {
-		exynos_ufs_config_sync_pattern_mask(ufs, dev_req_params);
+		if (!(ufs->opts & EXYNOS_UFS_OPT_NO_RX_SYNC_MASK))
+			exynos_ufs_config_sync_pattern_mask(ufs, dev_req_params);
 
 		switch (dev_req_params->hs_rate) {
 		case PA_HS_MODE_A:
@@ -2218,7 +2219,8 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
 				  UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING,
 	.opts			= EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
 				  EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR |
-				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX,
+				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
+				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK,
 	.iocc_mask		= UFS_EXYNOSAUTO_SHARABLE,
 	.drv_init		= exynosauto_ufs_drv_init,
 	.post_hce_enable	= exynosauto_ufs_post_hce_enable,
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index abe7e472759e..1c64d702f992 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -245,6 +245,7 @@ struct exynos_ufs {
 #define EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR	BIT(5)
 #define EXYNOS_UFS_OPT_UFSPR_SECURE		BIT(6)
 #define EXYNOS_UFS_OPT_TIMER_TICK_SELECT	BIT(7)
+#define EXYNOS_UFS_OPT_NO_RX_SYNC_MASK		BIT(8)
 };
 
 #define for_each_ufs_rx_lane(ufs, i) \

-- 
2.43.0

