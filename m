Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443838;
	b=ThoMaVDKG3QraBpQifXrAzKnB4/5R/0pPE+mZvI5uCu/ehHmIKQ4EHeuPcSptE0MKVbx
	 vDKaqRi+Bx+8aVyE6zqWRECR8hyMDa46Mw5Vs5Sv1FbKkzK/axPdVNgFUSvNDN2OaKyOA
	 PBRhcaIVRjhlqtfy+NNryPfEWvM7C9Y67kaZkNX1+nLWlA0qw/TDQ+Ygx8fixshAhYOIr
	 RDl9uWpNaHjPqBqAuopzrQ4zSiIlq7az560uLR9lxlk1eVWcXcsrupfzhkiXRY2DOWRnU
	 BUnqHefejBtn6WiEVc7AQyvvVqG5P1dJmyrAEMjgOrXTekJ9C4qwVkxh1T1/usKCnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
	b=4f5HB0gg+i3yOw9W5sY0Wt9Ui5dxrkVLxMtUU6hsu0WkYjABaW711osMLqavME4mOX8V
	 rQhxLJY11mebWX1ysuIzw3kSiKcHla9sLmoJV2gTGG76tWJGY/OwN2JXR+M/McED6vwBQ
	 4WIM9h+l96Fz3GloksWJVGzEJYWVJzFUPExqEDiyKviOvVgPLf0L8Znwnio4uteGhWcU2
	 AvqhWgjBWsbuobnIX7RYIqkKvalzvynmLBuRwYdMYrlHzjbiwjW3wPNOzVyOyEYYzlKvm
	 UMlCMvyspASr/dirRNLGsp7i86SRFnoKd+dCFTR3Eyzl/kK6oOTb1gaQZP7goCbkHVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JuXNhE49;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EACC606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EACC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JuXNhE49
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949db7e5d94so30778985a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797443836; x=1798048636; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
        b=JuXNhE49f6UpBdj/DBYibtWJ6O5VsmXgKIVYRPilFtrZ2gOvZs6M/aOvEOdGwj1kqf
         Z8Tr6C+tKvcDEXTrQxDnlgYGFsx3Szv336Ne7zVO0J2qKGEnURxgAA/VKLZIbN9hDcUI
         v7eqtpz0X6pkLWaavDX6BCH968ANi9w8zNrROlz4Ix4ROax8lZajy9SSuyM1v+fmSq/H
         CFgYsMr6z0gmjezsodaZU8kknRnTyV2Qi/wCxnb4lbEodp6ZfZIRRQxo14lbvmxKb60R
         jSQs1RuZLCFtXMRtPXuXVv4N7yXld6zSZnW9bHXI13D90afeyBN6G7pt7oA8QqEBZ0Hm
         D8Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443836; x=1798048636;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
        b=KSawIZ5InnSqDUEcyYsPS+QCwBdK1aW3rvtOGlsy7OC1cty/y7k8opgxGvKl/W5FGK
         A5/lQwNthHq51NlOXq7h78soHZDUXGVugvnoU0OKIc8bLntC8adylTCou8EzW+Cz0F6q
         4ceHkROZrm2eom4hH6PEZ/y+HpHW/Jg/+dcLNa5rPBpl3MYOiJ+sTNmtWDvwr+25aJy5
         SMgLuzO7DPlZv7zzuIlNFDG3kybFMxNny5kQx9Ziefk05S+ZYeYEZCqLazF3UEy36k7g
         hskxRJyuUesF0QI6YBxTnFUNGSvv2fMNfELkaRqSnwz+8NtNpgOKA38oj/JmIcxC6RoS
         m9qw==
X-Forwarded-Encrypted: i=1; AL+hErFKhrz9dUYa/nDS9zVDyo0Mi+iDD3BTxQgHJ8eTvv9XZZ9dgDvFf/4Qq2LCxyN9YeY/tMgtv45qvaUUwGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJGxLvbEZX/9X6C2y0ysFmPLjrWP50F6tLVr41QHZGuWVugCOl
	DY4jCpEPC7xcmBlybmVOmF1JIhe0djIcTUIjW+EFgggsZTFzvkSC52HY
X-Gm-Gg: AZFdTZcZ/5QsUrCC+pIONJezUHkuj3oXg4WjjhLyxPDwVbapQS1D27WzZIAP33l4quD
	OgrBlcvf9GVccTzu+atEpz/2VHcBIGjZoGtus+RlRJ2qLE8B8+3VlTjWtoehRvNf5jehHBpdXWJ
	kTs1gWsxE93pxI7pQr2tHpRXDjoEVfJmYvEqHlFMvNHcnpj4fUMdHWRGG72aVfBj7YliERghH8i
	TPKhtS+3L9WezDXcx5ondMxybmiO24HKlK5apck87N1NVGU0nr1oVWnOYJT3TAtdXQBr0UWs/0F
	YeCmRzriJzKQBJBd4MNjfA9vS0eXf2MO6CHQPc8yQMzHzpw+TuqJ7osrjppMaFb2dCAesgwCNhE
	T/S+qS84MNED21Jp2jswr+XXz6gGoNC2wo344Em9XBCgJ/yTCv13LzQLgOfWx485J2KTfg2UyWo
	ppTZiZwxcOlNCbjdcxKiK+HGaTZS4DnR3qLrTm67QrEGTygPC0mK0V29UhZ37iYos5bbl8VcDaf
	3rmbWuuVlA4ez62m5Td+hnbMZieufJPQXqat0cR9HlklCv1j3gJfdQLKt9knPCV1LmFBuLMbnyN
	uQlC2ugDeomZ660BLvTK7pUb5BCtqpiK2d1698aKiN5/tO2j77kxkScTQmR2CGnOXiJQ9ZXXD/T
	nq7eEXCtHig==
X-Received: by 2002:a05:620a:230e:10b0:94b:3ad:634c with SMTP id af79cd13be357-94d49df38b5mr544074585a.6.1797443836364;
        Wed, 16 Dec 2026 09:57:16 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm228915185a.8.2026.12.16.09.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:57:15 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 12:57:12 -0500
Subject: [PATCH v2 1/2] drm/msm: Split GMEM base determination from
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
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v2-1-2e079d2b7264@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797443833; l=5572;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=3Y9aoX6wwZkxVFh3O4VGHIIkmcJJVsxshR5CfGvJc7k=;
 b=UTEJ3kDKb8HaCKyHx0zzAdxAaEhpBcJfFBlJj4a0tNG/iBPVYwrjqfnQ1GHtfUrqI7iuliNnp
 0AZYRWSSUfSD7kT6sxVZBJ1336prFzM231grAG1Hl5dSXZ1sK0r7zIg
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

