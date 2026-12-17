Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533364;
	b=uz7333kteBj20ZDlCa+mpED4IVXv+yE/nJEtUapkVvTb1e5142w2EsA/ma+fgDg5Q+NB
	 B+jiRy0fCnmFpHXny45WBls4ZjLFUuDFN5zZ1gCYPv0oF8db+4vsca34kw4B64clvc38d
	 Mt2EyEeGtJ+xORg0XdZWXx/8ZbHwcGNsRcPRZAIxhH73/yz9QpcGM3vX/sPcW5I1xuN+X
	 BoQ7VseCMM722JMMiJZUGn9Y/s8IsGydg6KH6Yv6LINkAYPxbXQeq6ZSc/11q8mDyFovC
	 grchlNeeYu33Aw+KhatAzGMLhPo/lPPhA5BXuU3GErEE4LE5Uhut6q8bT9K7TDH8y8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533364;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=wijqTomqyXdgOi3UYbVaTBWwr99oMc7EMnCeVgtjxO0=;
	b=ab9dMlcjnU9ebLXoJq/QZOLlOa2k/PF9b0vbDe1sBTWyTU0NKjbFBKjjrqd4Bsw4Z9RD
	 8W6iyiJDe1O4dgbGd+/zgSGHnjXsfWxofxvcImALN7WdwSl9JNRj4uedGmlnTG8248Pt6
	 UPTMVmxvG+EUvYYzVMDjJxFA3Pn0fisBQXgoKkdTzQLlyN7GX85f1EnFrIsBfi7gLw90V
	 ezshjz8+z4CrdYGS6RKyazha3eYGGlcHnT9Kc/kJPsE5pHq2WReSaOrqim14jw8LAW/HW
	 Dn25N/KrfbLEus2LsXxhVqBPpB5LvWnIj2rWzxJkqjr+JQFMTCxdDxznSXTQBA7dPSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=2NHHVNdF;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BF7606A6B2;
	Thu, 17 Dec 2026 18:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BF7606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=2NHHVNdF
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715571d1b;
	Fri, 18 Dec 2026 02:49:17 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v3 0/4] misc: fastrpc: fix allocation, overflow, overlap, and VMA bounds bugs
Date: Fri, 18 Dec 2026 02:49:12 +0800
Message-ID: <20261217184916.26987-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2855655bb03a1kunm278146ac9e0a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSxlKVkkdT0tLSUwfSExOQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=2NHHVNdFKZgWowKcM2xrjr+oVxhq7tGFd2tM5jJVw1/jwuoK5fgXDQLlop4N7JBr0lBLNE0h6TR/wLv6D2LsdcREFf1lk7o2vNb2fI+RkLqU7f+fZgomelyk21/UvfnfzouqvdHMFVQ/Fk2x4+lLRX40NfEvpXVhJks/TaI7EVE=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=wijqTomqyXdgOi3UYbVaTBWwr99oMc7EMnCeVgtjxO0=;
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
   fastrpc_get_args() (ptr + len - 1 overflow, vma->vm_end bounds,
   and offset + len <= ctx->maps[i]->size), preventing arbitrary DSP
   IOVA offsets derived from unrelated VMAs.

All four patches are rebased onto linux-next (next-20261216), ordered
to apply cleanly without context conflicts, build cleanly with W=1 on
both arm64 and arm32 after every patch, and are suitable for stable
backporting.

Changes in v3 (addressing Sashiko AI review feedback and linux-next rebase):
- Patch 1: rebased onto next-20261216, no functional changes.
- Patch 2: rebased onto next-20261216 and free ctx->args on
  fastrpc_get_buff_overlaps() error in fastrpc_context_alloc().
- Patch 3: use READ_ONCE() on rpra[i].buf.pv and rpra[i].buf.len in
  fastrpc_put_args() to prevent compiler reloads against DSP-writable
  DMA memory, exclude the metadata header from buf_start by adding
  fastrpc_get_meta_size(ctx), bound len by ctx->args[i].length, and
  skip zero-length inline arguments in fastrpc_get_payload_size().
- Patch 4: drop the !vma->vm_file check so FASTRPC_MAP_FD_NOMAP users
  passing sub-buffer offsets via anonymous VMAs are not broken, and use
  round_down() instead of PAGE_MASK for 32-bit cleanliness.

Changes in v2:
- Patch 1-2: no changes.
- Patch 3: fix Fixes tag to cite 25e8dfb83cda ("misc: fastrpc: take into
  account of overlapping buffers"), and compare rpra[i].buf.pv as u64 in
  fastrpc_put_args() before casting on 32-bit builds.
- Patch 4: drop vma->vm_pgoff handling, relax vma->vm_file equality
  check, and avoid 32-bit PAGE_MASK truncation in pg_start/pg_end.

v2: https://lore.kernel.org/linux-arm-msm/20261208132907.25686-1-hujt25@mail2.sysu.edu.cn/
v1: https://lore.kernel.org/linux-arm-msm/20261208101641.11732-1-hujt25@mail2.sysu.edu.cn/

Juntao Hu (4):
  misc: fastrpc: reject zero-size and PAGE_ALIGN-overflow buffer
    allocations
  misc: fastrpc: prevent 64-bit overflow in fastrpc_get_payload_size()
  misc: fastrpc: exclude mapped buffers from inline overlap calculation
  misc: fastrpc: validate VMA and bounds for mapped invoke args

 drivers/misc/fastrpc.c | 146 +++++++++++++++++++++++++++++++++--------
 1 file changed, 120 insertions(+), 26 deletions(-)

-- 
2.34.1

