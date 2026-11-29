Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942818;
	b=Bjx+HmF1fXhe8J0S/ebJ0htyBaPw5kpAXVezD/SvhRV1epWcIGh2CF4yB0bLgfCyuigi
	 ggHoBbaawTlb/j1GN5rQ3DWhTFsZHPOL1ScBLDngiCKW6UDkWeLqYt5G2fYMY8niaqBCj
	 fLuz+uXr96aK822f5RgLXUGq7kmBO/bwic94xLslqQ7kQ6IveVZpfFHfg/+3khaXc60WC
	 jIQFlgTTvSnNtjVWG1wUhF1uSgBgCjI2Zp4EaRA2fLGL4O+wTRsLDHiAzRiOkem1vQsbn
	 EPtTiiEnTF/U0CrL8cSGW2F/XaF8QnYcPuJASih+sCgrMqXQ1Smx3YPF255acx9sfww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BjRdAvV7vfpefgvPjOIwn3YOZ/jl6nYphxqQ3ULCIJ8=;
	b=UuN5opNA/SQDGMlD0ft7pjDB7pP4u8j7t9Um/bKtAKBxHmHyMB3/25CEQESgVoWbptIi
	 RC4cWOrDucYHXDVYs9jh+h9QtNhwfIolBY0nSd/H9N98r30luoteKyChp5aI4xP51Jmml
	 8w9fOkvn0F8ezK39ENaNIgrxkZmw5UngxPvI0zZdgSAU239FKiFc8Nec5d6kas9jORRTn
	 dBPSziQBISFAcyNGKCc3IDqgvbimoNZDuVAYdr4wVzfkQwHhq7FJ8Y2D+cl720i6EYxZ5
	 j7rsMWgmMBoWVFa4WBCv0x/VfrwJinX1RVbKLNlIZJ073V5yjkKs4n3L+w5Ne/btJmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5D+WwHO;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFAC606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFAC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5D+WwHO
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4296477f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942816; x=1796547616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BjRdAvV7vfpefgvPjOIwn3YOZ/jl6nYphxqQ3ULCIJ8=;
        b=q5D+WwHOWxJfUfAsl5IKVWgsb5Jy+pehtlDp9YKXYG97A7jXjlRizm+4sc8TL2rkpS
         Qs/iLF4/ZblO25MmrpCaS/iY45sYDj9iofHVhFh4Z992Rp4ubIdLVoqRgFZFK4DiErCk
         Yssk5JrnImh+lv8bis9ItdwXPlzEsMFE0XnIwMjWEsyar+HcDXPGgqT9l+UbVXp6cpu0
         jkzvMvZCwVMstraFZLuM+Oi4WJjES+bt0dqDKpU5po/RtzenUXBFqnTBm/+8zgLFOQcT
         bKnYQpeww/B5Oeoq30DUUKtXpGx+VxpEOGE0ALSW0LFDdmy+z37vlzh3x0D77kS/eOrG
         ygJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942816; x=1796547616;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BjRdAvV7vfpefgvPjOIwn3YOZ/jl6nYphxqQ3ULCIJ8=;
        b=rQ23I8ScSp5GjvCMp2GnJuOj4OV+SBsTvLhVq+AC3WgN0Wug8QzPujL0p/LX0wDNFa
         wQzSSg/ziytYr7nzU/08vZBDM8JATYyeFBEqs/DjLcCPPhD0eh7WqQvked5dzNxYFQMx
         bxTTgBkP7mUnxbytCevtYrTRoUkE4afuwU9pGiey/I+voHSET8p7TkEI1sP6YZdmpBzc
         KlK5oTWLE5eqwioV+3Zepd0yWfvmqHEtStmm96oGPA+Sckp4LxDDyl4faRd1OOjIkjZP
         E01n6fRdwIeRVIedSqtb4nZwetFF1htZFn2kTEz8oVJE6D5KcoKBB0ry1gsNSfYFQhXR
         /+IQ==
X-Forwarded-Encrypted: i=1; AL+hErGTLHNGVq3CnxUdgxU29rxaZWXAHv9Syk0EG3107CPAuqpiOIm1dEpspPQqFPylDbwvYh8IClw922Ms5LQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3pgA3DmfBUFvwQtrZLtSFa2v/TFQxlL/aPCq6/JR7yQR2Xh2x
	xJJTD8ljV2J8E6McnRO/NPZkIFiHe3BSrQGaayvgZ4XGXoGL8Z0XIl22
X-Gm-Gg: AZFdTZeKarmkLDRCzaHTg84RbqOqeusPl4Zf87WXIe9bfk4bO+WFZdei/5pYLO4dgmi
	g4jTgBa5wJrFNOF5NvCznykqZ0GxnhryJvYj5X/CWWMXRrfUGEKH7BTVT4HcswmQ/Nva2dMR8AU
	DBv/G1y16cqbXRrg1OhwzAwlNg+FS7HYwJ3m8+TqozTNEXB2vsOgtMvQow7tP+3vuhvIxPbjkaU
	351SnD9lFP/AidnFLQ7h/KmRe8F6uHswNRREQshY9bsktw8hiLsFv/JDQlZ7NuFSJtvc/Gv4Wop
	CYtpl6Ese7Qt6GecDRGszrnPaWRPuxggcElxbFJI+PtVOM5/X65zAs89xeOjaPIeteq19BPUulM
	qCgZSEgw+qsz29YKyvas8k2F9aZDai16GP49UWFGJ/rSjCjJZCcUs/BDCajhQLH1ikNhmh5wL4k
	/7qlomD66dDCdzQ6jNMcHyHz/XFKXdqMLLqGSjqY2WoQ2LlyfuLvf/qrxvXpjMaZoxeYal8/q3y
	CLDGivewyzWl5ZjIBmIcAuhG3FIYFCY7cHrK94hyBCavZ1m1WM00ogWub+hbDt7TExTxkTqnkHl
	J3T3/Nm0/lGj5nPfZvwfeSoYTST8PhfrqmTKMej3QUpDpyEvgnSQG9x49vahfOAgmBV4dlK42xe
	9wZK5qRs4xwfLWzSco3R1
X-Received: by 2002:a05:600c:800e:b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bb8881b9d7mr618645645e9.19.1795942815326;
        Sun, 29 Nov 2026 01:00:15 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b2c5sm818074695e9.5.2026.11.29.01.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:00:14 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sun, 29 Nov 2026 12:00:12 +0300
Message-ID: <20261129090012.183245-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129011759.1025516-1-vlwwwwww@gmail.com>
References: <20261129011759.1025516-1-vlwwwwww@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On GPUs without per-process pagetables (a2xx-a5xx), every context shares
priv->gpu->vm.  When a buffer is shared between two processes (for example,
an app and a compositor via dma-buf), closing the handle in one process
calls msm_gem_close() -> put_iova_spaces(obj, ctx->vm, ...), which tears
down the single shared GPU VMA while the other process is still rendering
with it.  On Adreno 306 (MSM8916), this triggers continuous GPU IOMMU
faults and display corruption.

Skip the per-handle teardown in msm_gem_close() when ctx->vm is the shared
priv->gpu->vm, and instead tear down that mapping in msm_gem_vma_put() once
vma_ref drops to zero — matching how the shared priv->kms->vm is already
handled.  Check has_vma() before waiting on fences or locking priv->gpu->vm
so GPUs with per-process pagetables pay no extra cost.

After waiting unlocked for fences, re-check both vma_ref and fence
signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces()
so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v3:
- Use msm_gem_lock()/msm_gem_unlock() directly in has_vma() instead of
  guard(gem_lock) so the patch builds on v7.4/drm-misc-next/stable trees
  as well as msm-next (reported by kernel test robot and Sashiko AI).
- Fix the commit subject in the Fixes: trailer.

Changes in v2:
- Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
  under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and priv->kms->vm
  to close the TOCTOU race with concurrent msm_gem_vma_get() (reported by
  Sashiko AI review).
- Re-check dma_resv_test_signaled() under the lock and loop if a new fence
  was added during an ABA vma_get/submit/vma_put cycle.

 drivers/gpu/drm/msm/msm_gem.c | 63 ++++++++++++++++++++++++++++++++++-
 1 file changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..d224082cd 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,26 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
+{
+	struct drm_gpuvm_bo *vm_bo;
+	bool found = false;
+
+	msm_gem_lock(obj);
+	drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
+		if (vm_bo->vm == vm) {
+			found = true;
+			break;
+		}
+	}
+	msm_gem_unlock(obj);
+
+	return found;
+}
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -69,6 +87,15 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (!ctx->vm)
 		return;
 
+	/*
+	 * Without per-process pagetables, all contexts share priv->gpu->vm,
+	 * so tearing down the VMA on handle close would break other users of
+	 * an imported/shared buffer.  Leave it to msm_gem_vma_put() once the
+	 * last user is gone.
+	 */
+	if (priv->gpu && ctx->vm == priv->gpu->vm)
+		return;
+
 	/*
 	 * VM_BIND does not depend on implicit teardown of VMAs on handle
 	 * close, but instead on implicit teardown of the VM when the device
@@ -105,6 +132,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
 		return;
 
+	/*
+	 * Without per-process pagetables, every context maps the object in
+	 * the shared global GPU VM, see msm_gem_close().  Drop that mapping,
+	 * and the reference it holds on the object, once the last user is
+	 * gone.  Check has_vma() first so GPUs with per-process pagetables
+	 * don't wait on fences or lock the global GPU VM.
+	 */
+	if (priv->gpu && priv->gpu->vm && has_vma(obj, priv->gpu->vm)) {
+		struct drm_exec exec;
+
+		for (;;) {
+			dma_resv_wait_timeout(obj->resv,
+					      DMA_RESV_USAGE_BOOKKEEP, false,
+					      MAX_SCHEDULE_TIMEOUT);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref))
+				return;
+
+			msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref)) {
+				drm_exec_fini(&exec);
+				return;
+			}
+			if (dma_resv_test_signaled(obj->resv,
+						   DMA_RESV_USAGE_BOOKKEEP)) {
+				put_iova_spaces(obj, priv->gpu->vm, true,
+						"vma_put");
+				drm_exec_fini(&exec);
+				break;
+			}
+			drm_exec_fini(&exec);
+		}
+	}
+
 	if (!priv->kms)
 		return;
 
@@ -112,7 +172,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	struct drm_exec exec;
 
 	msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
-	put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
+	if (!atomic_read(&to_msm_bo(obj)->vma_ref))
+		put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
 	drm_exec_fini(&exec);     /* drop locks */
 #endif
 }

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

