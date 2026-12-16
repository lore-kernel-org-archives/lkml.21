Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455587;
	b=O3dcsyOY2AUkPh8oU9s5bQigJbsiiYViM1FxcPVLTfBof+UDYEfVlbQ/rxWvsU/au7Im
	 yFQA/DXaVjuf2cKOXhT/eT9h7KGOvdh14f8Lfd8ATa/TEgKfp9/bogI+AK0N654FjmcoQ
	 ZCXkS2xdfHW4UrNkG2gS3BfA38mVgm7HTrL0CLPv18/ZX8X70weMVFeTdoPm5t0hO0X9D
	 m4u1Xl5DzKQU12r1SX9bhCHvual6MH0hW54FGlTITc8OKL9ubpVUCQRUaxTKdBL5qdr/n
	 ZTmum/f7AxZ47JCpAzCozd7I46Nw3gaYDfe6so20nTCu9+pHHXLnQeXXxahSvHiApNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
	b=ynyV1fStv+B1f85sGsGnWyQTSkDjtKoi5cQbkNkC7/8V1bk5f1zv1zhUoPNXy78h28yU
	 y+psM08mpuNXycnWLXVRZS76L7TuI+93EG/IBWeyIoqtGx2dePJJyR1iIhU0RMeflYHlw
	 b/ff31E1bp2W9BowITf8KaBUwk1+Da00jE18hQ18h014P5d3GI4nXDv4QNZLyvV33vG5V
	 48AGhzYyUsKurdLlktpEBB1Y8Nuu+6b4zuCBBttjUK5DgNQoIdSVz0BUHW7j7WAzBwi8V
	 I6i3a1ix6kRpbfzwZ46pB/c7chflz/HOTkrp6Smcgr0jyS+KAjosiuUgx3RfWB2QRsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwNEao0l;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C4C606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C4C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwNEao0l
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94aa672cfc3so1884885a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455585; x=1798060385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
        b=wwNEao0lugaJdh74e4bNG8aAIXnx0qVFYdmC/L3fAjrkc0dOElA3bOhXldSJaOR+Oc
         z9wQRkMkMbu1qnJ619cyMvHD6M5fC8qjwX0osLZ1Qqb3utphnj3gaDFT9B6v/xa0VaBG
         pE8czhxHgnQRBU4i/P10h6lYfZ+6xxLliprN+JuMKejLdYf5IINbKGDxybxxpqc2AsmF
         F5zM72jL4zWxrmNmitz2q2TXTPvyN/FMpDytmDwSGO8yQm+zF+iHPmWc0jLQerNsEcJ4
         4n1KBIR800ZKrnoq+M1SPAfJ2uIDa94z/5vJpbcOPJDhUhuyEVTQ0PJyuhBgKA2qDtN6
         NDMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455585; x=1798060385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
        b=e8Zw93Yl9M9j7xk2qWhoII+LjcmXZZPQnsHgAiRambdR7guMWzV6tngei8MHnAq9wK
         Op3dMrg5avY4jsgqxXdRYe2qwJwCJZAbA3i/ofbz5HppitpFHyN5eMumhz6Yn4v/lvCi
         6IaGk08l3HQJMq6VmkFLYdwiJWSkHyCAATBmECFYouJeIUiPxNgYw59b+sbcyqMyl4xg
         BOh/bJr7nv8W8vvTN1rcldh1M62sQcct1xMM9glvRbxMX7PMenL147plVyqhRdf1Y7q7
         RenIPJHZp8/N/sOxbJmzD808tz4t1NsonqhQFcKZ5bbyEpk6+E9PRGPZft5+JnmpdCDM
         z2rA==
X-Forwarded-Encrypted: i=1; AL+hErE+9lLY51cyvmcdG5sbKJ1Ia0sXxk9dMRUydgca7CigMSYPq3CPXPjxgFcrLrvS9rwKThcti8o7tVUOAas=@vger.kernel.org
X-Gm-Message-State: AB4q+uEO/Kv2tTnGe/c1fQNxeE5v7ofusr0XhzxoHMFkriPcVCLz/LAO
	Zx5+zJSBsWZT1jvfyllDgkuIY50SqDvNpTYekbcPTTRvazbYfoTSMenV
X-Gm-Gg: AZFdTZdqeVrs5/SSJ5H4PTDVft7/i9mTQPuNGfcbuQCPZJRvjjoHJYKJx7IN2lTnf0o
	/UwsdKTrd5ry9vunL4h+VgNjtK2lfTx2B1w2bJ5soYoBnFVwToByIDbIxiSoz16N0eI9hCT5Huu
	kgFMTIc4NV8krzelruv70Pilax1NR3YzUW7gsUuXkSdT5vujOG92mNKlBs/j2PSUbvrUGOgvifx
	vLPb73QLuVn8IrIoTBSqkN1r4akk3PCJIV1Ea9ok+XR8J/uX08uDJwsuETv0sjFI4WVsgnCPA3K
	lrHl6RH7/2bNLl2Iq+OmbNZZuY2ddw4QEBxw3AzaH+A10DtPfMptjb1Tgqgg5YZiREPrWt3G8GZ
	WbcsaA3mcuwDjuxIreoY4DpyhXGHVZQ+zjWR0XX/0O/4d4MzkbWoqqu3EBr1IuvBFkt6gbRhzt8
	2mCr0srlRnhTi1sFwY6PbjxdWa92cTi1HO5dJLCjqleq0eSzlbBu8o2vPTlvIqNJFrKjZcLp+dv
	O22NQT3batUIIMJsZItbPRz50GpysoYUAdu1dYeOiL/iT/EMJp2FnKaLAWLI/OamRDuvAV1EPka
	ZcaIjkU9MtmLGRHAtyFROOAQRDfb94RsSTQ/iBA5+amyxWfj0aHKvxp8TJEI2Ye+ck1W0Y/O5vq
	c0XG6xYmuVQ==
X-Received: by 2002:a05:620a:1194:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94d49b0d53bmr732277685a.6.1797455585442;
        Wed, 16 Dec 2026 13:13:05 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ea7f459sm265005285a.26.2026.12.16.13.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:13:05 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 16:11:46 -0500
Subject: [PATCH v3 1/2] drm/msm: Split GMEM base determination from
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
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v3-1-757f87bba9c5@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797455583; l=5572;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=3Y9aoX6wwZkxVFh3O4VGHIIkmcJJVsxshR5CfGvJc7k=;
 b=j/di9Ga3Bi3+M9n5sV9gzD2RumD1EPsVlnDO6xm5An3HE3XsTOcfStGyN8mOcWbM5d3C56Rvh
 UBvv5spnVG9CxV2ZiiUTvvpHnQFzSJDubOVqtzxR+XVL6OCixxfnUMg
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=

Create a gmem_base field in adreno_gpu, initialize it, and use it when
writing the various registers with the base of the GMEM aperture in
UCHE. This ensures that it will not go out of sync with the parameter
returned to userspace anymore.

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 14 ++++----------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 13 +++++++++++++
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 5 files changed, 23 insertions(+), 17 deletions(-)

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
index b28874ef9576..896950dd766b 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1187,7 +1187,6 @@ static int hw_init(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
-	u64 gmem_range_min;
 	unsigned int i;
 	int ret;
 
@@ -1282,17 +1281,12 @@ static int hw_init(struct msm_gpu *gpu)
 		gpu_write64(gpu, REG_A6XX_UCHE_WRITE_THRU_BASE, adreno_gpu->uche_trap_base);
 	}
 
-	if (!(adreno_is_a650_family(adreno_gpu) ||
-	      adreno_is_a702(adreno_gpu) ||
-	      adreno_is_a730(adreno_gpu))) {
-		gmem_range_min = (adreno_is_a740_family(adreno_gpu) ||
-				  adreno_is_a722(adreno_gpu)) ? SZ_16M : SZ_1M;
-
-		/* Set the GMEM VA range [0x100000:0x100000 + gpu->gmem - 1] */
-		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MIN, gmem_range_min);
+	if (adreno_gpu->gmem_base) {
+		/* Set the GMEM VA range [gpu->gmem_base:gpu->gmem_base + gpu->gmem - 1] */
+		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
 
 		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MAX,
-			gmem_range_min + adreno_gpu->info->gmem - 1);
+			adreno_gpu->gmem_base + adreno_gpu->info->gmem - 1);
 	}
 
 	if (adreno_is_a7xx(adreno_gpu))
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

