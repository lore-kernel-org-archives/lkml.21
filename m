Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035683;
	b=yenoUt0oXI3Pi7hpPx6borV+mFfDCOySIFYLfbMxpPcpF2dGlnVK671pehrsNl4fcvYL
	 rFa5tay5CBMXiRssBXjrSka4ejqhaG6yIm2C9WQFuAy9MC3gzwzbkg0LQ+LIgr/nL1LEp
	 oLR9uUOsbSuxSwS2mN5L/nZFaX1m3Y9q5s/0HLJLXU1ZnUAuRhCXVA1TWpO88l7X1c4Bh
	 ZUxQw1yNW3mXgzt7YbKRfqJwNiS+LI7Edq8wDjaanMx4kU+ilZNG/J2Uo9J08ywPiAZAk
	 y8qxU/hldCKjd15oHNWqaMlfOVBEoy4/VCU7DJVlquDnUEXPuSrYC7450oeYiCrwTOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/GIP3as2hBBseqFd0lyeIJs2+on5sKoQ90TC71AZ0N8=;
	b=aVBSkDRVv26YLJ+eAXWgZOAhOvyXxb5m1OgKFZxcQTalK0N9pg837OCorm97F14TNciu
	 ZcP6j59ukkaRiBqbz33f9WzbfxyT9uzDdavU3j4uXfu5SRBJ/A0RNZubzQKYE/OOeY35H
	 9ORM0+nhFQeXiols5Z6M5nORkHcqY354i93dye7pPPJu4wgJL7gnKDNDlFAlRLsbJJJNV
	 ta3lYfTqDJ+EN8IfE8RpSd4H1Na54RNZgRY1mho8/toYBJYMM8bDnPhPraI0Jk1DJQwRP
	 yHoCiVflWBbEQXnuPccr6yPFQr3bOYF5p6+icUwrp9jdpg75UunWpzS0JQpF428gvuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XESmf1xK;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB4B606A335
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB4B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XESmf1xK
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b53c453402so154452a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797035682; x=1797640482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/GIP3as2hBBseqFd0lyeIJs2+on5sKoQ90TC71AZ0N8=;
        b=XESmf1xKdiB+Hqk+cqU9LYMoaY9xtignKbRnoWxKElXJ3w6kuxiB0BYGb2ArD1mA31
         RwDBNrKQTrfkBH5SjxIlRVuq83Dy5xFvd6iEfhRaqC2WsgZwuL/NRfcV2rF5QJLmUt00
         TaFWwYe6H/KBXVZc2nguqEbVlB3FxD3YHgCAyuvAw+uvT0JN+WM8FxmVe4a+5uQ3cvUQ
         +PdP/ILXK5S+01s6x9bQYEqA3C+w7gZdxeAVknZU7kZq24bfWpNPbA4XxLXjhLQV7Vnp
         2Iw8Rh7wfgbvWhEhYCguPsWCqLReoN1YdVtiS8oB3E/6pHnrfzvCsXTTeY8e6KC6tWo5
         ZXzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035682; x=1797640482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/GIP3as2hBBseqFd0lyeIJs2+on5sKoQ90TC71AZ0N8=;
        b=Zw+Hw08R6yLLugS9SWr6yJWxp9WtmGSKNbPFUuxArZHroQpAA+DfEtuxEEht2m4qQs
         GnethMLag1Hqk+DO6+lA1rJv0IAXKoGonGj4vF+sxkM+K/132RMhmi9zqlySrmcSXPEh
         xC/V88nc1kxAkxHvnWh78w3fWid53gw8nKLv3B85tnfdhuOdOAOrhGfGQcfoGGX+P6RF
         GDCVfP7ULfFn9UhsMsG5SLeyxfcUiZRVuY3lpUTJS9+F8sREIsiRQbtzFX6JM1g0mjgW
         Df+YPDHO/yzhu8r3u7WhKGa+ZUfDs34WiSRx+HUka6FiCp1acOPK3J+U1xRcqhtTQAbF
         5Dbg==
X-Forwarded-Encrypted: i=1; AL+hErFUA7xQtmo/qA2nkVba/8+78zMIX9J2ttlGWUAulwX49QHP9DGkJTVrvVna3tz+ScJQlWnoiZwbyvjJe/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmT5jxXZn2tI5W1AxtJiVFk4Q2fQjd3JY/zHpOVJwNkgZgWb2V
	aegYGdn8ejJ9BftYnidK/cPdYuxuOOSzpFgwPhGSpyrjJUsqnZHb0sIB
X-Gm-Gg: AZFdTZdcOv9vovKaXPw5xjh+4qy4a/05u+afLmwkyRKj7LVgvpsRnExeFmYz9mtl8b9
	g+6iyL20bNDumps7XcewxEvqiUfVjvqZfxARYANXdY7liHpznsXN82b8ll2h2rq0tvb9wYuKSkQ
	oSF/vZotvJziTSbbFn/grJzyW2Y2UnXb/L+pBcE3KAIm4ib8BaSfDEf9IvNZReQK/T5QoOBuYNa
	3Bn3IBMgCtTNO2mJ6n12rogQYP+O2QtnvC3CNOY/y4+GPItfBymufPWfNDmgAilArFMVo360TbL
	x9XKr3k3XmpJ7pX8zsOk0wZVeks/5/pnGkdT8WIBIuTmTLh1h4hifbiwLJhcoDBOWjuFt7aneSa
	C63Mo7bmySlJR6ZOw+eOiazygJEeyCqrQeR7PpPz+Jt+alZ56dlps2PPdX81ncV/752TzUmzs+c
	PkRFv9kALXJJ1RbYFhjLwB31c+JDRjgBq4auvtS+h8Hu8jLhNIZrk/e2rJLPpZLe7/WeGqIhEcl
	G0cIKSH0FXfkjNgMxgX93LEJ1pzTFgPOL8ZSLif+PLotvJg+NccYe3aGGjp235p5w7WlauX5yq8
	+BlUoqBgSjeDW0D3so9kOaVk/vuWcyee3F2hhCaf6qYNaXh0G9MvI49CPznXV+vr73aYZf1ar3a
	3fns=
X-Received: by 2002:a17:90b:388c:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b8dcd9382dmr883081a91.1.1797035681810;
        Fri, 11 Dec 2026 16:34:41 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a3606dsm2714396b3a.54.2026.12.11.16.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:34:41 -0800 (PST)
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
Subject: [PATCH v7 2/4] drm/msm: Release the pins and ops of a killed VM_BIND job
Date: Sat, 12 Dec 2026 09:34:21 +0900
Message-ID: <20261212003423.999-3-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212003423.999-1-arpe1618@gmail.com>
References: <20261212003423.999-1-arpe1618@gmail.com>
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

msm_vma_job_run() applies the pgtable updates that vm_bind_job_prepare()
queued for a VM_BIND job, drops the GEM object references that
vm_op_enqueue() took for them, and unpins the BOs of the job. When the
entity of a job is killed, e.g. on SIGKILL while the process exits, the
scheduler frees the job without running it. msm_vma_job_free() then
frees the queued ops without applying them and without dropping their
references, and leaves the BOs pinned. Besides the leaks, the VM no
longer matches its pgtables: for example, the pages of a VMA that was
unmapped from the VM are still mapped.

The scheduler only frees a killed job once its dependencies have
signalled and the job queued before it on the same entity has run or
been killed, so the jobs that it depends on, and those queued before it
on its entity, have run and applied their updates by then, unless they
were killed themselves. In msm_vma_job_free(), apply the queued updates
the way msm_vma_job_run() does on error: skip the maps, but apply the
unmaps, so that the references that the ops hold are only dropped once
their pages are unmapped, and mark the VM unusable. Killed jobs can be
freed concurrently, but as they only unmap, their order does not
matter. If one of the unmaps comes before the map it undoes, which a
job of another queue has not applied yet, that map is skipped, as the
killed job marks the VM unusable under mmu_lock before it drops the
lock. Move that part of msm_vma_job_run() into a helper for this. Also
clear bos_pinned once msm_vma_job_run() has unpinned the BOs, as
msm_job_run() does for submits, and unpin the BOs of a job that still
has them pinned, taking the object lock, as the job's fence does not
keep them busy anymore.

The scheduler signals the fence of a killed job before it frees the
job, so a job that waits for it can apply its updates first. A map into
a range that the killed job still has to unmap then fails, as the pages
are still mapped, and marks the VM unusable.

msm_ioctl_vm_bind() frees the job when the ioctl fails, without waiting
for its dependencies or the previous jobs of its queue, so the queued
updates of such a job must not be applied. Move the freeing itself
into vm_bind_job_free(), and call that directly from there.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-214234@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
v7: no longer calls msm_gem_vm_unusable() after
vm_bind_job_apply_ops(job, -ECANCELED), which already marks the VM
unusable under mmu_lock. So the VM log, if enabled, is no longer dumped
for killed jobs, which are not failed pgtable updates. Otherwise
unchanged since v5.

At commit 2e6a8a1fe2b2, msm_vma_job_run() still unpinned the BOs under
the object lock, and msm_gem_vm_unusable() did not exist yet, so older
stable trees need an adapted backport.

Julius Bairaktaris' "drm/msm: Keep objects of queued VM_BIND unmaps
busy", now in msm-next, keeps the objects of queued unmaps busy with
the job's fence. For a killed job, the scheduler signals that fence
before it calls free_job(), so these objects are no longer busy for the
short time until this patch applies the unmaps. Patch 3 keeps them
pinned until then. Without this patch, the unmaps of a killed job are
never applied.

Not addressed here, as before this patch:
- The error path of msm_ioctl_vm_bind() still frees the queued ops of a
  failed job without applying them or dropping their references. Their
  unmaps could only be applied after the job's dependencies and the
  previous jobs of its queue, i.e. by queuing the job anyway.
- The issues in the error handling of vm_bind_job_prepare() that
  Sashiko listed for v2: a VMA left in the VM when vm_op_enqueue()
  fails, which a later remap of a MAP_NULL area turns into a NULL
  dereference, and the vm_bo reference in msm_gem_vm_sm_step_remap().

 drivers/gpu/drm/msm/msm_gem_vma.c | 94 ++++++++++++++++++++++++++-----
 1 file changed, 81 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 9b641fae5f1e..27aaabf8bb83 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -713,16 +713,17 @@ static const struct drm_gpuvm_ops msm_gpuvm_ops = {
 	.sm_step_unmap = msm_gem_vm_sm_step_unmap,
 };
 
-static struct dma_fence *
-msm_vma_job_run(struct drm_sched_job *_job)
+/*
+ * Apply the pgtable updates queued for a job, and drop the references that
+ * the ops hold.  If ret is an error, or one occurs, the remaining maps are
+ * skipped, but the unmaps are still applied, as the pages they unmap must
+ * not be freed while they are still mapped.
+ */
+static int
+vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 {
-	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
-	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
-	struct drm_gem_object *obj;
-	int ret, err;
-
-	vm_dbg("");
+	int err;
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
@@ -732,7 +733,8 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	 * pgtable updates of the VM, so that once it is set, the maps of every
 	 * job that runs later are skipped.
 	 */
-	ret = vm->unusable ? -EINVAL : 0;
+	if (vm->unusable && !ret)
+		ret = -EINVAL;
 
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
@@ -779,6 +781,21 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	vm->mmu->prealloc = NULL;
 	mutex_unlock(&vm->mmu_lock);
 
+	return ret;
+}
+
+static struct dma_fence *
+msm_vma_job_run(struct drm_sched_job *_job)
+{
+	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
+	struct drm_device *dev = job->vm->drm;
+	struct drm_gem_object *obj;
+	int ret;
+
+	vm_dbg("");
+
+	ret = vm_bind_job_apply_ops(job, 0);
+
 	/* This also dumps the VM log: */
 	if (ret)
 		msm_gem_vm_unusable(job->vm);
@@ -789,16 +806,23 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		msm_gem_unpin_active(obj);
 	}
 
+	job->bos_pinned = false;
+
 	mutex_unlock(&dev->gem_lru_mutex);
 
 	/* VM_BIND ops are synchronous, so no fence to wait on: */
 	return NULL;
 }
 
+/*
+ * Free a job, whether it ran or not.  Ops that are still queued are freed
+ * without being applied.  Their object references are not dropped, as the
+ * pages of their unmaps may still be mapped, but note that this does not
+ * keep the shrinker from purging or evicting those objects.
+ */
 static void
-msm_vma_job_free(struct drm_sched_job *_job)
+vm_bind_job_free(struct msm_vm_bind_job *job)
 {
-	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
 
@@ -806,7 +830,20 @@ msm_vma_job_free(struct drm_sched_job *_job)
 
 	atomic_sub(job->prealloc.count, &vm->prealloc_throttle.in_flight);
 
-	drm_sched_job_cleanup(_job);
+	drm_sched_job_cleanup(&job->base);
+
+	/*
+	 * A job that was killed before it ran still has its BOs pinned.  The
+	 * job's fence does not keep them busy anymore, so take the object lock
+	 * to unpin them.
+	 */
+	if (job->bos_pinned) {
+		job_foreach_bo(obj, job) {
+			msm_gem_lock(obj);
+			msm_gem_unpin_locked(obj);
+			msm_gem_unlock(obj);
+		}
+	}
 
 	job_foreach_bo (obj, job)
 		drm_gem_object_put(obj);
@@ -832,6 +869,32 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	kfree(job);
 }
 
+static void
+msm_vma_job_free(struct drm_sched_job *_job)
+{
+	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
+
+	/*
+	 * A job that the scheduler frees without having run it was killed,
+	 * e.g. because its entity was destroyed.  Its queued updates were
+	 * already applied to the VM's address space, but not to its pgtables.
+	 * The scheduler has waited for the job's dependencies, and for the job
+	 * before it on the entity to run or be killed, so apply its unmaps now,
+	 * before the references to the unmapped objects are dropped.  This
+	 * also gives up on the VM, as its maps are skipped.  Killed jobs only
+	 * unmap, so the order in which they are freed does not matter.
+	 *
+	 * The scheduler signals the fence of a killed job before it frees the
+	 * job, so a job that waits for it can apply its updates first.  A map
+	 * into a range that this job still has to unmap then fails, and marks
+	 * the VM unusable.
+	 */
+	if (!list_empty(&job->vm_ops))
+		vm_bind_job_apply_ops(job, -ECANCELED);
+
+	vm_bind_job_free(job);
+}
+
 static const struct drm_sched_backend_ops msm_vm_bind_ops = {
 	.run_job = msm_vma_job_run,
 	.free_job = msm_vma_job_free
@@ -1672,8 +1735,13 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	}
 
 	if (!IS_ERR_OR_NULL(job)) {
+		/*
+		 * Not msm_vma_job_free(): the job's dependencies and the
+		 * previous jobs of the queue may not have completed, so its
+		 * queued updates must not be applied here.
+		 */
 		if (ret)
-			msm_vma_job_free(&job->base);
+			vm_bind_job_free(job);
 	} else {
 		/*
 		 * If the submit hasn't yet taken ownership of the queue
-- 
2.43.0

