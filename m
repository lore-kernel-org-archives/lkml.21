Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625776;
	b=1bC+mY9HkoEl9YlzAy+MbXiIOoNP5Z56Z+EpefdIr0P7n7RpMYHBfj/IPrtqOE3XUaei
	 yUMcegZzeVywooaG0CbtwP0TZnyVM6ZI9uwwKpfKG0a0ZY0+KXgCZ/5sDUiWJcXn9K02L
	 XebBIUSaB6Z6Ketwk5+FJE25KRBlYYuvkpjJ62L8a1a4w46p6FQCA7BdQRQjn+fS8rzhZ
	 +s4vShjfhoq0xu2XDH0nOYpMlzGVrfJltykl11UIDtOxMsFyE2obqbrdgjpfbdBbLDwLi
	 /T1DcYJdhM06JGLDITilFiQbtsx2AuiKDr+CtdHS9jTjjIbEe7BZB/qDrUGFBFW8J5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625776;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-MAIL:
	 DKIM-Signature;
	bh=1qzaDu89m0i6GUvppT0THEtC39G45arXyz6PvdBg02U=;
	b=BYKnDUx9GGPM/iiaJVIYDBc4tULeeerxOVxbkkfS9r4c3A3GRXMCWBnyxUPDR7V+G23A
	 m/P7xjhtV12ToC8b8oOHJTHDEi4AW5YxF6RWHLz5UYkriA2c0Z1U5xNpqfCacbWKfKGgC
	 ptNFh+7KWcdlylgPhWgYnZWSPm7cmKgUbc6+wD7IcVSQmHo/m+ck39yVJo5g3tQXFZ9rR
	 YroMejdhWCMTbBdQI3JdfHX6JMkHnONgDv96vJJon9k5rKXeb5J7+yNZO7tx/+9E7hzx5
	 Nidt7QJ8A+A9wnJnBKc7j+hPz8FXbpBK+qOau8cev31rSNT4cbDBa86ns9OGH4qTbOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=SlCO8muK;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (mx1.unisoc.com [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6366606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6366606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=SlCO8muK
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B76g2Nm001740
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 7 Dec 2026 14:42:02 +0800 (+08)
	(envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jjXZG4bHMz1VVX;
	Mon,  7 Dec 2026 14:41:42 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Mon, 7 Dec 2026 14:42:01 +0800
From: Zhiguo Niu <zhiguo.niu@unisoc.com>
To: <jaegeuk@kernel.org>, <chao@kernel.org>
CC: <linux-f2fs-devel@lists.sourceforge.net>, <linux-kernel@vger.kernel.org>,
        <niuzhiguo84@gmail.com>, <zhiguo.niu@unisoc.com>, <ke.wang@unisoc.com>
Subject: [PATCH 1/3] f2fs: remove unused codes left by cache conversion
Date: Mon, 7 Dec 2026 14:41:40 +0800
Message-ID: <20261207064142.1590339-1-zhiguo.niu@unisoc.com>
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
Content-Type: text/plain
X-ClientProxiedBy: SHCAS01.spreadtrum.com (10.0.1.201) To
 BJMBX02.spreadtrum.com (10.0.64.8)
X-MAIL:SHSQR01.spreadtrum.com 6B76g2Nm001740
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796625741;
	bh=1qzaDu89m0i6GUvppT0THEtC39G45arXyz6PvdBg02U=;
	h=From:To:CC:Subject:Date;
	b=SlCO8muKA64FeMlnxI76MrKO1hOHam0g5+v2NdvVc6DR1q3o7cHFlplLZgsCVV1x4
	 mMMSc0hmEjVl0H4gfy6B055A5VemRVa2+NvcHVrzUp6owrN1jAvCFgBw3ySwnTwgfX
	 2+NqW+4D8VnFhTIC5LbKLX53gDHgsG+NtSFFRxRj5O77geFdYLdQsKuOnEegWKSUMr
	 8KehBUNYwTdYX6/1wrK4BOm+9bAxm06akBxGzIuURPvYwksex633l+UkZq50RQZhq9
	 ysVLQqm3NLa5lvRd4pawymzVgp0iTCheLM0WsbGaO5Bf7JvAtjhhItIyrtPm4xkDjk
	 sKfj0O3gmN1jg==

The cache conversion left three pieces of unused codes:

- The extern declaration of f2fs_compress_aops was added for the
  compress cache, but its only user was removed when the compressed
  inode switched to the cache implementation. No definition exists
  in the tree and nothing references the declaration.

- folio_get_f2fs_data() and folio_set_f2fs_data() are leftovers from
  the old page-private mechanism and are not referenced anywhere.

- iostat_set_post_read_ctx() is never called because the post-read
  context is assigned directly at both call sites.

Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
---
 fs/f2fs/f2fs.h   | 20 --------------------
 fs/f2fs/inode.c  |  4 ----
 fs/f2fs/iostat.h | 11 -----------
 3 files changed, 35 deletions(-)

diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index e9ef37be869e..e15c2e8b04ef 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -2910,26 +2910,6 @@ F2FS_FOLIO_PRIVATE_CLEAR_FUNC(reference, REF_RESOURCE);
 F2FS_FOLIO_PRIVATE_CLEAR_FUNC(gcing, ONGOING_MIGRATION);
 F2FS_FOLIO_PRIVATE_CLEAR_FUNC(atomic, ATOMIC_WRITE);
 
-static inline unsigned long folio_get_f2fs_data(struct folio *folio)
-{
-	unsigned long data = f2fs_folio_get_private_flags(folio);
-
-	if (!test_bit(F2FS_FOLIO_PRIVATE_NOT_POINTER, &data))
-		return 0;
-	return data >> F2FS_FOLIO_PRIVATE_MAX;
-}
-
-static inline void folio_set_f2fs_data(struct folio *folio, unsigned long data)
-{
-	data = (1UL << F2FS_FOLIO_PRIVATE_NOT_POINTER) |
-	       (data << F2FS_FOLIO_PRIVATE_MAX);
-
-	if (!folio_test_private(folio))
-		folio_attach_private(folio, (void *)data);
-	else
-		folio->private = (void *)((unsigned long)folio->private | data);
-}
-
 static inline void dec_valid_block_count(struct f2fs_sb_info *sbi,
 						struct inode *inode,
 						block_t count)
diff --git a/fs/f2fs/inode.c b/fs/f2fs/inode.c
index 2bc15fa192be..234a29b378e7 100644
--- a/fs/f2fs/inode.c
+++ b/fs/f2fs/inode.c
@@ -21,10 +21,6 @@
 
 #include <trace/events/f2fs.h>
 
-#ifdef CONFIG_F2FS_FS_COMPRESSION
-extern const struct address_space_operations f2fs_compress_aops;
-#endif
-
 #define NUM_PREALLOC_EVICT_INODE_WORK 8
 
 static struct kmem_cache *evict_inode_work_cache;
diff --git a/fs/f2fs/iostat.h b/fs/f2fs/iostat.h
index 61c6bc8e3119..2025225b5bed 100644
--- a/fs/f2fs/iostat.h
+++ b/fs/f2fs/iostat.h
@@ -60,13 +60,6 @@ static inline struct bio_post_read_ctx *get_post_read_ctx(struct bio *bio)
 	return iostat_ctx->post_read_ctx;
 }
 
-static inline void iostat_set_post_read_ctx(struct bio *bio, void *ctx)
-{
-	struct bio_iostat_ctx *iostat_ctx = bio->bi_private;
-
-	iostat_ctx->post_read_ctx = ctx;
-}
-
 extern void iostat_update_and_unbind_ctx(struct bio *bio);
 extern void iostat_alloc_and_bind_ctx(struct f2fs_sb_info *sbi,
 		struct bio *bio, struct bio_post_read_ctx *ctx);
@@ -88,10 +81,6 @@ static inline struct bio_post_read_ctx *get_post_read_ctx(struct bio *bio)
 {
 	return bio->bi_private;
 }
-static inline void iostat_set_post_read_ctx(struct bio *bio, void *ctx)
-{
-	bio->bi_private = ctx;
-}
 static inline int f2fs_init_iostat_processing(void) { return 0; }
 static inline void f2fs_destroy_iostat_processing(void) {}
 static inline int f2fs_init_iostat(struct f2fs_sb_info *sbi) { return 0; }
-- 
2.43.0

