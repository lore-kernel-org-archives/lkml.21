Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914694;
	b=3F5Z+dZU9Bzo+4kOr9c75Rc9STkC2vo8XXPmMMUe9Hzjc/2/5HQ0zZ7GXO+d3CHvGAUk
	 VUpeSMdRCXFkfBS0hRmJgXRP+M6jd+dUR6fLOYISX3dKH5onZt8YRQZr4161cmHmgzzyR
	 z7KGnR96/f3Yznmj28dUfE59ItaDjvDLMqapeGjkH6nf/RMfow67cG3d4yrQfRiGM5GtX
	 BdSOrPcnZEYdre6W8oXkUPd5QrKrYhT088SokLTfNaRVCDq/NKI4k7rna9nJliYvsSa0G
	 voYJQbRVJHg3uwwu6EqNIvhfH6SJ2RzPFxK0AaoWXkSYrqZvM12p8H9ONOnROmjEODw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=SqYbqaRCMoVJtZ4cAk9JEvyVgTq3V4exE/0Kp7jaUQ0=;
	b=t8BeAuMqMdV/PJz7PzuGWCsIURr83DsJNrkr4kQmXuq30oivTCdUGOzj4bonQs1aLat3
	 r3MAOdMHE4MjgJtu6WzdpLTWSOxkUsge5bKMYRamEi4vYTR0ujBNmCJcKLpBJzwX4k1oy
	 O5yrpw27xOrsWo0bsEf4aRnTUor3aAeyG5TwOIoYwuiRwYRnX8ksF/ZAPMdYzla0xR7dM
	 3L5pB72oUkDe2YrZSh+jUKnBa2x4jRBYzO5ECaU1dnFMJ30466yMJ+juKp5I28/rL91RC
	 9nOcVcyDE7pkRPq5OJ2VW0++n3RfB9qe/uKY4OREd84Nuodtj+z6zLm+dIWI/XCCguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR5FJsRs;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0749606A691
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0749606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR5FJsRs
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93cb60c9315so34938685a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914693; x=1797519493; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SqYbqaRCMoVJtZ4cAk9JEvyVgTq3V4exE/0Kp7jaUQ0=;
        b=DR5FJsRsNBTYZbR2YFwktAaI4ZfXvmTPaMc8Yz/SxTCDiXFSf4nFCGePoo7BnRERKw
         QppPbAbKFhIcpTT2P/vWqHL4jsQiQ3rxC2VMFy9Sz/ChTPA2T/omvnYN8ZkXQwdyWHxz
         PxqL/MJGdbYeVe/qWabjWxs1KGC8YkSkCMdREXJcB+eBUSaDdzJq3Aa22e+OJ6oaOnRb
         go7HwAbJ3YC4cH5kFoDFTdHAw9jRqk3VamoFV25R+AdDfLvV6WJo9nYNgzgXt7HUuN+i
         eomrwKWQyGlfe+WpqdWXSnomsspyBKp9bNr7B5lmkn4p4urknhoYqEI1YL97XIoOl/V7
         CXag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914693; x=1797519493;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SqYbqaRCMoVJtZ4cAk9JEvyVgTq3V4exE/0Kp7jaUQ0=;
        b=16gan30JnOE/hNekt6nUWVB7r1p1oObjZACnfECBOYVdiJKkzkpCv7A7aAuWqZ8n/o
         PmlneGe9mv421gdsDekY2jli4iMqQR+WoxVDu0GZG0TTGVxolC7eNHuT3iT4XYOhJkoR
         6MbSE28YdZHhy+HpntTeFuS8sZJZMBodmO6DMjSGLSuDkyIuIOZ85WNUFA0G0PsOMTqs
         WDbhpnBYAfGhB1lVOin13Z9GZau40NOPML1B/t1OSZh4Wg0JkUCkDGZrlNlUJRQ2ppv/
         VPz+qDYQzNiccP38rLFH68SltKMxVIThW8l+/WMa07SMZ3x0y0GnDprPf2pkxMx/rN6Q
         AxYQ==
X-Forwarded-Encrypted: i=1; AL+hErGQ7b/0wIK2rGkIED7LyMlmeVzcX8DYVU+H5gW/cImp85ex/t7HPME1SRZ8GLrgC8uwEEjO2ZsfL9wOiMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z5/DuYCkSx+XGXedbLi+yH4cvWyg/xpNf/TefaATy2ayWuxxg
	BNS/CISsvGVUXaxg5JJHkfkgRbtjKlTWXrlBXIW8UuXYHxhzTR8N3Euf
X-Gm-Gg: AZFdTZfcrbxUm3k6WXqry9W5oi5u4E9OMdya4Bv1DVdTDv0iUgxEhKSMGN+wA1jZJdl
	4h331b7JJNruzbT11b/mCHpBsmZnM9WItfrety3mC5jMgem9wzkpx56wrMuPFIBpJ7W0MsklcJS
	n4Pqjcxu9inHlysf1Nmt5IG7EjTXwB4ZycjodoXBCxeWQH1s7pod4rodSmnAagc+xWiCFEPhVBn
	qH15TSzvqdnCjxURlY40xUiyKiqMZkf68LVeaAcjnZ/CMOrG3Z91ysqtFRYbSMcHSEB8W4kCCHa
	sMtC3HCT82s6nnBygDNuXfeFxmSgrncxOcp8yiBBJ081J60p59ET5oClLn8kIneMKzMmNycHsYh
	vjo1YhKJD5iZw0pwGupQkdOzphA9E87lENvJwLbZGDD2B5JqAttQDzGobLbTe4oPXpZP/wPO60d
	rrGIDy7kTzf1/qAl7jAgeCsaY9dyECPV5+KRg6YHwVGw3Etl78idnoBPErX3vYMIv58gg8Z9NIA
	KnZhsM0cCV0mwY0uDUP3CkR80fKxLwNudhaIrpRrjs7I/a9KswWJbhbRYl+PolMrb/emXtyg3Cg
	boctRZ+ShIzc2ZaKdYzakJ7hpupKEMmKTdRlvvIfx7x2X3xHYEMr5zbTGs52t/N6BQ==
X-Received: by 2002:a05:620a:128a:b0:949:ee76:cfe3 with SMTP id af79cd13be357-94ac910dc37mr802759185a.0.1796914692817;
        Thu, 10 Dec 2026 06:58:12 -0800 (PST)
Received: from [192.168.50.231] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac442bb74sm454802685a.23.2026.12.10.06.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:12 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Thu, 10 Dec 2026 09:58:10 -0500
Subject: [PATCH v2] drm/msm/a6xx: Create preemption counter record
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
Message-Id: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBREr0L+2m9KDUJdeQ/DopRf+ImlpK1EQ
 3p3Kxcws3ozmZkdIgWmCLdqh0AbR/ZLAXmqwMx6mQh5LAxSyGsthcIxOHTR4RqI3JrQ+NeSKGC
 nhB5s0w7KDlDaJbf8PpYffeGZY/Lhcxxt9c/9v7nVWCSai2hNJzXp++Q0P8/GO+hzzl+gqYUrv
 gAAAA==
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
Changes in v2:
- Fix A6XX_PREEMPT_COUNTER_SIZE instead of duplicating it (sashiko)
- Link to v1: https://lore.kernel.org/r/20261209-drm-msm-preempt-counter-v1-1-105307c82aea@gmail.com
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     |  7 ++++---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h     |  3 ++-
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 11 +++++++++--
 drivers/gpu/drm/msm/adreno/a8xx_preempt.c |  6 ++++++
 4 files changed, 21 insertions(+), 6 deletions(-)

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
index 2ab8e29ca781..6a473e5c9b51 100644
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
@@ -224,7 +225,7 @@ struct a6xx_preempt_record {
  * preemption counters that are saved immediately before context switch. We
  * append it on to the end of the allocation for the preemption record.
  */
-#define A6XX_PREEMPT_COUNTER_SIZE (16 * 4)
+#define A6XX_PREEMPT_COUNTER_SIZE 4096
 
 struct a7xx_cp_smmu_info {
 	u32 magic;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index df8d4f3e8d4c..01a204d51ade 100644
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
+		PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SIZE,
 		MSM_BO_WC | MSM_BO_MAP_PRIV, gpu->vm, &bo, &iova);
 
 	if (IS_ERR(ptr))
 		return PTR_ERR(ptr);
 
-	memset(ptr, 0, PREEMPT_RECORD_SIZE(adreno_gpu));
+	memset(ptr, 0, PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SIZE);
 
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

