Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165105;
	b=dQkaFUqHopFbe3gjlWNiN1lVVBDQMZTM89FAc7Y3Ie062LhIne01s3KDsOf5TIy1Om/0
	 mqvPmhJPuYQkEG4FYsVhJrAOf9+tDv9Bq1P24enH5w2FWySI91sBILy2Qqz7cajJCiDDI
	 9Z1ELrMo0CBB8r3UTuSqI3yyCqOUhB/2NuOXK7NBTimhqi/NLdGs1SpLIV8KTbPNfP/9m
	 iTcTgSt/+mlZ0dAB6Tzj+juf8jf1fYhEPvsShWB2eE/OiYQ0Z68t47nPFEebC2lqQuHHk
	 mqEgEHFY0OnTwonXUcXRtOsKA6iJZ/a1UM1038p/Qu2dGZEyw2PBAuK1YSTAdoZHVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
	b=YoORpJx5nk5QbH8hr8NE8w1xXoOHEryvNFv2gMiY5mnJHKwQ8tCdiJtGzR+anYt4LOGZ
	 SNHoLjVBF6cvSArqPIDNg5V56W0+8vd55XVmYWmWSzv16IsF8AbdvYAlij/g4inSZqXkU
	 5onxcHEHpCFW3cBb3GzbxJnYp2i6TYPmqBB2Z+nwzW2g3NqaI9Sy0SjSa39YJd15Kl5ue
	 Oei8fcyfWh931X/ngYYiovHxLaBfFewbN59ePpqWg2CNputoYUorCjDR6MgPxuLffYLjB
	 zNKTBtsNhgwNDdZh0fu8D7Ibvrcq8EAFSl+0sR/NZVLou8LtVYBTfFQCtAXysNJWmAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rthRZyJh;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14928606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14928606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rthRZyJh
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e10f298b25so114982b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165104; x=1797769904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=rthRZyJhGYhW4I+E6g3wUo79du7xOR1Ram1n9uxoZKYMBEvlYcUX+8QZCn5v/Srq39
         7zin3Rg3SMBCbs+IdQu1X6nTjQeeXgU0A0qpap1XGr9ZsaLdBkCFoVXEDfEYCQsCeMiH
         7wVgjcflr8nTvFZoIZVST5RHQiX30LHxXwxRX2azWQ6MEEM/6P2Np25ssE23eJKwV91W
         tZpxpIOS+udTH/Bg3+LX1XwvN6ILUp4V8I2/BZUYhyvyYpUXt7fK1SzzM9Y980nBI1a6
         iMQJBaEtfdKg5Vkcv1A3E/RZyD1OcsFFO3LzP27Mi6/AGOa4q7eNNkujhs4urWd8zQOT
         lEyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165104; x=1797769904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=lx/xtBF8LsMN8fl5sSv7pP1YWUVZF1ert2V3RMWuNGUGf4mozQsdvLp/LOBpuBk1r0
         eH1t6sb9wp0AkUCkNne7Oy64GMQjl5ZhAj819gHYlBTekbkoCchjlI8Nj77e0LL+2S1i
         e9GxDfua4DCQ9OsuOp2Y/keYaMc7SeXhJSM+/hsqsEwVofxmdTzYnA1bbofj+KfZ9weT
         yzr2ddm0ohYSNaBCFgIsTuplobqnegwdOE6aaNIJw9jDiKMSg/rhaFaZRkRLQqZT56JB
         xeJJJ0ThHYPlnJbhuK7xIBXWPNRfuCnVHiXZuASwlsimUdIK9QyBkHeLZM5/P3z0kTIv
         X+kg==
X-Forwarded-Encrypted: i=1; AL+hErFic5LO8jw5hRyvZIwKbUPixYZwi8wtUNAEAClZq088GcWuvd5eh51vE4aMHiWuPC4Li2bUERuoAfdgNPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPB1F/XOMxpXN8Ex8s/VRytoNaVwpIpsE+fmAxvbKbaBEdrek+
	H99Ju+4Q3H2qAjN+eIj80IW3AqLedSgARJWGt4kLt+3oKI58MBhxi/YbHL8XJA==
X-Gm-Gg: AZFdTZfyqprWqz9ckUw+LdgxfYIaU8i/dpSi+l+zPhAR29XQQk/4MlRamTJEcFgSV7v
	KXlXiyj4V01FGYXX+f2l/BcdF+FK7OtyCiBPMf1D12+07ZUSg9d35cCvwdSKaG0746s7hv04MF7
	868xmfgYSzzCuoQwCzkJrMExxKupdhMQFZ5sSGUGf3eVtUcLWoExuOrF84J0JHvDSfFK/vHInYi
	g23ryB9W7g+A3D9cKR7q/NFopdtJ2kNuL/iBUc3DYDBy2a0doCAWeAqm3sT0i2d6VzZNh8ZKj+g
	gURKC4mOu2tq08t7rmka+GihuHTV54Sfg+KG479AL/XTC3b9vy3MQDnOIJuLUKXAklw6tz7Q56n
	Kve/dauHkaOx3fSI5k/l5HLCuGBeHCULwRIL6WcK5tPrXRspPYuDYVNUjVFv8PoZQMzJ76X0jjR
	yicAg51ELlawskr6MOQeMkWn8HD5r5ISxLZpflzPwHj/qYPiO6nJp+QKJtx8e1S63Lgz/LGnf63
	9V7IfwZqfadnwyDANczBrvNqHQWv9Qj+qPjqe1RT72R1UijnDr9m7iKG7JKuEF6AaKTmVySrZss
	vXOveYnusLd7e3uVolRVbWwMFOrN+BkXg/JMvVxUiN5lqvVpvTzshJqDdPAzn3HaOXBzL4ZrDmI
	W+B8=
X-Received: by 2002:a05:6a00:3beb:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8e893a79e1dmr6406150b3a.0.1797165104324;
        Sun, 13 Dec 2026 04:31:44 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:31:42 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v9 1/7] drm/msm: Mark the VM unusable on VM_BIND unmap errors
Date: Sun, 13 Dec 2026 21:31:24 +0900
Message-ID: <20261213123131.1149-2-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

msm_ioctl_vm_bind() updates the VMAs of the VM right away, and queues
the matching pgtable updates on the job, but the VM_BIND jobs of
different queues are not ordered against each other. If userspace does
not order them, a job can unmap a range before the job of another queue
that maps it has run. If nothing is mapped in the range at that point,
the unmap finds nothing mapped, and the map that runs after it leaves
pages mapped that no VMA tracks and that nothing keeps alive.

msm_iommu already returns an error when part of the range to unmap is
not mapped, but vm_unmap_op() ignores it. Return the error, and handle
it in msm_vma_job_run() like a failed map: skip the remaining maps of
the job and mark the VM unusable, after which SUBMIT and VM_BIND fail
with -EPIPE. Check and set vm->unusable under mmu_lock, which
serializes the pgtable updates of the VM, so that the maps of every job
that runs later are skipped, including a map that was queued before
the unmap but runs after it. msm_gem_vm_unusable() is also called
outside of the jobs, so set it under mmu_lock there as well.

This does not catch an unmap that runs while the range still holds the
pages of an older mapping, e.g. one whose own unmap is queued on a
third queue: that unmap succeeds, and so does the map that runs after
it.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-214650@kernel.org
Suggested-by: Rob Clark <robin.clark@oss.qualcomm.com>
Link: https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
Unchanged since v5, where it was reworked as Rob suggested. The
tracking of whether the map that an unmap undoes has been applied is
gone. v4 also marked the VM unusable when msm_ioctl_vm_bind() failed
after queuing pgtable updates, which that tracking required; that is
left out as well, so the ioctl error path is as in msm-next. The cover
letter lists what remains open.

VMAs that the shrinker unmapped are no longer marked mapped, so no unmap
is queued for them, and a VMA whose map has been applied is fully
mapped, as VM_BIND pgtables only use single-page granules. So the new
error should not trigger for userspace that orders its VM_BIND jobs.

 drivers/gpu/drm/msm/msm_gem_vma.c | 49 +++++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index b31b0e4bb84b..9b641fae5f1e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -183,14 +183,18 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 	uint32_t nr_vm_logs;
 	int first;
 
+	guard(mutex)(&vm->mmu_lock);
+
+	/*
+	 * Set under mmu_lock, as msm_vma_job_run() checks it under mmu_lock
+	 * before it applies the maps of a job.
+	 */
 	vm->unusable = true;
 
 	/* Bail if no log, or empty log: */
 	if (!vm->log || !vm->log[0].op)
 		return;
 
-	mutex_lock(&vm->mmu_lock);
-
 	/*
 	 * log_idx is the next entry to overwrite, meaning it is the oldest, or
 	 * first, entry (other than the special case handled below where the
@@ -218,8 +222,6 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 		       e->op, e->queue_id, e->iova,
 		       e->iova + e->range);
 	}
-
-	mutex_unlock(&vm->mmu_lock);
 }
 
 static void
@@ -243,7 +245,7 @@ vm_log(struct msm_gem_vm *vm, const char *op, uint64_t iova, uint64_t range, int
 	vm->log_idx = (vm->log_idx + 1) & ((1 << vm->log_shift) - 1);
 }
 
-static void
+static int
 vm_unmap_op(struct msm_gem_vm *vm, const struct msm_vm_unmap_op *op)
 {
 	const char *reason = op->reason;
@@ -253,7 +255,7 @@ vm_unmap_op(struct msm_gem_vm *vm, const struct msm_vm_unmap_op *op)
 
 	vm_log(vm, reason, op->iova, op->range, op->queue_id);
 
-	vm->mmu->funcs->unmap(vm->mmu, op->iova, op->range);
+	return vm->mmu->funcs->unmap(vm->mmu, op->iova, op->range);
 }
 
 static int
@@ -718,13 +720,20 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
-	int ret = vm->unusable ? -EINVAL : 0;
+	int ret, err;
 
 	vm_dbg("");
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
 
+	/*
+	 * vm->unusable is checked and set under mmu_lock, which serializes the
+	 * pgtable updates of the VM, so that once it is set, the maps of every
+	 * job that runs later are skipped.
+	 */
+	ret = vm->unusable ? -EINVAL : 0;
+
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
 			list_first_entry(&job->vm_ops, struct msm_vm_op, node);
@@ -740,7 +749,17 @@ msm_vma_job_run(struct drm_sched_job *_job)
 				ret = vm_map_op(vm, &op->map);
 			break;
 		case MSM_VM_OP_UNMAP:
-			vm_unmap_op(vm, &op->unmap);
+			/*
+			 * An unmap that finds part of its range not mapped
+			 * means that the pgtables no longer match the VM, e.g.
+			 * because it runs before the map that it undoes, which
+			 * userspace queued on another VM_BIND queue without
+			 * ordering the two.  Handle it like a failed map, so
+			 * that such a map is skipped when it runs.
+			 */
+			err = vm_unmap_op(vm, &op->unmap);
+			if (err && !ret)
+				ret = err;
 			break;
 		}
 		drm_gem_object_put(op->obj);
@@ -748,13 +767,19 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		kfree(op);
 	}
 
-	vm->mmu->prealloc = NULL;
-	mutex_unlock(&vm->mmu_lock);
-
 	/*
 	 * We failed to perform at least _some_ of the pgtable updates, so
-	 * now the VM is in an undefined state.  Game over!
+	 * now the VM is in an undefined state.  Game over!  Mark it unusable
+	 * before dropping mmu_lock, so that the maps of the jobs that run
+	 * after this one are skipped.
 	 */
+	if (ret)
+		vm->unusable = true;
+
+	vm->mmu->prealloc = NULL;
+	mutex_unlock(&vm->mmu_lock);
+
+	/* This also dumps the VM log: */
 	if (ret)
 		msm_gem_vm_unusable(job->vm);
 
-- 
2.43.0

