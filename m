Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254422;
	b=EhSEZgPX/MmqKfMFxeymoosHmjF1eXSNlDzB8BNH21qg+y0fpfaRCYYDn8XcpBesxyBx
	 moZWiGk1XGV9eosnMh16rYWWNEdpfrL0++MLgR7F3JlVvaZ8rBzb6KXq1qGuSA4GnKZHS
	 FwPSREU9U/oBuQW9gPpzLVekQY/exLHJozO82TlSnLaGW/SMgAgTm+XxqY4bj21rX1RDJ
	 5ipkoa51QaiKgevoCgn4MyDH1tyYEli47q8N/ariG2i0Nn2+GmJk8XPpysZuO6LP3lQmT
	 m1DiVz6KB8y1cnsmY9baA9sxfUQFsMI5vOXLPPUGnu4rAphtF0nlSFvNptf2O4/Cvjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eF9T7UyLo3GDuNeODfkt6KdofqUCdQg4g78IRtuBmHs=;
	b=L4Sd9Oc9HQHAFQSd8wD25XLHpY6N2O9fXOu1NJleZzQ9QvrwIk4q145VrnbUDju+ZDHd
	 E5qxfwxBJ51IsaPx8aEo+GIWwau7Rt4G+RJcH5PaISZaD7t2XeftCQ7n+WMFRbGBkrS//
	 RltZuxQ4/u5kdrLewjfk8Fhr78D5QQQoHv76yGJtzA29ajzide2O0U3c5AZpFdXChUUm0
	 BIeJdCFs59hAL4PGEuMtZPkFc8ffDN5NkEkIrjY7z4ne4erYX9EJ84OLLb8kEHJhiLKNr
	 I3rRBTI+rRyFAzjJ2uALOvofF40rM/HiroQAg0FOEuaN+V44zqWzUV/ViwOeQi7Bn2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AXU83SC5;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3C160A6F7F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3C160A6F7F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AXU83SC5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796254422; x=1827790422;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eF9T7UyLo3GDuNeODfkt6KdofqUCdQg4g78IRtuBmHs=;
  b=AXU83SC5CghxRjnOZf4v0ck8/50RHKLG6FsFbF/MfdVOi2Ndq7pivXwP
   bV1qpx2Ic9suq9Mh2j0glsqmzl/sZfvIx0ilPAMigp0YK5kaZ5uvOCBD4
   mZ2eu7J+3VufkOdbE47S0J/GREiuF9yECXUzTnBS77wtTfkhcIRo83bVR
   5eRuXro131S6OwfUAXG6lrLx0VsX/V/ynDYy0YC5s/T5Gzgaezwfbcboe
   H6xi613SIDcZCdyWdDpaQDq6SUdHJjCoT87Lz2ZxiwkglSBalSc9CcPdQ
   vf/OAdFIv+VlG4O7MHVy2owywEkZ18wTzShku5MxROQP7AUlEFvv65xe8
   A==;
X-CSE-ConnectionGUID: ge9aPy58RT+hVmNML07PUg==
X-CSE-MsgGUID: iJ4s4bhdQ9afDgBmL22/QQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5203302"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5203302"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:33:31 -0800
X-CSE-ConnectionGUID: F4jvJjOIRNOIhFTvfTgFEw==
X-CSE-MsgGUID: 89RScQ6+Sva0lJlpdCau8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13484111"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:33:30 -0800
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
Subject: [PATCH v5 30/36] drm/xe: Add per-device dependency scheduler for IOVA defrag finalize
Date: Wed,  2 Dec 2026 15:33:17 -0800
Message-Id: <20261202233323.3743190-31-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202233323.3743190-1-matthew.brost@intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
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
 drivers/gpu/drm/xe/xe_bo.c           | 19 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_device_types.h | 10 ++++++++++
 2 files changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index e2a725c790d8..55253071950c 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -28,6 +28,7 @@
 #include <trace/events/gpu_mem.h>
 
 #include "xe_device.h"
+#include "xe_dep_scheduler.h"
 #include "xe_dma_buf.h"
 #include "xe_drm_client.h"
 #include "xe_ggtt.h"
@@ -1546,6 +1547,10 @@ static void xe_bo_defrag_fini(void *arg)
 	struct xe_device *xe = arg;
 
 	disable_delayed_work_sync(&xe->mem.defrag.worker);
+	if (xe->mem.defrag.iova_sched) {
+		xe_dep_scheduler_fini(xe->mem.defrag.iova_sched);
+		xe->mem.defrag.iova_sched = NULL;
+	}
 }
 
 /**
@@ -1585,6 +1590,20 @@ int xe_bo_defrag_init_early(struct xe_device *xe)
  */
 int xe_bo_defrag_init(struct xe_device *xe)
 {
+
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
index f64f19c85c71..423a868d4605 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -42,6 +42,7 @@
 
 struct drm_pagemap_shrinker;
 struct intel_display;
+struct xe_dep_scheduler;
 struct intel_dg_nvm_dev;
 struct xe_cpu_bind;
 struct xe_ggtt;
@@ -354,6 +355,15 @@ struct xe_device {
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

