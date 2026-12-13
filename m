Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165123;
	b=Jx3f8tvTJ+gYkb2I5VvEBrMAyFCfw/nKD2oKP6ORBNhrrpG2E5f2/bfR/2hSd8zzk2jW
	 TWymDED0ODW/Cc3v6zCnoCku6yVSP1Yud8xXL5L7wO8n1nhjfYWg9r35QeOuqAOfvKadA
	 OX+lzKAzmiE8Ql9pPspWbu6nazjjLGk4dqehdQI+dbf5dGkfQc+dO0RJEGoM8JG5zh9//
	 ql0oj2Gnl4Try/9Qt8xWfqxJnRwpZwqrD0EOw9DzGg2P1aXHYPRUIQxkuD1fNDb2t4RUn
	 fuRLfkdFV0IxARQJc7AW4dKQhAyc+g156AVQwftkia2eMpi75oK9lvfG7FR8xhLEnhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y300+VOrExQK5Jx5EaoTAt+V4QY4LeDtAP3cr9tBvls=;
	b=vrZgfdOQ2qEPSxOEvfv4K98l5VIlhtRWnvMR+uqzampN64fbXxaOKE6+grEKdwewapso
	 1xAtuMUXPsUG0ssr6RPtZiRUKPh50Z3a5v4AuTE91EMG2BhXiQ7m8bMCGLexEB7gltLva
	 gectp+dbX8TdGbhbupVhfMdwJvR3TxWKqfAKTvApNQsX+CxwZoXtXykVay5Zg03zizd1b
	 cwOFeo8hAMwA91yyM0PfpcYiS3/Po/zOWLbOPEb+tdn3xTTlQI6ZvjT23vcsFvGjO4A32
	 u4PLz4IvBPJ26Mkz4yFY8uuT86ceA4rnJwSCz7Y+Sd81LidPXuHfSougFNLoxc627Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+mNjdra;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3146606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3146606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+mNjdra
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f11b4d6484so3437595ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165122; x=1797769922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y300+VOrExQK5Jx5EaoTAt+V4QY4LeDtAP3cr9tBvls=;
        b=Q+mNjdra4n/w+r1m5QPWDJ52Ha5/Ka7BXFEPuvYuY//gs3Aw6U+pSq2xZlnYCnx7lR
         R15se0v23Zv2/YYXMZnLN0vrvU478ENUhNqNqwjA7iOgeIvcPmhPu8zbVwgCfQWHFIIM
         yvXO9QJrS0irCBQF8LyGRHEcLGEQzfqH1ltVeAsxzgLiZMTbigXo5VWYVxuvpTQuAfb2
         BwyXv4Bwqq3ALsYXqz7e3JlobEm/hD2vnMjDNpNdljN/h0qiUaAFzdm9eEtodjKYBUKh
         vxmauz+eD/ojkrMXSYhutCRsiGywULMrmHjeI1J94k5++Et6XGM+rDXHCHLMcJ6Iyxn5
         T5TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165122; x=1797769922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y300+VOrExQK5Jx5EaoTAt+V4QY4LeDtAP3cr9tBvls=;
        b=nFykeVlc9fOtyAMVYQpkUFawndAPurYKWAP+rgHOTdUeyZfPx0TBB3tTLLetxRKzAO
         sVAeTG/Jow8lFOQpti5sOHSW0LlWodFmpEBYS0NJXr+IiVoQaIOeWksQi0EzLvxkWwY/
         ISrbW6rTSiRhdIk1kxwGmm5eEPDg3LWIXiNKZHONM3zhwkG3CMh0VmfeHvY7ydj2bn3m
         6gD5LWNN43tzo8xwCZU3GVUx8SUxGKiqfLkrV43O4KNM5Bw5GNOgSUhbnpDvucTpsaa1
         ATU74aqcR+Fq+t4gOgmc7FgiguBkJHOtm7C/TJYCB2EGFT8/WfIIjRmxWgjMDoA978WQ
         haDQ==
X-Forwarded-Encrypted: i=1; AL+hErHk1cd/Ac28exqUfCGUBr0iGE84rpc1YLGKdRCEGY7bD+TiwylilBPwHanVT4zsxWFiaqMd1SQDXd9T9iE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnhtZTsvAD4bS3N/632GstH54m4lgWhmS+f8MDevQD+tbJ2c2+
	3OCsXrbjNJRdXgr7b7UBnQiBqGRm+7AtE1MTa2UiMsxN6GApyr9mma8e
X-Gm-Gg: AZFdTZdG4jGw8lB6gL/CWVSshhWxjNrOUydP2S554PsYCUCQVjRkMjbFXRGxCj1OhGq
	Wva4xcWY7iLTBsj43LTDesloIflH9Il8vE+Byw66wzNL88FtTIButXBld+hsgnKh4GqZzpwhKLF
	LfDp+aUGQmbphVCBRdA3upU9EQiYPASOk3kzT8Y7wp/wKtJ8Ic4N/sKJ0J2gVOWeFB0cwrqUPvW
	oQJrJG/cbLp7caRODaOg/xIwo+tg9NkAujyDkYfj3fKdwSWXnytcFrZfGdHFlmFBiwyHYlEGjrP
	XWGyy57D+SbtNkk+sCHw6RvGYDxRYeq0ZvIPOGCEmClRfybq2R19iKQ/De8byDM8IDTFkGU/dM+
	5UJii1dliikK+C7n1uS7EyDhzVVzLfEAD1i/a9Mz5F+lHAo9KHVMR+SVm+c+j2boV9UH6B/g/Sr
	BZr5OZ8h3MXFPRuZTYzDTTppe/hblmcSlcV6Cp5XvmnQJAtOFhf1K5vlGjrJhk+7NwkDhmxrvRG
	1qQaXjHu9MYo5WkNFnDrLRniPdp0Hyd1KqN0T5O+EmSb7tknp1lbMe9W0r76HJBwLJhB045xD3Y
	MS9uJMFwj6kUzoNI7OrDP9027s/AUrR5ogI1R4nzUOwBxlRMIDxU2sbUqC7L+u1rVoHCLTTnTVW
	UVcs=
X-Received: by 2002:a17:90b:2d85:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b8dd49265amr5960904a91.4.1797165121812;
        Sun, 13 Dec 2026 04:32:01 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:32:01 -0800 (PST)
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
Subject: [PATCH v9 5/7] drm/msm: Keep the objects of queued VM_BIND unmaps pinned
Date: Sun, 13 Dec 2026 21:31:28 +0900
Message-ID: <20261213123131.1149-6-arpe1618@gmail.com>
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

When vm_bind_job_prepare() queues an unmap, it closes the VMA right
away, so the shrinker no longer sees that mapping when it purges or
evicts the object, and only the job removes those pages from the
pgtables. Commit dca2f1b25860 ("drm/msm: Keep objects of queued VM_BIND
unmaps busy") adds the job's fence to the object to keep the shrinker
away until then. When the entity of the job is killed, though, e.g. on
SIGKILL while the process exits, the scheduler signals that fence
before it frees the job, and msm_vma_job_free() applies the unmaps only
then, since patch "drm/msm: Release the pins and ops of a killed
VM_BIND job". In between, the object is neither busy nor pinned, so the
shrinker can purge or evict it while its pages are still mapped.

Pin the objects of the queued unmaps once vm_bind_job_prepare() has
returned, while they are still locked, in one go under gem_lru_mutex,
as vm_bind_job_pin_objects() does for the BOs of the job, unless no
unmap of an object was queued. Unpin them once their unmaps have been
applied: in msm_vma_job_run() along with the BOs of the job, and for a
killed job in msm_vma_job_free(), taking the object lock as
vm_bind_job_free() does for the BOs. vm_bind_job_apply_ops() hands the
ops of the unmapped objects back for this, as it runs under mmu_lock.

When the ioctl fails after queuing unmaps, which with the previous two
patches only happens when a memory allocation in vm_bind_job_prepare()
fails, it frees the job without applying them, and leaves their object
references in place, as their pages may still be mapped. The objects of
those unmaps are pinned in that case as well, and stay pinned, so that
the shrinker cannot free those pages either.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
v9: only the commit message changed, for the new patch 4. The cover
letter says why the pins keep their own gem_lru_mutex section, which
Sashiko's review of v8 also asked about.

v8: vm_bind_job_pin_unmapped() returns early when no unmap of an object
was queued, so a VM_BIND ioctl that only maps no longer takes
gem_lru_mutex for it, as Sashiko pointed out in its review of v7.

v7: the objects are pinned in one go once vm_bind_job_prepare() has
returned, instead of under gem_lru_mutex for each unmap that
vm_op_enqueue() queues.

The objects of the unmapped VMAs stay locked from
vm_bind_job_lock_objects(), which locks them through
drm_gpuvm_sm_{map,unmap}_exec_lock(), until drm_exec_fini(), and the
shrinker only trylocks objects, so it cannot get to them between the
closing of their VMAs and the pin. An unmap is only queued for a VMA
that is marked mapped, and the shrinker clears that mark when it unmaps
a VMA before dropping the pages, so a pinned object is resident.

For a job that runs, the pin overlaps with the fence of dca2f1b25860
("drm/msm: Keep objects of queued VM_BIND unmaps busy"), which is in
msm-next with a stable tag, and this applies on top of it.

 drivers/gpu/drm/msm/msm_gem_vma.c | 101 ++++++++++++++++++++++++++----
 1 file changed, 90 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index fbf35a30313a..1538aae3bf78 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -121,6 +121,8 @@ struct msm_vm_bind_job {
 	struct list_head vm_ops;
 	/** @bos_pinned: are the GEM objects being bound pinned? */
 	bool bos_pinned;
+	/** @has_obj_unmaps: has the unmap of a GEM object been queued? */
+	bool has_obj_unmaps;
 	/** @nr_ops: the number of userspace requested ops */
 	unsigned int nr_ops;
 	/**
@@ -496,6 +498,9 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 	if (op->obj)
 		drm_gem_object_get(op->obj);
 
+	if (op->op == MSM_VM_OP_UNMAP && op->obj)
+		arg->job->has_obj_unmaps = true;
+
 	return 0;
 }
 
@@ -717,10 +722,13 @@ static const struct drm_gpuvm_ops msm_gpuvm_ops = {
  * Apply the pgtable updates queued for a job, and drop the references that
  * the ops hold.  If ret is an error, or one occurs, the remaining maps are
  * skipped, but the unmaps are still applied, as the pages they unmap must
- * not be freed while they are still mapped.
+ * not be freed while they are still mapped.  The ops that unmapped objects
+ * are moved to @unmapped instead, for the caller to unpin those objects once
+ * mmu_lock is dropped, and then to free the ops with vm_bind_ops_free().
  */
 static int
-vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
+vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret,
+		      struct list_head *unmapped)
 {
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	int err;
@@ -762,6 +770,12 @@ vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 			err = vm_unmap_op(vm, &op->unmap);
 			if (err && !ret)
 				ret = err;
+
+			/* Pinned, see vm_bind_job_pin_unmapped(): */
+			if (op->obj) {
+				list_move_tail(&op->node, unmapped);
+				continue;
+			}
 			break;
 		}
 		drm_gem_object_put(op->obj);
@@ -784,17 +798,32 @@ vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 	return ret;
 }
 
+/* Drop the object references of the ops, and free them: */
+static void
+vm_bind_ops_free(struct list_head *ops)
+{
+	struct msm_vm_op *op, *tmp;
+
+	list_for_each_entry_safe(op, tmp, ops, node) {
+		drm_gem_object_put(op->obj);
+		list_del(&op->node);
+		kfree(op);
+	}
+}
+
 static struct dma_fence *
 msm_vma_job_run(struct drm_sched_job *_job)
 {
 	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
 	struct drm_device *dev = job->vm->drm;
 	struct drm_gem_object *obj;
+	struct msm_vm_op *op;
+	LIST_HEAD(unmapped);
 	int ret;
 
 	vm_dbg("");
 
-	ret = vm_bind_job_apply_ops(job, 0);
+	ret = vm_bind_job_apply_ops(job, 0, &unmapped);
 
 	/* This also dumps the VM log: */
 	if (ret)
@@ -806,19 +835,25 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		msm_gem_unpin_active(obj);
 	}
 
+	/* The job's fence also keeps the unmapped objects busy: */
+	list_for_each_entry(op, &unmapped, node)
+		msm_gem_unpin_active(op->obj);
+
 	job->bos_pinned = false;
 
 	mutex_unlock(&dev->gem_lru_mutex);
 
+	vm_bind_ops_free(&unmapped);
+
 	/* VM_BIND ops are synchronous, so no fence to wait on: */
 	return NULL;
 }
 
 /*
  * Free a job, whether it ran or not.  Ops that are still queued are freed
- * without being applied.  Their object references are not dropped, as the
- * pages of their unmaps may still be mapped, but note that this does not
- * keep the shrinker from purging or evicting those objects.
+ * without being applied.  Their object references, and the pins of the
+ * objects that they unmap, are not dropped, as the pages of their unmaps may
+ * still be mapped.
  */
 static void
 vm_bind_job_free(struct msm_vm_bind_job *job)
@@ -880,17 +915,31 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	 * already applied to the VM's address space, but not to its pgtables.
 	 * The scheduler has waited for the job's dependencies, and for the job
 	 * before it on the entity to run or be killed, so apply its unmaps now,
-	 * before the references to the unmapped objects are dropped.  This
-	 * also gives up on the VM, as its maps are skipped.  Killed jobs only
-	 * unmap, so the order in which they are freed does not matter.
+	 * before the unmapped objects are unpinned and their references are
+	 * dropped.  This also gives up on the VM, as its maps are skipped.
+	 * Killed jobs only unmap, so the order in which they are freed does
+	 * not matter.
 	 *
 	 * The scheduler signals the fence of a killed job before it frees the
 	 * job, so a job that waits for it can apply its updates first.  A map
 	 * into a range that this job still has to unmap then fails, and marks
 	 * the VM unusable.
 	 */
-	if (!list_empty(&job->vm_ops))
-		vm_bind_job_apply_ops(job, -ECANCELED);
+	if (!list_empty(&job->vm_ops)) {
+		struct msm_vm_op *op;
+		LIST_HEAD(unmapped);
+
+		vm_bind_job_apply_ops(job, -ECANCELED, &unmapped);
+
+		/* As for the BOs in vm_bind_job_free(): */
+		list_for_each_entry(op, &unmapped, node) {
+			msm_gem_lock(op->obj);
+			msm_gem_unpin_locked(op->obj);
+			msm_gem_unlock(op->obj);
+		}
+
+		vm_bind_ops_free(&unmapped);
+	}
 
 	vm_bind_job_free(job);
 }
@@ -1444,6 +1493,32 @@ vm_bind_job_pin_objects(struct msm_vm_bind_job *job)
 	return 0;
 }
 
+/*
+ * Pin the objects of the unmaps that vm_bind_job_prepare() queued, also when
+ * it failed after queuing some of them.  Their VMAs are closed already, so the
+ * shrinker can no longer remove these pages from the pgtables, but it cannot
+ * get to the objects yet, as they are still locked.  The job's fence keeps
+ * them busy until the job runs, but the scheduler signals the fence of a
+ * killed job before the job is freed and its unmaps are applied.  So keep the
+ * objects pinned until their unmaps are applied, see vm_bind_job_apply_ops().
+ */
+static void
+vm_bind_job_pin_unmapped(struct msm_vm_bind_job *job)
+{
+	struct drm_device *dev = job->vm->drm;
+	struct msm_vm_op *op;
+
+	if (!job->has_obj_unmaps)
+		return;
+
+	mutex_lock(&dev->gem_lru_mutex);
+	list_for_each_entry(op, &job->vm_ops, node) {
+		if (op->op == MSM_VM_OP_UNMAP && op->obj)
+			msm_gem_pin_obj_locked(op->obj);
+	}
+	mutex_unlock(&dev->gem_lru_mutex);
+}
+
 /*
  * Unpin GEM objects.  Normally this is done after the bind job is run.
  */
@@ -1686,6 +1761,10 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 		goto out;
 
 	ret = vm_bind_job_prepare(job);
+
+	/* Also on error, as some unmaps may have been queued already: */
+	vm_bind_job_pin_unmapped(job);
+
 	if (ret)
 		goto out;
 
-- 
2.43.0

