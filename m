Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009784;
	b=vq/HUWp+Ur9qDU49PA53fPk2OmBpt4D+ukE3U4tQGevGmxEvHNke2WBYYpXZhXNkhwp/
	 r3TZAnhC9zYLnoqJX1DuDxT0YNg/WfRg1gZsyMlFlnZ0rcuRjgfe1A5YvD2AMB53sV/ka
	 S0pQ0yonlogoYqVjGHis8gSW6y2/PrHEvqcYe0DYrWanGptPBS5G7yAik/OD6tpAk7JFl
	 XHTH6Axd75c+XZUOsy4FhSgWZfNEY4C58ZMqnQ0Hyz0hSKtzpIGLInMOrSQJYsxWQDCjn
	 Vqu7rpgUVUaglgIUihu1QFSSC3pSrQ3TnyNKE+mnCINeSMq7is0f236pgoialEGsSTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009784;
	h=DMARC-Filter:DKIM-Signature:To:Mime-Version:X-Original-From:Subject:
	 In-Reply-To:X-Lms-Return-Path:References:From:Date:Message-Id:
	 X-Mailer:Cc:Content-Transfer-Encoding:Content-Type;
	bh=ZnC2fxon0DNyqx3qtIxUuqLkKTg5h6FoGYksJTHC1dw=;
	b=botjdL2ys0NwbBNpB6tmjBrivvXptQj4o0KKRFTiFSkFG8FMPKYHpqenZoQNOVAO54Fr
	 /XI2GveCRL3F34AdIIn2Uu41Mhxs61ZPBbS82YOzWWvOT0EiNB3XVcOw+Waioj1J83gHk
	 VrJjj0norOtV+6wcUcQNmHdrxjvUiiNYjVj844ykV7w7w70/StZSyFOrDh/zq0CVsMWw9
	 ZAO+6gDH1lLL7SkT58aL3KkP/HO0acetNpeh4P9e15MGeJqBaRueOQL0itYjhmVntikGp
	 IB1kSoKD+Gw96ZC8z1VbWS8dJGgRZa2MgkzOtKzApIr0yoTnlqJxTF2AFaSIza7y2Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lHMAEo6b;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA65D606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA65D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lHMAEo6b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798009779; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ZnC2fxon0DNyqx3qtIxUuqLkKTg5h6FoGYksJTHC1dw=;
 b=lHMAEo6bBM6WN8o0GYyWJOtxteWclps33Pw3i6vCAc9zeHkFV3VZ4uCwXiGcFoZdl2eyNl
 /XMiJKkmVTMIzK+sz0pzzzPqQxQ4rC990uHfM3e4ACFb3CM3RWbiEuA6X4tl/xS+R0R24r
 TYGAViX4sB0q0ZOi+xMpLAdPD2t/hYmccPkN5IRS/7r7Vl972uScl5sAwQkTRl22WrKn4n
 8wHDlbc9lxXIONhR8mF5MF2m6tnRssq49/Hx3rTfR3HL2RvAFKwU9zoVcm7hI5QIr75jKD
 zRo58KDdUUq1+dxrokxxIqhq1dSIkviye82ICSg95O1DNHz9PK2nNfIAgx+Apw==
To: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
Subject: [PATCH 2/4] ext4: isolate inodes during extent status shrinking
In-Reply-To: <20261223070857.865961-1-changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b2b73b1+f34d0b+vger.kernel.org+changfengnan@bytedance.com>
References: <20261223070857.865961-1-changfengnan@bytedance.com>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Date: Wed, 23 Dec 2026 07:08:55 +0000
Message-Id: <20261223070857.865961-3-changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5
Cc: "Jan Kara" <jack@suse.cz>, "Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, "Zheng Liu" <wenqing.lz@taobao.com>, 
	"Qi Zheng" <zhengqi.arch@bytedance.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8

In __es_shrink(), the shrinker currently holds s_es_lock, rotates the
head inode to the tail of s_es_list via list_move_tail(), acquires
write_trylock(&ei->i_es_lock), drops s_es_lock, and reclaims extents
while the inode remains linked on s_es_list.  Leaving an active inode on
the list causes two avoidable lock-contention costs:

1. Other CPUs running __es_shrink() keep encountering inodes that are
   already being shrunk, fail write_trylock(&ei->i_es_lock) while holding
   s_es_lock, and rotate them again.
2. When es_reclaim_extents() frees the last reclaimable extent of an
   inode (the common case for 1-extent files), ext4_es_free_extent()
   calls ext4_es_list_del(), taking s_es_lock a second time just to
   unlink it.

Unlink each inode from s_es_list as soon as write_trylock(&ei->i_es_lock)
succeeds:

- Only call list_move_tail() when skipping an inode (precached inodes on
  the first pass, or failed write_trylock()).
- On write_trylock() success, remove the inode with list_del_init() and
  decrement s_es_nr_inode before dropping s_es_lock.  Holding
  write_lock(&ei->i_es_lock) prevents concurrent inode eviction
  (ext4_clear_inode() -> ext4_es_remove_extent()) from freeing the inode
  while it is isolated off s_es_list.
- Pass isolated = true from es_do_reclaim_extents() to
  __ext4_es_free_extent() so freeing the last reclaimable extent skips
  ext4_es_list_del() without relying on an unlocked list_empty() check
  that could race with list_move_tail() on non-isolated paths.
- After es_reclaim_extents() returns:
  - If no reclaimable extents remain (ei->i_es_shk_nr == 0), drop
    i_es_lock right away and return without retaking s_es_lock once the
    scan budget or list is exhausted.
  - If reclaimable extents remain (ei->i_es_shk_nr > 0, e.g. referenced
    extents that were aged or files larger than nr_to_scan), acquire
    s_es_lock while still holding i_es_lock (preserving the i_es_lock ->
    s_es_lock lock order, at the cost of holding i_es_lock while waiting
    on s_es_lock), re-append the inode to s_es_list, and keep s_es_lock
    held for the next loop iteration so each step still takes s_es_lock
    only once.

Note that "inodes on list" in /proc/fs/ext4/<dev>/es_shrinker_info no
longer includes inodes momentarily isolated by an active shrinker.

In a 3-second concurrent shrinker stress test on a 384-CPU AMD host (192
threads opening, writing "2" to, and closing /proc/sys/vm/drop_caches
while 64 reader threads continuously populate extent status entries
across 60,000 1-extent files), this patch together with the following
stats-isolation patch raises completed drop_caches operations from
21.6k/s to 63.8k/s and cuts p99 latency from 70.5 ms to 11.3 ms (full
setup and results in patch 4).

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 fs/ext4/extents_status.c | 57 ++++++++++++++++++++++++++++------------
 1 file changed, 40 insertions(+), 17 deletions(-)

diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index f9a4b96ec64a3..734e5f8cf59f4 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -564,7 +564,8 @@ static inline void __es_free_extent(struct extent_status *es)
 	kmem_cache_free(ext4_es_cachep, es);
 }
 
-static void ext4_es_free_extent(struct inode *inode, struct extent_status *es)
+static void __ext4_es_free_extent(struct inode *inode,
+				  struct extent_status *es, bool isolated)
 {
 	EXT4_I(inode)->i_es_all_nr--;
 	percpu_counter_dec(&EXT4_SB(inode->i_sb)->s_es_stats.es_stats_all_cnt);
@@ -572,7 +573,7 @@ static void ext4_es_free_extent(struct inode *inode, struct extent_status *es)
 	/* Decrease the shrink counter when we can reclaim the extent. */
 	if (!ext4_es_must_keep(es)) {
 		BUG_ON(EXT4_I(inode)->i_es_shk_nr == 0);
-		if (!--EXT4_I(inode)->i_es_shk_nr)
+		if (!--EXT4_I(inode)->i_es_shk_nr && !isolated)
 			ext4_es_list_del(inode);
 		percpu_counter_dec(&EXT4_SB(inode->i_sb)->
 					s_es_stats.es_stats_shk_cnt);
@@ -581,6 +582,11 @@ static void ext4_es_free_extent(struct inode *inode, struct extent_status *es)
 	__es_free_extent(es);
 }
 
+static void ext4_es_free_extent(struct inode *inode, struct extent_status *es)
+{
+	__ext4_es_free_extent(inode, es, false);
+}
+
 /*
  * Check whether or not two extents can be merged
  * Condition:
@@ -1688,17 +1694,14 @@ static int __es_shrink(struct ext4_sb_info *sbi, int nr_to_scan,
 	start_time = ktime_get();
 
 retry:
+	if (list_empty(&sbi->s_es_list))
+		goto out;
+
 	spin_lock(&sbi->s_es_lock);
 	nr_to_walk = sbi->s_es_nr_inode;
-	while (nr_to_walk-- > 0) {
-		if (list_empty(&sbi->s_es_list)) {
-			spin_unlock(&sbi->s_es_lock);
-			goto out;
-		}
+	while (nr_to_walk-- > 0 && !list_empty(&sbi->s_es_list)) {
 		ei = list_first_entry(&sbi->s_es_list, struct ext4_inode_info,
 				      i_es_list);
-		/* Move the inode to the tail */
-		list_move_tail(&ei->i_es_list, &sbi->s_es_list);
 
 		/*
 		 * Normally we try hard to avoid shrinking precached inodes,
@@ -1706,34 +1709,54 @@ static int __es_shrink(struct ext4_sb_info *sbi, int nr_to_scan,
 		 */
 		if (!retried && ext4_test_inode_state(&ei->vfs_inode,
 						EXT4_STATE_EXT_PRECACHED)) {
+			list_move_tail(&ei->i_es_list, &sbi->s_es_list);
 			nr_skipped++;
 			continue;
 		}
 
 		if (!write_trylock(&ei->i_es_lock)) {
+			list_move_tail(&ei->i_es_list, &sbi->s_es_list);
 			nr_skipped++;
 			continue;
 		}
 		/*
 		 * Now we hold i_es_lock which protects us from inode reclaim
-		 * freeing inode under us
+		 * freeing inode under us. Take the inode off the list so that
+		 * other shrinkers don't run into it and freeing its last
+		 * extent doesn't need s_es_lock again.
 		 */
+		list_del_init(&ei->i_es_list);
+		sbi->s_es_nr_inode--;
 		spin_unlock(&sbi->s_es_lock);
 
 		nr_shrunk += es_reclaim_extents(ei, &nr_to_scan);
-		write_unlock(&ei->i_es_lock);
-
-		if (nr_to_scan <= 0)
-			goto out;
-		spin_lock(&sbi->s_es_lock);
+		if (ei->i_es_shk_nr) {
+			/* Re-enlist under the lock needed for the next inode */
+			spin_lock(&sbi->s_es_lock);
+			list_add_tail(&ei->i_es_list, &sbi->s_es_list);
+			sbi->s_es_nr_inode++;
+			write_unlock(&ei->i_es_lock);
+			if (nr_to_scan <= 0) {
+				spin_unlock(&sbi->s_es_lock);
+				goto out;
+			}
+		} else {
+			write_unlock(&ei->i_es_lock);
+			if (nr_to_scan <= 0)
+				goto out;
+			if (nr_to_walk <= 0 || list_empty(&sbi->s_es_list))
+				goto check_retry;
+			spin_lock(&sbi->s_es_lock);
+		}
 	}
 	spin_unlock(&sbi->s_es_lock);
 
+check_retry:
 	/*
 	 * If we skipped any inodes, and we weren't able to make any
 	 * forward progress, try again to scan precached inodes.
 	 */
-	if ((nr_shrunk == 0) && nr_skipped && !retried) {
+	if (nr_shrunk == 0 && nr_to_scan > 0 && nr_skipped && !retried) {
 		retried++;
 		goto retry;
 	}
@@ -1962,7 +1985,7 @@ static int es_do_reclaim_extents(struct ext4_inode_info *ei, ext4_lblk_t end,
 		}
 
 		rb_erase(&es->rb_node, &tree->root);
-		ext4_es_free_extent(inode, es);
+		__ext4_es_free_extent(inode, es, true);
 		(*nr_shrunk)++;
 next:
 		if (!node)
-- 
2.39.5
