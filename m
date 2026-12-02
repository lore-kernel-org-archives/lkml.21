Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198909;
	b=LaiQi6Ve85dMRT/aaYw6LneWu/mKHR1w/w1Jd62aOMtZ4EgrL85Mz1472jn7JTArKvEm
	 v5lskUI0zUuydiHxXs2qZaFoHfnZR+y5Q8KTQ2YTs8JKb4z6ym3BKfHcvZVImwW3N+eIQ
	 7NOJiYBMpu6pSo1jD1lw/I3Er1l1pelGX7nLSO4w7Ihg4r3svlae9/ev5FZDWGucWUHHL
	 awz8jaqTqNGByv+IVqXzd1HJyOEfjRvOw0i2EF4GEDT3MnRtc14gPYD5F7h7pimA/b6QY
	 494nzVfJZlbhclUzrJ0NHKYTcWHSz9i+L75WEwl6cYVT4yS6Uz+CIz1KoqqH4TgiOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198909;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5bm5WRAcirpQwBSPlf+C10zSfnTrp8P47N2idkvJMFM=;
	b=sNUX1XtyEteqI5nXKLGUQDXt/akfpGT9uD2v75ckiMtmz+MQJycDFK4V7awcdwsG22Ty
	 nU2AduOy6QLSLwdhtFZzEM1VcuZVHf8waO2Lt0LPuXOWhXTGYhkQ6D9tqjlGqNA71IXGa
	 gK1L/KpJdbIzKTrqPTT435uutmqnS28THv32SHGF9CDdi0+pk2RFtZJ8zXZyKFWBxV/MB
	 uqhHmXMKJed7DJCanP+BGMZblybRiVIpiMx+8nPBnq2SY1eFRXhelk6Xwz/v3zyfHj7ov
	 hF8el3rnsclsbtKkiX99TjTkwgH+lY3Djk2/RKStHqfsCyNL7i1hFZYRn1qXyDL/NWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eIxXa1hS;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2A0606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F2A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eIxXa1hS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796198908; x=1827734908;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=5bm5WRAcirpQwBSPlf+C10zSfnTrp8P47N2idkvJMFM=;
  b=eIxXa1hSYyZlccDY5DwXs2GDdOquSxKz2tnbRDxPBxEXAzm+bldx57fO
   3URY4wUd1mLfDfIjuZ7pHuKE4aX8aZF+J7rWSSNIR/TMl+uyCI3EWCOpz
   1flMeL9GMIfZjWipGoLuRYtqfNxOUCDcpqsaVFuNK1lB11pATypSY/lil
   bEsp3ewUfnBDV3rzWVy5W4H7GocW1AlLIGB8UQ/1yixP0Z2Xm42kjii1d
   wr24Nplp/NEsm0lHaQhNad0UfBq6p5wiMDlt7Jd+VTKrsPnndtlK3BG3H
   KNWKBzuU/aFqahTiUr447cKGV6qBkm2LQMETt0FIPy5t1iS1HOYFboYji
   g==;
X-CSE-ConnectionGUID: mc42SFaTSg+oYy3jOt8wEw==
X-CSE-MsgGUID: WqNcShszRmCwuYaGmYCepg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5016272"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5016272"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:08:27 -0800
X-CSE-ConnectionGUID: ISKjUucWSu+1UBVJYBKNog==
X-CSE-MsgGUID: oLvI6Yo8RAaG5IhCOc8rng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13827176"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:08:25 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Cc: matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	himal.prasad.ghimiray@intel.com
Subject: [PATCH] drm/gpusvm: Retry invalid inline DMA mappings after HMM faults
Date: Wed,  2 Dec 2026 13:38:17 +0530
Message-ID: <20261202080817.55658-1-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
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

When a devmem callback is present, drm_gpusvm_get_pages() continues
through HMM even if the existing DMA mapping is valid. Invalidation
during this window can unmap the DMA mapping while leaving its inline
storage intact.

HMM refreshes notifier_seq internally, so the later sequence check
can pass. The inline entry causes DMA array allocation to be skipped,
but the mapper then treats the stored DMA address as an array pointer.
This results in:

  BUG: KASAN: user-memory-access in drm_gpusvm_get_pages+0xe12/0x1380 [drm_gpusvm_helper]
  Write of size 16 at addr 000000027abfd000 by task kworker/u64:71/693678
  Workqueue: xe_prefetch_work_queue prefetch_work_func [xe]

Before mapping, check for invalid inline storage under the notifier
lock. Clear it and retry so a DMA array is allocated before the mapper
writes to it. The retry uses the existing timeout.

Fixes: 8d242e452ed7 ("drm/gpusvm: keep a single DMA mapping inline for THP")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
---
 drivers/gpu/drm/drm_gpusvm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
index de2fa2684e84..fd071eb85e24 100644
--- a/drivers/gpu/drm/drm_gpusvm.c
+++ b/drivers/gpu/drm/drm_gpusvm.c
@@ -1888,6 +1888,17 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
 			if (drm_gpusvm_pages_valid(gpusvm, &svm_pages[p]))
 				continue;
 
+			/*
+			 * HMM may refresh notifier_seq after invalidation, leaving stale
+			 * inline storage. Clear it and retry to allocate a DMA array.
+			 */
+			if (svm_pages[p].flags.inline_dma_mapping) {
+				__drm_gpusvm_free_pages(gpusvm, &svm_pages[p]);
+				drm_gpusvm_notifier_unlock(gpusvm);
+				kvfree(pfns);
+				goto retry;
+			}
+
 			err = drm_gpusvm_dma_map_pages(gpusvm, &svm_pages[p], pfns,
 						       npages, ctx, dma_dir);
 			if (err) {
-- 
2.43.0

