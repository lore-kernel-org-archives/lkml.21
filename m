Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340631;
	b=Wc+Q0iGTolpAfY1eO8xtACn6hrwCXXbK2nIy7UauRFxRr/wtvL7fRPxemw+Xch2nH3OP
	 mxVVAMMzlJF3UNquM53uDPt6Xg+I/828BL+W0eMSShvNZXzdTXMnqap/lEYBtSsau46d3
	 prlrRulZV8MMyZu+yvSCdI5X2GBgAGWcEwBag6Cn5l8hpk40nZCHOc/vI2jMqEwcp57ex
	 ugLziDBbMdTXiQ70gcjz0e89YE/KDCmUQfbvpF/qZFUVOTcqg56oOoHSyM9xBA/qpWibV
	 P7tWP48fajra/cSFKnFaTr4JNV0pf3m7BYeL4hfeIHnhbI3Nf3W6Lo/DAJQh2z91tYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340631;
	h=DMARC-Filter:DKIM-Signature:Subject:Message-Id:X-Mailer:Cc:
	 Mime-Version:References:X-Lms-Return-Path:Content-Type:
	 X-Original-From:In-Reply-To:To:From:Date:Content-Transfer-Encoding;
	bh=7uZspwX5h6TP13/v39SdM3Jpfa2uoJKQ48qBqQg+kUw=;
	b=HILvOWET2+2K0ohIi4uleAngI/EkVWBeRUicwAQNM0OYTHr1tzk3S9+yfyy1bvwKkHM4
	 nbxjEPbqyPZpeIdxutslnfKJVfmQtvm8kNKsbAHuR1MDf5jcBnO9s4CNWJu4c0QF09/1g
	 a0Wx0BEEd/mVai92E8IhB7LU7MT/n/VrPE/bKXxqLIotBeYQ2mP1ohb6mLzxxcQm+Yx6r
	 yrnP19126HuXfGkJ1pqRnQSy6YEgd7xfauI9l9YZcNX+ipi+70cB4/3BKNF4hiMqqymUj
	 Jx5LoBFlvPopUX9gI/ycY0RsmbvEgDZMvI/33Z5MLIJQcOUewSM47H+0IHVwzvxmYWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=l8pgEz66;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B8C606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B8C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=l8pgEz66
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797340625; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7uZspwX5h6TP13/v39SdM3Jpfa2uoJKQ48qBqQg+kUw=;
 b=l8pgEz66AnsZrXhJsGrJeTjbMIACT4LCPbChkHjKpFguJOD8bBcp29Tf+fdvaB6Za+spzg
 /4Il5+KVRKAMS4CuuL/cS7dS4QigMKr4WK5vVyzDWwzYVq8pI2vaFo1HKF4gO8JvvFyiux
 dicWl9gxLiORjLq0h95K0rAW92w2/9Ff81V7sWZuixsYGLKB472Dy+jyvT6j1+MZcD3zNY
 h6YExR6cqJ0rcbfOBIs4Kfyze9vtDCeDpiHMOFlv4V/AD3ZRFEwNm2bJ+JcqO3OQRt360t
 yBkKy4DThjZoeFEJV/m3Qpse4n3C7TaCnfl7vVIx43mGAc7LYrjkbDvncsa7OA==
Subject: [PATCH v2 3/3] mm/mglru: cap priority in lruvec_is_reclaimable()
Message-Id: <20261215131554.799168-4-liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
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
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215131554.799168-1-liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b213dcf+d005c6+vger.kernel.org+liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
In-Reply-To: <20261215131554.799168-1-liuxiang.277@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Date: Tue, 15 Dec 2026 21:15:54 +0800
Content-Transfer-Encoding: 7bit

lruvec_is_reclaimable() currently evaluates lruvec_is_sizable() using
total >> sc->priority.  On the first pass, sc->priority is DEF_PRIORITY
(12), which requires a single memcg to hold at least 4,096 evictable
pages (16 MiB with 4 KiB pages) to be considered sizable.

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
bound of set_initial_priority()).  This provides three benefits while
preserving the existing loose min_ttl semantics:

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
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 79cd1f5ab723..6bc40a3c8ce6 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4512,7 +4512,7 @@ static void lruvec_evictable_size(struct lruvec *lruvec, struct scan_control *sc
 }
 
 static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
-		int max_zone)
+			      int max_zone, int priority)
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
@@ -5674,7 +5678,7 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
 	if (need_rotate)
 		return MEMCG_LRU_YOUNG;
 
-	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1))
+	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1, sc->priority))
 		return 0;
 
 	/* one retry if too small */
-- 
2.20.1
