Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653653;
	b=1AeC+j3bZbeFvQzRezsZyNlXkPM3kcpSHMhOh74jQPrCRQKDzKFXPbC4TFWGd67fNZ8Q
	 hpq7oD76h1B07fWmAd+Ue3OuxZ0zswEYlJtp/BK1isxfFqAjer7eRQ/07ZEKW1FUuFtwv
	 IOA8M2p4r+S1pfCF2nQEWnOwHfy3gXQst1SBcT7427uGg/sZxKSxf6uMkhd3enXlXMmHX
	 n/EoLBc6z0FZvhtiO1T2IgINT6zBMduenyCKpZxkugSkTLzwcBB7zywFYV9rJx+r8n9CR
	 UfGAbUh1nLuwCyc7w6yicF4Yezld3z66aByYJFpa+ux3QXxOHTEvfMsKnBPOKnl1kdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8MlCF6S67xk+KqR3Nt1to2xhT2nMa1+1G5i+S/FNTw0=;
	b=3KC7SEDa28VuwFS/7Mdzo+ylLLhT/2mnTJ183ild4iJ6vG20aJ2df/XM6BbB2sRUk0tL
	 n2p08hwwZqpZYCxjstDwK580qTcoFI2SCNZf5BlU9vNFEDNYrYR6X7dqwxr+LyQt+CCwi
	 bghnW0+nX3iai5gUL5oSrtTUZpm+qG43Mq4CU/Guydefo0dC8yPO0c/Y31Yln20Qht4gz
	 iPqbWSZfMD6lylFOeRUWTsQHGPkonhoOziBLloWIDMYJHVwVRSklWSo2F1Padk+tt9DX8
	 3bRSwdtHhJP0aZPwyjUYw0P7tDjrhc/uR/CANUp91gvlGReGSTxikrwiddyPMSAdtdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WB7b1QKu;
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C4A606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C4A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WB7b1QKu
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6babdfe377cso2817148a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796653652; x=1797258452; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8MlCF6S67xk+KqR3Nt1to2xhT2nMa1+1G5i+S/FNTw0=;
        b=WB7b1QKui/JGAImwgT1dlkI0hKlMRQUE+bMTcp/pNMfBoP5IrDwnipUq2ztjK3gOuM
         fPr89n/z546nf1Wc0QpEnGfq0381/O0lq24MybygAU5UbZpFobYq2ETzZ21trQTt+LIH
         MqrsMuQxk0ZIV4fn0Bj64vDGa7Ud9jbF3PSbNyvuo6wOswZ1DgTMdvrTA6RawQXeV6sN
         1GGJj5q2o3M2UzJYdlaGPZxKU2B+fW1Xt9catpIps46QAAc5wfZMM5GrLnfDdL+ljG28
         x2UyN2HMFcRC6Pqr5S1bGB2ankA836Z2CrtsrWxPAGCUBzCD18GZeKGO60yc+KIGIqdA
         +xiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653652; x=1797258452;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MlCF6S67xk+KqR3Nt1to2xhT2nMa1+1G5i+S/FNTw0=;
        b=uIgJgpYcnUiXq72XHBBes8h38FJrw2IiNJY+xB/z4z4L207kKoUxUA1OfZPXLfeaOI
         1lOK1QDwS0JCMs4No2+ORSxZ4ASsZYDtnUd+dTuIypGSVJ1XXRLW4rbkK/huxRH77Hvf
         RweZGCIOYusDlI2sIWBSbt8q3hmD0iX3pEF3UjuXmr2cb/1HPYi5BEh50bWQryJ6KOWF
         iFpGXXfP7R+lqSFAsp067/POA40OnG0uLi6Qm0ImuyZmjyMkVAxiOG7l8eDpfeFPjAX3
         I8jkeMA+40sfwzokbE+mf2SbJ7X74/eKF29nCclAfmfBgsNqvybPnBFLUlgMXgw2qAgK
         /y2w==
X-Forwarded-Encrypted: i=1; AL+hErG6nrhxe2tABQr9GdphIMqNocQnvAxBB7nd3YHR0qeN0IYGhAZoMxIg8l9CkC+qmAvXPsEAsa59AvlG9Vc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI0llQmCqUbVcYbDfcbo+q6ZZOpVg9DgZpzp+XKfm5AU07V74Z
	u6HdDy0TQ49KpNEl3xhE+oG8KPVs2YjtSbVgRK3sdTuuKQVR+5YJ1Zl8MvWSEUGfTP2batngxfv
	0r+ml+tMmNWmAHp2t62UP+Hb+GFRNWQ==
X-Received: from edfg20-n2.prod.google.com ([2002:a05:6402:a254:20b0:6bb:6dd:7d04])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:210d:b0:6b3:c089:5806 with SMTP id 4fb4d7f45d1cf-6bcc04f3d34mr5512814a12.4.1796653651867;
 Mon, 07 Dec 2026 06:27:31 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:20 +0000
In-Reply-To: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207142723.4099745-3-jprusakowski@google.com>
Subject: [PATCH 2/5] f2fs: don't free or collect segments that have in-flight blocks
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Eric Biggers <ebiggers@google.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

An in-flight block is not valid in SIT, so a segment that only has
in-flight blocks looks like a segment without valid blocks: a checkpoint
would make it a free segment, and discard it, while data is written to
it.

Keep such a segment in use: don't make it prefree, and don't discard a
section that still has in-flight blocks. The segment is looked at again
when its last in-flight block became valid or was given up. fsck expects
a segment without valid blocks to be free, so count the segments that
only have in-flight blocks as free segments in the checkpoint, which is
what they are after a sudden power-off.

GC doesn't select a section that blocks are being written to as a victim:
its valid blocks are about to change, and migrating its other blocks
would not free it. Foreground GC doesn't count a segment that still has
in-flight blocks as freed either. SSR can't reuse the in-flight blocks of
a segment, so they count like valid blocks when it selects a victim.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/checkpoint.c |  3 ++-
 fs/f2fs/f2fs.h       |  1 +
 fs/f2fs/gc.c         | 22 +++++++++++++++++++---
 fs/f2fs/segment.c    | 39 ++++++++++++++++++++++++++++++++++++---
 fs/f2fs/segment.h    | 10 ++++++++++
 5 files changed, 68 insertions(+), 7 deletions(-)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index 42c70b0c8d06..29bff2fac3b7 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -1822,7 +1822,8 @@ static int do_checkpoint(struct f2fs_sb_info *sbi, struct cp_control *cpc)
 
 	/* start to update checkpoint, cp ver is already updated previously */
 	ckpt->elapsed_time = cpu_to_le64(get_mtime(sbi, true));
-	ckpt->free_segment_count = cpu_to_le32(free_segments(sbi));
+	ckpt->free_segment_count = cpu_to_le32(free_segments(sbi) +
+					f2fs_inflight_free_segments(sbi));
 	for (i = 0; i < NR_CURSEG_NODE_TYPE; i++) {
 		struct curseg_info *curseg = CURSEG_I(sbi, i + CURSEG_HOT_NODE);
 
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 66d448627cb3..db289ff67977 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4369,6 +4369,7 @@ int f2fs_reserve_data_block(struct f2fs_sb_info *sbi, block_t *new_blkaddr,
 void f2fs_commit_inflight_block(struct f2fs_sb_info *sbi, block_t old_blkaddr,
 			block_t new_blkaddr);
 void f2fs_abort_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr);
+unsigned int f2fs_inflight_free_segments(struct f2fs_sb_info *sbi);
 void f2fs_update_device_state(struct f2fs_sb_info *sbi, nid_t ino,
 					block_t blkaddr, unsigned int blkcnt);
 void f2fs_folio_wait_writeback(struct folio *folio, bool ordered, bool locked);
diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index efa62c733e02..38bb53c7f948 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -391,8 +391,10 @@ static inline unsigned int get_gc_cost(struct f2fs_sb_info *sbi,
 			unsigned int segno, struct victim_sel_policy *p,
 			unsigned int valid_thresh_ratio)
 {
+	/* blocks that are being written can't be reused by SSR either */
 	if (p->alloc_mode == SSR)
-		return get_seg_entry(sbi, segno)->ckpt_valid_blocks;
+		return get_seg_entry(sbi, segno)->ckpt_valid_blocks +
+					f2fs_inflight_blocks(sbi, segno);
 
 	if (p->one_time_gc && (valid_thresh_ratio < 100) &&
 			(get_valid_blocks(sbi, segno, true) >=
@@ -654,8 +656,11 @@ static void atssr_lookup_victim(struct f2fs_sb_info *sbi,
 	vblocks = get_seg_entry(sbi, ve->segno)->ckpt_valid_blocks;
 	f2fs_bug_on(sbi, !vblocks);
 
+	/* blocks that are being written can't be reused by SSR either */
+	vblocks += f2fs_inflight_blocks(sbi, ve->segno);
+
 	/* rare case */
-	if (vblocks == BLKS_PER_SEG(sbi))
+	if (vblocks >= BLKS_PER_SEG(sbi))
 		goto skip_node;
 
 	iter++;
@@ -886,6 +891,15 @@ int f2fs_get_victim(struct f2fs_sb_info *sbi, unsigned int *result,
 		if (sec_usage_check(sbi, secno))
 			goto next;
 
+		/*
+		 * The blocks that are being written to the section are about
+		 * to become valid: it is not worth migrating its other blocks
+		 * now, and that would not free it anyway.
+		 */
+		if (p.alloc_mode == LFS &&
+				f2fs_sec_has_inflight_blocks(sbi, secno))
+			goto next;
+
 		/* Don't touch checkpointed data */
 		if (unlikely(is_sbi_flag_set(sbi, SBI_CP_DISABLED))) {
 			if (p.alloc_mode == LFS) {
@@ -2027,8 +2041,10 @@ static int do_garbage_collect(struct f2fs_sb_info *sbi,
 			migrated++;
 
 freed:
+			/* a checkpoint doesn't free it if it has in-flight blocks */
 			if (gc_type == FG_GC &&
-					get_valid_blocks(sbi, cur_segno, false) == 0)
+					get_valid_blocks(sbi, cur_segno, false) == 0 &&
+					!f2fs_inflight_blocks(sbi, cur_segno))
 				seg_freed++;
 
 			if (__is_large_section(sbi))
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index f967947568e9..0c35b24ceda7 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -928,8 +928,16 @@ static void locate_dirty_segment(struct f2fs_sb_info *sbi, unsigned int segno)
 	valid_blocks = get_valid_blocks(sbi, segno, false);
 	ckpt_valid_blocks = get_ckpt_valid_blocks(sbi, segno, false);
 
-	if (valid_blocks == 0 && (!is_sbi_flag_set(sbi, SBI_CP_DISABLED) ||
-		ckpt_valid_blocks == usable_blocks)) {
+	if (valid_blocks == 0 && f2fs_inflight_blocks(sbi, segno)) {
+		/*
+		 * The segment only has blocks that are being written, so the
+		 * next checkpoint must not free it. It is located again when
+		 * the last of them became valid or was given up.
+		 */
+		__remove_dirty_segment(sbi, segno, DIRTY);
+	} else if (valid_blocks == 0 &&
+			(!is_sbi_flag_set(sbi, SBI_CP_DISABLED) ||
+			ckpt_valid_blocks == usable_blocks)) {
 		__locate_dirty_segment(sbi, segno, PRE);
 		__remove_dirty_segment(sbi, segno, DIRTY);
 	} else if (valid_blocks < usable_blocks) {
@@ -2350,7 +2358,8 @@ void f2fs_clear_prefree_segments(struct f2fs_sb_info *sbi,
 		secno = GET_SEC_FROM_SEG(sbi, start);
 		start_segno = GET_SEG_FROM_SEC(sbi, secno);
 		if (!is_cursec(sbi, secno) &&
-			!get_valid_blocks(sbi, start, true))
+			!get_valid_blocks(sbi, start, true) &&
+			!f2fs_sec_has_inflight_blocks(sbi, secno))
 			f2fs_issue_discard(sbi, START_BLOCK(sbi, start_segno),
 						BLKS_PER_SEC(sbi));
 
@@ -2863,6 +2872,30 @@ void f2fs_abort_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr)
 	up_write(&sit_i->sentry_lock);
 }
 
+/*
+ * Segments that only have in-flight blocks are kept in use, but they have no
+ * valid block, so they are free segments for the checkpoint being written,
+ * like they would be after a sudden power-off.
+ */
+unsigned int f2fs_inflight_free_segments(struct f2fs_sb_info *sbi)
+{
+	struct sit_info *sit_i = SIT_I(sbi);
+	struct f2fs_inflight_seg *ifs;
+	unsigned long segno;
+	unsigned int nr = 0;
+
+	down_read(&sit_i->sentry_lock);
+	xa_for_each(&sit_i->inflight_segs, segno, ifs) {
+		if (!get_valid_blocks(sbi, segno, false) &&
+				!is_curseg(sbi, segno) &&
+				test_bit(segno, FREE_I(sbi)->free_segmap))
+			nr++;
+	}
+	up_read(&sit_i->sentry_lock);
+
+	return nr;
+}
+
 void f2fs_reserve_device_alias(struct f2fs_sb_info *sbi, block_t addr,
 				unsigned int len)
 {
diff --git a/fs/f2fs/segment.h b/fs/f2fs/segment.h
index c33e420f3ff0..a491e8e42599 100644
--- a/fs/f2fs/segment.h
+++ b/fs/f2fs/segment.h
@@ -395,6 +395,16 @@ static inline unsigned int f2fs_inflight_blocks(struct f2fs_sb_info *sbi,
 	return count;
 }
 
+/* Is a block of the section being written? */
+static inline bool f2fs_sec_has_inflight_blocks(struct f2fs_sb_info *sbi,
+						unsigned int secno)
+{
+	unsigned long segno = GET_SEG_FROM_SEC(sbi, secno);
+
+	return xa_find(&SIT_I(sbi)->inflight_segs, &segno,
+			segno + SEGS_PER_SEC(sbi) - 1, XA_PRESENT);
+}
+
 static inline void set_ckpt_valid_blocks(struct f2fs_sb_info *sbi,
 		unsigned int segno)
 {
-- 
2.56.1.915.g69d5ec7298-goog

