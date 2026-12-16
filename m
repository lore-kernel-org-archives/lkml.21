Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389488;
	b=CNERC8ZRk0q8L3BGL+RV2BgQE4ujxLWXkLsGtmxYPCUuF0HE+Sd4Nqkb2Qhe5/TgbMp8
	 q+TvC4eT6iM6v6hprHRLh8yfGH8vWu3ciFfLbK6fwdRuUCF0iDAKKYlfB8wh/OBhQCq/d
	 Cem49FFoah5MdQqKzPaZrX6yt73t72jALN3Wloh5hNzPaJBMQZXDmZLVo7nGVXWBSip8u
	 ONuefrR7fnbIplbNTN+d4bqMA/5ZRdRA0bGbVnO+pj0sGa45IrrPqON8LWaYKR8AZ+3/z
	 0uz5J7z7knu/kVCf0/PaCPd8HrFd1bSpenHrajLFY9jnNaK+jYRgGrbo7RNbwBN/9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tvIhkfdyag7NeTiSNqdoa3QayulhtYlHsrzBP/R77/E=;
	b=FKSSKRKfcH9VsOImBpiVTqqKYA9cKoTrs9I6CGvi23k+0QAKf7LuzYlmrsSp1qKfQs4/
	 qWZ9c9hwhpvQ7I7UliHhIvh9vSif+u4dR50oyE8cp/Alg+oQA8VWpVTH9TUMlfz8l5R/m
	 RwHMgbR9oPP6OMDuv6HbhsG1XXhCXfPsIGB7I7L2JI75OBRpeTJX37s3p62FoFeXh4irn
	 oJSovlcE26hVHe2rvP2rBcRAmxCci0JgRsILdv8gybZ9BPAK7r1zV1hEGViifCiWT7Kkj
	 Py6WDsQoDY1qj0TXlwMe4k4ziG1a1hzciarlJdwiTGCDxw7ISoGEjVAGAXPj71l0+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwxrKGtT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE196606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwxrKGtT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73E141F00936;
	Wed, 16 Dec 2026 02:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389488;
	bh=tvIhkfdyag7NeTiSNqdoa3QayulhtYlHsrzBP/R77/E=;
	h=From:To:Cc:Subject:Date;
	b=YwxrKGtTloxhE91WwmmH+zR9BDTZ+OBZj2DQ7GBZstA+uf0gRCKVYcRtByoV6mtt2
	 cAaRRZBO/O5qXc1ZF26KmSAtCl9HrwiHIJQlARvNcarXUCwcUzbiX8JPxWXrAriIL3
	 fKcfoKwHpLkTiQptCfy79ZNkSTv4LW7ejHjicd9GBK7mcKwG1F6sdKgYEDk/gv/1Po
	 ByYViBdcl/mSKcmz8kCmisTaUshLLyXKSgaykiBNxVKEir+6xUR8jxJVKvkevCZbGt
	 5XvmKQEERyKdhXGDl/VSzuqJfsgNYfEDSYfSK6mPSRQIM/1ZlsCeAgaseDO+AmKFR9
	 Cw3DmRptCns1Q==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH v2] f2fs: cache: use refcount_t for f2fs_cached_block.refcount
Date: Wed, 16 Dec 2026 02:51:22 +0000
Message-ID: <20261216025121.2720621-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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

From: Chao Yu <chao@kernel.org>

Kernel test robot reports a coccinelle warning:

  fs/f2fs/cache.c:147:5-24: WARNING: atomic_dec_and_test variation before object free at line 148.

Convert f2fs_cached_block->refcount from atomic_t to refcount_t and
initialize the radix tree reference with refcount_set(&e->refcount, 1)
upon insertion in f2fs_insert_cache(), so that refcount_inc()/
refcount_add()/refcount_dec()/refcount_dec_and_test()/
refcount_sub_and_test() can be used for reference counting and
saturation protection.

Fixes: 4e80250bcfbc ("f2fs: cache: implement metadata cache")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261212215246.InZo46N3-lkp@intel.com/
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- relocate f2fs_bug_on() before refcount_dec() to check refcount correctly
  in f2fs_do_truncate_cache()
 fs/f2fs/cache.c | 26 +++++++++++---------------
 fs/f2fs/cache.h |  3 ++-
 2 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/fs/f2fs/cache.c b/fs/f2fs/cache.c
index 55837b7fd75c..5804691e3192 100644
--- a/fs/f2fs/cache.c
+++ b/fs/f2fs/cache.c
@@ -127,15 +127,12 @@ void f2fs_start_cache_writeback(struct f2fs_cached_block *entry)
 
 static void f2fs_cache_pin(struct f2fs_cached_block *entry)
 {
-	atomic_add(F2FS_CACHE_PIN_BIAS, &entry->refcount);
+	refcount_add(F2FS_CACHE_PIN_BIAS, &entry->refcount);
 }
 
 static void f2fs_cache_unpin(struct f2fs_cached_block *entry)
 {
-	int ref = atomic_sub_return(F2FS_CACHE_PIN_BIAS, &entry->refcount);
-
-	WARN_ON_ONCE(ref < 0);
-	if (!ref)
+	if (refcount_sub_and_test(F2FS_CACHE_PIN_BIAS, &entry->refcount))
 		f2fs_free_cache(entry);
 }
 
@@ -158,13 +155,13 @@ void f2fs_end_cache_writeback(struct f2fs_cached_block *entry)
 	f2fs_cache_unpin(entry);
 }
 
-static int f2fs_cache_refcount(struct f2fs_cached_block *entry)
+static unsigned int f2fs_cache_refcount(struct f2fs_cached_block *entry)
 {
-	return atomic_read(&entry->refcount);
+	return refcount_read(&entry->refcount);
 }
 
 /* the number of regular references, excluding the temporary ones */
-static int f2fs_cache_users(struct f2fs_cached_block *entry)
+static unsigned int f2fs_cache_users(struct f2fs_cached_block *entry)
 {
 	return f2fs_cache_refcount(entry) & (F2FS_CACHE_PIN_BIAS - 1);
 }
@@ -184,13 +181,12 @@ static void f2fs_free_cache(struct f2fs_cached_block *entry)
 
 void f2fs_cache_get(struct f2fs_cached_block *entry)
 {
-	atomic_inc(&entry->refcount);
+	refcount_inc(&entry->refcount);
 }
 
 static bool f2fs_cache_put(struct f2fs_cached_block *entry)
 {
-	WARN_ON_ONCE(!f2fs_cache_refcount(entry));
-	if (atomic_dec_and_test(&entry->refcount)) {
+	if (refcount_dec_and_test(&entry->refcount)) {
 		f2fs_free_cache(entry);
 		return true;
 	}
@@ -225,7 +221,7 @@ static struct f2fs_cached_block *f2fs_create_cache(
 	}
 	entry->index = index;
 
-	atomic_set(&entry->refcount, 0);
+	refcount_set(&entry->refcount, 0);
 	if (!IS_COMPRESS_CACHE(cache))
 		entry->next_entry = NULL;
 	else
@@ -260,7 +256,7 @@ static struct f2fs_cached_block *f2fs_insert_cache(
 		f2fs_bug_on(cache->sbi, ret);
 
 		/* radix tree referenced cache entry */
-		f2fs_cache_get(e);
+		refcount_set(&e->refcount, 1);
 		f2fs_bug_on(cache->sbi, !list_empty(&e->list));
 		list_add_tail(&e->list, &cache->lru_list);
 		cache->num_entries++;
@@ -488,8 +484,8 @@ static void f2fs_do_truncate_cache(struct f2fs_cached_block *entry,
 	entry->cache = NULL;
 	cache->num_entries--;
 
-	atomic_dec(&entry->refcount);
-	f2fs_bug_on(cache->sbi, !f2fs_cache_refcount(entry));
+	f2fs_bug_on(cache->sbi, f2fs_cache_refcount(entry) <= 1);
+	refcount_dec(&entry->refcount);
 
 	f2fs_bug_on(cache->sbi, list_empty(&entry->list));
 	list_del_init(&entry->list);
diff --git a/fs/f2fs/cache.h b/fs/f2fs/cache.h
index cd017c1b188f..5f5e1612ffd0 100644
--- a/fs/f2fs/cache.h
+++ b/fs/f2fs/cache.h
@@ -13,6 +13,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 #include <linux/types.h>
+#include <linux/refcount.h>
 
 struct f2fs_rwsem;
 struct f2fs_io_info;
@@ -29,7 +30,7 @@ struct f2fs_cached_block {
 	unsigned long index;		/* key in radix tree, (meta/compress: pba, node: nid) */
 	unsigned long state;		/* cache entry state (e.g., Dirty, UpToDate) */
 	void *data;			/* blocksize-aligned memory (4KB or 16KB) */
-	atomic_t refcount;		/* reference count */
+	refcount_t refcount;		/* reference count */
 };
 
 struct f2fs_sb_info;
-- 
2.49.0

