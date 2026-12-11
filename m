Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007203;
	b=OTuTz4iuQooYwk4hMIijbODihFUJm7BbpyHwhxLSaI9XCKiRzrYMl+90dPGdV4xG79My
	 Q3nsSEK3SrCPkJk3s8hEmlcbGVIGwqyTMLnCL0gY90VtEINjX+SdcDH/U5kwqvoGbIkeA
	 qhWsNX0OzjRJPS6kfVnzyAqlHePEU5OrSe5gCibRP2BM+6xEOHe9+09c1WjGEeC2e0J8R
	 W4MxMp9k+hHVJ+ESUikSHhleuFRP9u2trcJjBrGHOuhWWAW5ArflNnAsek8EZHjL56fpr
	 0jA/oP+3XNk5RHRhHbmT4aQEPwcKbQ2NIdi/1gktHH3eulEkkZ6eMeeBxLb2qssh4Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/P0NOtsnE0H5Q1N0pGbwSq4tngYdAVUKiMHCrnTFkQ0=;
	b=QFyPTbon4DkWo1lzFaelzndVmrdJxFpammOCVe2wDH5TH2v127V7VOtk9FjaNCbHkY1H
	 bAs3XBVhtBVn/Kee4NScLd2lMLWEoGLMOwH6IcBlGmykhTuw20NwqFbSV47zOuTaBMiJY
	 JNpa8JFTuCU7d1uemp2dom+Ozw9m17kWZWAmq5t4jvQEprjfOlQxLe4+VJorH30XJgLjZ
	 llNfbNYUL4UXnq6VhzFDzDDghkAD/Xc5ydm6fVNvhhN4+iM7XmihdFyEjkkjCQ+NtcUn+
	 edQ86YOdAHs2iIkpYX2QN/0gUbCFUexHPQ+7CoCP2/wxJkH+UymBYI++7cN5lE5pS9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE+kDbC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D181606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE+kDbC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF851F01568;
	Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007203;
	bh=/P0NOtsnE0H5Q1N0pGbwSq4tngYdAVUKiMHCrnTFkQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VE+kDbC0QXfkg2+XE1vBEldfUJC4rXE6GaBRwvMWoJ1I86ECCrKhRYWh/TMUNZmQE
	 zKu3oBrIAmHz1Piv9TGC7XVsOqMD1tdbLKV+Tq0fDApRJuYFXBLJMkLHIk3hWk4nsl
	 bEtXGc8rHE0HR1236dIdDeJrSJMdY5Sy9BbpOgZ4aEkyE81PJ/LaT4jmpwzvzH/kjr
	 +TLC/1V8KEibwH5SSyFp4PFMQPuDCX6JIMdmJATc41/EoGZf0MUWHcmtU9egRogYIQ
	 ErPXsdBr6G361EMQjDQOl1xzQBCZ6l18eM4Z4rt+QYi7hm/LuJnNG3HLtg2lNKFnYb
	 aHVkp1nluPBGQ==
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
Subject: [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries
Date: Fri, 11 Dec 2026 16:39:47 +0000
Message-ID: <20261211163954.2782889-4-yosry@kernel.org>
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

Update zswap_lru_del() to take an array of handles and remove contiguous
entries sharing the same (nid, memcg) from zswap_list_lru under a single
list_lru lock acquisition.

Keep @memcg separate from the in/out @locked_memcg passed to
list_lru_lock() so that if @memcg was already reparented, subsequent
entries still referencing @memcg stay in the same locked batch. This is
race-free because reparenting moves all of @memcg's entries atomically
under the list_lru locks, and holding l->lock prevents @l itself from
being reparented.

Measured incrementally on top of batched zswap entry freeing on a
48-vCPU Sapphire Rapids VM (2 MiB THP, zstd):

- 16-class munmap microbenchmark [1] (256 MiB/proc), plus a modified
  variant placing each process in a separate memcg:
  - shared memcg (48 procs):
    - wall time: -75.2% (1216.5 -> 301.9 ms)
    - sys time: -75.8% (55.21 -> 13.36 s)
  - per-process memcgs (16 procs):
    - wall time: -17.6% (99.2 -> 81.7 ms)
    - sys time: -14.8% (1.30 -> 1.10 s)
  - per-process memcgs (48 procs):
    - wall time: 0.0% (226.2 -> 226.2 ms)
    - sys time: +1.3% (9.91 -> 10.04 s)

- vm-scalability usemem with the Silesia corpus [2] (shared memcg):
  - free time: -80.3% (6.78 -> 1.34 s)
  - sys time: -25.2% (632.8 -> 473.4 s)
  - wall time: -15.9% (34.15 -> 28.72 s)

- 30-process vm-scalability usemem [3] (10 GiB/proc, shared memcg;
  bottlenecked by zsmalloc class->lock):
  - free time: +3.1% (22.08 -> 22.76 s)
  - sys time: +1.0% (1694.4 -> 1710.8 s)
  - wall time: +0.2% (70.62 -> 70.77 s)

Write throughput in both usemem variants is unchanged (usemem only
measures throughput during the write phase, before munmap).

[1] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengchen@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNphUQnE9Bse-P5tHpQ@mail.gmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.git

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zswap.c | 38 ++++++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index e7394232ac774..246296c5baec6 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -719,15 +719,38 @@ static void zswap_lru_add(struct zswap_entry *entry)
 	rcu_read_unlock();
 }
 
-static void zswap_lru_del(struct zswap_entry *entry)
+static void zswap_lru_del(struct zs_handle **handles, unsigned int nr)
 {
-	int nid = entry_to_nid(entry);
-	struct mem_cgroup *memcg;
+	struct mem_cgroup *memcg, *locked_memcg;
+	struct zswap_entry *entry;
+	struct list_lru_one *l;
+	unsigned int i = 0;
+	int nid;
 
 	rcu_read_lock();
-	memcg = obj_cgroup_memcg(entry->objcg);
-	/* will always succeed */
-	list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
+	while (i < nr) {
+		entry = zswap_entry_from_handle(handles[i]);
+		memcg = obj_cgroup_memcg(entry->objcg);
+		locked_memcg = memcg;
+		nid = entry_to_nid(entry);
+
+		/*
+		 * Keep @memcg separate from @locked_memcg so entries still
+		 * referencing a reparented @memcg stay in this batch. This is
+		 * race-free as reparenting moves all of @memcg's entries under
+		 * the list_lru locks, and l->lock prevents @l from being
+		 * reparented.
+		 */
+		l = list_lru_lock(&zswap_list_lru, nid, &locked_memcg);
+		do {
+			__list_lru_del(&zswap_list_lru, l, &entry->lru, nid);
+			if (++i == nr)
+				break;
+			entry = zswap_entry_from_handle(handles[i]);
+		} while (entry_to_nid(entry) == nid &&
+			 obj_cgroup_memcg(entry->objcg) == memcg);
+		list_lru_unlock(l);
+	}
 	rcu_read_unlock();
 }
 
@@ -802,8 +825,7 @@ static void __zswap_entry_free(struct zswap_pool *pool,
 	unsigned long nr_incomp = 0;
 	unsigned int i;
 
-	for (i = 0; i < nr; i++)
-		zswap_lru_del(zswap_entry_from_handle(handles[i]));
+	zswap_lru_del(handles, nr);
 
 	/*
 	 * Entries are unlinked from LRU, but leaked: zsmalloc may still
-- 
2.56.1.987.g2ec0ab4260-goog

