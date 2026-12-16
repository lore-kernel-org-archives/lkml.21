Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459179;
	b=bgsVVEEt2rsCEgHcuhCJXmRuJqE5IyjeoiLUSGzs6zkzlNKiwGrhsb8kbrNBXzAdHusN
	 9mlZtLwmXHxrN5MapC/AllIk/INO06AvaYrkE3uXplEmEWDdKU4x4aGWkzp58NGKzpzRN
	 wauviceV8bCUH4dLT/mgTwkPd0ekyc/xvBvsGwjILlqCxXor7sBW8YdXWwiOJQl2wpTQJ
	 OMQKCRH2RWx2OOHj2wYZar2otnAW2vNAwWi4Hv3uhKSCLrBp8JFDYjWF9b7TrJNjEo0IK
	 LpO6Evj8uVBn2xcjrnrCabe/fcYIBpkGFPoFYiRuouVnImg58k1SEnuI5F91iYYhtXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459179;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m0+ffiFUhtGwcs83zu9mYPM8xqoI8t2QAbSV0+hHeRs=;
	b=EJlF7p4PmtlzheSkKzv4ujx8nGFdIPmo9nKyOPqLRlX9ZXXyNYy/0LTY0mRJmzLvvyv9
	 9bwW44wpbEOZx3sTe6jkm1PttWzy2zLLf4vI9KAa+JE7xMpu4QEsvOK6zDEMDDSENhRD0
	 ZvoGXQMm3OaB2UPuwoQip26yQLV7bo//g+oaQ8QHLSwGrtrCfVmeajyhZa/4kLeVSuA1d
	 C8Qq3ZrSqP/WqDYwTohMc5WveU2RUMqaQDdBm/JBUOk7Fm5beh6HfxHePlOTtTvCCHHFm
	 n6KRVQFW2ceq4ZeCBAk5pPb9rWzovJ1bzTKZn/ys9y0PAsbwC66b1mbRjms1nJyn1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWb3UqbQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C26D606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWb3UqbQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9391F00936;
	Wed, 16 Dec 2026 22:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459179;
	bh=m0+ffiFUhtGwcs83zu9mYPM8xqoI8t2QAbSV0+hHeRs=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=dWb3UqbQHtwhi3IXOtUeyIWwGZ5ClF8X27/qRFw/v4O2OgENtG5yExO8qtYj1M/9N
	 17/pAiuVo13srTaN+vIzgpH5Pj1/wDQY5yasssEw1KN+x+2sxgxWVBfQLWV6V7zde0
	 8Q7q+BjS3K6cZ8Cc5NAMdkX/uiYvUeimFv0qlVvYqWrjETOwh8LNz3OJWsZIgvgzTT
	 cA6Iu9mOKsdUu9Vba4VWikP0QM1iYjdh9txF4OyBVfSzW5ubSiwaH5pxTq4sKicIv2
	 XVh7E4UUykxFavpcJomxkteUSSsZEmy+mtixRFBYmfnJQuvhWt69xyHB0bl6zViU3y
	 eujJ4djECy3aQ==
Date: Wed, 16 Dec 2026 22:12:57 +0000
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH 2/2 v2] f2fs: flush dirty nodes on FG_GC -ENODATA when
 free sections are low
Message-ID: <ayMM6U7FasDOUp09@google.com>
References: <20261215041936.1504826-1-jaegeuk@kernel.org>
 <20261215041936.1504826-2-jaegeuk@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215041936.1504826-2-jaegeuk@kernel.org>

On small F2FS volumes under heavy small-file creation (such as xfstests
generic/204 on 16KB-page / 4KB-block configs with compression or
encryption where small files are not inline), f2fs_write_checkpoint()
can hit f2fs_bug_on(sbi, !pinning) in get_new_segment() during umount
or sync:

1. Creating ~8,145 non-inline files fills user_block_count with ~8,146
   inodes and ~8,144 delayed-allocated data blocks.
2. An initial checkpoint (via background balance or kill_f2fs_super())
   flushes all ~8,146 inodes into checkpointed CURSEG_WARM_NODE
   segments while leaving the data blocks dirty. At this point
   dirty_segments(sbi) == 0 and prefree_segments(sbi) == 0.
3. Subsequent data writeback (e.g. sync_inodes_sb() during umount or
   sync) allocates physical data segments, shrinking free_sections(sbi)
   while updating i_addr[] and re-dirtying all ~8,144 inodes in the
   node cache.
4. Once free_sections(sbi) drops below reserved_sections(sbi) +
   __get_secs_required(sbi), f2fs_balance_fs() invokes f2fs_gc() in
   FG_GC mode. However, prefree_segments(sbi) is 0 (so the entry
   checkpoint is skipped) and dirty_segments(sbi) is 0 (the old
   checkpointed node segments still appear 100% valid until the
   re-dirtied nodes are flushed), so __get_victim() returns -ENODATA
   and f2fs_gc() exits without reclaiming anything.
5. Data writeback continues consuming free sections until
   f2fs_sync_fs() calls f2fs_write_checkpoint(), which tries to flush
   all ~8,144 dirty nodes (needing ~16 sections) with fewer free
   sections remaining. The old checkpointed node segments become
   prefree during the checkpoint and cannot be reused until the
   checkpoint finishes, exhausting all free sections and triggering
   f2fs_bug_on(sbi, !pinning) in get_new_segment().

Commit 8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")
gated the FG_GC entry checkpoint on prefree_segments(sbi), assuming
dirty segments would otherwise be available for GC. When all obsolete
blocks are still masked by dirty checkpointable metadata caches, both
prefree_segments(sbi) and dirty_segments(sbi) can be zero.

Add has_not_enough_free_secs_for_cp() (excluding F2FS_DIRTY_DATA so LFS
mode with large dirty data does not trigger unnecessary checkpoints,
and requiring cp_secs > 0 so dirty blocks that fit in open current
segments do not trigger checkpoints when free_sections <
reserved_sections). When FG_GC gets -ENODATA from __get_victim() after
unpinning any pinned sections, with segno == NULL_SEGNO, checkpoint
enabled, and has_not_enough_free_secs_for_cp(sbi) true, write a
checkpoint once per GC progress cycle (tracked via a local checkpointed
flag) to flush dirty metadata caches under normal checkpoint locking
and reclaim or dirty obsolete segments. If free sections are still
insufficient (or GC still needs to make progress for err_gc_skipped /
nr_free_secs), loop back to go_gc_more so newly dirtied segments can be
collected immediately.

Root-cause analysis, patch drafting, and testing were assisted by an AI
coding assistant (Jetski). Verified with W=1 compilation and an arm64
16KB-page / 4KB-block QEMU reproducer matching xfstests generic/204
(115 MiB image, 15,361 34-byte files) across 10 mount configurations
(compression, LZ4, encryption, LFS, active_logs=2/4, gc_merge, default)
plus sync-without-umount and scattered-overwrite stress runs (16/16
passing with clean fsck.f2fs). The full xfstests suite on GCE was not
run directly.

Cc: stable@vger.kernel.org
Fixes: 8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")
Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
---
 fs/f2fs/gc.c      | 31 +++++++++++++++++++++++++++++++
 fs/f2fs/segment.h | 24 ++++++++++++++++++++++--
 2 files changed, 53 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index d52175bca702..2d2d26eb6079 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -2076,6 +2076,7 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 	};
 	unsigned int skipped_round = 0, round = 0;
 	unsigned int upper_secs;
+	bool checkpointed = false;
 
 	trace_f2fs_gc_begin(sbi->sb, gc_type, gc_control->no_bg_gc,
 				gc_control->nr_free_secs,
@@ -2116,6 +2117,7 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 				goto stop;
 			/* Reset due to checkpoint */
 			sec_freed = 0;
+			checkpointed = true;
 		}
 	}
 
@@ -2137,6 +2139,31 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 			f2fs_unpin_all_sections(sbi, false);
 			goto retry;
 		}
+		/*
+		 * If no collectable dirty segment is available for FG_GC while
+		 * dirty checkpointable metadata blocks are holding up free
+		 * sections, write a checkpoint to flush them and reclaim or
+		 * dirty obsolete segments before giving up.
+		 */
+		if (ret == -ENODATA && gc_type == FG_GC &&
+		    segno == NULL_SEGNO &&
+		    !is_sbi_flag_set(sbi, SBI_CP_DISABLED) &&
+		    !checkpointed &&
+		    has_not_enough_free_secs_for_cp(sbi)) {
+			stat_inc_cp_call_count(sbi, TOTAL_CALL);
+			ret = f2fs_write_checkpoint(sbi, &cpc);
+			if (ret)
+				goto stop;
+			/* Reset due to checkpoint */
+			sec_freed = 0;
+			checkpointed = true;
+			if (has_enough_free_secs(sbi, 0, 0) &&
+			    !gc_control->err_gc_skipped &&
+			    (gc_control->no_bg_gc ||
+			     total_sec_freed >= gc_control->nr_free_secs))
+				goto stop;
+			goto go_gc_more;
+		}
 		goto stop;
 	}
 
@@ -2146,6 +2173,9 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 	if (seg_freed < 0)
 		goto stop;
 
+	if (seg_freed)
+		checkpointed = false;
+
 	total_freed += seg_freed;
 
 	if (seg_freed == f2fs_usable_segs_in_sec(sbi)) {
@@ -2192,6 +2222,7 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 			goto stop;
 		/* Reset due to checkpoint */
 		sec_freed = 0;
+		checkpointed = true;
 	}
 go_gc_more:
 	segno = NULL_SEGNO;
diff --git a/fs/f2fs/segment.h b/fs/f2fs/segment.h
index 47335a47d9ba..7b0af9cf6552 100644
--- a/fs/f2fs/segment.h
+++ b/fs/f2fs/segment.h
@@ -665,7 +665,8 @@ static inline void get_additional_blocks_required(struct f2fs_sb_info *sbi,
  * needs to account dirty data as well in lfs mode when checkpoint
  * is disabled.
  */
-static inline int __get_secs_required(struct f2fs_sb_info *sbi)
+static inline unsigned int __get_secs_required_blocks(struct f2fs_sb_info *sbi,
+						      bool include_data)
 {
 	unsigned int total_node_blocks = get_nr_caches(sbi, F2FS_DIRTY_NODES) +
 					get_nr_caches(sbi, F2FS_DIRTY_DENTS) +
@@ -674,7 +675,7 @@ static inline int __get_secs_required(struct f2fs_sb_info *sbi)
 	unsigned int total_data_blocks = 0;
 	bool separate_dent = true;
 
-	if (f2fs_lfs_mode(sbi))
+	if (include_data)
 		total_data_blocks = get_nr_caches(sbi, F2FS_DIRTY_DATA);
 
 	/*
@@ -696,6 +697,25 @@ static inline int __get_secs_required(struct f2fs_sb_info *sbi)
 			DIV_ROUND_UP(total_data_blocks, CAP_BLKS_PER_SEC(sbi));
 }
 
+static inline int __get_secs_required(struct f2fs_sb_info *sbi)
+{
+	return __get_secs_required_blocks(sbi, f2fs_lfs_mode(sbi));
+}
+
+static inline bool has_not_enough_free_secs_for_cp(struct f2fs_sb_info *sbi)
+{
+	unsigned int cp_secs;
+
+	if (unlikely(is_sbi_flag_set(sbi, SBI_POR_DOING)))
+		return false;
+
+	cp_secs = __get_secs_required_blocks(sbi, false);
+	if (!cp_secs)
+		return false;
+
+	return free_sections(sbi) < reserved_sections(sbi) + cp_secs;
+}
+
 static inline bool has_not_enough_free_secs(struct f2fs_sb_info *sbi,
 					int freed, int needed)
 {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

