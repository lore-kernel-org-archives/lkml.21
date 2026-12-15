Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308380;
	b=nXDMKhIB1DhiBayIlAmvXWyzr7EfHSvyL3+QCxkzaPi/hlobB0h8m7HQKpwlcuPS3KbI
	 UfnM6r0DC4q/bBjZY/gfet3KjVNWEipyKiqxcr6rSXf/rc8vM0nqsh1+Iky/nBKrVk9FI
	 S1Pzr9F5isxF7XHtRhcJ03GKiUZPtn4+EOIIlXMFoTF8PEfLPckXmg/hHNOgZxMndIYcB
	 b3ajZTjGPEDkXo7AS2xehl8W5jsYOdwykv70cF0j5KBdjp23UMfNRZBaYPDdU5x+byImo
	 Yad7gT95xmys669/gPuLSEPWJy0iHTOmcdr+pOf9QOxf3FJU9d4qWpsRy0k4oJM5Kuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Mo8PWI2UXhFSdbbMcdPUSIb8rymL6Tj23ZMd0adzCn0=;
	b=DZGu5WGWJn8syD+Av/N6s73NiDAFgTnn9BK3xFNPYnPM2uONwmHLfGr0N5ZcSu3OzP9P
	 PMotCGhJhxXjZ2WnxCCc9qjvJWMKzXLWPyJIZ7Zx9mTwG7hdhwE4uALK/3epHH1spu2js
	 76YCnfdx4QIcqwBZouBAn/t/X90KlPYssYxCrmPoPkbbTd+s5eqO43GckhBQH/7PB055Y
	 IeMCffTOFomkTZS7lgkpXMK+XwfveJYUQ/b+ETNyaqvL8nTOyXdUj8rGQ3Jnxs5V4shO4
	 riiOQVP2dPI4d9roWoBFsIxZ11auocDK90R098XpnV5dPMMYf1+9p6wuKrXQ2h1soZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COHa34bC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34744606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COHa34bC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE141F00936;
	Tue, 15 Dec 2026 04:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308380;
	bh=Mo8PWI2UXhFSdbbMcdPUSIb8rymL6Tj23ZMd0adzCn0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=COHa34bCNWZ/ToK9E20pvz92DyCujcHYf8SPxKqNjA0iugYYpa7vbRzgnSKN3uzTZ
	 WPWI1sIjp7bPVTiZBUqCdAcapE8FTyafYKNC3Lh4EnpQaAMIbvHmt4Dl5v5DcDaq8S
	 UXUc8JFscrwLNT+7qSujTwFEokRwqUkigYK03La5nek0GmslzSuQwWiAwdF+KM5DWH
	 oTXqhjq2qXuYu4/vCsD28DYz/eue4z3ctEsM6eiSL+tbiFaoi1/v3ZitXOnuXNjf6V
	 x0X6V/oe8/jS2NdF1rgyVEW0g2FE0McdutNDHt1rAM4Jfh/K+5rAxX6ty32153UC1Q
	 XH8naOH9/zhkQ==
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>
Subject: [PATCH 2/2] f2fs: flush dirty nodes on FG_GC -ENODATA when free sections are low
Date: Tue, 15 Dec 2026 04:19:36 +0000
Message-ID: <20261215041936.1504826-2-jaegeuk@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261215041936.1504826-1-jaegeuk@kernel.org>
References: <20261215041936.1504826-1-jaegeuk@kernel.org>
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

On small F2FS volumes under heavy small-file creation (such as xfstests
generic/204 on 16KB-page / 4KB-block configs with compression or
encryption where small files are not inline), f2fs_write_checkpoint()
can hit f2fs_bug_on(sbi, !pinning) in get_new_segment() during umount
or sync:

1. Creating ~8,145 non-inline files fills user_block_count with ~8,146
   inodes and ~8,144 delayed-allocated data blocks.
2. An initial checkpoint flushes all ~8,146 inodes into checkpointed
   CURSEG_WARM_NODE segments while leaving the data blocks dirty
   (dirty_segments == 0, prefree_segments == 0).
3. Subsequent data writeback (e.g. sync_inodes_sb() during umount or
   sync) consumes physical data sections while re-dirtying all ~8,144
   inodes in the node cache.
4. Once free_sections(sbi) drops below reserved_sections(sbi) +
   __get_secs_required(sbi), f2fs_balance_fs() invokes FG_GC. Because
   prefree_segments(sbi) is 0 (entry checkpoint skipped since commit
   8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")) and
   dirty_segments(sbi) is 0 (old checkpointed node segments still appear
   100% valid until the re-dirtied nodes are flushed), __get_victim()
   returns -ENODATA and f2fs_gc() exits without reclaiming anything.
5. Data writeback keeps draining free sections until
   f2fs_write_checkpoint() tries to flush all ~8,144 dirty nodes
   (~16 sections) with fewer free sections remaining, hitting
   f2fs_bug_on(sbi, !pinning).

When FG_GC gets -ENODATA from __get_victim() with insufficient free
sections, enough free sections to safely absorb one section of node
writes across node logs (> NR_CURSEG_NODE_TYPE), and at least one
section of dirty nodes cached, flush one section of dirty nodes via
f2fs_writeback_node_caches() (at most once per f2fs_gc() call). If
flushing invalidates old node blocks and produces prefree or dirty
segments, loop back to gc_more so existing FG_GC logic can reclaim them
via checkpoint or GC.

Also pass io_type == FS_CP_NODE_IO (instead of !do_balance) as
checkpoint_context to f2fs_get_node_info() in __write_node_cache(), so
non-checkpoint callers with do_balance == false do not take
curseg->journal_rwsem while holding nat_tree_lock concurrently with a
checkpoint.

Root-cause analysis, patch drafting, and testing were assisted by an AI
coding assistant (Jetski). Verified with W=1 compilation and an arm64
16KB-page / 4KB-block QEMU reproducer matching xfstests generic/204
across 10 mount configurations plus sync-without-umount and
scattered-overwrite stress runs (16/16 passing with clean fsck.f2fs).
The full xfstests suite on GCE was not run directly.

Fixes: 8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")
Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
---
 fs/f2fs/gc.c   | 31 +++++++++++++++++++++++++++++++
 fs/f2fs/node.c |  2 +-
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index d2d62a18856f..b18836661596 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -2066,6 +2066,7 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 	};
 	unsigned int skipped_round = 0, round = 0;
 	unsigned int upper_secs;
+	bool node_flushed = false;
 
 	trace_f2fs_gc_begin(sbi->sb, gc_type, gc_control->no_bg_gc,
 				gc_control->nr_free_secs,
@@ -2121,6 +2122,36 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 	}
 	ret = __get_victim(sbi, &segno, gc_type, gc_control->one_time);
 	if (ret) {
+		/*
+		 * Re-dirtied nodes in the node cache can keep old checkpointed
+		 * node segments 100% valid, causing FG_GC to see -ENODATA with
+		 * no dirty or prefree segments to reclaim:
+		 * - ret == -ENODATA && gc_type == FG_GC: only when FG_GC finds
+		 *   no victim segment.
+		 * - !node_flushed: flush at most once per f2fs_gc() call to
+		 *   prevent looping when remaining dirty segments are pinned
+		 *   or concurrent writers keep dirtying nodes.
+		 * - has_not_enough_free_secs(): only intervene when free
+		 *   sections are actually below the required threshold.
+		 * - free_sections() > NR_CURSEG_NODE_TYPE: ensure writing one
+		 *   section of nodes across up to 3 node logs cannot exhaust
+		 *   free sections in get_new_segment().
+		 * - F2FS_DIRTY_NODES >= CAP_BLKS_PER_SEC(): batch at least one
+		 *   full section so repeated FG_GC calls do not issue tiny 4KB
+		 *   sync node writes on every file operation.
+		 */
+		if (ret == -ENODATA && gc_type == FG_GC && !node_flushed &&
+		    has_not_enough_free_secs(sbi, 0, 0) &&
+		    free_sections(sbi) > NR_CURSEG_NODE_TYPE &&
+		    get_nr_caches(sbi, F2FS_DIRTY_NODES) >=
+		    CAP_BLKS_PER_SEC(sbi)) {
+			f2fs_writeback_node_caches(sbi, CAP_BLKS_PER_SEC(sbi),
+						   true, false, FS_GC_NODE_IO,
+						   NULL);
+			node_flushed = true;
+			if (prefree_segments(sbi) || dirty_segments(sbi))
+				goto gc_more;
+		}
 		/* allow to search victim from sections has pinned data */
 		if (ret == -ENODATA && gc_type == FG_GC &&
 				f2fs_pinned_section_exists(DIRTY_I(sbi))) {
diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 3ddf5d7adffe..f843a41b18ec 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -1821,7 +1821,7 @@ static bool __write_node_cache(struct f2fs_cached_block *entry,
 		goto redirty_out;
 	}
 
-	if (f2fs_get_node_info(sbi, nid, &ni, !do_balance))
+	if (f2fs_get_node_info(sbi, nid, &ni, io_type == FS_CP_NODE_IO))
 		goto redirty_out;
 
 	f2fs_down_read_trace(&sbi->node_write, &lc);
-- 
2.56.1.987.g2ec0ab4260-goog

