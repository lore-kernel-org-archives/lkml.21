Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629913;
	b=SGoLy+mW2DdvbMlZ+6ylUZyqVs+DQ3Z/d7/IE3F3d2Lk2+AOaIeNeY4SNCaEjDnum04f
	 l7AdW7U3jVmOyjmZYctYzpt0s863/TfNXTt6I2w2d87It7Z61TD9FABSMnvADouXNOl3C
	 8hXqnd7Ul6vLRCqCudOlrk0WGUOrw/iN7wUiH+226PhJ2+zqUhe27pjdvfKF1Cou5fmsS
	 x8QcUquODKavbi+Lh2drCFQm6vXuoo7uO3HESuuE0ZrrlhNecAX7JHxscYGOJxQUnW05f
	 ihJVxVYXeImfP5u2F3RHypSvHk64KCencdheLj4+QAGs4HLogAqSvi5F7k2YruMfwsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629913;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4j3UBTxNvMaV6RR1Tvf3tCW0oS+fYjw9RhNI7dGCUDM=;
	b=HPAvG9ODJFTgPO2S/aTUpkplv7eYWOlHII60DNOzIjVb3SQuiujShht29NqQfuT1u6QA
	 jFc1Ay3ZQB5xboQwnDobJ053gOOYHuV5nRhk91UcyLMUvT9u7OGXizIv970ZQq2X1Ir5i
	 BUqbDQTkSnFkvCveGIy1WqWkI1lWlHBd4Qlo1YUvZCPAG1M3WUy8kGHOjH6nrmaUApIld
	 Gfb2GPs22/tNyD0a3gJvyyTmJELGz2TTKcJrhpjEuyY9MH8/Sed1vFjv8cpFjnycMyPJ1
	 S22xuS33bBGxdGX/JKEKXAzzbYgXdeBD3LcdEHRvTyWe++rQKUeCW4OLGWpJ90MQIRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mm9OCt6S;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B94606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mm9OCt6S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796629914; x=1828165914;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=4j3UBTxNvMaV6RR1Tvf3tCW0oS+fYjw9RhNI7dGCUDM=;
  b=mm9OCt6SxBGBdnE63aMcn98iqNJM67EPB+ljDnUUONltKIis1t6ikeLt
   hSU9Dii4ABbiCglvDbOVcBVwEYaByS3KvbZZCJQZUOJ1W+Np74gygoo/q
   xZ+zj/aLINLnSPFsi8zkIY8SJDfhFob5g/EBowxxnCuNa9EVYSzvVKdis
   TFSxTgzRbFJ7jkhrdOXT1MfublwBtnp0+6MBjR77EvIpMG0uwVvaZFbZl
   0UsCguY4ly3bPJMeoSuB8FHUipHDZRx7EUwG120Bahd0FDzF53GDwubEh
   rc1QxWDYJdjaPLcK/0Bu7Qe0XiHB2QNGoUPGikrZd6OBC61ihKbRkXiJ8
   w==;
X-CSE-ConnectionGUID: 8H2CtcTrQCqMbKnI3+E2dg==
X-CSE-MsgGUID: wSWDlshQQAiEIVkBtTxtvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5471309"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5471309"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:51:53 -0800
X-CSE-ConnectionGUID: l3RTwhbmRjyC77FqTSZi1A==
X-CSE-MsgGUID: TeX8UhfCSQe4rrtF4IzsbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14897770"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:51:50 -0800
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
	himal.prasad.ghimiray@intel.com,
	tejas.upadhyay@intel.com
Subject: [PATCH v3 0/2] Fix invalidated inline DMA mappings in GPUSVM
Date: Mon,  7 Dec 2026 13:21:39 +0530
Message-ID: <20261207075141.2437394-1-arvind.yadav@intel.com>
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
Content-Transfer-Encoding: 8bit

Invalidation during HMM can leave stale inline DMA state. This skips
DMA array allocation and makes the mapper use a DMA address as an
array pointer, causing a KASAN report in the Xe prefetch worker.

  ===================================================================
  BUG: KASAN: user-memory-access in drm_gpusvm_get_pages+0xe12/0x1380 [drm_gpusvm_helper]
  Write of size 16 at addr 000000027abfd000 by task kworker/u64:71/693678
  Workqueue: xe_prefetch_work_queue prefetch_work_func [xe]


Following Matt's suggestion, clear inline DMA state during unmap
instead of adding another retry after HMM.

Prepare Xe first by copying inline entries under notifier_lock for
page-table staging. When an invalidated userptr stages cleared PTEs,
preserve that state in tile_invalidated at commit.

The GPUSVM change depends on the preceding Xe patch to handle inline
storage being cleared during invalidation. Both patches must be
included when backporting this fix.

Changes in v2:
- Clear inline DMA state during unmap instead of retrying after HMM
  (Matthew Brost).
- Add the Xe snapshot patch and track cleared PTEs through commit.
- Update the inline DMA helper's lifetime documentation.

Changes in v3: (Sashiko)
 - Skip the second operation scan unless a userptr bind staged cleared
   PTEs.
 - Keep pt_op->vma clearing in the original commit loop for the common
   case.
 - Reset the per-tile tracking flag on each preparation attempt.
 - Protect DMA storage checks and array installation with notifier_lock
   to avoid racing with inline storage clearing during invalidation.
 - Allocate outside notifier_lock and free unused allocations after
   unlocking.
 - Update the get_pages() comment to remove the stale-inline explanation.

Arvind Yadav (2):
  drm/xe: Handle invalidated DMA storage during page-table staging
  drm/gpusvm: Clear inline DMA mapping state on unmap

 drivers/gpu/drm/drm_gpusvm.c     | 35 +++++++++---
 drivers/gpu/drm/xe/xe_pt.c       | 93 ++++++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_pt_types.h |  4 ++
 include/drm/drm_gpusvm.h         | 14 ++---
 4 files changed, 122 insertions(+), 24 deletions(-)

-- 
2.43.0

