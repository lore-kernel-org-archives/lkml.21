Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442444;
	b=ZOM0OSwUHQ8H+ToGykcykPaMadmZbPGI3Yf9EN9M6NBlFxQSbnJ0lGhffeIwg2EdbH+0
	 KTxtwjrZVfxhUMykhdyflh47GwhcqASeurY7S9M8hP0jwpeIcMN5dHP52hDeNT1gpRM92
	 KRAeMaKnWObNVYkLZ540R/6en+rfwtX1GK2MtpWDvR98Gl40OC6d96HmoOgN6eVDB1iP+
	 D7XxAIbLPGf+NXF445jSKmm+jjKt/wTfEPjkp/j3bghNMtIrbd2eYH92L4OAUwSExcXW1
	 0EXp+GsrnqL5NsD4ninm2aEpfQM+mIv85erzjc4SYgi1poc98oZbk1mmp4hiNwb+A9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NdIqoo0Qwd8QRfyGLsvfyny3MSIdAGrVX23uxl6sXn4=;
	b=kOs42i/GOiCrOqbg7VxW8kZvICzhcO3xvXDrTcYPMhDze5Hbp6uiTE8Z7E76Y5ODrp3A
	 LlOHhO2+jpGbUYZ6mC4BvU20p99iDnsO0qH8ZJh3HJPssE8y5LBWtnlQl1AKoVbTlr0Ll
	 EJYsG7wCwdkgRQNleMpNetO4Ov1je657hXhmk2zbwUal6+zxwEIzjHK53iXqT5BCj0Y0c
	 fIiECPlYKerVB+bVQorMYAQ/znOtR88c00RTlMYdugkFxwYgZ8UBIVNsY/tRiVIgmnLFA
	 H26cuo9mcydDAXXgjx2atXbSub+jpFrVVBDuONsXolggfYYggCTkEY3jPNmMt8ei9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDmktyZL;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564D4606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564D4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDmktyZL
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921e17ce1c7so1421676d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442443; x=1798047243; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NdIqoo0Qwd8QRfyGLsvfyny3MSIdAGrVX23uxl6sXn4=;
        b=GDmktyZL9eqcdaxBdVKE9HUGaqN305CxhHJrqwgVNQ4UITO77jwz3VRt71m4mheQpN
         AkAOWUXOnP6vbnWiBtwAC2XuxPeXo8skFetBXL9gDWbNG1kvtOaD78DKzcRhJuz2qV0c
         /nF0TgOKgPuJ5/BTTkefNnNk/ppxoM6j+K21lQ30b7p1WB8iJx/wmhzh+ITMv8d1GCk6
         qtNlLgNQ0YJnLpN/FqP49ysR/cR/+Fe2ugFrOgqTzL3bXM9M/AwQJHsewQRNk9rWTDC4
         QuRnpxSL9FVPwa85CMQexRgIMBqFlNEZS0y4nLnUnlz3U6lE4nZ+lvkaCL1HoWC6pk1I
         FxzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442443; x=1798047243;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NdIqoo0Qwd8QRfyGLsvfyny3MSIdAGrVX23uxl6sXn4=;
        b=XPOhefdXfWs8txb+tQvVVORInStQIeStYr6gkqEPNSplF3B4djrTSNh8+mFxA7eyRi
         eOz2CVLxAKM6tRAsD6p37ri/tqumf/ECCDgqQlDjZYvwWHSelu2UBI035bulSTSgI0pA
         PKGrFUjuhsGYcDmvW8O5ilkhS+XYBVuUS+Pytxra1V2LNeIAOThg+HwWax5NQcGZfTfL
         n6w0cMRSr0LrtZmGZwGAN9Ao8hQtUrdv73V1l/lulDYaaHPIMjlQDbGLihmIUnCIrM4O
         jeXHGeV1MUVUwo+WaVp1F5/UG9GA7lhW/xuECj7+uztMEi13sL4LVYewQPfIg9v5aqyP
         U0UQ==
X-Forwarded-Encrypted: i=1; AL+hErGeOeJTpwDE0+ED7of6HFbB08U57V1u2qcHC9NpTi/b4Ba+OzXriWMOehcuE7dHE8NILPpgj+rzhkANPPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFajSQ4spUHvIDdOUa3H2XgJXNH+/anXB6YiFBOSwaKIXHRzbTj
	DM7VpieaFu9uhrwDbgpLLsgFTQf3jNNCW6czF820G6nLb6HFOgmhE6qvs/9rwKkB
X-Gm-Gg: AZFdTZdzWdzxzBxyskE9lhf61N/DwsuX53S6r7yMQ4Y32WaExC9fZSMC22zQAhREUNZ
	RnNSXrJ5bSDTyUmABxaezfGMKfMqFa/L3HtjbBhKWMtyeiQ29se9x2YFiAvcqug0v/Nbzay66aE
	OamMJVnGM0hCASFc8VSY+9ehsYERAK6l8Sr4dvbbxkkr64TvPqBsx4zN+oSMlMhzDIVfCtNv7Lj
	hXQBGkqLdLnbo2IgKg4Qt1LyVuyMK/QxHUW1XexJaCnhZbgWeXgG7HUKmyATChN4DVJFBhGeS+/
	zpn0FHwqs+kOKEGBcpsr4PhYrA27mvhslyy7l23WwIYIreB70n8DOxVPW6KNFqVwqGGCZQXf5yN
	n1o9aBEb6yBU/bdtZaiiEShsETFpj/9kxbTOWPqpEE5Dd8F/vCnZJSPVjpO2z/W3UfABCbJrs8/
	qIgfwyjlL0i6tM9c5bIxHh+9WGiTjxV1LdcTbw47v6MgQot/bkfiettZ+g72BnRtxM1pxhs059m
	1dAwOiLkey5p3E13LhWuK/8PK/uhOY71McUGEWg6z6qpDTcR0TOlBZvgBu5P1qlIi3u2NxQSTTy
	eHZw5YIRJzCzThgpST7pkYlJSIzBEJElgUkuIlCYwD4QjbRzFCtxzXFLecxHHQjpYIFKbEFEjiU
	lPzGY4XuWRA==
X-Received: by 2002:a05:6214:20c8:b0:921:f43b:ee0a with SMTP id 6a1803df08f44-924355db36dmr79066206d6.1.1797442443320;
        Wed, 16 Dec 2026 09:34:03 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm23142926d6.14.2026.12.16.09.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:34:02 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 12:32:51 -0500
Subject: [PATCH 1/2] drm/msm: Split GMEM base determination from
 programming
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
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v1-1-cbbab670f691@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442441; l=5644;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=YVL3d4e7wrpKOKi54F+chsIgMOEfwcNUg//pw5UYLK4=;
 b=nQBfU/7B3ZUTH45RdekbFYNe5OCIwJs21gw4wY2LjokFYcf894XV48wDQI7r/qNTT9MH6uTx8
 b7RoOHI1Cx2Aox/ZorXxS3qJjlLKJX+OhBC70jk08FxItkj+2Nrfqir
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=

Create a gmem_base field in adreno_gpu, initialize it, and use it when
writing the various registers with the base of the GMEM aperture in
UCHE. This ensures that it will not go out of sync with the parameter
returned to userspace anymore.

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 16 ++++------------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 13 +++++++++++++
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 5 files changed, 23 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 1a3594b4cf3d..ee22942fd4db 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -785,9 +785,9 @@ static int a5xx_hw_init(struct msm_gpu *gpu)
 	gpu_write64(gpu, REG_A5XX_UCHE_WRITE_THRU_BASE, adreno_gpu->uche_trap_base);
 
 	/* Set the GMEM VA range (0 to gpu->gmem) */
-	gpu_write64(gpu, REG_A5XX_UCHE_GMEM_RANGE_MIN, 0x00100000);
+	gpu_write64(gpu, REG_A5XX_UCHE_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
 	gpu_write64(gpu, REG_A5XX_UCHE_GMEM_RANGE_MAX,
-		0x00100000 + adreno_gpu->info->gmem - 1);
+		adreno_gpu->gmem_base + adreno_gpu->info->gmem - 1);
 
 	if (adreno_is_a505(adreno_gpu) || adreno_is_a506(adreno_gpu) ||
 	    adreno_is_a508(adreno_gpu) || adreno_is_a510(adreno_gpu)) {
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..a01b7a4a6f99 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1187,7 +1187,6 @@ static int hw_init(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
-	u64 gmem_range_min;
 	unsigned int i;
 	int ret;
 
@@ -1282,18 +1281,11 @@ static int hw_init(struct msm_gpu *gpu)
 		gpu_write64(gpu, REG_A6XX_UCHE_WRITE_THRU_BASE, adreno_gpu->uche_trap_base);
 	}
 
-	if (!(adreno_is_a650_family(adreno_gpu) ||
-	      adreno_is_a702(adreno_gpu) ||
-	      adreno_is_a730(adreno_gpu))) {
-		gmem_range_min = (adreno_is_a740_family(adreno_gpu) ||
-				  adreno_is_a722(adreno_gpu)) ? SZ_16M : SZ_1M;
+	/* Set the GMEM VA range [gpu->gmem_base:gpu->gmem_base + gpu->gmem - 1] */
+	gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
 
-		/* Set the GMEM VA range [0x100000:0x100000 + gpu->gmem - 1] */
-		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MIN, gmem_range_min);
-
-		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MAX,
-			gmem_range_min + adreno_gpu->info->gmem - 1);
-	}
+	gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MAX,
+		adreno_gpu->gmem_base + adreno_gpu->info->gmem - 1);
 
 	if (adreno_is_a7xx(adreno_gpu))
 		gpu_write(gpu, REG_A6XX_UCHE_CACHE_WAYS, BIT(23));
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index cfd72470f0b6..de6f1ecb5282 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -644,7 +644,6 @@ static int hw_init(struct msm_gpu *gpu)
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
 	unsigned int pipe_id, i;
-	u64 gmem_range_min;
 	int ret;
 
 	ret = a6xx_gmu_set_oob(&a6xx_gpu->gmu, GMU_OOB_GPU_SET);
@@ -676,10 +675,8 @@ static int hw_init(struct msm_gpu *gpu)
 	gpu_write(gpu, REG_A8XX_RBBM_PERFCTR_GPU_BUSY_MASKED, 0xffffffff);
 
 	/* Setup GMEM Range in UCHE */
-	gmem_range_min = SZ_64M;
-	/* Set the GMEM VA range [0x100000:0x100000 + gpu->gmem - 1] */
-	gpu_write64(gpu, REG_A8XX_UCHE_CCHE_GC_GMEM_RANGE_MIN, gmem_range_min);
-	gpu_write64(gpu, REG_A8XX_SP_HLSQ_GC_GMEM_RANGE_MIN, gmem_range_min);
+	gpu_write64(gpu, REG_A8XX_UCHE_CCHE_GC_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
+	gpu_write64(gpu, REG_A8XX_SP_HLSQ_GC_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
 
 	/* Setup UCHE Trap region */
 	gpu_write64(gpu, REG_A8XX_UCHE_TRAP_BASE, adreno_gpu->uche_trap_base);
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index f527ea1aaab9..2c0f4d4dad91 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -1209,6 +1209,19 @@ int adreno_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 	adreno_gpu->chip_id = config->chip_id;
 	adreno_gpu->gmem = config->info->gmem;
 
+	if (adreno_is_a8xx(adreno_gpu)) {
+		adreno_gpu->gmem_base = SZ_64M;
+	} else if (adreno_is_a740_family(adreno_gpu) ||
+		   adreno_is_a722(adreno_gpu)) {
+		adreno_gpu->gmem_base = SZ_16M;
+	} else if (!(adreno_is_a650_family(adreno_gpu) ||
+		     adreno_is_a702(adreno_gpu) ||
+		     adreno_is_a730(adreno_gpu))) {
+		adreno_gpu->gmem_base = SZ_1M;
+	} else {
+		adreno_gpu->gmem_base = 0;
+	}
+
 	gpu->allow_relocs = config->info->family < ADRENO_6XX_GEN1;
 	gpu->pdev = pdev;
 
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 5598eb336be2..ddabe063a5f7 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -209,6 +209,8 @@ struct adreno_gpu {
 	/* GMEM size available to userspace, see a8xx_gpu_get_slice_info(): */
 	uint32_t gmem;
 	uint16_t speedbin;
+	/* the base of the GMEM aperture in UCHE. */
+	uint64_t gmem_base;
 	const struct adreno_gpu_funcs *funcs;
 
 	struct completion fault_coredump_done;

-- 
2.55.0

