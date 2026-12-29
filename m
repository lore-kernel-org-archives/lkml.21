Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514540;
	b=ZhEEhWs6CByyNTAaSk1i9GO31Sn/l3F/dd3R8AgOOLGHDlSc4mKD398OfnpN26riNTPv
	 vkPZ7K4GCo0rd8sqcdW5HcitfBnOeU+ykILnOfVejnJxoZLy/St0QzaoDjghbu00OSuOd
	 hkGYwlIAjgeePPRDgNn0K0ALUYk1Nyvf/tX0qlrlcHPTVeHhP8L4uniLLm5HAW4MQbFDo
	 +rpiQ7zzwdgnvXyccFzKqqzeCd/rIS2kMtWBtJAsLHwvNZS328G0wj/+Q/attZ2eHPF8k
	 yQUUTzPoGllSp++xAG9feQK6Niy/oi3jl0a1jVJkiEb2scp8oWimgUBdmWEHc0Wpm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514540;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=CDzdHZmB5BwzY14gskqSdAcn26CqWI+c1DTj8Mj9L3Q=;
	b=uYnsn9H+cLEIY4QoX5UqKCGL3xF6g7FRZ5rgojyZOhXoFMi+Rz4Drv3B7mAa3lPpi7Nw
	 2/UvkSJ9XANtwUm9aoPLoe3y7OcJGdxI2rqsLXvmHgpqXVrBtPFpbhdLNHiTCTczvDSUT
	 Rvz5Bhd4yjHGgSbSlmz2OJqy3QDPNdIsEx29ibw3beb7MRFz4Eq5pcRR4X5V1ucbtrO8w
	 T4r89RVXKd6nofqots/02lqtUzzqp+qx9TxTClcYjlGzItDWWMvH7tDbLFH5Zkamb737t
	 vEV6WSlkhz/+dd9VxbwuWapitO0BjuurGzD2ZI8m/ynfMhOVZr3PHSUN0z2kPkm+VJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=I+EtlVRz;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id B0509606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0509606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=I+EtlVRz
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH 0/2] swiotlb: cope with dynamic pool allocation under memory pressure
Date: Tue, 29 Dec 2026 11:22:01 +0800
Message-ID: <20261229032203.2391-1-lirongqing@baidu.com>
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
X-ClientProxiedBy: bjhj-exc5.internal.baidu.com (172.31.3.15) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798514535;
	bh=CDzdHZmB5BwzY14gskqSdAcn26CqWI+c1DTj8Mj9L3Q=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=I+EtlVRzk2jzLF0booWTi8H/TtQwhbfQYKW1B7zZbrocV+geHFDb6Gi0YZwfg+j/f
	 6TeyFxtZF0Ncrje8SQ2vSKlfD4XonqBTISFXFHDLxeTTqULwBwo6gTGqPpzjdDz7I/
	 g47RyIlfxFi+9PJeDpNcmeokTCskT4q9AC+8WrefhTUKyvs2CSojkaH8/kHrgblm6u
	 PIEZJWjbvlOJLgjjoOaAMj/yp2wJjPO8pxcYgacI0UGDhUO6Jy2YMD347tz74utz0j
	 72ZmVL5tsuD/GcTAlZC4IxacRFtIn1vN5wWWBrPIci2dO1xCgzbLTDsjfyz14Lf8Im
	 osXiiv8TSVvnA==

From: Li RongQing <lirongqing@baidu.com>

Dynamic swiotlb pools are created on demand: swiotlb_dyn_alloc() grows the
pools from a workqueue when they are all full, and swiotlb_find_slots()
creates a transient pool when a mapping does not fit anywhere.  Both run
exactly when memory is tight and fragmented, and both already handle
allocation failure.  These two patches make that path a little gentler --
let the slot array fall back to vmalloc() so a fragmented system can still
create a pool, and quiet the page allocator reports while keeping the OOM
killer away from bounce buffer metadata.

Patch 1 allocates the slot array with kvmalloc()/kvzalloc() instead of
__get_free_pages().  The slot array is CPU-side metadata that is never used
for DMA, so there is no reason to require physically contiguous pages; on a
fragmented system the order-4 allocation for a 4 MiB pool can fail after the
order-10 TLB buffer has already succeeded.

Patch 2 passes __GFP_NOWARN and __GFP_RETRY_MAYFAIL to the worker.  The
failure is already handled and retried, so the full warn_alloc() dump is
pure noise, and killing a task for bounce buffer metadata is
disproportionate.  The transient path needs no change: GFP_NOWAIT already
includes __GFP_NOWARN.

Li RongQing (2):
  swiotlb: allocate the slot array with kvmalloc
  swiotlb: tolerate dynamic pool allocation failures quietly

 kernel/dma/swiotlb.c | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

-- 
2.9.4

