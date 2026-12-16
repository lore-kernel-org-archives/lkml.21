Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398863;
	b=cs4rnrRDpMDYxbcSD7E/RuLqwmccUtZY+MKnbt7md7wdRSwZ6aWxLYOQl8affJEZ6Trc
	 8nOdIqsx28yaKQbkYPs62fL0hXP/5jDmkw76+Ka3ndqPTgWQALp1htU7nKEceVYUa/di3
	 uMipWr8eSJT604zS/pYsm/PoxnYV8u6FGHsMHfOJPhkQs0tJBvnR9wwl+RiP9Jfv5hfxk
	 i5ZYK/5GcdE2bqFmZo3lDhzFXAyG6Gg8KpH6P5k86lGTRTmQEFmCyxsHJDUhW/o5YXzRq
	 iKzyjC/RGjBBFODdiETSz4qPJPqtnk+2VJbWVWhtjYkvtqSqcAOlvgy421idv9eatag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j2AuBETJJ4MsFBIu1ioj4L86Ri6zSnRcNPi7cFa+1u8=;
	b=ks9ulWgYy+8YJnG1nFeHoy/G3qPZ8QYr/xov8Uo/klwaBA3qPOzxAe4V7WClvxWF0qGK
	 aGsuGpWgaxSK30t5mK++704VLfWq3y8Kd7PBIine04iEfKJRkOJh18+wiPPsRwrGR24wl
	 4W7LxxAkcEmcUUc6fZuDBuzCNgExD2ASRDP6Wa7NakzjMMD78KaE9eDUT8Mioozwup9t9
	 6x6Hc7TP4z2wA50nu1lkVrD2awfvApDxKLHwJZR4JWbCK+C77JaQIZECQxextmarX94ke
	 NF2ZqmHwNX+atY2p6c0iywN3WdIQDfhyECNSjeMERZX2via69Rx4LMKfZxGdQV1Yw0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pM5wohX6;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5662606A699
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5662606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pM5wohX6
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso731771a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398862; x=1798003662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j2AuBETJJ4MsFBIu1ioj4L86Ri6zSnRcNPi7cFa+1u8=;
        b=pM5wohX6QxTvNq5CLJDm8XD5nxjJ0lLx5liXuHn+0o6BqoBS3rfSMOoGxjqlQh89NP
         MFvmwLkhSHz37PZIYIblNPTLB7scV9KroG8CONj4Ssm7ofzD3pgik8Mb6ArzLA/EW9Ys
         +VA+kETnjNilxKcQQmTZ4bKTJYqqsQ64Vewpq9OOvecS83GpI6W32DWbwiYVJVwIgNjI
         oxGyi05HM+4zSkloGLx7+8W8ochj43QGm+n9HEx6af2LQv12rRpjYESmIPj3P6nql+o/
         VhaxAvrH4LNpBO8XU3Ckk2HC1n0ROEQbLCYcbUZnIug0LyDng62CZhkvDEqvvDBPxPqB
         bvAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398862; x=1798003662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j2AuBETJJ4MsFBIu1ioj4L86Ri6zSnRcNPi7cFa+1u8=;
        b=wVC7yzj24Rv0PMUabGIksWswSqWfg0TVzgkcKlkg5InzGoc8O8aYN6d4OIVg0dZ7Tt
         /oYAccb+zOm3oG5Q/bAoQ7QKvA0BmQ/STwiQZhqjyFU4T48OidLYu3HpcYLM+eeUaVFX
         URZNSbdKM9yWfBvgR0noZmi6GIy5yd491aj27LxuPBslZyDoZO2NAOyWOgU2ve7Gwf7r
         la9Qd91DKI/fKnhqiBn+WMPJqLqL/eN08chDLr0DzPc3BerLu3n9UpYkgzzQkxQalWoA
         GOb76JNmLXzi5FEd2W6hQ39Pke5/t6CQuWhf5YIbpPVn6plb/E/J7brM3bh8JYytaAek
         bLMg==
X-Forwarded-Encrypted: i=1; AL+hErGtyZoayJSLwLyszqHBr1l79nCJl2fd7SJhjdUfBuire5m4KGKMJaDHKx1Tsg9G8Bsbl7+tFSAfAKO+Oh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkog99G772IFl64kyGk2EuVKQe2finFH4YR9gBI+mBx73LJNj5
	s8UXKatBdnqd6I+UnlFNiaFUAuMDc7PvZfG6Lw7xhx7xpcBqhYVkws0Q
X-Gm-Gg: AZFdTZdydmS7LpuXwm9lZbmT8lITYXHGD0KrXpdnRytzyLTxd1sPKHyESn5eSkNHJZ8
	Gw+PQXGkpJLPT8tbaWq5bVBQS6UoV7g5lIRpjY6AAhOK/4efTanVselwT9iXmispnf4dPOc/tn9
	eGe3tKN9KtjlbyGVjyyC5vWuqH+ZmcFbK34pTcSq1JlwOGKiwEl9utHOLRbQvlGdRF/ZxOnhe+4
	KJImVlRNVw2NvfBP9D49haIUhdsDo66smWZWVMH0mHHsvYHRDiAZg9SabveJJFuL1NFntNM+Fu9
	Tk7AjVPsuKuf3wvq4tyNDoS7ih//f15iv4mpSYwCdzm2fMe01AAjux7c/8TBdwRvWUJzA5fsBXR
	6y23KgIUL/dpHL7YK/W10SygYav3fvHGN4ke8FkttD7FDBNmMHO1G05q8IIjRx4pdIC9G5nZLvm
	C9LV0467xM9ZH9D7iZeOfoOXy0/u7ZinOYJv5HR2JiUp4bWSUOlmMs3zojiQ5Hm14w5jp/QJ4xS
	jcs4l9D/AO3bIXVU1uqd2ut/L9klol7INcUSW6qI6eEpXW1EXhvL5NsJorUJlXpHrB9F52xJN0E
	lqrdUQuYLdTexjoYagD18+Nz7iTix4rhSzHRdvdlb3OZD5Nqcb5hyIYD8m8W0lb09GycPaxrbs6
	yEEb/l3OJHhs78aFj
X-Received: by 2002:a17:90b:2791:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b94c27ff2emr913965a91.0.1797398861870;
        Tue, 15 Dec 2026 21:27:41 -0800 (PST)
Received: from localhost.localdomain ([2402:1980:c2e1:5b12:1c5c:aa80:12b8:7870])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm1159236a12.26.2026.12.15.21.27.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 21:27:41 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: [RFC PATCH 2/2] drm/panfrost: add SUBMIT2 ioctl and advertise DRIVER_SYNCOBJ_TIMELINE
Date: Wed, 16 Dec 2026 13:27:02 +0800
Message-ID: <20261216052702.79263-3-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216052702.79263-1-dracen1111@gmail.com>
References: <20261216052702.79263-1-dracen1111@gmail.com>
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

Panfrost's legacy DRM_IOCTL_PANFROST_SUBMIT interface only accepts an
array of binary wait syncobj handles and a single binary out_sync
handle, so it cannot pass 64-bit timeline points for waits or signals.
Simply setting DRIVER_SYNCOBJ_TIMELINE without a timeline-capable
submission ioctl would leave userspace unable to submit against
timeline syncobj points directly.

Add DRM_IOCTL_PANFROST_SUBMIT2 with an extensible drm_panfrost_sync_op
array modeled after drm/panthor's sync_op UAPI, supporting arbitrary
combinations of binary and 64-bit timeline wait/signal syncobj
operations per job:

- Strictly validate flags, handle types, timeline values (zero for
  binary syncobjs, non-zero for timeline syncobjs), stride bounds, and
  user pointer arithmetic before allocation.
- Resolve and deduplicate signal targets and pre-allocate
  dma_fence_chain nodes before panfrost_job_push(), ensuring publishing
  completion fences cannot fail once the job is armed.
- Unwrap container wait fences (dma_fence_chain / dma_fence_array) via
  dma_fence_unwrap_for_each() so drm_sched preserves dependency
  deduplication and same-scheduler pipelining.
- Keep legacy DRM_IOCTL_PANFROST_SUBMIT intact for backward
  compatibility.
- Bump driver minor version from 1.7 to 1.8 and advertise
  DRIVER_SYNCOBJ_TIMELINE so userspace (e.g. Mesa panvk) can safely
  gate native timeline syncobj support on driver version >= 1.8.

Modeled after drm/panthor's sync_op UAPI and handling.
Prepared with AI assistance and reviewed against Linux 7.4 DRM/panfrost
internals.

Signed-off-by: Dracen W <dracen1111@gmail.com>
---
 drivers/gpu/drm/panfrost/panfrost_drv.c | 349 +++++++++++++++++++++++-
 include/uapi/drm/panfrost_drm.h         |  98 +++++++
 2 files changed, 445 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_drv.c b/drivers/gpu/drm/panfrost/panfrost_drv.c
index 8ea0e6a..406ba2d 100644
--- a/drivers/gpu/drm/panfrost/panfrost_drv.c
+++ b/drivers/gpu/drm/panfrost/panfrost_drv.c
@@ -7,11 +7,15 @@
 #include <asm/arch_timer.h>
 #endif
 
+#include <linux/dma-fence-unwrap.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/pagemap.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/sizes.h>
+#include <linux/sort.h>
 #include <linux/uaccess.h>
 #include <drm/panfrost_drm.h>
 #include <drm/drm_debugfs.h>
@@ -30,6 +34,16 @@
 
 #define JOB_REQUIREMENTS (PANFROST_JD_REQ_FS | PANFROST_JD_REQ_CYCLE_COUNT)
 
+#define PANFROST_SYNC_OP_FLAGS_MASK \
+	((u32)DRM_PANFROST_SYNC_OP_HANDLE_TYPE_MASK | \
+	 (u32)DRM_PANFROST_SYNC_OP_SIGNAL)
+
+struct panfrost_sync_signal {
+	struct drm_syncobj *syncobj;
+	struct dma_fence_chain *chain;
+	u64 point;
+};
+
 static bool unstable_ioctls;
 module_param_unsafe(unstable_ioctls, bool, 0600);
 
@@ -399,6 +413,334 @@ out_put_syncout:
 	return ret;
 }
 
+static bool panfrost_sync_op_is_signal(const struct drm_panfrost_sync_op *op)
+{
+	return !!(op->flags & DRM_PANFROST_SYNC_OP_SIGNAL);
+}
+
+static int panfrost_check_sync_op(const struct drm_panfrost_sync_op *op)
+{
+	u32 handle_type;
+
+	if (op->flags & ~PANFROST_SYNC_OP_FLAGS_MASK)
+		return -EINVAL;
+
+	handle_type = op->flags & DRM_PANFROST_SYNC_OP_HANDLE_TYPE_MASK;
+	switch (handle_type) {
+	case DRM_PANFROST_SYNC_OP_HANDLE_TYPE_SYNCOBJ:
+		if (op->timeline_value != 0)
+			return -EINVAL;
+		break;
+	case DRM_PANFROST_SYNC_OP_HANDLE_TYPE_TIMELINE_SYNCOBJ:
+		if (op->timeline_value == 0)
+			return -EINVAL;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static struct drm_panfrost_sync_op *
+panfrost_copy_sync_ops(u64 user_ptr, u32 count, u32 stride)
+{
+	struct drm_panfrost_sync_op *ops;
+	u8 __user *in_ptr;
+	size_t total_user_bytes;
+	int ret = 0;
+
+	if (!count)
+		return NULL;
+
+	if (stride < sizeof(*ops) || stride > SZ_4K)
+		return ERR_PTR(-EINVAL);
+
+	if (check_mul_overflow((size_t)count, (size_t)stride,
+			       &total_user_bytes))
+		return ERR_PTR(-EFAULT);
+
+	if (stride != sizeof(*ops)) {
+		uintptr_t end;
+
+		if (check_add_overflow((uintptr_t)user_ptr, total_user_bytes,
+				       &end))
+			return ERR_PTR(-EFAULT);
+	}
+
+	ops = kvmalloc_objs(*ops, count);
+	if (!ops)
+		return ERR_PTR(-ENOMEM);
+
+	in_ptr = u64_to_user_ptr(user_ptr);
+
+	if (stride == sizeof(*ops)) {
+		if (copy_from_user(ops, in_ptr, total_user_bytes))
+			ret = -EFAULT;
+	} else {
+		u32 i;
+
+		for (i = 0; i < count; i++) {
+			ret = copy_struct_from_user(&ops[i], sizeof(*ops),
+						    in_ptr, stride);
+			if (ret)
+				break;
+			in_ptr += stride;
+		}
+	}
+
+	if (ret) {
+		kvfree(ops);
+		return ERR_PTR(ret);
+	}
+
+	return ops;
+}
+
+static int panfrost_sync_signal_cmp(const void *a, const void *b)
+{
+	const struct panfrost_sync_signal *sa = a;
+	const struct panfrost_sync_signal *sb = b;
+
+	if (sa->syncobj < sb->syncobj)
+		return -1;
+	if (sa->syncobj > sb->syncobj)
+		return 1;
+	if (sa->point < sb->point)
+		return -1;
+	if (sa->point > sb->point)
+		return 1;
+	return 0;
+}
+
+static void panfrost_free_sync_signals(struct panfrost_sync_signal *signals,
+				       u32 count)
+{
+	u32 i;
+
+	for (i = 0; i < count; i++) {
+		dma_fence_chain_free(signals[i].chain);
+		if (signals[i].syncobj)
+			drm_syncobj_put(signals[i].syncobj);
+	}
+
+	kvfree(signals);
+}
+
+static int
+panfrost_prepare_sync_signals(struct drm_file *file,
+			      const struct drm_panfrost_sync_op *ops,
+			      u32 op_count,
+			      struct panfrost_sync_signal **out_signals,
+			      u32 *out_count)
+{
+	struct panfrost_sync_signal *signals;
+	u32 i, idx = 0, sig_count = 0;
+	int ret;
+
+	for (i = 0; i < op_count; i++) {
+		ret = panfrost_check_sync_op(&ops[i]);
+		if (ret)
+			return ret;
+
+		if (panfrost_sync_op_is_signal(&ops[i]))
+			sig_count++;
+	}
+
+	if (!sig_count) {
+		*out_signals = NULL;
+		*out_count = 0;
+		return 0;
+	}
+
+	signals = kvmalloc_objs(*signals, sig_count, GFP_KERNEL | __GFP_ZERO);
+	if (!signals)
+		return -ENOMEM;
+
+	for (i = 0; i < op_count; i++) {
+		if (!panfrost_sync_op_is_signal(&ops[i]))
+			continue;
+
+		signals[idx].syncobj = drm_syncobj_find(file, ops[i].handle);
+		if (!signals[idx].syncobj) {
+			ret = -ENOENT;
+			goto err_free;
+		}
+		signals[idx].point = ops[i].timeline_value;
+		idx++;
+	}
+
+	/*
+	 * Sort by (syncobj, point) so duplicate signal targets are collapsed
+	 * in O(n log n) time and multiple points on the same timeline are
+	 * added in ascending order.
+	 */
+	if (sig_count > 1) {
+		u32 unique = 1;
+
+		sort(signals, sig_count, sizeof(*signals),
+		     panfrost_sync_signal_cmp, NULL);
+
+		for (i = 1; i < sig_count; i++) {
+			if (signals[i].syncobj == signals[unique - 1].syncobj &&
+			    signals[i].point == signals[unique - 1].point) {
+				drm_syncobj_put(signals[i].syncobj);
+				signals[i].syncobj = NULL;
+				continue;
+			}
+			if (unique != i) {
+				signals[unique] = signals[i];
+				signals[i].syncobj = NULL;
+			}
+			unique++;
+		}
+		sig_count = unique;
+	}
+
+	/*
+	 * Pre-allocate timeline chain nodes before panfrost_job_push() so
+	 * publishing completion fences cannot fail once the job is armed.
+	 */
+	for (i = 0; i < sig_count; i++) {
+		if (!signals[i].point)
+			continue;
+
+		signals[i].chain = dma_fence_chain_alloc();
+		if (!signals[i].chain) {
+			ret = -ENOMEM;
+			goto err_free;
+		}
+	}
+
+	*out_signals = signals;
+	*out_count = sig_count;
+	return 0;
+
+err_free:
+	panfrost_free_sync_signals(signals, sig_count);
+	return ret;
+}
+
+static int panfrost_add_sync_deps(struct drm_file *file,
+				  struct panfrost_job *job,
+				  const struct drm_panfrost_sync_op *ops,
+				  u32 op_count)
+{
+	u32 i;
+
+	for (i = 0; i < op_count; i++) {
+		struct dma_fence_unwrap iter;
+		struct dma_fence *fence, *f;
+		int ret;
+
+		if (panfrost_sync_op_is_signal(&ops[i]))
+			continue;
+
+		ret = drm_syncobj_find_fence(file, ops[i].handle,
+					     ops[i].timeline_value, 0, &fence);
+		if (ret)
+			return ret;
+
+		/*
+		 * Unwrap container fences (chains/arrays) so drm_sched sees
+		 * the underlying scheduler fences for deduplication and
+		 * pipelining.
+		 */
+		dma_fence_unwrap_for_each(f, &iter, fence) {
+			if (dma_fence_is_signaled(f))
+				continue;
+
+			ret = drm_sched_job_add_dependency(&job->base,
+							   dma_fence_get(f));
+			if (ret) {
+				dma_fence_put(fence);
+				return ret;
+			}
+		}
+
+		dma_fence_put(fence);
+	}
+
+	return 0;
+}
+
+static void panfrost_push_sync_signals(struct panfrost_sync_signal *signals,
+				       u32 count, struct dma_fence *fence)
+{
+	u32 i;
+
+	for (i = 0; i < count; i++) {
+		if (signals[i].chain) {
+			drm_syncobj_add_point(signals[i].syncobj,
+					      signals[i].chain,
+					      fence, signals[i].point);
+			/* Chain ownership transferred to syncobj. */
+			signals[i].chain = NULL;
+		} else {
+			drm_syncobj_replace_fence(signals[i].syncobj, fence);
+		}
+	}
+}
+
+static int panfrost_ioctl_submit2(struct drm_device *dev, void *data,
+				  struct drm_file *file)
+{
+	struct drm_panfrost_submit2 *args = data;
+	struct panfrost_sync_signal *signals = NULL;
+	struct drm_panfrost_sync_op *ops;
+	struct panfrost_job *job;
+	u32 signal_count = 0;
+	int ret;
+
+	if (args->flags || !args->jc ||
+	    (args->requirements & ~JOB_REQUIREMENTS))
+		return -EINVAL;
+
+	ops = panfrost_copy_sync_ops(args->sync_ops, args->sync_op_count,
+				     args->sync_op_stride);
+	if (IS_ERR(ops))
+		return PTR_ERR(ops);
+
+	ret = panfrost_prepare_sync_signals(file, ops, args->sync_op_count,
+					    &signals, &signal_count);
+	if (ret)
+		goto out_free_ops;
+
+	job = panfrost_job_create(dev, file, args->jc, args->requirements,
+				  args->jm_ctx_handle);
+	if (IS_ERR(job)) {
+		ret = PTR_ERR(job);
+		goto out_free_signals;
+	}
+
+	ret = panfrost_add_sync_deps(file, job, ops, args->sync_op_count);
+	if (ret)
+		goto out_cleanup_job;
+
+	ret = panfrost_lookup_bos(file, args->bo_handles,
+				  args->bo_handle_count, job);
+	if (ret)
+		goto out_cleanup_job;
+
+	ret = panfrost_job_push(job);
+	if (ret)
+		goto out_cleanup_job;
+
+	panfrost_push_sync_signals(signals, signal_count,
+				   job->render_done_fence);
+
+out_cleanup_job:
+	if (ret)
+		drm_sched_job_cleanup(&job->base);
+	panfrost_job_put(job);
+out_free_signals:
+	panfrost_free_sync_signals(signals, signal_count);
+out_free_ops:
+	kvfree(ops);
+
+	return ret;
+}
+
 static int
 panfrost_ioctl_wait_bo(struct drm_device *dev, void *data,
 		       struct drm_file *file_priv)
@@ -769,6 +1111,7 @@ static const struct drm_ioctl_desc panfrost_drm_driver_ioctls[] = {
 	PANFROST_IOCTL(JM_CTX_DESTROY,	jm_ctx_destroy,	DRM_RENDER_ALLOW),
 	PANFROST_IOCTL(SYNC_BO,		sync_bo,	DRM_RENDER_ALLOW),
 	PANFROST_IOCTL(QUERY_BO_INFO,	query_bo_info,	DRM_RENDER_ALLOW),
+	PANFROST_IOCTL(SUBMIT2,		submit2,	DRM_RENDER_ALLOW),
 };
 
 static void panfrost_gpu_show_fdinfo(struct panfrost_device *pfdev,
@@ -835,9 +1178,11 @@ static const struct file_operations panfrost_drm_driver_fops = {
  *	   PANFROST_IOCTL_QUERY_BO_INFO and
  *	   DRM_PANFROST_PARAM_SELECTED_COHERENCY
  * - 1.7 - adds PERFCNT_DUMP state field
+ * - 1.8 - adds SUBMIT2 ioctl with timeline syncobj support
  */
 static const struct drm_driver panfrost_drm_driver = {
-	.driver_features	= DRIVER_RENDER | DRIVER_GEM | DRIVER_SYNCOBJ,
+	.driver_features	= DRIVER_RENDER | DRIVER_GEM | DRIVER_SYNCOBJ |
+				  DRIVER_SYNCOBJ_TIMELINE,
 	.open			= panfrost_open,
 	.postclose		= panfrost_postclose,
 	.show_fdinfo		= panfrost_show_fdinfo,
@@ -847,7 +1192,7 @@ static const struct drm_driver panfrost_drm_driver = {
 	.name			= "panfrost",
 	.desc			= "panfrost DRM",
 	.major			= 1,
-	.minor			= 7,
+	.minor			= 8,
 
 	.gem_create_object	= panfrost_gem_create_object,
 	.gem_prime_import	= panfrost_gem_prime_import,
diff --git a/include/uapi/drm/panfrost_drm.h b/include/uapi/drm/panfrost_drm.h
index 7831c48..9d15e75 100644
--- a/include/uapi/drm/panfrost_drm.h
+++ b/include/uapi/drm/panfrost_drm.h
@@ -26,6 +26,7 @@ extern "C" {
 #define DRM_PANFROST_JM_CTX_DESTROY		0x0b
 #define DRM_PANFROST_SYNC_BO			0x0c
 #define DRM_PANFROST_QUERY_BO_INFO		0x0d
+#define DRM_PANFROST_SUBMIT2			0x0e
 
 #define DRM_IOCTL_PANFROST_SUBMIT		DRM_IOW(DRM_COMMAND_BASE + DRM_PANFROST_SUBMIT, struct drm_panfrost_submit)
 #define DRM_IOCTL_PANFROST_WAIT_BO		DRM_IOW(DRM_COMMAND_BASE + DRM_PANFROST_WAIT_BO, struct drm_panfrost_wait_bo)
@@ -39,6 +40,7 @@ extern "C" {
 #define DRM_IOCTL_PANFROST_JM_CTX_DESTROY	DRM_IOWR(DRM_COMMAND_BASE + DRM_PANFROST_JM_CTX_DESTROY, struct drm_panfrost_jm_ctx_destroy)
 #define DRM_IOCTL_PANFROST_SYNC_BO		DRM_IOWR(DRM_COMMAND_BASE + DRM_PANFROST_SYNC_BO, struct drm_panfrost_sync_bo)
 #define DRM_IOCTL_PANFROST_QUERY_BO_INFO	DRM_IOWR(DRM_COMMAND_BASE + DRM_PANFROST_QUERY_BO_INFO, struct drm_panfrost_query_bo_info)
+#define DRM_IOCTL_PANFROST_SUBMIT2		DRM_IOW(DRM_COMMAND_BASE + DRM_PANFROST_SUBMIT2, struct drm_panfrost_submit2)
 
 /*
  * Unstable ioctl(s): only exposed when the unsafe unstable_ioctls module
@@ -496,6 +498,102 @@ struct drm_panfrost_jm_ctx_destroy {
 	__u32 pad;
 };
 
+/**
+ * enum drm_panfrost_sync_op_flags - Synchronization operation flags.
+ */
+enum drm_panfrost_sync_op_flags {
+	/** @DRM_PANFROST_SYNC_OP_HANDLE_TYPE_MASK: Sync handle type mask. */
+	DRM_PANFROST_SYNC_OP_HANDLE_TYPE_MASK = 0xff,
+
+	/** @DRM_PANFROST_SYNC_OP_HANDLE_TYPE_SYNCOBJ: Binary syncobj handle. */
+	DRM_PANFROST_SYNC_OP_HANDLE_TYPE_SYNCOBJ = 0,
+
+	/**
+	 * @DRM_PANFROST_SYNC_OP_HANDLE_TYPE_TIMELINE_SYNCOBJ: Timeline syncobj
+	 * handle.
+	 */
+	DRM_PANFROST_SYNC_OP_HANDLE_TYPE_TIMELINE_SYNCOBJ = 1,
+
+	/** @DRM_PANFROST_SYNC_OP_WAIT: Wait operation. */
+	DRM_PANFROST_SYNC_OP_WAIT = 0 << 31,
+
+	/** @DRM_PANFROST_SYNC_OP_SIGNAL: Signal operation. */
+	DRM_PANFROST_SYNC_OP_SIGNAL = (int)(1u << 31),
+};
+
+/**
+ * struct drm_panfrost_sync_op - Synchronization operation.
+ *
+ * Modeled after struct drm_panthor_sync_op.
+ */
+struct drm_panfrost_sync_op {
+	/**
+	 * @flags: Combination of enum drm_panfrost_sync_op_flags values.
+	 * Unknown bits must be zero.
+	 */
+	__u32 flags;
+
+	/** @handle: Syncobj handle. */
+	__u32 handle;
+
+	/**
+	 * @timeline_value: Timeline point value.
+	 *
+	 * Must be zero when the handle type is
+	 * %DRM_PANFROST_SYNC_OP_HANDLE_TYPE_SYNCOBJ, and non-zero when the
+	 * handle type is %DRM_PANFROST_SYNC_OP_HANDLE_TYPE_TIMELINE_SYNCOBJ.
+	 */
+	__u64 timeline_value;
+};
+
+/**
+ * struct drm_panfrost_submit2 - ioctl argument for submitting a GPU job
+ * with binary and timeline syncobj operations.
+ */
+struct drm_panfrost_submit2 {
+	/** @jc: GPU virtual address of the job descriptor chain head. */
+	__u64 jc;
+
+	/**
+	 * @bo_handles: Optional user pointer to a __u32 array of GEM BO
+	 * handles referenced by the job.
+	 */
+	__u64 bo_handles;
+
+	/**
+	 * @sync_ops: Optional user pointer to an array of
+	 * struct drm_panfrost_sync_op entries describing wait and signal
+	 * operations for this job.
+	 */
+	__u64 sync_ops;
+
+	/** @bo_handle_count: Number of GEM BO handles in @bo_handles. */
+	__u32 bo_handle_count;
+
+	/** @sync_op_count: Number of sync operations in @sync_ops. */
+	__u32 sync_op_count;
+
+	/**
+	 * @sync_op_stride: Size in bytes of each entry in @sync_ops.
+	 *
+	 * Must be at least sizeof(struct drm_panfrost_sync_op) when
+	 * @sync_op_count is non-zero; ignored when @sync_op_count is zero.
+	 */
+	__u32 sync_op_stride;
+
+	/** @requirements: Combination of PANFROST_JD_REQ_* flags. */
+	__u32 requirements;
+
+	/**
+	 * @jm_ctx_handle: JM context handle, or zero to use the default
+	 * context.
+	 */
+	__u32 jm_ctx_handle;
+
+	/** @flags: Reserved for future extensions; must be zero. */
+	__u32 flags;
+};
+
 #if defined(__cplusplus)
 }
 #endif
-- 
2.54.0 (Apple Git-157)

