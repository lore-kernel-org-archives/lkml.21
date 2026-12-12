Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070332;
	b=AP/P0yy9Z2ZZpx0qlfkGxfmBHKrpeatdZCq1o/n5x/qJ45cDiRjEwsnhDIMR7magNuKM
	 5SJAs1XhJX+NGXjZO9KN/M/dFxyhya5zeMgbCZuSnJd5jfMmiJXJtVcBMl5ruB7tR56T0
	 LrLhuzp4jSr6/cwBan4wvbH6Zflrj81yIq+nN+0Ft5Ny5c91N1zuZkGxs6zqcTeXLuMDf
	 hVDvxVQe3Df8zVow9G2gATqKXJ5JJQKn9noq9b0jx+m9PYghdquR8vfWsi8m4yoabAk/y
	 ShAEy9E3hoNhqapTrws7MgurcyXlqtfExC8lgCg5DLeSJil783dIQTKvFQ7HPZ/7JTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rmMnfPcJB5JEFVvC2tYNUC+tmkMwgi7TPv8ywptE304=;
	b=cmivU4ngO9dtQYAWhwAoU6Y+DnSVrjRu71P5LgFQ7UJsCSSM+kHFsNuL+F6WmcyRTxRQ
	 rigO9edN4fcCbkhCET0HRHpkbP3StV+gQVR8+dOFjLN3v/vOpIq5EpKuog6FMBXf8ZakG
	 r5jARXPPSoq+VlIoB4XRSl5E24UmySUF668h6zSwfEU4sOiHFR8074KA22B8KNYwGm4o+
	 jF67UQi98S+d/NUI4t7cfL85SsCT8FotIkQ5QwSf+mzHCOghIq4wOf8Y7qopQl+vQ60ZE
	 jBt1i3GOWsHzlt80h9RcToWMZjpVNzXoeva+zPSVm9fhPZF74QzN4YAqGdFv0EmOoOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6WMiBh5;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847C9606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847C9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6WMiBh5
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-389f28bd89eso95856eec.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070332; x=1797675132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmMnfPcJB5JEFVvC2tYNUC+tmkMwgi7TPv8ywptE304=;
        b=z6WMiBh5BynhnmWJUdCpXO6gkVyMwx79EU7cFT6G7RT604Pd7P9yRWJVN9e/aX7/2S
         3/qO+shzZm14ik+bAFWU4072kGjSv46dChDfbhgckHsts7HtngdQwmqiBn3S82gdV+qI
         P75Oi9FfA+n6Hfb1V2odEVSIoFtlt5uAl2JjCP6wO244WkivgGDhJ1ke+vKfjhz2tqaP
         OEZ/jCaA5NbHnK2OUttSHg0GPf7Su+2T+tzzBaV2SLcc6BNAReQQa/+O/uo5o2P3OKiZ
         IPk50wVB+nuyd7LgptGJIoueOipIBDE7UthAGEipVGEXaJqrtHDyHrl3ZOpe+hBlo7Ia
         LBhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070332; x=1797675132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rmMnfPcJB5JEFVvC2tYNUC+tmkMwgi7TPv8ywptE304=;
        b=Bh0HPr4ye/oqrQYLVJ57Is2Zc66Tb5ga7W9vGCLpLC7TnAyIJP3nyUQqFOgKdKx2+B
         F00kOjzS/Wh395g7Z5sae31eJRAF/vGOQKwy7qbD4BJG5Roi7AbaRHONPHU34U6cE5R4
         gddtDThCGe4ZnWGbC1fzRXo9cxrL2P2OQfONJkSojNC/8w8dX2m0A68bXFs9NaKI7Xq+
         tQXy4bSYBuyhd7Yt5JCrTBrbeiVu45tTLoFuifK1iYR0dmWbdkhoqfRDhUk8xcl6WTbw
         GcvQ6g9z9N/qDspB3fA+RdzoRm96dQsIgzV/nNWQUi8+UpL6ZTs11CFMwwZnNTFPbP/i
         b/Sg==
X-Forwarded-Encrypted: i=1; AL+hErFW6l/lH+rmuLxy9sIRiDfPaIitILewx44MzsGZB/IvmK0XWogHOpW2IcFHURyEVw4HompGornj57aMzg4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7gwgYUh1CI1ykskuWV2CyBLYo9e799WQOrlDBWQD9g/fTctnE
	LN22bup22/LZ5UBtmPEUh2qWTUGhTcV7vb2UCt4cMkfM5uyCTJ+Xx4Is
X-Gm-Gg: AZFdTZdz6RWCx7/tS2+zUUazc6Qn/+nKycSxIS5xqh9nnGNimD9gzfXQ06sKsXwZTmH
	PXKX82caF/5EfEqvT12VYhmCgxJjZky5QTTmXB/Bij6EMLHUUGSDnzyJ8VNSBs+vTEe15SfA3Wy
	DWmEkiru6YzNbdUYTHwpUibfOSh1gHDLBD5ZJsh2avw4FsaO6LwxV592Ffl3zP/X5D/1KZgCnpa
	q8bjNh12B7nvWEM7nYIy0IJ7z4Zcxb02vgOsl39wxC7sVQ28SjleJZ8WQWCaFCtUNAn5zuz4q+n
	u/p5r0ugdXFIJulVachZs5mY1mMymkVk9jikPD/NeuaMer5G3jcgxM+6Xwbi+J17FP13wK/FCjs
	4mreT1L+VtmcjBXXBAJ7zsAQLUNVMk5dBYlEupwwvlBgSMH9ea7HMKq1Knyr0JVDyBBDNuHWrOA
	l4fxG2XQkkgB7IUxWYq43CA/gJHERZe/R5Qek4RIucRbz8g3M6IfOYTy47YsqHW6Botc1q0aY9Z
	fS5BTOWPa9u5dJQwC0rv+m96kVjBGnGksuLnWtHGG+o8IC7afXxPZuaz7RcstphrVh5FqsPKtkf
	8s8Qp6O16csPp9qWJnv9Auo8DFl/5EDRh8BWIHeJ4AUwkRRFwwJ8Y/jb8uMmkw7LMQ7o79HcyCv
	AbnOr
X-Received: by 2002:a05:7300:7aa8:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389f484d154mr1969685eec.2.1797070331701;
        Sat, 12 Dec 2026 02:12:11 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm5482714eec.20.2026.12.12.02.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:12:11 -0800 (PST)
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
Subject: [PATCH v8 2/5] drm/msm: Release the pins and ops of a killed VM_BIND job
Date: Sat, 12 Dec 2026 19:11:49 +0900
Message-ID: <20261212101152.1472-3-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212101152.1472-1-arpe1618@gmail.com>
References: <20261212101152.1472-1-arpe1618@gmail.com>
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
Unchanged since v7, which no longer called msm_gem_vm_unusable() after
vm_bind_job_apply_ops(job, -ECANCELED), as that already marks the VM
unusable under mmu_lock. So the VM log, if enabled, is no longer dumped
for killed jobs, which are not failed pgtable updates.

At commit 2e6a8a1fe2b2, msm_vma_job_run() still unpinned the BOs under
the object lock, and msm_gem_vm_unusable() did not exist yet, so older
stable trees need an adapted backport.

Julius Bairaktaris' "drm/msm: Keep objects of queued VM_BIND unmaps
busy", now in msm-next, keeps the objects of queued unmaps busy with
the job's fence. For a killed job, the scheduler signals that fence
before it calls free_job(), so these objects are no longer busy for the
short time until this patch applies the unmaps. Patch 4 keeps them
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

