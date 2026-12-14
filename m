Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246585;
	b=oh+Akk0W92SdzrQ62v/5fhYdYF2HcVLT6MwuEXkZQauwsVkH9SLqUC9i7sqLP1YmEc2Y
	 zvw5LAmRCwXTSg1ssrEQaTZ5e+j6YAnxoQCPnRtTiHjGziXRo6gQLcMeduHRsYqiN+huo
	 N02Qv5ohE2S8ial9yu7twL8GhH5/OAhvoswCTc8j3GIz49wJi9DKo/Wnt3OWXZ9To0rJn
	 KswnLwmenqPsMrVOPrYaCM+OM64YU0ASXJf12xlIHy3vwUrut3+qihqBx+zpEDwgEWaAy
	 vIHRog00qpfqwlSu7YDsU0o+tABT6PQvsZpkjWMwCmsa36b+XU6UQHr/3kmRHH0eVUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dcoEPGOqEh2ADh1wfbIfovuFkZuyGPWi1drjsoheizA=;
	b=pKeJh28Zjk4AZow/R7eaBcqSaKkkB9sX3dQ80KvazXkqDqWJu8Jc3Fn8aChSZJcm8pBy
	 +Y87Ez+3wuJLOrM7XsHfS/pAMxZbL1T2S6T67Vt5r6NBhXQ3WiHRtZUM8whpRHsqPWW6v
	 U7Cf2V8P1Pb6tTlAoOTKGycRo3GANA+CjvxoWzNXKESnZth5hMldpGEdf+o2/4iAAq2tO
	 DQdbI2ibbrYocAb4kZW/BKwAGbgTHrIVLF++blGSy//LI+ySTjAK55uqKEko0hn6habOL
	 8YnA77BDS4iG3B3WSt8nvj3QQFx9x6ef4NP4uGvhXhECeficmcNtakvDuExSzJbofYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPcEQyDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E45E606BB46
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPcEQyDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A5C1F00936;
	Mon, 14 Dec 2026 11:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246585;
	bh=dcoEPGOqEh2ADh1wfbIfovuFkZuyGPWi1drjsoheizA=;
	h=From:To:Cc:Subject:Date;
	b=jPcEQyDbEtD5mA9WtbrnZwyC5IEqjBqSo5OCsZ3n85j9NRjrR1AJLFgQIrLB1Jdb2
	 28CEKiojPvZPbrhrkJ94qYJzfClOAG7nR23Pqa630sAoOwgQp6rMislgn8TlpePtn9
	 464JNTfBCzg/tBoKq2suqjlzSLcmCQ+fXw03i+iL2ndA/jQMejLpfelwR4XYaAyUyg
	 6Tcx+L/52guyHPDAUcE/QRAQ28kOfeNU1Z/Q0tfoy9DSg7fIEsCr/3CsIf+XiSOcn4
	 neg2386Q8TyWs2XFlM3Jv0CcmyWcDl7qptRcdwRU8qYdt726LPUyKNzIxNwVNtCj5H
	 3aNU/30MMOP2Q==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] f2fs: cache: use refcount_t for f2fs_cached_block.refcount
Date: Mon, 14 Dec 2026 11:09:34 +0000
Message-ID: <20261214110933.3293047-2-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
 fs/f2fs/cache.c | 24 ++++++++++--------------
 fs/f2fs/cache.h |  3 ++-
 2 files changed, 12 insertions(+), 15 deletions(-)

diff --git a/fs/f2fs/cache.c b/fs/f2fs/cache.c
index f22acf3e51ff..543ae8d3beae 100644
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
@@ -488,7 +484,7 @@ static void f2fs_do_truncate_cache(struct f2fs_cached_block *entry,
 	entry->cache = NULL;
 	cache->num_entries--;
 
-	atomic_dec(&entry->refcount);
+	refcount_dec(&entry->refcount);
 	f2fs_bug_on(cache->sbi, !f2fs_cache_refcount(entry));
 
 	f2fs_bug_on(cache->sbi, list_empty(&entry->list));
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

