Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859570;
	b=KD/WrCJII95u+T1lLctsyey75H52VJOoOGqYxS/5KFvXLtQksB8Xr8OxGWE0d6D+bm7N
	 A/K1eRybA7xpYgfq1Oms/1uH48dfyEUpilbDna2HuO/lMlUbj7Kls0rohPuUkBVKTG+jN
	 wyqhAJ3KTMa7oBCYwfwZC1bvsh/ttB5b4mrQYmQBSI9JVDQwqjb/TvsEjQIhtoyc9vqni
	 Eb73ZcBHUN3XdEWDEM5r5HD981Jku8JtzmiF+GejMVRyBGEvobWQ+FiHQ/l3PopEwyoKb
	 t8kimTKKBF1oPidecEQ75Ph5lmSIz+1MvENXK2vNljccIIpI8MGfPvUKdi8+5SkpRJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JTopFPRE1SjKT5P+fZPLv9JGFdEnsVZq9GtRvNfkKzc=;
	b=NwDOom1NDOt5HgcMZyZ77PK3ijoMHF371ygamlYa88s/w0i1GI7fy55syXy/v7UbR48A
	 lkwOrxxeC6m2CD47axumPEpA2HkDcBTjTrLdSyjcKe2CLTe1oO1R6up5W5TK1RLhKq2Sv
	 R8U2T6y3NUwNfJb57Nqn402rQ+TBLXmmK5zeg7DP6QAsswVSdAajXH316Wls32+EeHxgh
	 l4hWA9HTLdZJPL8GMonLkVyLjkY+mhERBY5otAY468WgEWvQJuuk37z/0Ld/RbymkoIVf
	 /MWveeY2BGgA2jxCpW70H8Qamc0bKG8j5POJVaxouHNRLVA6dP+Btyng2L/64nrzMFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sR1ghxxl;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3521606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3521606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sR1ghxxl
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5593a1c6c2cso1170561cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796859569; x=1797464369; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JTopFPRE1SjKT5P+fZPLv9JGFdEnsVZq9GtRvNfkKzc=;
        b=sR1ghxxlHCheR0/r7dHvBW9qTkrBxfFgSjcIyyQ46F4SK+cjVjikyf9/rSLE8Ut957
         43RDc/T51bgFHeHfCN08M6evxHzB0VHEdIbKh1QSxqXRqYU+u1miTvZfzMBS01xGlGue
         /8+XRrrL+bSxuAlMGVf3Bay0Hq1/ZqbzkZIdhHECPJuFAKM76/7M33DErFw+/rZldA4f
         gtksupg1s3wlMU1syLKmKIKpqxiYmT7GTriaDJZ7AOqlQzgEzgTBQBakdSVQv2eU/aKL
         +F1Fm9yF+alu+8moFTwrG0QXJEy5+yoIp0yp+JSMLwBevDPk9YtYFUc9dbGI/4UZBNBz
         +Law==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859569; x=1797464369;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JTopFPRE1SjKT5P+fZPLv9JGFdEnsVZq9GtRvNfkKzc=;
        b=zLIga2JfvJuOs/oZYuzCXWFZ/L+D9rsQGfM16GnyW9gbKBafB8ftT6UthOmS63LEKS
         T5UIgj97vF3pGhAe4GwhqcleHo1D/Y1E+RJbp1J9Fijh/bEJNUSQ5BevD3fckTNoz74F
         EedY0EcyzYtRizJkfRbiZxTkXQIStjUVLlo6Na5B4vB2WZE5yCt+P7cZw/Wt6+lCz6F3
         MffD85KlP3oJA6GjB3LSAO9AYSLe57Llp+RYp5mkJEFhETLBoNEyZ9pUqjPLZtax6dI9
         7AxymMR75peZM60QepFUWXL2Z6ij0GYOCLHLrCpQgfrT5/4o12wpCjuIa6KlyaaPPoKT
         R19g==
X-Forwarded-Encrypted: i=1; AL+hErEeNtr8IJ6LhXP5hHD2L6YUOpLwy8zNfET5pSQG7NcTz+36+dr7JTAkfapQFXY1ufrM9nKvZ/iHqzIv/Q4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtaSuC2B4Z8eDvFP0F1myCMlY7MV/BqJT39tLsMgeL8A92G+QG
	VUWFf4q+qEtTIwOTJPcsHfXbpZ7YB5MYdViEKe/Pf/BlI7GryZZDEjYO
X-Gm-Gg: AZFdTZds7L5o9mtHZ4NlWmr362KcX77Gh74TByumFC1yd5++lm9KPbmKZmhSHd44IRT
	DN1YPwYil5RgG+eow4h6hSy7pDR6V+h7rUc/ROjBt3d2cjyxZyV2XDojWGNZ4g7nWhamtY383FK
	/BvZnMP/8JTetAq323a6PJEk8vkX1UmGi6FtoHpDLKEawPbKKNgJ37An/9Lznp42UJeAYX0Gh67
	dQ7nRdAjy5QUBWffn4keDy2izufaEnAQtVceHQDCBfDhD4ALTBrvVQngJZsVYbX20fTMI1zh2v+
	hNmJtraDzs92MQdcTy5Px8GMkAbUWrusga0JXdP4qd7x8cHIW92c8DUNzhMLTOXzEUQPlRhRQSK
	HlAAsSOvXbM8y3VLq6A3PT+DxIp9kt2LpdbH8PUTsLKq9N1PZlX2OuGFpIs3FF/Ubtj5oqT5lMv
	k7ht9SLE4r1E/yMv0QxkH5BXWy3SXQowWWodq49w65pw5Ft0MiL/drWcgtbj2ld+QMdX2Y/JsQt
	uyD082iVusNU7OUqkQeVAxEwJtc4sHSx2Cj6D/65av6crbehtEuDWteZUALR8C4SvEGLVAIcci4
	UpuGOH3hcCY2jLtPAWSLR8VkbLYstm1jRVN9vmW2f+2XYYHCS8xQ3kF3/RwOWz4FeA==
X-Received: by 2002:a05:6214:1d2e:b0:921:ded4:98ed with SMTP id 6a1803df08f44-923c34321a7mr91151446d6.0.1796859568818;
        Wed, 09 Dec 2026 15:39:28 -0800 (PST)
Received: from [192.168.50.231] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c315c381sm29094246d6.25.2026.12.09.15.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:39:28 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 09 Dec 2026 18:39:26 -0500
Subject: [PATCH] drm/msm/a6xx: Create preemption counter record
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
Message-Id: <20261209-drm-msm-preempt-counter-v1-1-105307c82aea@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MywqAIBAAfyX23IIJPexXooPWWnvQYq0Ion9PO
 g7DzAOJhClBXzwgdHHiLWaoygKm1caFkOfMoJVuKq0MzhIwpIC7EIX9wGk740GCnVHW+bp1xjv
 Idfae7/88jO/7AdCxVzBpAAAA
X-Change-ID: 20261209-drm-msm-preempt-counter-890abf57b9fb
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sharat Masetty <smasetty@codeaurora.org>, 
 Antonino Maniscalco <antomani103@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.14.3

When we initially brought up preemption, we thought we could skip this
because we disabled save/restore of performance counters. However it
turns out that the counter record is also used to save/restore
RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Create
the extra preemption record and set its address in CP_SET_PSEUDO_REG.
This fixes save/restore of RBBM_PIPESTAT_* on preemption.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     |  7 ++++---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h     |  3 +++
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 11 +++++++++--
 drivers/gpu/drm/msm/adreno/a8xx_preempt.c |  6 ++++++
 4 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 4f047e260621..04e3626d5749 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -466,9 +466,10 @@ void a6xx_emit_set_pseudo_reg(struct msm_ringbuffer *ring,
 	OUT_RING(ring, 0);
 
 	OUT_RING(ring, COUNTER);
-	/* seems OK to set to 0 to disable it */
-	OUT_RING(ring, 0);
-	OUT_RING(ring, 0);
+	OUT_RING(ring, lower_32_bits(
+		a6xx_gpu->preempt_counter_iova[ring->id]));
+	OUT_RING(ring, upper_32_bits(
+		a6xx_gpu->preempt_counter_iova[ring->id]));
 
 	/* Emit postamble to clear perfcounters */
 	preempt_postamble = a6xx_gpu->preempt_postamble_iova;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
index 2ab8e29ca781..e5948e261b90 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
@@ -89,6 +89,7 @@ struct a6xx_gpu {
 	struct drm_gem_object *preempt_bo[MSM_GPU_MAX_RINGS];
 	void *preempt[MSM_GPU_MAX_RINGS];
 	uint64_t preempt_iova[MSM_GPU_MAX_RINGS];
+	uint64_t preempt_counter_iova[MSM_GPU_MAX_RINGS];
 	struct drm_gem_object *preempt_smmu_bo[MSM_GPU_MAX_RINGS];
 	void *preempt_smmu[MSM_GPU_MAX_RINGS];
 	uint64_t preempt_smmu_iova[MSM_GPU_MAX_RINGS];
@@ -215,6 +216,8 @@ struct a6xx_preempt_record {
 
 #define PREEMPT_SMMU_INFO_SIZE 4096
 
+#define PREEMPT_COUNTER_SIZE 4096
+
 #define PREEMPT_RECORD_SIZE(adreno_gpu) \
 	((adreno_gpu->info->preempt_record_size) == 0 ? \
 	 4192 * SZ_1K : (adreno_gpu->info->preempt_record_size))
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index df8d4f3e8d4c..e1b528a0e1ac 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -265,6 +265,12 @@ void a6xx_preempt_trigger(struct msm_gpu *gpu)
 	/* Set the keepalive bit to keep the GPU ON until preemption is complete */
 	a6xx_preempt_keepalive_vote(gpu, true);
 
+	/*
+	 * We do not need to write CP_CONTEXT_SWITCH_COUNTER_SAVE_RESTORE_ADDR
+	 * here because the CP firmware stores the address of the counter
+	 * record in the main preemption record and looks it up from there.
+	 */
+
 	a6xx_fenced_write(a6xx_gpu,
 		REG_A6XX_CP_CONTEXT_SWITCH_SMMU_INFO, a6xx_gpu->preempt_smmu_iova[ring->id],
 		BIT(1), true);
@@ -306,18 +312,19 @@ static int preempt_init_ring(struct a6xx_gpu *a6xx_gpu,
 	int asid;
 
 	ptr = msm_gem_kernel_new(gpu->dev,
-		PREEMPT_RECORD_SIZE(adreno_gpu),
+		PREEMPT_RECORD_SIZE(adreno_gpu) + PREEMPT_COUNTER_SIZE,
 		MSM_BO_WC | MSM_BO_MAP_PRIV, gpu->vm, &bo, &iova);
 
 	if (IS_ERR(ptr))
 		return PTR_ERR(ptr);
 
-	memset(ptr, 0, PREEMPT_RECORD_SIZE(adreno_gpu));
+	memset(ptr, 0, PREEMPT_RECORD_SIZE(adreno_gpu) + PREEMPT_COUNTER_SIZE);
 
 	msm_gem_object_set_name(bo, "preempt_record ring%d", ring->id);
 
 	a6xx_gpu->preempt_bo[ring->id] = bo;
 	a6xx_gpu->preempt_iova[ring->id] = iova;
+	a6xx_gpu->preempt_counter_iova[ring->id] = iova + PREEMPT_RECORD_SIZE(adreno_gpu);
 	a6xx_gpu->preempt[ring->id] = ptr;
 
 	ptr = msm_gem_kernel_new(gpu->dev,
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_preempt.c b/drivers/gpu/drm/msm/adreno/a8xx_preempt.c
index 0e0503ed54a1..84a673765454 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_preempt.c
@@ -233,6 +233,12 @@ void a8xx_preempt_trigger(struct msm_gpu *gpu)
 	/* Set the keepalive bit to keep the GPU ON until preemption is complete */
 	a8xx_preempt_keepalive_vote(gpu, true);
 
+	/*
+	 * We do not need to write CP_CONTEXT_SWITCH_COUNTER_SAVE_RESTORE_ADDR
+	 * here because the CP firmware stores the address of the counter
+	 * record in the main preemption record and looks it up from there.
+	 */
+
 	a6xx_fenced_write(a6xx_gpu,
 		REG_A8XX_CP_CONTEXT_SWITCH_SMMU_INFO, a6xx_gpu->preempt_smmu_iova[ring->id],
 		BIT(1), true);

---
base-commit: 0cb45615a9892463d37b19853e44cdac5ae4fd20
change-id: 20261209-drm-msm-preempt-counter-890abf57b9fb

Best regards,
-- 
Connor Abbott <cwabbott0@gmail.com>

