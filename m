Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253381;
	b=Y5Uhawar/Z/zMOCnc1EUJeBb+Ng4YUU5swQLzj/0y9sNj/EtUtu1Izr0Fg6ZjPPzSecN
	 OGR3m0U2L4Tepxj3SIZQAzVVte1lKvJNBRmjUScNWxS7BFLpdZ5ibn8uLfOmbjGCRD3ZZ
	 m43aDLM3X4FHRRrBMSs5wADvFhT4ZV0vqbfWe1CShy8Osa2XC86sMoRdcR40fGVq5mRYt
	 3izopsjT73IFAtnZMBg7v4yzltlMS4OjmJuJWJowl5a9bk1eyXx80EaCRrz6tz9R2Vaab
	 U9RPGgxqAevhhVMv2R5QFJhToGKr+9ALFSg1N0uP0fqdfqsd2T7P2Gp1vDHLwfatBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6iMbxkY02SrSYru5cKpZWegaumNJrJQwlc/AVS+GMD0=;
	b=DRsgkN665/M6qYUga2ZjIz0VG152YKjx8t3KFShpbT0604w77WdRUAyBxRLJR0bwvDcc
	 zYjouFm6Os1UL2pmKfPM5VbxUkbuyWFNEMI0WWA1MaH5TGUFw0za2StSCkIK6lf+k3dmF
	 kMVyk84rc5pPjDzZ1QLcEZkvhsbAxBsz5kj3+Z9dyjGkPEecaB/6o1VckSB7b3UQjImr6
	 R0sX+ahCAW62GQvwPaGfV+3l4K/e2qSjUpRchOsz0qTe9E/7sujZYPdFNVybEzumBhGHl
	 NvWHuh0iARCOXT2QWGyIWJ944KBhdZZNCpTnzvRiGEg6dbLNzcr/gtBI1F7m8RXa8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oH+m29kN;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1797606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1797606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oH+m29kN
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f47a869962so13452045ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253380; x=1797858180; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6iMbxkY02SrSYru5cKpZWegaumNJrJQwlc/AVS+GMD0=;
        b=oH+m29kNhcomooSy2P9j7viDGC6FwOWkBCM4ZcYtpc3J/KX/aYIAjIK0Y2fQlOfg/F
         9jA6q8yMKwQhZ1ctFZJVVJylMY7dmM9rUkEysDpBq6LMZyoA2oMiP9/XmZ+GArpr/4ue
         6uDwBhva3dUF+PtiUPTjbxLHzADth9KOlAaGaQ8++rP34OGCCLe4l8+sPpAGYL4hKZd0
         8TBzhth6OOmzGwXLFpXZj910Cw1MKH6pJsw2hvPw1o+DKMXpKubmmj9xplGRU0bxYiIa
         PKrkDHBG7acYLP1NtfLrJY60T+umPdi8l3nDYexnljGM4rrZ++/NGARm8ZBGNYEPhZQ3
         ZQuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253380; x=1797858180;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6iMbxkY02SrSYru5cKpZWegaumNJrJQwlc/AVS+GMD0=;
        b=Lf9R1ePRQ/NwAZB08XlCPhG4RQL29w4KkRdFyiDZh69p0hJHehvRhiiTJEy7CmKqkx
         NrMkju02G/IyIvQxNWl1Xp4TZyEGOnRfeOcEOGRFeq8tL4BRBBh6WH9nBf3l/gjHswsh
         jDA3YTlMj/sbfuY5qWZQJeLdvq8ljspRnaUnp9CaSeGqACB7UXZrPXGY2dZ66N/dEZcm
         Q0kIs8lWcXZvm94gnq6A2PGGYErI0VjfCa3blRRaHVn29Z9UcNc/6yS4GWcVXpgRjdNV
         aKDGn+pVZMjwWp+8AGHXgxycUst0yxyzXqzCIBVaqj6uECsiqUT2aAoYQXfGMh02k1Bm
         YCPA==
X-Forwarded-Encrypted: i=1; AL+hErHdfdhMfic1urJdVb46J3rw86FPldyfrlVxDvUcPp8fBWAMU52Hn0XcmHEioCesxnafbkXhAGFl8XtB/5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZGdPIEV1DHaoeDuU18VJRnwbCIOmkIhxqJoz8+cj0kIiaeuL6
	1zgpC2ZxPDfMHXkCrw+zm6pkdY1ZvhUTxF/yUJw27bZmfFtKGrQdzhqY
X-Gm-Gg: AZFdTZf0obeAkhkWcHQanh6mwJ9s6dn/mdjZphWzyYn8i57EcnwH8kF99olSnMyn3Li
	DN4Q+QS4bPEjBK5vQXkBItWSJZbkLW09sCOy35AmC3HwFf2YK/RgY26m34VCAft2mrrPFxUzPVu
	ca8v30Qi3PIJYvMs1TnqGAzCQ42AnlpohaVlNpuSiHFwJ+M7VCLiaWZ8/nfsYv7fZjS1X5y63HB
	YsboKqiVI3x0kqrfVAGYK6FCC+Z9lD9zcgwUVWNJIINHdDvhrQF+6JIVH/mahZEnnDfdQA8JeLl
	eFfgIBrywHdyPz4EXxxn6PI4XPNoQotpa+yOOiAKheNMMDQ02TNWYnfyp6QB17pQSofurdGHbv5
	fWddj3V/Kb6APyXQCq69eQJGizYpDu2RxfNYFZv5QV8pnDazDciUDeVkRzqc5MEAEwkJ5b8MiEU
	3mIbmQbvoDz2gpPZ2k8364ywf+1Yoe75/YRU6hTaVa3aw3nwd0h5FgPsJZlBiHBmpWFMyL+5qT8
	fhb6oEL2vIfYNAAXeQFa0TQ8IY1L/D9rfDhvJBjqAJVnOHrndFtBWh8/Kn5uyhxNbvyrwf8Epxz
	WQXlDgYjWXkxg67CkzkJCDyzo6dI
X-Received: by 2002:a17:902:e803:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f4a92b91a8mr51806015ad.26.1797253379942;
        Mon, 14 Dec 2026 05:02:59 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:02:59 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:46 +0900
Subject: [PATCH 1/6] scsi: ufs: exynos: Program the Auto v9 UniPro clock
 period via APB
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-1-e191348a384b@gmail.com>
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

Programming PA_DBG_CLK_PERIOD (0x9514) via DME fails during cold
boot on ExynosAuto v9. The v9 UniPro block takes the clock period
at APB offset 0x44 in units of 1/16 ns.

Give v9 its own UIC attributes to suppress the Exynos7 DME write.
Program COMP_CLK_PERIOD before PCS setup and share the period
calculation with GS101.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 3bcbc9ebbb28..3c2ed9b67e80 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -262,6 +262,11 @@ static int exynosauto_ufs_post_hce_enable(struct exynos_ufs *ufs)
 	return 0;
 }
 
+static u32 get_mclk_period_unipro_18(struct exynos_ufs *ufs)
+{
+	return div_u64(16ULL * NSEC_PER_SEC, ufs->mclk_rate);
+}
+
 static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
@@ -271,6 +276,8 @@ static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
 	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 
+	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+
 	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
 	for_each_ufs_rx_lane(ufs, i) {
 		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
@@ -2007,11 +2014,6 @@ static int fsd_ufs_suspend(struct exynos_ufs *ufs)
 	return 0;
 }
 
-static inline u32 get_mclk_period_unipro_18(struct exynos_ufs *ufs)
-{
-	return (16 * 1000 * 1000000UL / ufs->mclk_rate);
-}
-
 static int gs101_ufs_pre_link(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
@@ -2176,8 +2178,14 @@ static struct exynos_ufs_uic_attr exynos7_uic_attr = {
 	.pa_dbg_opt_suite1_off		= PA_DBG_OPTION_SUITE,
 };
 
+static struct exynos_ufs_uic_attr exynosauto_uic_attr = {
+	.tx_trailingclks		= 0x10,
+	.pa_dbg_opt_suite1_val		= 0x30103,
+	.pa_dbg_opt_suite1_off		= PA_DBG_OPTION_SUITE,
+};
+
 static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
-	.uic_attr		= &exynos7_uic_attr,
+	.uic_attr		= &exynosauto_uic_attr,
 	.quirks			= UFSHCD_QUIRK_PRDT_BYTE_GRAN |
 				  UFSHCI_QUIRK_SKIP_RESET_INTR_AGGR |
 				  UFSHCD_QUIRK_BROKEN_OCS_FATAL_ERROR |

-- 
2.43.0

