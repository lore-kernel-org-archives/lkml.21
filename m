Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592235;
	b=PtTx3vLes5UcmiUs+hBP6PoxvBEvtPP8aKAr3vTJncoAtxod2nT0vGZPrp41g8kA9QtF
	 DOmg4b9GLhvbtlNoOyYWb4DFpCb7jQzWjGPAjh8lM6/7zqQz7R49fpyH3gwfHjeMb1r2P
	 +LxjjicO+zuo3MhlSiK5I8c0aI4dxapXfAA+XIPMz1v2C1lPGVnh0+PRSBp+VLfvkPe9n
	 aryNlMr2URIGk3S2M4zMaK0c5DyTrakPMZuyMlyZWtitI77jS9DoWD0JhRr8nXehG+oty
	 IczKWcBMn52YC0SRBHRwKkSQm79mhSrdPXoWP7MUTGpZ7j7wcFYo4T8EqU39p7fPjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592235;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=U3/aPPa1c510DfnayG9GIAce8/1PV9To2H3alJBROSE=;
	b=OqzsZ+TDA7Z+rH0NresrW/IIxEGtx+5SXHeulQNiFOnfwx9040+IQzpWJqAy3zDKkIj/
	 iuxyVtQSjW+K2OT4dUtzXxds5+r/0yDtb3poupJFNh6pk3zCDEs/08cEKHdLFS68vDHmz
	 +qAwhCjKsa436ozE3unniYL9nbYFQ0N+0fWTOhrpTbJoXpKAg7aMy04arYcg9Sx5nfLxv
	 82g/FeXPKTzzixvDvCz11vQfMNniHDK8jlEv8h9n3kOx7T7Jv2TfSd4dpyaHkO42mYo5k
	 WW6LMSbR3NT9cvPsmaXb3rCj/rYq6zcMoXf85oS8XeoE0e4T1L3K5p5atUFMK4VEKTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=e5w9ySp4;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76415606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76415606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=e5w9ySp4
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261218111027euoutp01c63e60db1b4e8a7c7802473e0ae0d70b~yVJtbcjdy0833308333euoutp01K
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:10:27 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261218111027euoutp01c63e60db1b4e8a7c7802473e0ae0d70b~yVJtbcjdy0833308333euoutp01K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797592227;
	bh=U3/aPPa1c510DfnayG9GIAce8/1PV9To2H3alJBROSE=;
	h=From:To:Cc:Subject:Date:References:From;
	b=e5w9ySp4YItwRdUUTaKFDINd1skUHTeI6xoobkr4mtgCW+M6ajni9w291nXoVVzXO
	 JaZzU8beCw7Ekhpy7HqPFpeDxyaY2h7TobhngJKM1x1YIhOD3N5LTqYV4jOC+JNisj
	 AsgMaFtPsMzwOPmsKqw3mIXzAHW1FjpNnrwvih5g=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb~yVJtG3_UD0878708787eucas1p17;
	Fri, 18 Dec 2026 11:10:27 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261218111026eusmtip267fe2a724eebab2e47fdeafbff0904c1~yVJsgJ3kR3199331993eusmtip2_;
	Fri, 18 Dec 2026 11:10:26 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, iommu@lists.linux.dev, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>, Jakub
	Kicinski <kuba@kernel.org>, Magnus Lindholm <linmag7@gmail.com>
Subject: [GIT PULL] dma-mapping updates for Linux 7.5
Date: Fri, 18 Dec 2026 11:54:17 +0100
Message-ID: <20261218105419.3571860-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb
X-EPHeader: CA
X-CMS-RootMailID: 20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb
References: <CGME20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb@eucas1p1.samsung.com>

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mszyprowski/linux.git tags/dma-mapping-7.5-2026-12-18

for you to fetch changes up to e264120ed55a981479dd004fed19cc5e95a0a1f5:

  dma-contiguous: reject missing and empty CMA cmdline parameter values (2026-12-08 13:36:41 +0100)

----------------------------------------------------------------
dma-mapping updates for Linux 7.5:

- new dma_alloc_coherent_node() / dma_alloc_attrs_node() API for
  NUMA-aware coherent allocations, with the node passed down through the
  dma-direct, dma-contiguous and dma-iommu paths; this lets networking
  drivers allocate rings and buffers close to the NAPI-handling core
  without set_dev_node() tricks (Jakub Kicinski)

- fixes for DMA_ATTR_NO_KERNEL_MAPPING allocations in dma-direct: zero
  the allocated memory and do not skip cache maintenance for highmem
  pages; arch_dma_prep_coherent() is now required to handle highmem and
  was fixed accordingly on xtensa, MIPS and powerpc (Marek Szyprowski)

- dma-debug cleanups: skip debugfs registration when dma-debug is not
  initialized and remove an obsolete mapping dump helper (Avi Weiss)

- minor fixes and cleanups: eliminate a spurious CMA allocation warning
  in atomic_pool_expand() (Maximilian Heyne), use system_percpu_wq for
  dynamic swiotlb pool freeing (Kohei Enju), allocate the restricted DMA
  pool slot array with kvzalloc() (Zhendong Liu), reject missing and
  empty CMA command line parameter values, fix a stale dma_map_benchmark
  path in Kconfig (Zenghui Yu) and remove redundant 0x prefixes in
  messages (Thorsten Blum)

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>

----------------------------------------------------------------
Avi Weiss (2):
      dma-debug: Skip debugfs registration when uninitialized
      dma-debug: Remove obsolete mapping dump helper

Jakub Kicinski (11):
      dma-mapping: add dma_alloc_attrs_node() and dma_alloc_coherent_node()
      dma-direct: add dma_direct_alloc_node()
      iommu/dma: pass the NUMA node to iommu_dma_alloc()
      dma-contiguous: pass the NUMA node to dma_alloc_contiguous()
      eth: libwx: restore the device's NUMA node after ring allocation
      eth: libwx: use dma_alloc_coherent_node()
      eth: ixgbe: use dma_alloc_coherent_node()
      eth: xgbe: use dma_alloc_coherent_node()
      eth: fungible: use dma_alloc_coherent_node()
      eth: mlx5: use dma_alloc_coherent_node()
      eth: mlx4: use dma_alloc_coherent_node()

Kohei Enju (1):
      dma: swiotlb: Use system_percpu_wq for dynamic pool freeing

Marek Szyprowski (11):
      Merge tag 'dma_alloc_coherent_node' of git://git.kernel.org/pub/scm/linux/kernel/git/kuba/linux into dma-mapping-for-next
      xtensa: write back dirty lines in arch_dma_prep_coherent()
      xtensa: handle highmem pages in arch_dma_prep_coherent()
      MIPS: mm: handle highmem pages in arch_dma_prep_coherent()
      powerpc/mm: skip kmap for lowmem pages in __dma_sync_page()
      powerpc/mm: handle highmem pages in arch_dma_prep_coherent()
      dma-mapping: document that arch_dma_prep_coherent() must handle highmem
      dma-direct: do not skip cache maintenance for highmem pages in no-mapping allocations
      dma-direct: zero memory allocated with DMA_ATTR_NO_KERNEL_MAPPING
      Merge tag 'no_kernel_mapping_fixes' into dma-mapping-for-next
      dma-contiguous: reject missing and empty CMA cmdline parameter values

Maximilian Heyne (1):
      dma/pool: eliminate CMA alloc warning in atomic_pool_expand

Thorsten Blum (1):
      dma: Remove redundant 0x prefixes

Zenghui Yu (1):
      dma-mapping: fix stale path to dma_map_benchmark in Kconfig

Zhendong Liu (1):
      dma: swiotlb: Allocate the restricted DMA pool slot array with kvzalloc()

 Documentation/core-api/dma-api.rst                | 17 +++++++++
 arch/mips/mm/dma-noncoherent.c                    | 10 +++---
 arch/powerpc/mm/dma-noncoherent.c                 | 16 +++++----
 arch/x86/kernel/amd_gart_64.c                     |  1 -
 arch/xtensa/kernel/pci-dma.c                      | 12 ++++++-
 drivers/iommu/dma-iommu.c                         | 30 +++++++++-------
 drivers/net/ethernet/amd/xgbe/xgbe-desc.c         |  6 +---
 drivers/net/ethernet/fungible/funcore/fun_queue.c |  8 ++---
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c     | 20 ++++-------
 drivers/net/ethernet/mellanox/mlx4/alloc.c        | 12 +++----
 drivers/net/ethernet/mellanox/mlx4/en_cq.c        |  9 ++---
 drivers/net/ethernet/mellanox/mlx4/en_netdev.c    |  2 +-
 drivers/net/ethernet/mellanox/mlx4/en_rx.c        |  5 ++-
 drivers/net/ethernet/mellanox/mlx4/en_tx.c        |  5 ++-
 drivers/net/ethernet/mellanox/mlx5/core/alloc.c   | 24 ++-----------
 drivers/net/ethernet/mellanox/mlx5/core/main.c    |  4 ---
 drivers/net/ethernet/wangxun/libwx/wx_lib.c       | 22 +++++-------
 include/linux/dma-direct.h                        | 11 ++++--
 include/linux/dma-map-ops.h                       | 20 +++++++----
 include/linux/dma-mapping.h                       | 14 ++++++++
 include/linux/iommu-dma.h                         |  2 +-
 include/linux/mlx4/device.h                       |  2 +-
 include/linux/mlx5/driver.h                       |  2 --
 kernel/dma/Kconfig                                |  2 +-
 kernel/dma/contiguous.c                           | 22 ++++++------
 kernel/dma/debug.c                                | 44 +++++------------------
 kernel/dma/direct.c                               | 31 +++++++++-------
 kernel/dma/mapping.c                              | 40 ++++++++++++++++++---
 kernel/dma/ops_helpers.c                          |  5 +--
 kernel/dma/pool.c                                 |  2 +-
 kernel/dma/swiotlb.c                              | 10 +++---
 31 files changed, 217 insertions(+), 193 deletions(-)
----------------------------------------------------------------

Thanks!

Best regards
Marek Szyprowski, PhD
Samsung R&D Institute Poland
