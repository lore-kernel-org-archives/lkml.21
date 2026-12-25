Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169922;
	b=y9BscQfWJqxH2TsBoFFlB0hd6N0x4bi1MSGgkqEZFPGKvTDjbPCUT4u8S3he/4EZQ0gz
	 oAYCbDL0+2mFSuSe8tmb3Ee1D6ab4LoteF9OrKo85PRDWZ+tTbiesBvQgBZVkqtw4QZH4
	 RyM/BbJwyFU8oogU4T2BJAc/eL+lq6hvQd7891JtEXlIYPb2k3PCkhpbwDF5oHWhvhM3t
	 vy3Ln4T1LDpMNk0683gB98zgC+q9fM2dEKWWQMF+tqTFrMnY/HNu/5IbWr1TReeInLjU7
	 kLoilcknKdjbmR+Xqy3x+JXPoc3Q2t9Je0mAkIml2r+68qDVZIzEkTqwqWvVAW38Oog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169922;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=D4ua9KMrPG7a9ai17fMFto0x/JXYwkEMIKU0jvWxX/s=;
	b=CZNOb3RHSWAnYBTBBk4yCHBkKwF1Gd4UVdf6RvkVAz4nNiTCrUEy24leSXZ0qGYE9ULv
	 WY/Yg3vgQnFy39mHu42VFGNxxvFyuCxyK68kGRsO5PrzFlfBWf+NoYGqMlCAjJSi/Vs5V
	 qrAuJddhWMdbXMihknXsohqm72p50h2lmSYC5pgA6IB43WMSxojmTvJzbimigFAcjBBa0
	 bwCarynZTRhLTSPQ7RgORukskiIkJED61vKUAet3pcRZserwJDsYhUtfGxgB5tg4zfbNp
	 AEw6eqQOSxo7E5EV7zYPCFVDtwUSuUoWWD2WlBC8JLy2vVgQMsjiX7o1XAccQLoU5lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=fxBhY6r6;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id C5B51606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=fxBhY6r6
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH v2] dma-direct: merge the unmap sync into swiotlb_tbl_unmap_single()
Date: Fri, 25 Dec 2026 11:38:19 +0800
Message-ID: <20261225033819.2309-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc6.internal.baidu.com (172.31.3.16) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798169912;
	bh=D4ua9KMrPG7a9ai17fMFto0x/JXYwkEMIKU0jvWxX/s=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=fxBhY6r6Uro846+Yv20eJiQ7vBTtlzmI/l0ffCdiciIFPndfeuxsLxuwcYSooUJdf
	 q5yeDhwFJRP/6xlTv8EKS4cVXs030dTIzxXuQuZvPgIMqL5wJzU/SovWPAFuKKJW6y
	 aHNrRDhbrz55u7giKmnXq0D9U0X4M1ysnn5hDwxLfjDHGoWZorvoqL6A/NfWinwETk
	 yxPmbdm1UvcluW0qv7orilUSOJfO3hjJgXdYCqC+lJlOMQ8S0YB4G5ZvPlKKq3ngkJ
	 dRto4voL1j3cCWaeYwXKvH7Ex4dwA/vI9sWUGrF11UBc0+BRsCyjv+h2upVXCNrN7Z
	 24yyRKl0Y3hQw==

From: Li RongQing <lirongqing@baidu.com>

A streaming unmap looks up the IO TLB pool twice for the same physical
address: once in the sync-single-for-cpu step and once again in
swiotlb_tbl_unmap_single(). With CONFIG_SWIOTLB_DYNAMIC, the
swiotlb_find_pool() lookup can be expensive: for a device that has
bounced it takes the RCU read lock and linearly scans the pool lists,
so an unmap pays that cost twice.

Restructure dma_direct_unmap_phys() so that the sync step keeps only
the CPU-side cache maintenance, which is factored out into
dma_direct_sync_phys_for_cpu(), and call swiotlb_tbl_unmap_single()
without forcing DMA_ATTR_SKIP_CPU_SYNC. Unless that attribute is set,
__swiotlb_tbl_unmap_single() then copies the data out of the bounce
buffer for DMA_FROM_DEVICE and DMA_BIDIRECTIONAL mappings before
releasing the slots, which is exactly what the sync step used to do;
the sync step no longer looks the pool up at all.

A single unmap therefore performs one pool lookup instead of two,
whether or not the buffer was bounced, and a bounced unmap makes one
out-of-line call instead of two. This matches the structure of
iommu_dma_unmap_phys(), which also relies on swiotlb_tbl_unmap_single()
for the copy-back.

This continues the lookup reduction started by commit 7296f2301a05
("swiotlb: reduce swiotlb pool lookups").

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
Diff with v1: drops that lookup and lets swiotlb_tbl_unmap_single() do the pool lookup and bounce copy-back itself. 

 kernel/dma/direct.h | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/kernel/dma/direct.h b/kernel/dma/direct.h
index a7adadb..76ccfdd 100644
--- a/kernel/dma/direct.h
+++ b/kernel/dma/direct.h
@@ -69,19 +69,27 @@ static inline void dma_direct_sync_single_for_device(struct device *dev,
 	}
 }
 
-static inline void dma_direct_sync_single_for_cpu(struct device *dev,
-		dma_addr_t addr, size_t size, enum dma_data_direction dir,
-		bool flush)
+static inline void dma_direct_sync_phys_for_cpu(struct device *dev,
+						phys_addr_t phys, size_t size,
+						enum dma_data_direction dir,
+						bool flush)
 {
-	phys_addr_t paddr = dma_to_phys(dev, addr);
-
 	if (!dev_is_dma_coherent(dev)) {
-		arch_sync_dma_for_cpu(paddr, size, dir);
+		arch_sync_dma_for_cpu(phys, size, dir);
 		if (flush)
 			arch_sync_dma_flush();
 		arch_sync_dma_for_cpu_all();
 	}
+}
+
+static inline void dma_direct_sync_single_for_cpu(struct device *dev,
+						  dma_addr_t addr, size_t size,
+						  enum dma_data_direction dir,
+						  bool flush)
+{
+	phys_addr_t paddr = dma_to_phys(dev, addr);
 
+	dma_direct_sync_phys_for_cpu(dev, paddr, size, dir, flush);
 	swiotlb_sync_single_for_cpu(dev, paddr, size, dir);
 }
 
@@ -97,9 +105,8 @@ static inline void dma_direct_unmap_phys(struct device *dev, dma_addr_t addr,
 
 	phys = dma_to_phys(dev, addr);
 	if (!(attrs & DMA_ATTR_SKIP_CPU_SYNC))
-		dma_direct_sync_single_for_cpu(dev, addr, size, dir, flush);
+		dma_direct_sync_phys_for_cpu(dev, phys, size, dir, flush);
 
-	swiotlb_tbl_unmap_single(dev, phys, size, dir,
-					 attrs | DMA_ATTR_SKIP_CPU_SYNC);
+	swiotlb_tbl_unmap_single(dev, phys, size, dir, attrs);
 }
 #endif /* _KERNEL_DMA_DIRECT_H */
-- 
2.9.4

