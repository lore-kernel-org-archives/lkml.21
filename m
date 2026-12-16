Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399883;
	b=cDcJVVqIsnyIlRo1aR0KUxUQfE4VH+DySpnd06zPec7x86/SYrQhyzmz96pl37MD0Ds/
	 wxQ8c8/oEVlzOSD2RWgDVYlLIjanPOhQqsnHK3dOP1uHU4lE2ho01cQOrm8O372QI7Du3
	 +eMp3hZTA+haBZjBfhj7glFqcVcpRd+W4lwBCbQM2kdJrPmMsfroFao1uQlmHU5DOjo1r
	 lXAqKkHIzPYbpVQp+eAIa6b7OJvXwQDtWczAjy9EuBwCqlOHeO3p8n9bQkATA8eOHGW56
	 BWpka5qIjdaLg+ATDO0wg7YExQV/IKP41vo6FIv3Yf3xjl7PkxiDgqyq+FH9ikv+H5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399883;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xr5hwT5qTfFhc7ZgzPOdLlEQBqPCmBY7OPUx22RoNKA=;
	b=fVwGoOGQTvROziwtBV/LunHuyvT/XK31wRVVa4YlncaWd4uA9bq1WB2K7jqJQSzD7YAi
	 0bb2vsREzekCPc49e40JPjUc3rHoMr2YkXmf85hKj7UfT0LO9RJTS7s5Qfbd5H1nIgPEx
	 jsJEdAK/mI4t3ODvdEPyqlIw3Of+ouMGw6T0uuAqF6Nzkn/4j6wojj4qM1fRZi2YocIbw
	 GNdK7A/lqkDZI8W8/09sy/JZzzGAAJGQ0JUc7ghlOPxFUDnDHRv9VDW5UQgnhsVZkoVEL
	 0hVS0ko07fg4EkqCpiSnOjgNovFpgBqSpcH2/qu79sWV5WSJ3/BPp+Vxa38dV1M0Bpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZYx+f57u;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D9960A260F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D9960A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZYx+f57u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797399882; x=1828935882;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xr5hwT5qTfFhc7ZgzPOdLlEQBqPCmBY7OPUx22RoNKA=;
  b=ZYx+f57urOZlCjPW/i7aEv8pFTy1KVROj8n6jE+lllYEkmjmKfqNcps5
   65QUrDY4HE05GSiliFtz7gDv/1ceuROrcSDQYnsh/STVMDMIz6hCjnpc8
   7MNpyq4rm+3EhMO4ekxbULTrdo0U+zgJnVSlmstbSIEZI+TrCr6925f0P
   Wi9/A/bVm+mfudfe3cW1QruV6TlCDIofTeYiukNKOEssZPevb2re2fpi6
   OgFyiLpyn3/9PAeovYv1yIYiV+LchA9PcDYMs9jZXvtraL9IOo/5mwGVN
   j98j7mabI16MoxnMXimQw/I25dq5cPLR4KIk7OJv0wwYNJCGzX1VjZajA
   g==;
X-CSE-ConnectionGUID: Hz08lvYpQ7S5HcLMd49qqg==
X-CSE-MsgGUID: 4yC+9IcLRQ6YSGLFjCQnxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354580"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354580"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:44:37 -0800
X-CSE-ConnectionGUID: paFAx48hTFa49zuLNwIowQ==
X-CSE-MsgGUID: sv28YH5/T4aanZF2fx8aEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17339231"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:44:36 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>,
	Ryan Neph <ryanneph@google.com>,
	Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v9 18/29] drm/xe: Add defrag profiling tracepoints
Date: Tue, 15 Dec 2026 21:44:18 -0800
Message-Id: <20261216054429.1443990-19-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216054429.1443990-1-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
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

Add two tracepoints to profile the page defragmentation worker:

 - xe_bo_defrag_worker: emitted on worker entry and exit with the
   bytes processed in the run.
 - xe_bo_defrag_one: emitted per BO with the run budget, the prealloc
   fill ratio (got/want) and the lock-held, lock-wait and prealloc
   durations, plus the bytes consumed and the result.

These break down the cost of a defrag attempt into its locked vs
unlocked phases, making it possible to confirm that the expensive
beneficial-order allocation and cpu cache mode change happen outside
the BO dma-resv lock and that the residual lock-held time is copy-bound
(with the tail dominated by lock-wait behind active rendering).

v4:
 - Drop count from trace point
 - Add phase 1 to lockwait_us (Niranjana)
v5:
 - Reword commit (Sashiko)
 - Use pp.count rather than used (Sashiko)
 - Record prealloc_ns regardless of failure (Sashiko)

Cc: Carlos Santa <carlos.santa@intel.com>
Cc: Ryan Neph <ryanneph@google.com>
Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c       | 17 ++++++++++-
 drivers/gpu/drm/xe/xe_trace_bo.h | 52 ++++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 21cf80a1a19e..3602d33e24a8 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1578,8 +1578,10 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 	struct ttm_pool *pool = &ttm_bo->bdev->pool;
 	struct ttm_pool_prealloc pp = {};
 	enum ttm_caching caching;
-	unsigned int order, want;
+	unsigned int order, want = 0;
+	u64 lock_ns = 0, prealloc_ns = 0, lockwait_ns = 0;
 	pgoff_t suboptimal;
+	ktime_t t0;
 	int ret = 0;
 
 	*consumed = 0;
@@ -1587,7 +1589,9 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 
 	order = ttm_pool_prealloc_order(pool);
 
+	t0 = ktime_get();
 	xe_bo_lock(bo, false);
+	lockwait_ns = ktime_to_ns(ktime_sub(ktime_get(), t0));
 	if (!xe_bo_needs_defrag(bo))
 		goto remove;
 
@@ -1605,7 +1609,9 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 		goto remove;
 	xe_bo_unlock(bo);
 
+	t0 = ktime_get();
 	ret = ttm_pool_prealloc_fill(pool, caching, &pp, want);
+	prealloc_ns = ktime_to_ns(ktime_sub(ktime_get(), t0));
 	if (ret)
 		goto out;
 	if (!pp.count) {
@@ -1613,7 +1619,10 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 		goto out;
 	}
 
+	t0 = ktime_get();
 	xe_bo_lock(bo, false);
+	lockwait_ns += ktime_to_ns(ktime_sub(ktime_get(), t0));
+	t0 = ktime_get();
 	if (!xe_bo_needs_defrag(bo))
 		goto remove;
 
@@ -1644,6 +1653,7 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 				 XE_GT_STATS_ID_DEFRAG_MB_MOVED,
 				 *consumed >> 20);
 	xe_bo_unlock(bo);
+	lock_ns = ktime_to_ns(ktime_sub(ktime_get(), t0));
 	goto out;
 
 remove:
@@ -1653,6 +1663,8 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 	if (ret)
 		xe_gt_stats_incr(xe_root_mmio_gt(xe),
 				 XE_GT_STATS_ID_DEFRAG_FAILED_COUNT, 1);
+	trace_xe_bo_defrag_one(bo, budget, want, pp.count, lock_ns,
+			       prealloc_ns, lockwait_ns, *consumed, ret);
 	ttm_pool_prealloc_fini(pool, &pp);
 	return ret;
 }
@@ -1693,6 +1705,8 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 		return;
 	}
 
+	trace_xe_bo_defrag_worker(xe, 0, true);
+
 	/*
 	 * A wedged device (declared wedged or prepared for a PCI reset) skips
 	 * GPU submission, so a defrag move would commit uncopied backing and
@@ -1815,6 +1829,7 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 	if (rpm > 0)
 		xe_pm_runtime_put(xe);
 	drm_dev_exit(idx);
+	trace_xe_bo_defrag_worker(xe, defrag_bytes, false);
 }
 
 static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
diff --git a/drivers/gpu/drm/xe/xe_trace_bo.h b/drivers/gpu/drm/xe/xe_trace_bo.h
index 36fc7eb65882..d3c06fd4c7dd 100644
--- a/drivers/gpu/drm/xe/xe_trace_bo.h
+++ b/drivers/gpu/drm/xe/xe_trace_bo.h
@@ -90,6 +90,58 @@ TRACE_EVENT(xe_bo_move,
 		      __get_str(new_placement_name), __get_str(device_id))
 );
 
+TRACE_EVENT(xe_bo_defrag_worker,
+	    TP_PROTO(struct xe_device *xe, u64 defrag_bytes, bool enter),
+	    TP_ARGS(xe, defrag_bytes, enter),
+	    TP_STRUCT__entry(__string(dev, dev_name(xe->drm.dev))
+		     __field(u64, defrag_bytes)
+		     __field(bool, enter)
+		     ),
+	    TP_fast_assign(__assign_str(dev);
+		   __entry->defrag_bytes = defrag_bytes;
+		   __entry->enter = enter;
+		   ),
+	    TP_printk("dev=%s %s defrag_bytes=%llu",
+		      __get_str(dev), __entry->enter ? "enter" : "exit",
+		      __entry->defrag_bytes)
+);
+
+TRACE_EVENT(xe_bo_defrag_one,
+	    TP_PROTO(struct xe_bo *bo, u64 budget, unsigned int prealloc_want,
+		     unsigned int prealloc_got, u64 lock_ns, u64 prealloc_ns,
+		     u64 lockwait_ns, u64 consumed, int ret),
+	    TP_ARGS(bo, budget, prealloc_want, prealloc_got, lock_ns,
+		    prealloc_ns, lockwait_ns, consumed, ret),
+	    TP_STRUCT__entry(__string(dev, __dev_name_bo(bo))
+		     __field(size_t, size)
+		     __field(u64, budget)
+		     __field(unsigned int, prealloc_want)
+		     __field(unsigned int, prealloc_got)
+		     __field(u64, lock_us)
+		     __field(u64, prealloc_us)
+		     __field(u64, lockwait_us)
+		     __field(u64, consumed)
+		     __field(int, ret)
+		     ),
+	    TP_fast_assign(__assign_str(dev);
+		   __entry->size = xe_bo_size(bo);
+		   __entry->budget = budget;
+		   __entry->prealloc_want = prealloc_want;
+		   __entry->prealloc_got = prealloc_got;
+		   __entry->lock_us = div_u64(lock_ns, 1000);
+		   __entry->prealloc_us = div_u64(prealloc_ns, 1000);
+		   __entry->lockwait_us = div_u64(lockwait_ns, 1000);
+		   __entry->consumed = consumed;
+		   __entry->ret = ret;
+		   ),
+	    TP_printk("dev=%s size=%zu budget=%llu prealloc=%u/%u lock_us=%llu lockwait_us=%llu prealloc_us=%llu consumed=%llu ret=%d",
+		      __get_str(dev), __entry->size, __entry->budget,
+		      __entry->prealloc_got, __entry->prealloc_want,
+		      __entry->lock_us, __entry->lockwait_us,
+		      __entry->prealloc_us, __entry->consumed,
+		      __entry->ret)
+);
+
 DECLARE_EVENT_CLASS(xe_vma,
 		    TP_PROTO(struct xe_vma *vma),
 		    TP_ARGS(vma),
-- 
2.34.1

