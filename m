Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442619;
	b=E+/zhePkYyphuKIrgjhZsNm/42hflgVAjA0Kt74zJitv0V5xbf9/EzuuBcVTd7kLBv43
	 GTxXX75F6UTJEE0vYIrAsUwTzX05bmxTAfqsZObA/R8zxhehFzfBrrjUfHXp6sNGKSwMY
	 9IZFIGbEmjDRF/7vOyjT9gyns1jF5WTjc38lvhZeI9fHo0vkL/3GwQoz0nVcM3LoAPszY
	 XgX/MPQZax6sQGqF8YHCa5e74KUZjp5mUbFJ8KvRRTE4bgL+q9mcDRudDDuUw1pSFuFFL
	 xDUDQIidZ1CAuyMlov4NiFUNaiIplI6gkqAURuSxEu56cxRyMbHOddzJvUX5hR2jAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442619;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=4zYPCqZF+HZaHwe3sXy6TWhLYKSM4Os7HwywkOsw7Tk=;
	b=ZQ6jDGVb/WNyyIUTltOP3gAn/stuQDT8jBrrtVbRwJLFwvtsIwENBfMihYDN73QKfsBz
	 M6XKGobEmpduCxbIX0PBgXv2pjn9raNaCfF+CVFAD9gmVKtDxRVmKDKvqecgpQX5VL4DE
	 6l9tsTg0gERbJEjTGPSNUbyYUtQwEWwto04pjmOHbcwlNoX1v2G4ulHsDq/xBHdCSs9P7
	 WoL6UI5KGvm8TiyuikCc4hrlYLkBxJV20S7o/e7ewkj8Wbk8fPzO+a9WOreubKjVRtkLr
	 6RpWCN58iQFlKN1ElngQnVlf7XWmL6bGG9CdFhh/as5NiUw03YWapV4uhk1dFxePc+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b="VNyZlg/j";
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id CEE1E606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE1E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=VNyZlg/j
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] swiotlb: tolerate dynamic pool allocation failures quietly
Date: Mon, 28 Dec 2026 15:23:23 +0800
Message-ID: <20261228072323.1720-1-lirongqing@baidu.com>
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
X-ClientProxiedBy: bjkjy-exc13.internal.baidu.com (172.31.51.13) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798442614;
	bh=4zYPCqZF+HZaHwe3sXy6TWhLYKSM4Os7HwywkOsw7Tk=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=VNyZlg/jKZqMJvHmqhHTOHQumDhfIQ19BWUVUXFHobtAHD6FOzjj2x9zUn1YReLVr
	 3KsUunCrepFg9alutBavv4NHM9LeUsq1qPaUDSh8nVtnyufliCVLNwyx2Bfl2E5JL3
	 mJQCMzlWKlPs+iDfPY+/Odb5g4yQEHwNA6BD0b1BD9Lu+lSCOa9K3oHdED/2p/Pos5
	 1GbuMnivYlKvK9LERyE5RtnGGAr+MDSWjUmduD6G+xaxZMplkAXLdkisiY27DWPPHB
	 bn4qEmJP/ekgQuNkOVQX5W9peZ/a+HJCnDul/izbe5n0V0PfUqZXLiwN3TbQzE12Fe
	 QBZg+8GpDsFpA==

From: Li RongQing <lirongqing@baidu.com>

Dynamic pools are allocated exactly when the system is under memory
pressure, and both call sites handle allocation failure: the worker
retries smaller sizes and is rescheduled on the next demand, and the
transient path fails the mapping.  The page allocator nevertheless
reports every failed attempt with warn_alloc(), including a full
memory state dump.

Pass __GFP_NOWARN at both call sites, and __GFP_NORETRY to the worker:
the OOM killer is never invoked for the high-order TLB allocation, but
it can be reached by the small pool structure and slot array
allocations, and killing a task for bounce buffer metadata is
disproportionate -- the whole pool is freed again if the slot array
still cannot be allocated.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 kernel/dma/swiotlb.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 5ac9a0e..ee3df33 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -1016,7 +1016,8 @@ static void swiotlb_dyn_alloc(struct work_struct *work)
 	struct io_tlb_pool *pool;
 
 	pool = swiotlb_alloc_pool(NULL, mem, IO_TLB_MIN_SLABS, default_nslabs,
-				  default_nareas, mem->phys_limit, GFP_KERNEL);
+				  default_nareas, mem->phys_limit,
+				  GFP_KERNEL | __GFP_NOWARN | __GFP_NORETRY);
 	if (!pool) {
 		pr_warn_ratelimited("Failed to allocate new pool");
 		return;
@@ -1511,7 +1512,7 @@ static int swiotlb_find_slots(struct device *dev, phys_addr_t orig_addr,
 	nslabs = nr_slots(alloc_size);
 	phys_limit = min_not_zero(*dev->dma_mask, dev->bus_dma_limit);
 	pool = swiotlb_alloc_pool(dev, mem, nslabs, nslabs, 1, phys_limit,
-				  GFP_NOWAIT);
+				  GFP_NOWAIT | __GFP_NOWARN);
 	if (!pool)
 		return -1;
 
-- 
2.9.4

