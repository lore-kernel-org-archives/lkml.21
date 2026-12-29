Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581015;
	b=jgfYTQei1s0jswJZ3EZDyvnGKJ5wj2FossQlj//t97v81wziTn/7CYxoZKxI0Xg83BXI
	 GGKG5l+zcswIfdDWW2C27Res8/owCueOedB+UexBIi4oGRLGsmxGlJPJIw2y+Uc/CKiNJ
	 c2f7uYluxwQZPcI+GK3gwh3VKOuUWknoaQzH3oDIFpAZP2pgxWHlLEYUnFo2ScLCGHhL3
	 bfJQImJ88RfnOS6kaQl3JkWgSjKuVQYqLT/RpI+5ms2U6PX0bdveZ10ckl5dqUabAa3LD
	 S+IlX4f7Q1DFsE09quq86gATqWg38MF60k3G40BypPPMFneKXCOz4wBP2XShZaOClOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CK3n2vZbs8oxOgvUnCh6yOMXatTVcCod7RX7q7A/wYA=;
	b=oACWrr35HeI7uPy08r1aG/mYw7sY+BBI1tgqLLGhcC7C+G79Pi735zCsL6NoGT+defgl
	 IWd//o8W+AaV7l8ohtqi+UxgwUUbtWUby0chtX9/uwSW2+R09WIh/LvW15tMpRQgPk/b9
	 b/Txr9Lj5UxH0hj5cfw4NlbWdsyDvLdxq5fxazCWF0xeSmiPRrdat1QxAKAwn/tfFzpW/
	 cjp+9bRvUvquFd9IPPITkYWkzLeQ/sUy9NGAXbOOhXcBtKnm2GaqTTEriY7SQX0C9ubak
	 iK85NSBK9t9DpXI5yjLhvR2PBOo3AvE7V9hnQIZTogOSCCAnKDBhZk2EY9b4fW8T7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJ+DU5xg;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BA5606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJ+DU5xg
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f72a58aebaso2343935ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581014; x=1799185814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CK3n2vZbs8oxOgvUnCh6yOMXatTVcCod7RX7q7A/wYA=;
        b=ZJ+DU5xg4LLHrJNcHnULgBmJ+aHx/tuoERkUoHbvYEiBPvE+uuRsEx35vBwUrrUtah
         AdK6vTvfYXbHdSkImnXS3SzjqRRn6klTSayOjZGLQfkcQ0Qxor3jqOsQWG5i51W3huC8
         tIRrlZMsxrOM/ttZtF1HP5QKaOdR5unZTBdRH2XYvk1oUI6lwmQ+PfOyGZCgKba7cT3V
         1AlRhwc8km1QI32CzIdAHQ6ZnEjpl0vdhY7Sxylra8TruOeS/B2r5+WBOBGTtZ640xsa
         OiSJPFbpstjK20f1+TTqw24AJaT5p8/R42aQIs1x9QAayRZDM9y76zGoLcMbk2BJIF7v
         P8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581014; x=1799185814;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CK3n2vZbs8oxOgvUnCh6yOMXatTVcCod7RX7q7A/wYA=;
        b=oKloxhAHwptKrY4UKjDLAQ4pqJbp3dVbaxJnCb1raJBH3WjhJZZv8qx/MnjRUeDzs5
         aJuau9pF5G/64yCZCrvRu/fGslCtUNyVQy9kmXs8fuankiM30ViQzW9v7homQShnpoGO
         1CFrrkMRiEtaAMfcOfT0hVvvC7e0+WV6ukFXo2ReNt3x/747bKdjGXNDCXsIpHUqiFwC
         obf17Qe6cQ/NEB8WelVXFBn5lj8yh/jMkn8ruRCLMDUDTWg+IPYvjlzMRDOabyzkKhYZ
         07YS7KSQxnRycfhRtkN56Ppko0RHzmfGvSyWGgl2s9vJskKHE3ouckzAP0MezzsAPs2n
         7fGQ==
X-Forwarded-Encrypted: i=1; AL+hErG0bdBI0fNrD9cQJdBarjKEv6wmoND6E3de55KnKcfVQJWjlpwxDHuBLELub3J+bhRFwhYs3XkvfFDvzyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeVZSdzGCIn6QI4drFhXo8tBrrLBjCOIE04qL//SwnfTFiYVrx
	TpV80xaHNr0K1+wJXmzdQxl2wokkVn73Ss+sZx0K8p0MIvS97gWJoexov0sQncgBzmrBBg==
X-Gm-Gg: AZFdTZdAhUyYMNnDGNpK0/OI1YPUJnYj9e73AUV3v0aJI5BFcGoFJtntGA5rjW4ykcG
	dMjqr3EY3/RsalU7KbS+Srl3esPa8+lFMpCXBV6UspbppYNXmCAW9xrhh1q53vxki+v1jKKlGmw
	DctqygnwtxEoqYGmgyCNAbdrNJ3mAPA2YIZ6njBTGlPxfluWzkT28lBGt/d5pe9k/GzF3I0fLTv
	xBN4RqODPloccfvHDLfiMjDuRS3tFxpixDMZVVclkmv+IlsBoxY/4aHqHt7bYMoagh/ydOaBj8G
	TRPIGG3FG3IG9ReOSAa0sYLpVxDMwnrKeIxNCue2o3R0wSylRNZ8NS0X3iDlfNKS1YYV9krIUhA
	3Iq2rdze/Fp4IlFg7vyR6Imr5CHOMF/g8z/ZT+Fu2fnok3ev3yo5L2nP/CIRjLK4hOCLx4E+ZB5
	gqizv/8aH8ghZJ5/7A2OHj7fOm6M5dLBYIjMqL99hB3ZFKzhkFEMbsIkwD2xiSvinYSoqF2ZF2a
	LRiDwYgEsum9NxWTix2uLRjSuyIy6EKQNNbKV/zyTYBjJFfoKXecipl2ZahJM2tcnzAp0QKweOp
	WdE67XPFrIIAWHTt0U8eCqCxd0n1Xqj2OzS3RK4SnGHKrRiycy3zI9P9+0IsefedXeovMSo2dsK
	ezdYDiDpB9CGKOMf4NX0SbtArOGht+dAzv8Edy1Ry03HJg+dl0UTwLjxpUsrpqyWFx4CWyeCwQK
	JZhVmR+qHnNYdY2fk6KcaE2sBUurWavFZ5amm8Mpm7FmcykmCEMrZZThI0Dq5Bp3sJ
X-Received: by 2002:a17:902:c943:b0:2f1:7ce0:9f41 with SMTP id d9443c01a7336-2f772374c69mr193578915ad.35.1798581013742;
        Tue, 29 Dec 2026 13:50:13 -0800 (PST)
Received: from localhost.localdomain (111-242-155-113.dynamic-ip.hinet.net. [111.242.155.113])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f809ace54asm68394215ad.41.2026.12.29.13.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:50:13 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: daehojeong@google.com,
	daeho43@gmail.com,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3] f2fs: read atomic replacements through the COW inode
Date: Tue, 29 Dec 2026 21:50:03 +0000
Message-ID: <20261229215003.15880-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Starting an atomic replacement drops the page cache and resets i_size,
but keeps the original block mappings so the operation can be aborted.
After a sparse write extends the replacement, buffered reads still use
those original mappings for the skipped range and cache the old data.
Commit removes the old gap mappings, but the cached data remains visible
even after reopening the file. A subsequent partial write to the gap can
write those stale bytes back to disk.

Resolve buffered reads through the COW inode during atomic replacement,
in both f2fs_read_single_page() and f2fs_read_data_large_folio(), so
unwritten ranges are read as holes. Keep using the original inode for
the read bio and its encryption context. Once FI_ATOMIC_COMMITTED is set,
use the newly committed original mappings again.

f2fs_commit_atomic_write() sets FI_ATOMIC_COMMITTED before it removes
the old gap mappings. Hold the mapping invalidate lock while committing,
as f2fs_abort_atomic_write_locked() does, so that buffered reads cannot
map those blocks in between.

A backport to a kernel without commit d848dac0ab70 ("f2fs: support
subpage blocks in atomic writes") also needs the invalidate lock in the
abort path. Without it, a read racing with an abort can map the COW
blocks after truncate_inode_pages() and bring the aborted data back into
the page cache. After a commit, f2fs_abort_atomic_write() clears
FI_ATOMIC_COMMITTED before FI_ATOMIC_REPLACE, and a read in between can
map the emptied COW inode and cache zeroes for committed blocks.

Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
Cc: stable@kernel.org # see patch description, needs adjustments for <= 7.4
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Daeho Jeong <daehojeong@google.com>
---
v2 -> v3:
- Note what a backport needs, as asked by Daeho.
- Add Daeho's Reviewed-by.
- Rebase onto the f2fs dev branch. No code change.

v1 -> v2:
- Rebase onto the f2fs dev branch.
- Also map through the COW inode in f2fs_read_data_large_folio().
- Drop the invalidate lock from f2fs_abort_atomic_write(); the callers
  take it since "f2fs: support subpage blocks in atomic writes".

v2: https://lore.kernel.org/linux-f2fs-devel/20261120110213.68391-1-dennylin0707@gmail.com/
v1: https://lore.kernel.org/linux-f2fs-devel/20261104191621.89561-1-dennylin0707@gmail.com/

 fs/f2fs/data.c    | 14 ++++++++++++--
 fs/f2fs/segment.c |  2 ++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 404d0b08cc71..3f1f8cf5b239 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -2711,6 +2711,14 @@ static inline blk_opf_t f2fs_ra_op_flags(struct readahead_control *rac)
 	return rac ? REQ_RAHEAD : 0;
 }
 
+static struct inode *f2fs_read_map_inode(struct inode *inode)
+{
+	if (is_inode_flag_set(inode, FI_ATOMIC_REPLACE) &&
+	    !is_inode_flag_set(inode, FI_ATOMIC_COMMITTED))
+		return F2FS_I(inode)->cow_inode;
+	return inode;
+}
+
 static int f2fs_read_single_page(struct inode *inode, struct fsverity_info *vi,
 				 struct folio *folio, unsigned int nr_pages,
 				 struct f2fs_map_blocks *map,
@@ -2756,7 +2764,8 @@ static int f2fs_read_single_page(struct inode *inode, struct fsverity_info *vi,
 	map->m_lblk = block_in_file;
 	map->m_len = last_block - block_in_file;
 
-	ret = f2fs_map_blocks(inode, map, F2FS_GET_BLOCK_DEFAULT);
+	ret = f2fs_map_blocks(f2fs_read_map_inode(inode), map,
+			      F2FS_GET_BLOCK_DEFAULT);
 	if (ret)
 		goto out;
 got_it:
@@ -3551,7 +3560,8 @@ static int f2fs_read_data_large_folio(struct inode *inode,
 		map.m_lblk = index;
 		map.m_len = max_nr_blocks;
 
-		ret = f2fs_map_blocks(inode, &map, F2FS_GET_BLOCK_DEFAULT);
+		ret = f2fs_map_blocks(f2fs_read_map_inode(inode), &map,
+				      F2FS_GET_BLOCK_DEFAULT);
 		if (ret)
 			goto err_out;
 got_it:
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 6f4bdaec2470..0d43f6ec5f08 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -417,11 +417,13 @@ int f2fs_commit_atomic_write(struct inode *inode)
 		return err;
 
 	f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
+	filemap_invalidate_lock(inode->i_mapping);
 	f2fs_lock_op(sbi, &lc);
 
 	err = __f2fs_commit_atomic_write(inode);
 
 	f2fs_unlock_op(sbi, &lc);
+	filemap_invalidate_unlock(inode->i_mapping);
 	f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
 
 	return err;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.43.0

