Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736567;
	b=bUqohFGQyP/d/y4Cs2gEMw4kSAqnEwiwasOs+d8aIBjNu9Ljb1aJ0lzdofiYAuEk9fWk
	 aAK8Q949ySgEqE7IBlcUEf+m7n3hYB7faZk2ltl0YI06zdGeUFZAVNhGUCoR+XQ4CcX0W
	 1IEW8mQHWBEUuv29u8pho+w3GbTvfRoJ7tT81vIFJOJvlZV7obVbLRgbJvpFJo+H8P2xo
	 UDluEqqY0xttjxjMHfzTp9oXBnvcCQ0MTY2Bx9Fb0Wak0dn9rBt7gH8TN+K1afKcIExhY
	 UQk0RL55aj4syy2BuQiFNuPQxmjwYfIMTVN1QcjVBkhMFR66A5/9aM2CCiQaxoG/iyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736567;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=d1bg+rKKxZ+XFlI7C42E2ZU3TjGH5Lw4XLC3NttQQGk=;
	b=Fiwokm+B5QiFChtp+F/MfNUgrNCPO+FwzDW2euqHEFgbvdAOmBezQEAwnI6nsbiYse1y
	 73tnVpJeSa3lWnHzSQWA3S389OaK3+nV9pOLb0Wb8yIk/Ml2nlvWSZh1iaQTbtH3i+qkh
	 5/Dm+Zger2tJRMIoc+tcL/Zp4ycq6dmoNuibUshmaRWtktex/Uql9AYVz+/mVtqbw9Ysa
	 8PLGl4MbNxJNj+39lqOxE2QSf40qv8d5W8sbKUCKAMCE4dJh3tTIyIsPaQ21O8qn9N+Kh
	 +iRFx/ExOXKJGxs7reMo2CrjyhK26UnB1hAvm9QTZbgK+SicxoDpvrNqTeNS9RUeRBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=RTduQNnN;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08933606A32F;
	Tue,  8 Dec 2026 13:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08933606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=RTduQNnN
Received: from localhost.localdomain (unknown [120.234.36.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702b435c4;
	Tue, 8 Dec 2026 21:29:14 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v2 0/4] misc: fastrpc: fix allocation, overflow, overlap, and VMA bounds bugs
Date: Tue,  8 Dec 2026 21:29:03 +0800
Message-ID: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa255d8168b03a1kunmcb9b92161154
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSEhKVkMdSUJJHR5DTh9LGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=RTduQNnNrgim+/rX9PM2crHKhyrDIuYUWQaUOnhpcGxYn/Bvam4zMqV/BujSDMpWqbEuNIXDgyEQv4Rq6Y119Sx1Fz9bB+pTNa2hC7dwaXSTnwAAjMt80xSOKQ3bQs8UdqQrLQa7POzc/WxWS1A721YnNJM3CxWZwDJ5TtSv97w=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=d1bg+rKKxZ+XFlI7C42E2ZU3TjGH5Lw4XLC3NttQQGk=;
	h=date:mime-version:subject:message-id:from;

This series fixes four input validation and memory safety bugs in
drivers/misc/fastrpc.c affecting FASTRPC_IOCTL_MMAP,
FASTRPC_IOCTL_ALLOC_DMA_BUFF, and FASTRPC_IOCTL_INVOKE:

1. Reject zero-size and PAGE_ALIGN()-overflowing buffer allocations in
   __fastrpc_buf_alloc(), preventing a deterministic NULL pointer
   dereference (ZERO_SIZE_PTR) in sg_alloc_append_table_from_pages()
   on IOMMU-backed devices.
2. Prevent 64-bit integer overflow in fastrpc_get_buff_overlaps() and
   fastrpc_get_payload_size(), reject pkt_size < metalen, widen mlen,
   and fix the silent err=0 return on rlen < mlen, preventing
   undersized payload allocations and out-of-bounds copies.
3. Exclude dma-buf-backed ("mapped") arguments from inline overlap
   offset calculation in fastrpc_get_buff_overlaps(), and bound inline
   copy spans in fastrpc_get_args() and fastrpc_put_args(), preventing
   out-of-bounds kernel writes/reads when mapped and inline arguments
   overlap in user virtual address space.
4. Validate VMA and bounds for mapped invoke arguments in
   fastrpc_get_args() (ptr + len - 1 overflow, file-backed VMA bounds,
   and offset + len <= ctx->maps[i]->size), preventing arbitrary DSP
   IOVA offsets derived from unrelated VMAs.

All four patches are independent logical fixes targeting
drivers/misc/fastrpc.c, ordered to apply cleanly without context
conflicts, and each is suitable for stable backporting.

Changes in v2 (addressing Sashiko AI review feedback):
- Patch 1-2: no changes.
- Patch 3: fix Fixes tag to cite 25e8dfb83cda ("misc: fastrpc: take into
  account of overlapping buffers"), and compare rpra[i].buf.pv as u64 in
  fastrpc_put_args() before casting on 32-bit builds.
- Patch 4: drop vma->vm_pgoff handling (which broke DRM PRIME fake VMA
  offsets and MAP_PRIVATE remap_pfn_range PFN-in-vm_pgoff mappings),
  relax vma->vm_file equality check to !vma->vm_file so exporters that
  replace vma->vm_file remain supported, and avoid 32-bit PAGE_MASK
  truncation in pg_start/pg_end.

v1: https://lore.kernel.org/linux-arm-msm/20261208101641.11732-1-hujt25@mail2.sysu.edu.cn/

Juntao Hu (4):
  misc: fastrpc: reject zero-size and PAGE_ALIGN-overflow buffer
    allocations
  misc: fastrpc: prevent 64-bit overflow in fastrpc_get_payload_size()
  misc: fastrpc: exclude mapped buffers from inline overlap calculation
  misc: fastrpc: validate VMA and bounds for mapped invoke args

 drivers/misc/fastrpc.c | 134 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 111 insertions(+), 23 deletions(-)

-- 
2.34.1

