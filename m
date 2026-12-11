Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971858;
	b=QtwfbZwO9coSafiq18jRIqp9XYY6jk4+C+Y4YDoh3AvDkWvtuDmHJacxKCJVpTVuXanO
	 8hInlz7kqzKufDvizA1b237M4bvMZuFVl3p2hBnpsJeQmLeqdx4EU17xw3pNgR9CzQ0Ob
	 nPUbffA4ORaIMVWo9/V+kZm5Je70RPcMfxU1TQXojbS1BtW+nnU+qoHMWa4z/jDNGqozJ
	 p+goGs9dn5hIH8S2s4ePhNNSQzyYYXJffmluvhMKX0MHTC9hUUXYIw1QNId0puNr42Kac
	 GenARoPA2WZXxoR+1ipovEsw8G8bpyve56mUz9VhjGr1I8vF7nf+AkMdF8Hny08HjWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971858;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=hacCHvmx1zcMOhPfuJn5pvI755k/JMpzYim99eGKon0=;
	b=TQ/NQ6ZzXjvcwzd7c7Y/IiIabEKzrFcWfMhvlMaCVg04RvCEnsG0ut3oqiZYfUqn9o8A
	 bYrapD20HNTiqKr3gjqIlpwNBvdXo0RZiodEhTU6kcTelicaGecu28wJRHudc8vFB/4mW
	 Qr5yUBdddYNML5FqvEarLCW00SnrQL1f+OyDMLTKKCamZv1E5pv3ctKdHm8PWLQpdivcq
	 MsDtn5089gPY6U7T2mb/dF0y8ivQyIfcGG1iriKveblizRG9qOHM6w46j2Ud/fuKONu28
	 Gc8auHl6m5Xt3h2+S+rW3oGNQ9PS0HufsZOuBrhfNyCIIysPJMZJh/Jtzx7OYXKmFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MUQYCP3Z;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A38060A2607
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A38060A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MUQYCP3Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796971859; x=1828507859;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hacCHvmx1zcMOhPfuJn5pvI755k/JMpzYim99eGKon0=;
  b=MUQYCP3Zys4b9i312TZYDNHLr+/O2wcC/M2fFvfXJldVlL26ilFc6EV3
   yKV1oOJi0fkS9YcUAbCSryjnj3G/hgCYbwY1tScpe1/A04kKBMdyVTXCH
   wpFlLgJiqINZc1gZlxUFcZk3ntnpRrLjfe8HOMC+MwqIWIX5MoFPWVJt+
   VHMU3udxsAwxk+EO4g/q4iqmiSpXzw4c8hUHmaVvC04zF86jFJYNx31N2
   PpIibYBucA2CR9wLNF3ApNEscKcfd/qqROY9dl6E1JU6kdmwjetMtBKr6
   3+yZAoLzU4M4DjcrqIx5knqWWENGHnSp5SVSjeXRYN7i+ClgWds0vOjOX
   Q==;
X-CSE-ConnectionGUID: 1ICyM88+SZ6r5Pno5ti7Lw==
X-CSE-MsgGUID: 2UUbDhlYTyO0clEIGPzjmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912847"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912847"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:54 -0800
X-CSE-ConnectionGUID: qMveXjlPTXapB192RPzLpw==
X-CSE-MsgGUID: BwtiNaN5RJ6wicFT9LYZmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347273"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:53 -0800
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
Subject: [PATCH v8 23/29] drm/xe: Add per-device dependency scheduler for IOVA defrag finalize
Date: Thu, 10 Dec 2026 22:50:36 -0800
Message-Id: <20261211065042.961733-24-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211065042.961733-1-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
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

A future patch performs the destination DMA mapping of a defrag move in
two stages when the BO is IOVA mapped: a temporary contiguous mapping of
just that changed pages used for the GPU copy, followed by a post-copy
finalize step that tears that mapping down and links the new backing
into the (transferred) IOVA reservation. The finalize step must run only
after the GPU copy it depends on has completed, so it is dispatched as
an xe_dep_job.

Add a per-device xe_dep_scheduler dedicated to these finalize jobs,
created in xe_bo_defrag_init() (after the migrate contexts are up) and
torn down in xe_bo_defrag_fini(). No users yet; the job itself is added
in a later patch.

v4:
 -Gate dep scheduler creation on use_dma_iommu (Niranjana)
v8:
 - Run the scheduler on a private ordered workqueue and drain it
   before tearing the scheduler down (Sashiko)
 - Only create the scheduler if defrag is supported (Sashiko)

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
 drivers/gpu/drm/xe/xe_bo.c           | 40 +++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_device_types.h | 16 +++++++++++
 2 files changed, 55 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 08a3d242c919..d3658f5ac4e7 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -30,6 +30,7 @@
 #include <trace/events/gpu_mem.h>
 
 #include "xe_device.h"
+#include "xe_dep_scheduler.h"
 #include "xe_dma_buf.h"
 #include "xe_drm_client.h"
 #include "xe_ggtt.h"
@@ -1550,9 +1551,24 @@ static void xe_bo_defrag_fini(void *arg)
 	 * ghost, which eviction at unbind can't find. With the worker disabled,
 	 * all such ghosts have already been queued for delayed destruction, so
 	 * flush it to tear down the old tt's DMA mappings before the device
-	 * goes away.
+	 * goes away, while the IOVA finalize scheduler can still signal the
+	 * fences it waits on.
 	 */
 	flush_workqueue(xe->ttm.wq);
+
+	if (xe->mem.defrag.iova_sched) {
+		/*
+		 * Every finalize job has run by now, but the scheduler may not
+		 * have freed the last ones yet. Nothing queues new jobs anymore
+		 * and the workqueue is private to the scheduler, so drain it
+		 * rather than tear the scheduler down with jobs pending.
+		 */
+		drain_workqueue(xe->mem.defrag.iova_wq);
+		xe_dep_scheduler_fini(xe->mem.defrag.iova_sched);
+		xe->mem.defrag.iova_sched = NULL;
+		destroy_workqueue(xe->mem.defrag.iova_wq);
+		xe->mem.defrag.iova_wq = NULL;
+	}
 }
 
 /**
@@ -1592,6 +1608,28 @@ int xe_bo_defrag_init_early(struct xe_device *xe)
  */
 int xe_bo_defrag_init(struct xe_device *xe)
 {
+	if (xe_bo_defrag_supported(xe) && use_dma_iommu(xe->drm.dev)) {
+		struct xe_dep_scheduler *iova_sched;
+		struct workqueue_struct *wq;
+
+		wq = alloc_ordered_workqueue("xe-iova-defrag-wq",
+					     WQ_MEM_RECLAIM);
+		if (!wq)
+			return -ENOMEM;
+
+#define XE_BO_MAX_IOVA_DEFRAG_JOBS	16	/* Picking a reasonable value */
+		iova_sched = xe_dep_scheduler_create(xe, wq, "xe_iova_defrag",
+						     XE_BO_MAX_IOVA_DEFRAG_JOBS);
+#undef XE_BO_MAX_IOVA_DEFRAG_JOBS
+		if (IS_ERR(iova_sched)) {
+			destroy_workqueue(wq);
+			return PTR_ERR(iova_sched);
+		}
+
+		xe->mem.defrag.iova_wq = wq;
+		xe->mem.defrag.iova_sched = iova_sched;
+	}
+
 	return devm_add_action_or_reset(xe->drm.dev, xe_bo_defrag_fini, xe);
 }
 
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 3c6c09401f74..9daec7120b6b 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -41,6 +41,7 @@
 
 struct drm_pagemap_shrinker;
 struct intel_display;
+struct xe_dep_scheduler;
 struct intel_dg_nvm_dev;
 struct xe_cpu_bind;
 struct xe_ggtt;
@@ -364,6 +365,21 @@ struct xe_device {
 			 * @mem.defrag.lock.
 			 */
 			unsigned int suspended;
+			/**
+			 * @mem.defrag.iova_sched: Dependency scheduler used to
+			 * run the post-copy IOVA finalize job for defrag moves
+			 * of IOVA-mapped BOs. The job tears down the temporary
+			 * copy-step IOVA mapping and links the new backing into
+			 * the (transferred) reservation once the GPU copy that
+			 * its dependencies gate has completed.
+			 */
+			struct xe_dep_scheduler *iova_sched;
+			/**
+			 * @mem.defrag.iova_wq: Ordered workqueue private to
+			 * @mem.defrag.iova_sched, so it can be drained of
+			 * finished jobs before the scheduler is torn down.
+			 */
+			struct workqueue_struct *iova_wq;
 		} defrag;
 	} mem;
 
-- 
2.34.1

