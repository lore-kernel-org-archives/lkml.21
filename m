Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007202;
	b=uOk8+BdwMt+S2cgWEdFUwu+fKBZj5+xH21zneAFKNq2MfqDK6Sj2/szYbVErsxHcJwsB
	 vHr4UMmuqmnA7TQKnn7BJ3d4CzK/Jhj8Jl3bFu3Gg+f7e7/ezLbiZ9FqKDJY7A65NBwt+
	 LkGbmZT3pqhPf1YZU6UrY9/jRAeQECgBP3K1LvdtjLcblF20bNgEgjLCMHCISUJvhKRf/
	 Itu+4YaVK+urf2+/6JVv/nq5u6E8gkTqOn1OynbWZZwYU4uXfde7p6vkkJbWva9iNrvgY
	 sNklS5CP5YtP5ju2JGLCA59tRmpZST3VUD5OnuS7WBMzHfJ8gZ1FBHJboNnM3438s4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=P/PqCs2tLZQyBtAHwogV80EeII0hO+fBk+YELMgxvVw=;
	b=0eXtbACgV3X/c1OYOYRU31xRKGN/b3w5J5AZsIigJQKHiXKZXVphv3XQ6r58FDSmhCqf
	 r1qSG5ADLdZ1N3bLbGOq/QV7QvBbvF1EkD5CpOHC75Ycd6Fubhm16b7wjFx2I/u7y4sh4
	 izEn42HY+vc2IzP9JfWcuvKbvoTNEr64/et8z+htWnF5CrTFIrh8xvgY104/nCRs2YQtM
	 fk9Az7wJi/3bdC+CG6YtSsNnzBkTeENSGiMYa/iSrCarShcgl9oalSyOf7rys6N8lh/C9
	 yQfXTj3VXfMlUHOUmyB4+OD5GVHeG9kZWYBPSCBb2PeVQ/4g1DcudVSOg4U6NeFsn8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsfmFXvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99851606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsfmFXvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AA6F1F01564;
	Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007202;
	bh=P/PqCs2tLZQyBtAHwogV80EeII0hO+fBk+YELMgxvVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PsfmFXvkSt6vYNLzMfx3VXh/Y3ARWFZJE397yjbipC/Wca5YAo+iYXYf2/69SityI
	 il2QHjRKehGD5vZJLQhv/DLDWrp+acyye8UH8bMC15YchXajqCE7/TH16VqPZJkcC0
	 nQX+ap0Pz6aXv7TDgB8DS3tZn5tbclgPZ2e04TaVxCR7Byz8ax7OK+p51Ox0QUbw4Z
	 8tXvO3GfHIkPPY7i9i9wfgAdw3rZB/U+LhcyifojOvb3wHuYLyAUr/Mmlg1NcuRtcy
	 xqZCJxokVUNlt3Gn8JCLgIv6kq5F0s3aA+dxHv9d4Y7ZqyHIMp7m7bq4ySDA4iitc1
	 g3/17jVA9Y7PA==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
Date: Fri, 11 Dec 2026 16:39:46 +0000
Message-ID: <20261211163954.2782889-3-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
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

zswap_invalidate() can be called for ranges of contiguous swap slots
(e.g. during munmap, exit, or swapoff), but currently frees each erased
zswap_entry individually via zswap_entry_free().

Factor out __zswap_invalidate() to erase a range of swap slots from the
xarray and free contiguous entries belonging to the same zswap_pool in
batches via __zswap_entry_free().

When freeing a single entry, call __zswap_invalidate() directly with a
single handle slot. Otherwise, process chunks of SWAP_CLUSTER_MAX
(matching the typical batched swap slot freeing size while bounding
stack usage) via a new helper, zswap_invalidate_many(). Mark
zswap_invalidate_many() noinline so the batch array is kept off the
single-entry stack frame, avoiding unnecessary stack usage and
single-entry regressions from zero-initializing the array (e.g. under
CONFIG_INIT_STACK_ALL_ZERO).

Measured on a 48-vCPU Sapphire Rapids VM (2 MiB THP, zstd):

- 16-class munmap microbenchmark [1] (48 procs x 256 MiB), plus a
  modified variant placing each process in a separate memcg:
  - shared memcg:
    - wall time: -12.4% (1427.1 -> 1249.9 ms)
    - sys time: -13.3% (66.01 -> 57.21 s)
  - per-process memcgs:
    - wall time: -35.7% (354.8 -> 228.1 ms)
    - sys time: -36.6% (15.74 -> 9.98 s)

- vm-scalability usemem with the Silesia corpus [2] (shared memcg):
  - free time: -11.6% (7.51 -> 6.64 s)
  - sys time: -3.8% (652.3 -> 627.7 s)
  - wall time: -2.2% (34.76 -> 33.99 s)

- 30-process vm-scalability usemem [3] (10 GiB/proc, shared memcg):
  - free time: -7.8% (23.63 -> 21.80 s)
  - sys time: -3.7% (1742.5 -> 1678.3 s)
  - wall time: -2.9% (71.99 -> 69.87 s)

Write throughput in both usemem variants is unchanged (usemem only
measures throughput during the write phase, before munmap).

[1] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengchen@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNphUQnE9Bse-P5tHpQ@mail.gmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.git

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zswap.c | 56 +++++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 49 insertions(+), 7 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 18d159be92c5e..e7394232ac774 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1821,27 +1821,69 @@ int zswap_load(struct folio *folio)
 	return 0;
 }
 
-void zswap_invalidate(int type, pgoff_t offset, unsigned long nr_entries)
+static __always_inline void __zswap_invalidate(int type, pgoff_t offset,
+					       unsigned long nr_entries,
+					       struct zs_handle **handles)
 {
+	struct zswap_pool *current_pool = NULL, *pool;
 	struct zswap_entry *entry;
 	struct xarray *tree;
+	unsigned int nr = 0;
 	unsigned long i;
 
-	if (zswap_never_enabled())
-		return;
-
 	for (i = 0; i < nr_entries; i++) {
 		tree = zswap_tree(type, offset + i);
-
 		if (xa_empty(tree))
 			continue;
 
 		entry = xa_erase(tree, offset + i);
-		if (entry)
-			zswap_entry_free(entry);
+		if (!entry)
+			continue;
+
+		pool = zswap_entry_pool(entry);
+		if (nr && pool != current_pool) {
+			__zswap_entry_free(current_pool, handles, nr);
+			nr = 0;
+		}
+
+		current_pool = pool;
+		handles[nr++] = &entry->handle;
+	}
+
+	if (nr)
+		__zswap_entry_free(current_pool, handles, nr);
+}
+
+/* Keep noinline to keep handles[] off the single-entry stack frame. */
+static noinline void zswap_invalidate_many(int type, pgoff_t offset,
+					   unsigned long nr_entries)
+{
+	struct zs_handle *handles[SWAP_CLUSTER_MAX];
+	unsigned long chunk;
+
+	while (nr_entries) {
+		chunk = min_t(unsigned long, nr_entries, ARRAY_SIZE(handles));
+
+		__zswap_invalidate(type, offset, chunk, handles);
+		offset += chunk;
+		nr_entries -= chunk;
 	}
 }
 
+void zswap_invalidate(int type, pgoff_t offset, unsigned long nr_entries)
+{
+	struct zs_handle *handle;
+
+	if (zswap_never_enabled())
+		return;
+
+	/* Avoid the stack batch buffer in the single-entry path. */
+	if (nr_entries > 1)
+		zswap_invalidate_many(type, offset, nr_entries);
+	else if (nr_entries == 1)
+		__zswap_invalidate(type, offset, 1, &handle);
+}
+
 int zswap_swapon(int type, unsigned long nr_pages)
 {
 	struct xarray *trees, *tree;
-- 
2.56.1.987.g2ec0ab4260-goog

