Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921858;
	b=YD/JmD4t2DuCllelRsR5SdMkhWDTF/iBo9Tvt4uSgqd6aHwmw+FrXilLGfGEYF2ZGJvR
	 QAUorNQg5mGRvlfYSPqRHKF0HW8SkLDSL3apks0C/iWOzIbq3HF0VMDfxOTLmtBfWT/gi
	 31jrucdSy8n/ut9N6rlVJlk3xiIZ8W4ttt0/uNhcd7AD+86v73nJh81GcFpQJKxOGM4St
	 ImTljai+CVsRAMXsXk+XGwxT8D0VtlVELPAmUcmJl0phJPb5G1wUvK0BfiZa9izXX56ek
	 rjHmva4+CPwDzDQR9I1jncsCwzcqt8vCuzPqQOlx9c3UTvgZD70dx/eEwIcahtFu30w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921858;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1/u+yra9ZSw9XOsjJFPF5TGmmzQbBGhcF0deGGPd0UQ=;
	b=QndrytfkqrdvYpe36khCZITbI32B3T09pSQH1V9vOFByONB/nYewnl6uUqBTro5kJ++Y
	 roLNtuZHfj60RWnwqTu5lBNUpxSvgOeBculeh+HmAOXkIMTp7arEXUwsk0ZoX1/5f0Rcj
	 rj1JFHircU3ejNykzGH46ODfmeKug/Il54hh4mVFzkLS3TJ272HlD0gXjypcCZb7CN9Is
	 jEqXStRYjTr64VFXskdQ2HWuR7/gnfD/l17sIynGlLo53Donzj0Q/MJMHqf/5sfjBNakV
	 RIoEVXXk4BRGx8Rctyyb0yLu8UId/ENlPdy6lGS6IWHuHOpoqdLfrlsH+EbJQr7UsPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FcMJddyw;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C8D606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FcMJddyw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797921858; x=1829457858;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=1/u+yra9ZSw9XOsjJFPF5TGmmzQbBGhcF0deGGPd0UQ=;
  b=FcMJddyw4cgS1yoU33PF3gFOBCB7mB0bOz3x031nTnv6o+yluhaCuUMp
   BF1O1k+ePzhzuCRKosIYjC231a71t5yAsAUCGjPrYFb3MTqxWYZuEaiJW
   UJF8eyb4Imo5PRQGu04Gl2XHDRYRE5QRNAoaonx80sPOCI1LYbUbCcazE
   aWvM5700KwY7eZ+7yCYuqCrAEZvtS48A6ieaSWI9iiZsjfpQOqctLcyyP
   rVBXG48MwUAe6CT+LMOCjmLMW97ggW+lj6VwrhduWnrmgE6A29HdCaS1b
   5+VQzEBcFTQwdow7+ub62izPzwiOtdy4JbOn/hqhkBSTQdqF3Swjp6tHY
   A==;
X-CSE-ConnectionGUID: qy3/zENgR+uWaemO2soFGA==
X-CSE-MsgGUID: gS73bLLpTwqZCTwg//WRgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6623747"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6623747"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:44:18 -0800
X-CSE-ConnectionGUID: RUuJf3jCRh6B4nQdU85Z6w==
X-CSE-MsgGUID: U35W3adGST+fsv1snVteWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18900964"
Received: from linux-pnp-server-11.sh.intel.com ([10.239.176.178])
  by fmviesa008.fm.intel.com with ESMTP; 21 Dec 2026 22:44:15 -0800
From: Wangyang Guo <wangyang.guo@intel.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	tim.c.chen@linux.intel.com,
	tianyou.li@intel.com,
	pan.deng@intel.com,
	Wangyang Guo <wangyang.guo@intel.com>
Subject: [PATCH] mm/shmem: avoid false sharing in struct shmem_sb_info
Date: Tue, 22 Dec 2026 14:25:35 +0800
Message-ID: <20261222062535.39013-1-wangyang.guo@intel.com>
X-Mailer: git-send-email 2.52.0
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

Under concurrent tmpfs metadata workloads, struct shmem_sb_info suffers
heavy false sharing across its first two cachelines:

- Read-only limits (max_blocks, max_inodes) share the first cacheline
  with used_blocks and free_ispace. Every inode create/unlink updates
  free_ispace under stat_lock, bouncing the line away from readers in
  shmem_inode_acct_blocks() and shmem_statfs(), and contending with
  used_blocks.lock during percpu_counter_sum() and batch flushes.
- Read-only mount options (notably huge and noswap) share the second
  cacheline with stat_lock and next_ino, causing heavy HITM stalls in
  shmem_huge_global_enabled().

Place the read-mostly fields, used_blocks, and the stat_lock fields on
separate cachelines. Although used_blocks keeps per-CPU deltas
out-of-line, its inline lock and counters pointer are still hot on
statfs and batch flushes. Move the rarely accessed qlimits into the tail
of the stat_lock cacheline to keep struct shmem_sb_info within 256 bytes.

On a Granite Rapids system running 64-client dbench on tmpfs (mount and
clients pinned to one 64-core socket, 5 iterations), throughput improves
by 15.5%, with no single-thread regression.

Reproduce:

  numactl -N 0 -m 0 mount -t tmpfs -o size=4G tmpfs /mnt
  taskset -c 0-63 dbench -t 20 -c client.txt -D /mnt 64

Signed-off-by: Wangyang Guo <wangyang.guo@intel.com>
---
 include/linux/shmem_fs.h | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
index f89b4b151133..e30fb266ffaf 100644
--- a/include/linux/shmem_fs.h
+++ b/include/linux/shmem_fs.h
@@ -76,24 +76,28 @@ struct shmem_quota_limits {
 
 struct shmem_sb_info {
 	unsigned long max_blocks;   /* How many blocks are allowed */
-	struct percpu_counter used_blocks;  /* How many are allocated */
 	unsigned long max_inodes;   /* How many inodes are allowed */
-	unsigned long free_ispace;  /* How much ispace left for allocation */
-	raw_spinlock_t stat_lock;   /* Serialize shmem_sb_info changes */
 	umode_t mode;		    /* Mount mode for root directory */
 	unsigned char huge;	    /* Whether to try for hugepages */
 	kuid_t uid;		    /* Mount uid for root directory */
 	kgid_t gid;		    /* Mount gid for root directory */
 	bool full_inums;	    /* If i_ino should be uint or ino_t */
 	bool noswap;		    /* ignores VM reclaim / swap requests */
-	ino_t next_ino;		    /* The next per-sb inode number to use */
 	ino_t __percpu *ino_batch;  /* The next per-cpu inode number to use */
 	struct mempolicy *mpol;     /* default memory policy for mappings */
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 	struct list_lru shrinklist; /* List of shrinkable inodes */
 #endif
-	struct shmem_quota_limits qlimits; /* Default quota limits */
 	struct simple_xattr_cache xa_cache;
+
+	/* How many blocks are allocated */
+	struct percpu_counter used_blocks ____cacheline_aligned_in_smp;
+
+	/* Serialize shmem_sb_info changes */
+	raw_spinlock_t stat_lock ____cacheline_aligned_in_smp;
+	unsigned long free_ispace;  /* How much ispace left for allocation */
+	ino_t next_ino;		    /* The next per-sb inode number to use */
+	struct shmem_quota_limits qlimits; /* Default quota limits */
 };
 
 static inline struct shmem_inode_info *SHMEM_I(struct inode *inode)
-- 
2.52.0

