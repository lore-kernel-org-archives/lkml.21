Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410887;
	b=fJPveDqRpbtzdskLm2ONymqSt7zwNaNvN7Rptc5RyPF7mvbRxecfaz7cWJlX/WUHfdAF
	 ONVmY2GRGgWGFrddbIOxuj0mLLa6grWh9RuKMgOfYiTQA7dmnC133S95lvCZJQuzbRonu
	 MloN239qMfVSe+y3O29qABqzoISf1r5Sifk6hPgbIX1XtEE3FoR3AB6pR4HM7DW5s8jzP
	 T6puWdw5etIfQRk6tS9AfQReQ0x3iyhRzpgMxn4QYW3cilTIHNfpxs9ZtwXemvhRHUomC
	 qbw7Q29wxQokVoDKyp1MEWR4HVWoTSjhrpx6jjLC6uVKMHjLvHiDOdAe2wxhI6lVyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410887;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:References:Subject:Mime-Version:
	 X-Original-From:X-Mailer:X-Lms-Return-Path:In-Reply-To:Content-Type:
	 To:From:Message-Id:Content-Transfer-Encoding;
	bh=n+efR/sBtOXmbtS60KWgQrXdLLkZyZTxqSVk6C67MGI=;
	b=WV+mNYHH6CN9g3dsoR6ZpFpeESb4bzdeMYicR3CjpHcq+TOC/kaB7c4pJdY3pMXZl6Qj
	 j1IHSJvK3VoxSJWiBODz/xVwRJTItY9diku8IIBvaDifANShzP3UZa7kOasbElMY6PEYm
	 7SOu4IbIw9MAjJtIbUupsB8bfpy/xxLwiyuQOtLup86trHMSDTJOwlXEGzBEmtRK7dxZm
	 81N2K9Bi6JWrB8q5HUGBzS9pVYLbWqE3N7utyAqo0a6yOeIa3F8e9K/7th6vyy9QEQh6h
	 uVQq1tjUz++qj8hZEQN01ppQCqV65hwtiUWPz0SGlqpQly3+IWdFUOKADSFdFSUftFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=JxufkxTf;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31FB606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=JxufkxTf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797410881; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=n+efR/sBtOXmbtS60KWgQrXdLLkZyZTxqSVk6C67MGI=;
 b=JxufkxTfKk6nFJkR/y/2jlbzULrNj7z2G42sYt4ZYg6eonqPyC4LWPTq7ehZbqclOj/Nj9
 5Qc7eySe+eqSfwl3BPe+3feULMtxz1fFnMwhECusFcjaXkS6CJomjqTx0trGcZva8A+FXB
 /xV6y4hGoo+GJbHCgEH5cAxIMlkwYzUHFahNJn+XimHuXyR22UuPy+fGdL7TBRzLb9c4fp
 UQlUTkbTiLjxyLVldXOq54miGvsBHtcSHSJh4M+u9aaATZ8XkvMKSkU9TZsEp4u7Z7jYP2
 a31zMJ5xksu/juQaOUvFJCqYgM/TokTRWFxwExdn8T15wvHkt4kQz0jOV5iK/w==
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, 
	"Sashiko" <sashiko-bot@kernel.org>
Date: Wed, 16 Dec 2026 16:47:13 +0800
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
Subject: [PATCH v3 2/2] mm/mglru: cap priority in lruvec_is_reclaimable()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
X-Lms-Return-Path: <lba+26b22503f+beaf13+vger.kernel.org+liuxiang.277@bytedance.com>
In-Reply-To: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Message-Id: <20261216084713.3037720-3-liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit

lruvec_is_reclaimable() currently evaluates lruvec_is_sizable() using
total >> sc->priority.  On the first pass, sc->priority is DEF_PRIORITY
(12), which requires a single memcg to hold at least 4,096 evictable
pages (16 MiB with 4 KiB pages) to be considered sizable.  Although
commit 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
added set_initial_priority(pgdat, sc) to lru_gen_age_node() to lower
sc->priority on the first pass, balance_pgdat() calls kswapd_age_node()
before kswapd_shrink_node() initializes sc->nr_to_reclaim, so
sc->nr_to_reclaim is still 0 (< MIN_LRU_BATCH) and
set_initial_priority() returns early as a no-op on pass 1.

While per-memcg (total >> sc->priority) works progressively in
shrink_one() -- skipping small memcgs first and scanning them later as
balance_pgdat() lowers sc->priority -- reusing it at DEF_PRIORITY in
lru_gen_age_node() turns it into an irreversible first-pass OOM gate.
On a system with many small memcgs (for example, 100 memcgs each
holding fewer than 16 MiB of expired cold page cache), every memcg
fails lruvec_is_sizable() on the first pass and kswapd triggers a
premature OOM even though hundreds of megabytes of expired cache are
available to reclaim.

Pass an explicit priority parameter to lruvec_is_sizable(), and cap it
in lruvec_is_reclaimable() at DEF_PRIORITY / 2 (6, matching the lower
bound of set_initial_priority()).  Also drop the now-redundant
set_initial_priority() call from lru_gen_age_node() -- since
set_initial_priority() clamps sc->priority to
[DEF_PRIORITY / 2, DEF_PRIORITY], capping at DEF_PRIORITY / 2 makes it
unnecessary on every pass, and lru_gen_shrink_node() still calls it
before shrinking.

This provides three benefits while preserving the existing loose
min_ttl semantics:

- For sc->priority in [DEF_PRIORITY / 2, DEF_PRIORITY], each memcg only
  needs at least 64 evictable pages (256 KiB) to defer OOM, avoiding
  premature OOM across many small memcgs without being affected by
  set_initial_priority().
- Empty memcgs (whose timestamps are never aged) and tiny idle system
  cgroups (< 256 KiB) still evaluate to 0 and cannot aggregate to
  suppress min_ttl OOM while shrink_one() does not enforce per-memcg
  min_ttl.
- Below DEF_PRIORITY / 2, it continues to track balance_pgdat()'s
  priority decay down to sc->priority == 1, where 1-page residual
  memcgs still evaluate to 1 >> 1 == 0 and cannot permanently suppress
  OOM.

Verified in a 512 MiB QEMU VM with MGLRU enabled:
- Many small memcgs (72 prefilled + up to 176 total memcgs, <= 4 MiB
  clean ext4 file cache each, min_ttl_ms=1000): baseline OOM-killed the
  reader at group 110 (oom_kill=1), while patched completed all 176
  groups and reclaimed 62,150 pages via kswapd (oom_kill=0).
- Protected memcg (one memcg holding 160 MiB of expired file cache below
  memory.min=220M, alongside an unprotected young pressure memcg,
  min_ttl_ms=20000): kswapd OOM-killed the unprotected memcg while
  keeping the 160 MiB protected cache completely intact.
- 70 x 1-page expired memcgs (70 expired memcgs holding 1 file page
  each -- 70 pages total >= MIN_LRU_BATCH, each below the 64-page
  per-memcg floor -- alongside a young pressure memcg allocating anon
  memory, min_ttl_ms=10000): kswapd still triggered OOM on the young
  pressure memcg, confirming 1-page and sub-256 KiB expired memcgs
  cannot aggregate to suppress min_ttl OOM.
- Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
  or 20 empty expired memcgs, alongside a young pressure memcg,
  min_ttl_ms=10000): kswapd triggered OOM as expected.

Fixes: 7348cc91821b ("mm: multi-gen LRU: remove aging fairness safeguard")
Reported-by: Barry Song <baohua@kernel.org>
Closes: https://patch.msgid.link/20261114200803.23129-13-baohua@kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0
Suggested-by: Barry Song <baohua@kernel.org>
Link: https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.277@bytedance.com/
Acked-by: Barry Song <baohua@kernel.org>
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index fc8153cadeec..9be6e506c872 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4512,7 +4512,7 @@ static void lruvec_evictable_size(struct lruvec *lruvec, struct scan_control *sc
 }
 
 static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
-		int max_zone)
+		int max_zone, int priority)
 {
 	unsigned long total, sizes[ANON_AND_FILE];
 	int swappiness = get_swappiness(lruvec, sc);
@@ -4521,13 +4521,13 @@ static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
 	total = sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];
 
 	/* whether the size is big enough to be helpful */
-	return total >> sc->priority;
+	return total >> priority;
 }
 
 static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc,
 				  unsigned long min_ttl)
 {
-	int gen;
+	int gen, priority;
 	unsigned long birth;
 	int swappiness = get_swappiness(lruvec, sc);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
@@ -4536,8 +4536,12 @@ static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc
 	if (mem_cgroup_below_min(NULL, memcg))
 		return false;
 
-	/* counting all zones to avoid premature OOM */
-	if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES))
+	/*
+	 * Count all zones and cap the priority to avoid premature OOM
+	 * when small memcgs have a zero scan budget at high priorities.
+	 */
+	priority = min(sc->priority, DEF_PRIORITY / 2);
+	if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES, priority))
 		return false;
 
 	gen = lru_gen_from_seq(evictable_min_seq(min_seq, swappiness));
@@ -4564,8 +4568,6 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 	if (!sc->may_writepage || !sc->may_unmap)
 		return;
 
-	set_initial_priority(pgdat, sc);
-
 	memcg = mem_cgroup_iter(NULL, NULL, NULL);
 	do {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, pgdat);
@@ -5676,7 +5678,7 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
 	if (need_rotate)
 		return MEMCG_LRU_YOUNG;
 
-	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1))
+	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1, sc->priority))
 		return 0;
 
 	/* one retry if too small */
-- 
2.20.1
