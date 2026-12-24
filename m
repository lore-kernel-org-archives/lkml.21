Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110910;
	b=5T9UPB6OYiVOBF8jvsoPpL6QQt1e/5hg0yGwFJzIGahW4Kk9hdHIoE/UosdkbQwjSTRV
	 5JbKGsgCoyowKulpuymBMpXctEWw8Rj+JvE+RZvo6NnGRAn/nWUS3kh/bBZtgD2vRKKxQ
	 y/CLS7WpPXPb//s5UhzVOd20a3pRXijHlLfxXQyB/QK8uJA3VMw5iuNxyKzPaxXA+UEjP
	 EsFZXPUiP/+qktN5p955YSLG3Mz0P8DyquYY4W3Lx0HBvP9TubtJ1fli/dOhrSuAWRnu7
	 bV4jpwH7sT05nr5aj5PYrYKoEVdenFZ0ZSMdIX7Mui0GNNb3KGkLmIZpxLygW3jL0Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110910;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=2Qe3B2A5NbA/td1nP0LAChpE0RxRfpX3eLaMIdptQy8=;
	b=vdT8Wl79h343KLS6aQ6fPmfcy2F4ox55NXP02Ix0otydjvrn0jotUobeJvCB8pz5CFCW
	 7kiZ4SyFUNjeW91fqsmOENPWWvh6RaUWGSf9MEvYDMhubUbqAH/T1s91S4+BamVqsZa57
	 K/JYPlUqailVVJJlHcMMsEap9VSIdNxZc7MpJ9HVO1GAcOl8KuqqezygX53vs4En2y4sg
	 +/hg3m6hU9LFD1FHoBJZospEA5nc/WVSCfkukzqAoTBZEVdpzO6Sejo1vEGqFoHLViTR5
	 jnzkcvmd6br6twCEj+Lyeia/vV72b8j7PB/rDzvfkqhZQgtzlZpyNRcSevmaL8OP/mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=U6ImJDEc;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 9FB3A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=U6ImJDEc
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] swiotlb: handle an unset high_memory in swiotlb_init_remap()
Date: Thu, 24 Dec 2026 19:14:55 +0800
Message-ID: <20261224111455.1715-1-lirongqing@baidu.com>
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
X-ClientProxiedBy: bjkjy-exc12.internal.baidu.com (172.31.51.12) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798110905;
	bh=2Qe3B2A5NbA/td1nP0LAChpE0RxRfpX3eLaMIdptQy8=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=U6ImJDEcvAq6LMf8IV2HcE7HqilOgU/2nV2fMhcszKuAh4U9unbmX911wUx90dKU8
	 Hx6ZU2+Jhgk0JEWzQR4dVwMb/axKbae24PvRjZDWVh5TB1bzUJQFGyFSdP3ChGDj8P
	 jZZMNBg2u0bqQgWf3FQs9q8ZD7TrBsGljsmEHwlrYQpOoKeYbbdZOdBrS0xSEZVmIx
	 OIo/0eXSICuUJyt6vrfPAy0A0eW/B3qH/HkW3OXFT0j/JIPueFBSQr20BKoE/Pu2sp
	 m+HI55ON3oEbF1Oq9FzHbFM6BYfq382rr7ds/xuCHmXPUk6zN2JYw7+yDCFFgwVQzY
	 957WxAwgYnr+w==

From: Li RongQing <lirongqing@baidu.com>

swiotlb_init_remap() computes phys_limit for the SWIOTLB_ANY case from
high_memory, but high_memory is a derived value that is only valid after
free_area_init() has run; set_high_memory() is the generic place that
initializes it.  The function must not dereference high_memory
unconditionally.

If swiotlb_init_remap() is reached before high_memory has been set,
high_memory - 1 underflows and virt_to_phys() stores a bogus phys_limit.
That limit is used by alloc_dma_pages() to reject memory which cannot be
addressed and by default_swiotlb_limit(), which Xen uses to implement
dma_supported(); a corrupted value defeats the first check and makes the
latter reject otherwise supported DMA masks.

Fall back to the end of DRAM from memblock when high_memory is not
available yet.  memblock is populated as soon as memory is registered,
well before any swiotlb initialization, and on the 64-bit systems that
request SWIOTLB_ANY the two limits are identical.

Fixes: ad96ce3252db ("swiotlb: determine potential physical address limit")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 kernel/dma/swiotlb.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index dbf2abd..338816b 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -560,9 +560,14 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
 #ifdef CONFIG_SWIOTLB_DYNAMIC
 	if (!remap)
 		io_tlb_default_mem.can_grow = true;
-	if (flags & SWIOTLB_ANY)
-		io_tlb_default_mem.phys_limit = virt_to_phys(high_memory - 1);
-	else
+	if (flags & SWIOTLB_ANY) {
+		if (high_memory)
+			io_tlb_default_mem.phys_limit =
+				virt_to_phys(high_memory - 1);
+		else
+			io_tlb_default_mem.phys_limit =
+				memblock_end_of_DRAM() - 1;
+	} else
 		io_tlb_default_mem.phys_limit = ARCH_LOW_ADDRESS_LIMIT;
 #endif
 
-- 
2.9.4

