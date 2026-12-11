Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954261;
	b=MIol1VJdhSInNZdT2rjqFK9r7cUTX8CEUFqQTEm66iNM6zOllJNrE3eHrZjhwM7e5UAo
	 3/ty9k5PqlKCrZKlHegoY78hUaccRM78GofMq104GlVw27XM3g85v7LRUH43GHbrty92U
	 2fU2Y+QdVj8L3c1Ix1JDr423E2zSn4MQfbKcKY8sP1nnLJ6iIpCOgcMvJQGHioiN5IKMT
	 qnwQNS0Xk94x0eIAdef/1tT/+t9X9Sbd7sgwpFPNgHw9Iw8joMPYlCP75qP6NaVPD+Hxi
	 AtX3m1UYx+plO2ubw9Ic90wjub7LK8Dz1lBgx5juKhslgJi9hquVua1CGVx6mSWVKxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LVCbJxxjljXX0A2Yh8zZUbwfDPpRu3YtlEXjXytp59g=;
	b=L46qoKd/iivAvnw3y1Z3rMAroCLQm2S0vN8fRNiqyVhZwifQhnMhmja05FpW6QX85gji
	 k0SSrflOU69Gdz52hg21isrVQGVS9ESf/lOOdLNxlRV4ZdHVVe15I5/kFvFyKhDhr7ltD
	 wGOoNtAmtkjW7nqGC6FBERvh6Z2AhOnzF4do2II7ZRTLQFDq0OEHbPerta/DzROfoHGBQ
	 UkwNbwKOOWyKrE4RBYNA9gBk+pd/pK6PKkPbGMrs1oJZy90msoK2iJ4DUJl+NLBUg3mX8
	 9WPZXLpMgSnyTqDDDrBK0yTgIlka8E/cf//SyYLCkD7nS729v6rDJ8vKIDtf6wwAMLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LonF6qA1;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496AD60A380C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496AD60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LonF6qA1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796954262; x=1828490262;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LVCbJxxjljXX0A2Yh8zZUbwfDPpRu3YtlEXjXytp59g=;
  b=LonF6qA19REZR3m0SVr4yZ0mlImwIzHVJHxI13eb7IKGkk9tgaTbG1hK
   qtcJTp0JIqpfzhsCnXX1J4mdspEGt3nmIf75GkxGQbdoY+NQLsp70882A
   NAarUpe4qC2d19xdlVwJoQpq7S88pmTsVfg9/2NfYvmJ/62cBKbDSVQKR
   Dt97klE3YZS0FIsMf9zlfW5vvg9Nqvou0gP+GnDplJpISDR9G3gN44nxB
   KeuRiFbTycPwCclDYfR0QGkWyiEDaHzboFE5QRuR1YTtBlzt7r5cqUbWS
   sj/yW/iZtG117nftpv2SxasnmmJ9buwrWy+9RIIiWZWqOtdt4DMDnfZ8M
   Q==;
X-CSE-ConnectionGUID: uQIKU9RUR1upjGxCykC3zQ==
X-CSE-MsgGUID: xP9fWPneTCi73hTsBY+UnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5958284"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5958284"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:57:38 -0800
X-CSE-ConnectionGUID: rW3mpEkRSjCePbV7PfbRbQ==
X-CSE-MsgGUID: O7vr6M4QRAu2Evp656Q0nQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7228864"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:57:35 -0800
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
Subject: [PATCH v7 24/30] drm/xe: Add per-device dependency scheduler for IOVA defrag finalize
Date: Thu, 10 Dec 2026 17:57:22 -0800
Message-Id: <20261211015728.724000-25-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211015728.724000-1-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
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
 drivers/gpu/drm/xe/xe_bo.c           | 22 +++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_device_types.h | 10 ++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 4c1279432c85..eff723dad74b 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -28,6 +28,7 @@
 #include <trace/events/gpu_mem.h>
 
 #include "xe_device.h"
+#include "xe_dep_scheduler.h"
 #include "xe_dma_buf.h"
 #include "xe_drm_client.h"
 #include "xe_ggtt.h"
@@ -1528,9 +1529,15 @@ static void xe_bo_defrag_fini(void *arg)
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
+		xe_dep_scheduler_fini(xe->mem.defrag.iova_sched);
+		xe->mem.defrag.iova_sched = NULL;
+	}
 }
 
 /**
@@ -1570,6 +1577,19 @@ int xe_bo_defrag_init_early(struct xe_device *xe)
  */
 int xe_bo_defrag_init(struct xe_device *xe)
 {
+	if (use_dma_iommu(xe->drm.dev)) {
+		struct xe_dep_scheduler *iova_sched;
+
+#define XE_BO_MAX_IOVA_DEFRAG_JOBS	16	/* Picking a reasonable value */
+		iova_sched = xe_dep_scheduler_create(xe, NULL, "xe_iova_defrag",
+						     XE_BO_MAX_IOVA_DEFRAG_JOBS);
+#undef XE_BO_MAX_IOVA_DEFRAG_JOBS
+		if (IS_ERR(iova_sched))
+			return PTR_ERR(iova_sched);
+
+		xe->mem.defrag.iova_sched = iova_sched;
+	}
+
 	return devm_add_action_or_reset(xe->drm.dev, xe_bo_defrag_fini, xe);
 }
 
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 2a00e5405305..55c7ee6ab09f 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -42,6 +42,7 @@
 
 struct drm_pagemap_shrinker;
 struct intel_display;
+struct xe_dep_scheduler;
 struct intel_dg_nvm_dev;
 struct xe_cpu_bind;
 struct xe_ggtt;
@@ -358,6 +359,15 @@ struct xe_device {
 			 * not be queued. Protected by @mem.defrag.lock.
 			 */
 			bool suspended;
+			/**
+			 * @mem.defrag.iova_sched: Dependency scheduler used to
+			 * run the post-copy IOVA finalize job for defrag moves
+			 * of IOVA-mapped BOs. The job tears down the temporary
+			 * copy-step IOVA mapping and links the new backing into
+			 * the (transferred) reservation once the GPU copy that
+			 * its dependencies gate has completed.
+			 */
+			struct xe_dep_scheduler *iova_sched;
 		} defrag;
 	} mem;
 
-- 
2.34.1

