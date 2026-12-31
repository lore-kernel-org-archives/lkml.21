Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712890;
	b=MbK4qfQqbXW4dVehnTSM9z9WtpFof00O0KU9V/pMGAtY2dirhEe53NdW5fO1fR7mJl95
	 DZSSD/gPrOyVj1yCD8ZALVvg5RvLmBFkkLb3UD9nD/WkjJAvR3Q7cGOrROzRSYXPh6EbB
	 o68g7rmMm1/WLWaCSwESfevIm5/0sN2Gt21Uvc/TpZyPvujPihjwyTe7Uey/Uhuz+YG/B
	 8SFUCfkDhdSK2Kl97svoZKjOi5Ge1pBYCEFtQWnPaaKguXEgpct81CZBNs7Ovkq9gA3bx
	 Wj+oNmaWYbAGAu2Cx+SKp06PdUZENTd0ABuX6Cag887Jd4p/oBOaDJ3CmleNuoN8QeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TiFhaatoNUgMdDfiSWDpoR4F5LDjfaOpxL8YkKLwKOI=;
	b=2Qrn9Zrpm/l9g/nyCF0uIbgzGNbQ5zT3/sqmBQxvZO/z6Po8ndYgX+4djd784al0mSIT
	 0dmHFs76ZUE9hN13RliLYq65hSoaK1qZmLRruwEdQ4By0agiAnCeN4zo1TCWeC2CMxXKJ
	 VeqPMlD9aP73kAkKwM+VOt2QaCTDvELqozhDQm/AWnS8EsM8ZWtLBN2g84qkBBXd7Idbw
	 LFFavux1POedBReSwlSPHq3YEsiXJwcBdQ1p/4Pot9mQ5MIVYww92EFb2WgjzKJxcJnbd
	 u7/ebKmDLa/r3xyYSAALxOd9EHFcqQM4FE8Vi/cdPAxmDFThBkATR2rKwH58TgXGLjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fSToIG2x;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA46606A691
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA46606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fSToIG2x
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so5254649a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798712889; x=1799317689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TiFhaatoNUgMdDfiSWDpoR4F5LDjfaOpxL8YkKLwKOI=;
        b=fSToIG2x29u+np+NUw4Glct02aML3N9bVuRNbQKTkMfKLB44RA55coX9OSki3umFj/
         ItvzkfuW2PoSsH29kHAHD3/TiuJ1kExOGwN7vOmFCnuYmSu52Bgfo3fR9xHe6ALvbha4
         edShu03WfhlOQDhhkCEaRiERyE8OpTVKh5UGAiflQR0OTyDfsfgGuIoHy2sDKODnxubP
         3xl5+LyAfONvz3gUH9pQ8XWJW/F2Nfzptlij+AuNwB1ekFucse1JV0kyWlq4r9d6TMw6
         KqqWrBjCpMLbMDiUStnuA7zWDUv2XKEb4QPqj2yNNe+fNdTMo/EWwgvY5oZMtMK7dn1y
         9SPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712889; x=1799317689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TiFhaatoNUgMdDfiSWDpoR4F5LDjfaOpxL8YkKLwKOI=;
        b=w/TFnyqc0ZuyqR+1sdOEID1xeOP5dZlRsil2uy4PCwplRfm+ho3zAINWj/eBQxkxC0
         NBM0ZAnYViWOSyLoYToTthaiuobGRV1ke85oVq0xaIqcmIMG7J6qXb/Lkky6lkR2q69K
         h/RJq/o7ZQ50lljS78HSSbEVt30rttBEJHZ36xfZzBzBhe1KLSmpGpERAYJhOVJzj+kF
         gyhBEB5kPkFyL8oAiq7Lmj/TVg8oLgNBTRZIAeAXwvmlbdU4CkJ00p7+KA3NZeYJSorg
         Et+oBVkzSQt+DwpnT1X4EoVvC9K+oC94nR76KJhWt1JFetRydDe0qDfmmQuwmpg8PsBz
         eWPw==
X-Forwarded-Encrypted: i=1; AL+hErEL0QxEU9z0tj+2bVNDDeWmZKUYcxesLlXSCOblXcAQ1tJ4mKvV44Qd6RR3a4Kq1D+wzwOEWg2F3AqAiUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoxiI96ooLaNEOCuHxaPWACe/Ka2cApXZ9eXqtIS8K0WTWhwr3
	P2w32qzBPQM48m5pfUbh16BfvgTpz+AwBE1SmyJKBF1PpqofYPOUsfwGu0TBKxpbvAQ=
X-Gm-Gg: AZFdTZeVBXh+b9V79FifGrv2dr2kBj1zIqDaD3sG/7+ZQ8JZS3aGqVisnkNoh1ltUSg
	7Qvi3Ii1EXjRKhvIvtGO9IShiBOXUEAXwn8FkpfL+mkRYGzTR0pNXANJoRtspNzsGcXNH6WglWo
	x2D9nLkBWjLPNfCIk4BqRrs7drontP6Y88SQSpuaOnG+OJtKL8w/SAEbbzrg6hmnbHTjyEP7T65
	IVMf77lTw2c5EV+lJBo9hpPvMNy/eYElLbVlKGlc5XLyMtujVJKUzcAo6YzfOyli/Cu6j7B+O2f
	aIm9jYxoum621YHwgL+mLWISCDkg8GlDek3hEA/ahCFyp9tpJLhf6UcOMEcfBChtB6ksRI867Lv
	ZGY4KjUUBrlG/NRwV8XCujByjQbmZjpvkowGW04NwdArIC6/xBguVRJUdCMinhPIBzhRtwaq61c
	0NbGEGjOpJMcYrrOwaYELoA6GFgKJlSakT1gDw7pwu76t5c3FabDORpsg2vL9bFNWUNZLFjptmI
	kR4Zf7DJi8bjKfdZYk1FbK8sj+drwSruKTunD7iFzUM1i2k8dNxV70kjuTwtbosR+v/slL7jQIe
	c64bC+4JR5PYBnE9TTb8VcMlMB6Lut1L+LLWRNWbP9p3q+dq2xKpHLcxQQ==
X-Received: by 2002:a17:90a:d88b:b0:3bb:b46f:3421 with SMTP id 98e67ed59e1d1-3bbbb7c3679mr23356002a91.36.1798712889271;
        Thu, 31 Dec 2026 02:28:09 -0800 (PST)
Received: from localhost ([116.132.239.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm14502506a91.7.2026.12.31.02.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:28:08 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: tytso@mit.edu,
	linux-ext4@vger.kernel.org
Cc: vlad@drpetric.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	yi.zhang@huawei.com,
	ojaswin@linux.ibm.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] ext4: preserve physical s_resv_clusters while frees are pending
Date: Thu, 31 Dec 2026 18:27:56 +0800
Message-Id: <20261231102756.2988662-3-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261231102756.2988662-1-sunjunchao@bytedance.com>
References: <20261231102756.2988662-1-sunjunchao@bytedance.com>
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

In data=ordered mode, ext4_mb_free_blocks() queues freed blocks in
ext4_mb_free_metadata() (counted by s_mb_free_pending) so they stay busy
in the buddy bitmaps until transaction commit, while immediately adding
them to s_freeclusters_counter (needed for statfs() and superblock
accounting).

Because s_resv_clusters is only checked against s_freeclusters_counter,
unlinking files near ENOSPC allows subsequent regular data and
non-reserved allocations (including delalloc writeback under
EXT4_MB_DELALLOC_RESERVED) to drain the buddy bitmaps to zero before the
freeing transaction commits.  EXT4_MB_USE_RESERVED metadata allocations
-- notably unwritten extent splits in ext4_end_io_end(), which holds a
reserved handle and PG_writeback (see commit 6b523df4fb5a ("ext4: use
transaction reservation for extent conversion in ext4_end_io")) and
cannot safely force a commit and retry -- then fail with transient
-ENOSPC even though ext4_claim_free_clusters() succeeded.

First, stop setting EXT4_MB_USE_RESERVED on regular non-quota data
allocations in ext4_ext_map_blocks() and ext4_ind_map_blocks() when
EXT4_GET_BLOCKS_METADATA_NOFAIL is passed (quota files still get it).
Then, in ext4_mb_new_blocks(), cap non-reserved allocations when
s_mb_free_pending > 0 so they cannot consume physical free clusters
(s_freeclusters_counter - s_mb_free_pending) below s_resv_clusters, and
suppress preallocation expansion near the reserve.  Returning -ENOSPC
lets callers run their existing journal commit + retry path while
keeping s_resv_clusters physically available in the buddy bitmaps.
Gating on s_mb_free_pending > 0 avoids livelocking ext4_do_writepages()
when metadata has already dipped into s_resv_clusters with no pending
frees.

Reported-by: Vlad Petric <vlad@drpetric.com>
Closes: https://lore.kernel.org/linux-ext4/CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com/
Fixes: 27dd43854227 ("ext4: introduce reserved space")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/extents.c  |  3 ++-
 fs/ext4/indirect.c |  3 ++-
 fs/ext4/mballoc.c  | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 50 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 1c048c75a82c..f464d34050ad 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4505,7 +4505,8 @@ int ext4_ext_map_blocks(handle_t *handle, struct inode *inode,
 		ar.flags |= EXT4_MB_HINT_NOPREALLOC;
 	if (flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE)
 		ar.flags |= EXT4_MB_DELALLOC_RESERVED;
-	if (flags & EXT4_GET_BLOCKS_METADATA_NOFAIL)
+	if ((flags & EXT4_GET_BLOCKS_METADATA_NOFAIL) &&
+	    (!(ar.flags & EXT4_MB_HINT_DATA) || ext4_is_quota_file(inode)))
 		ar.flags |= EXT4_MB_USE_RESERVED;
 	newblock = ext4_mb_new_blocks(handle, &ar, &err);
 	if (!newblock)
diff --git a/fs/ext4/indirect.c b/fs/ext4/indirect.c
index fd6d60f0323d..1501b612f010 100644
--- a/fs/ext4/indirect.c
+++ b/fs/ext4/indirect.c
@@ -632,7 +632,8 @@ int ext4_ind_map_blocks(handle_t *handle, struct inode *inode,
 		ar.flags = EXT4_MB_HINT_DATA;
 	if (flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE)
 		ar.flags |= EXT4_MB_DELALLOC_RESERVED;
-	if (flags & EXT4_GET_BLOCKS_METADATA_NOFAIL)
+	if ((flags & EXT4_GET_BLOCKS_METADATA_NOFAIL) &&
+	    (!(ar.flags & EXT4_MB_HINT_DATA) || ext4_is_quota_file(inode)))
 		ar.flags |= EXT4_MB_USE_RESERVED;
 
 	ar.goal = ext4_find_goal(inode, map->m_lblk, partial);
diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 81a4f45906d3..67b5d54ef979 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -6227,6 +6227,48 @@ ext4_mb_new_blocks_simple(struct ext4_allocation_request *ar, int *errp)
 	return block;
 }
 
+/*
+ * s_freeclusters_counter includes s_mb_free_pending blocks that remain busy
+ * in the buddy bitmaps until the freeing transaction commits.  Keep
+ * non-reserved allocations from draining buddy free space below
+ * s_resv_clusters while frees are pending, so EXT4_MB_USE_RESERVED
+ * allocations (e.g. end-IO extent splits) still have physical blocks.
+ */
+static int ext4_mb_limit_alloc_for_resv(struct ext4_sb_info *sbi,
+					struct ext4_allocation_request *ar)
+{
+	struct percpu_counter *fcc = &sbi->s_freeclusters_counter;
+	s64 pending, resv, free, avail;
+
+	if (ar->flags & EXT4_MB_USE_RESERVED)
+		return 0;
+
+	pending = atomic_read(&sbi->s_mb_free_pending);
+	if (pending <= 0)
+		return 0;
+
+	resv = atomic64_read(&sbi->s_resv_clusters);
+	free = percpu_counter_read_positive(fcc);
+	if (free - pending - (resv + (s64)ar->len) >=
+	    EXT4_FREECLUSTERS_WATERMARK)
+		return 0;
+
+	free = percpu_counter_sum_positive(fcc);
+	pending = atomic_read(&sbi->s_mb_free_pending);
+	if (pending <= 0)
+		return 0;
+
+	avail = free - pending - resv;
+	if (avail <= 0) {
+		ar->len = 0;
+		return -ENOSPC;
+	}
+	if (avail < (s64)ar->len)
+		ar->len = avail;
+	ar->flags |= EXT4_MB_HINT_NOPREALLOC;
+	return 0;
+}
+
 /*
  * Main entry point into mballoc to allocate blocks
  * it tries to use preallocation first, then falls back
@@ -6258,6 +6300,10 @@ ext4_fsblk_t ext4_mb_new_blocks(handle_t *handle,
 	if (ext4_is_quota_file(ar->inode))
 		ar->flags |= EXT4_MB_USE_ROOT_BLOCKS;
 
+	*errp = ext4_mb_limit_alloc_for_resv(sbi, ar);
+	if (*errp)
+		return 0;
+
 	if ((ar->flags & EXT4_MB_DELALLOC_RESERVED) == 0) {
 		/* Without delayed allocation we need to verify
 		 * there is enough free blocks to do block allocation
-- 
2.39.5

