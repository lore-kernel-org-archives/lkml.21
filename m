Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559623;
	b=MSpIE2E3QIoFM82o8fZNHfNonfoX4fGLoV3RLSFtlHflhwgk79tnOw1+zlcnfdg4BXH/
	 LcSY6T3YEA6obe61KYpFjUE1LmNss+txOR1gwAg9X8aq7bO/yND5lsbrTubj7S3HQjeBu
	 ZYV8HN/MzPGrT19TpdCtP5aiZS1ZV1Pe827SjDDp82C8S5DTfcm6k3RW7sFxVX6B1/jeJ
	 Y27/j+yDFdgkt6ggQ5UT7n4YG6O/ndqCSO/zjYjtE1ioMPeACk67xnMx/HjHVqzvk5jfR
	 WSvhopl08CM3z378K5JO2/J8KbdYas6Bvz9fsdWGwxLCRyWGjUhQrHE2DWwxMATXGaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tJidGOReTvjkDMP09JH1r2n/v3RdO8gMKdc44hZFQOQ=;
	b=Hvjh2ly3e2KzF+FiVc8bOYnc71H8RRSaOsV+do/Vp4VuSLkjTe7pGGFcvyMsP2OqOulk
	 qModSZrDHlF+EBZXl8qOKrj+GLddt1CZwvMhFtB3SVDq9OGsBaipm8fjEso1kxJdp1FjP
	 8wHXOyCG2u1NpW6Frbxp/TAlEMG+FLRDcHEmzA2dk3jbcPQOFBgFDFkz46WLae965wXvo
	 bJ9SkwCVdIHAwaDhENKwqajGCZX4qblOe6dm3oRXc1lazHSJDm5nJFLSJH/IiL0/B+snx
	 3hwLN+sxmOpg/BAZcF8Gs5okppievLYQ2FPndxfNkClJI0g2ak2FwzjHGLOFjqONRZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTRS5qnz;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2159A606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2159A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTRS5qnz
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dff56e9033so355354b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559622; x=1797164422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJidGOReTvjkDMP09JH1r2n/v3RdO8gMKdc44hZFQOQ=;
        b=KTRS5qnzKv0lu84nlSZFjyGmXJLP+GvZdFluTfJ7E5I5pPDYq9n8i2+tRNyIPSJv6R
         2w86jKGCrtYLSN67hfwGt/idrfzO4JX0GugzllRDvIVATlW1Jn6merOzb7voEfA7B/EB
         mVDJGv4uSuo/k7R6GL0eLwaOLTv3QKFbp95QlqlNIjdsWg64aGsV05wju73+VMUZ3i0y
         Qgw9dRRVXBqJPConVihsxVZFKvSLZt6SDz3DKODpIuv+gXi5AVQmiNY5Etz81uwTnxwH
         swhu726XsJSmMjOVq0DnedZUcpHecj8XzmxaOHOnAbQ76VpJGVUygwt6Dlvyu3SnG6sk
         6/Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559622; x=1797164422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJidGOReTvjkDMP09JH1r2n/v3RdO8gMKdc44hZFQOQ=;
        b=u7R5QPQ3dtOks/p6YzWHF/htTBa2+Iis39wSU9PZoNB41ffrdg+/xVCaPgxxOT0TJm
         qHWSmf0v59VjeRuECjZpK5zz+cxakmv8JYLWBTzdu4/JYNlsXVt1NpPCiWMn7RmNNScN
         7fRDjiROtfHTgYbRbflsNqfyBUny8C0H0VXyTH05gqTyWodPgQtrPzbeqJ4j7tquacuP
         cxzXdE89kJwNR0pZsayk+46bvLY191jQvZ+6iwF93PPtnayfoRhzc1FuUDiG971lFxb/
         qZk3I5+4skI71P+BOaodeOiaWjsrop7/3zI8opYE+6K2rOia+QI0xndJgbWXNT3Wa0Oe
         j9Pw==
X-Forwarded-Encrypted: i=1; AL+hErG9CzxRe2J0+nnNrAZHnXEyBdtwiX+ELG3aWj3CZ6vxtMOkYWhAXFjCwxlzLcCQR+462mV9ofWs0z3JRL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uENOPfv0ayBWQJcH56QlrMXgyljPxUgLuVPeoEl39i8DEq5sUIW
	2hORmnLteLn3CgA3yU11FTzRSXklevpMAfVosCPvLf9GruZtUKKwhu2I
X-Gm-Gg: AZFdTZcjyenlgIpe/Qw53ejKcxU+Gb6ll5fn+gD70p20f2E/D6JWJ6ItF1nxJo0v0aN
	E07QtbJkFpb9Vn1I9wxBK+68W9cPvsgZTDgqIGJtHLdzipIdZ3yGdxOZkjcc6fKE14ewydj9mu/
	2i7EAEXHUbOeWSuJNXPaSWrB18lbqLNOAiAVXMA2q6TNl1RCmG0MKLcphm/yM87+DdMs2ITqzMr
	72HUIAl7+5PgtUUXWcNCNZfDeYbGeCIc8Hz9poVVg4oSaD7r9x1eGXo9YCvoLXCNVA+XxGcU4eE
	C9PFeh7n3Kz2iy4bIoXJ86DAVsq5l7v11mmsAPIjfQ0g6yjEZ/Y4MC2s/iItbm6wMIKcXkwoDy/
	PcssTDpz3hOQryeIKPQtOb4bzIS86NKDpV/dZ8Y7Su+kJcWd2NoOB5r6Quusf4Bx+zK6Umz2osI
	4IPdfgdtsAgcD0rMz3IOB036X1u4JygI0P7K/4ACn5xIuwcITZAmxV7NIUjy9IXPIfBTQ3MzMXZ
	r2CwsU9ig+0i2oDGK/eA0H/bH80mhthhBnO9GOC3Dt/r16Qzd+3i049eMDojTYcTMk9yNP9Kzgd
	lcT5y4plk3sVagoTMMcsBrFfXE1xiBD8X3u5HYyN5w==
X-Received: by 2002:a17:90b:53c3:b0:3b0:9a1b:b709 with SMTP id 98e67ed59e1d1-3b5e06de08bmr7000461a91.54.1796559622405;
        Sun, 06 Dec 2026 04:20:22 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm17950307a91.0.2026.12.06.04.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:20:21 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: drop __GFP_NOFAIL for extent buffer allocs under PF_MEMALLOC
Date: Sun,  6 Dec 2026 20:20:13 +0800
Message-ID: <20261206122013.496614-1-r772577952@gmail.com>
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

To prevent early transaction aborts under low memory, Btrfs allocates
extent buffers in btrfs_init_eb_prealloc() and inserts their folios into
the btree mapping using __GFP_NOFAIL whenever blocking allocation is
allowed, assuming the caller is not running memory reclaim:

	gfp_t gfp = nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;

Since commit d1b5c5671d01 ("btrfs: Prevent from early transaction
abort"), extent buffer allocation and page-cache attachment have passed
__GFP_NOFAIL unconditionally (now in btrfs_init_eb_prealloc() and
attach_eb_folio_to_filemap()).  However, kswapd and direct-reclaim tasks
run with PF_MEMALLOC set while shrinking dentries in shrink_dentry_list().

When dcache reclaim evicts an unlinked inode (i_nlink == 0),
btrfs_evict_inode() truncates its B-tree items, triggering copy-on-write
via btrfs_init_new_buffer() and alloc_extent_buffer().  Because
btrfs_init_new_buffer() sets supports_nowait to false, both
btrfs_init_eb_prealloc() and attach_eb_folio_to_filemap() use __GFP_NOFAIL.

A PF_MEMALLOC task cannot run direct reclaim for itself, so low free
memory sends that __GFP_NOFAIL request into __alloc_pages_slowpath(),
hitting WARN_ON_ONCE(current->flags & PF_MEMALLOC) and risking a lockup
if reserves run out.  Triggering this requires memory pressure while
reclaiming unlinked Btrfs dentries (CAP_SYS_ADMIN to mount an image).

Omit __GFP_NOFAIL in btrfs_init_eb_prealloc() and
attach_eb_folio_to_filemap() when PF_MEMALLOC is set on current->flags,
and propagate non--EEXIST errors from filemap_add_folio().  Callers
already handle -ENOMEM, and btrfs_evict_inode() stops truncation cleanly
so mount-time orphan cleanup handles the inode later.

Fixes: d1b5c5671d01 ("btrfs: Prevent from early transaction abort")
Closes: https://lore.kernel.org/lkml/CANypQFaT-R48PR04tTZRETT+QHN2T4rUD2vfg2Si5gb4_W2eCg@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/btrfs/extent_io.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c646..12918ecd331f 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -3646,6 +3646,7 @@ static int attach_eb_folio_to_filemap(struct extent_buffer *eb, int i,
 	struct address_space *mapping = fs_info->btree_inode->i_mapping;
 	const pgoff_t index = eb->start >> PAGE_SHIFT;
 	struct folio *existing_folio;
+	gfp_t gfp = GFP_NOFS;
 	int ret;
 
 	ASSERT(found_eb_ret);
@@ -3653,12 +3654,16 @@ static int attach_eb_folio_to_filemap(struct extent_buffer *eb, int i,
 	/* Caller should ensure the folio exists. */
 	ASSERT(eb->folios[i]);
 
+	if (!(current->flags & PF_MEMALLOC))
+		gfp |= __GFP_NOFAIL;
+
 retry:
 	existing_folio = NULL;
-	ret = filemap_add_folio(mapping, eb->folios[i], index + i,
-				GFP_NOFS | __GFP_NOFAIL);
+	ret = filemap_add_folio(mapping, eb->folios[i], index + i, gfp);
 	if (!ret)
 		goto finish;
+	if (ret != -EEXIST)
+		return ret;
 
 	/* ret == -EEXIST: a folio already lives at this index. */
 	existing_folio = filemap_lock_folio(mapping, index + i);
@@ -3751,9 +3756,12 @@ static int attach_eb_folio_to_filemap(struct extent_buffer *eb, int i,
 int btrfs_init_eb_prealloc(struct btrfs_fs_info *fs_info,
 			   struct btrfs_eb_prealloc *pa, bool nowait)
 {
-	gfp_t gfp = nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;
+	gfp_t gfp = nowait ? GFP_NOWAIT : GFP_NOFS;
 	int ret;
 
+	if (!nowait && !(current->flags & PF_MEMALLOC))
+		gfp |= __GFP_NOFAIL;
+
 	ASSERT(!pa->eb, "unexpected non-null eb: %p", pa->eb);
 	ASSERT(!pa->bfs, "unexpected non-null bfs: %p", pa->bfs);
 	pa->needs_prealloc = false;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

