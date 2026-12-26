Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275069;
	b=jHuDrv/hcWP+LdEOkV4xhRyQtCBDs9NPAxh7KPR/VUOb1kwF8qA9Zuz8JAutaCZ3WXqC
	 ZqsyPPyq5pxfrjmMsT1hZiMnYqA5soIY+tYqAkQ7KDu4Y27JhFaGthmwDVC+ju0lz/VQL
	 qU/PEOiX9DD+O9KKdWfFlyTw2EdjChga/fk747HklZ0QcAnDyFBHqfqh28sXSbVYol9Al
	 ASmw/Uixq9V+f7QUFRAM/6YX9DHYxllT2y2rBBgVZTNJyiKh5E0kbWMfOQfJI3oKlojTN
	 x72Hg1qgkAbWeZP1R5Q+0eP8hFk98oZFEldFU3FcG4VAqDwahZMVn0Kf4bmOPgtj6qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fdSj0kR0ow4YmztEAcTu64bxIm3onrZawlg3k+Ph7Yo=;
	b=AIOwnDkPa2Hs2XUaJIx6LJ9d0K3V62hUETD1WeyjMuWCmN3ehoIlQuc3oCQzzg8OdfKX
	 6eRCr8rPvu87DUqMBhA2eFE+OS07LjPl6QVYnlV/oeNm660ltGTwHalC4ikvl1OMpNZpy
	 DEpQ9CTofHaIX82s8fiyxieGqE5vZBcVuMPyTWEsmoL6p0mS0rAOBByf2QGAzP57BQYdD
	 nLxZXoPEiA4jt5+8jKlwIx2fmtMKngN0ZMOSgvcXj4vnf4n5tIQRzfTSXJhQzgEszIvRB
	 F7p2+Rop2tdQkWInctBkwPXzmqZkc3iS3LWxqv96HoWQa6eBlH5umXbL+XilwfmvFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dvn5z2TE;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C90B606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C90B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dvn5z2TE
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3117f9b9e64so374807eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798275068; x=1798879868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fdSj0kR0ow4YmztEAcTu64bxIm3onrZawlg3k+Ph7Yo=;
        b=Dvn5z2TE3E1LgcMDpI/PMYb7bqQIP3AJpIpNMabV2VlQ5ptW9IKaYEiq+mPcH68Ksg
         4IcOsZa7m194vzsF5i+hgzNj0P1XY7f93Go5Pc3Tb+JSxTeiGN9T0ic76b3lDnniU5Mb
         of+YYuzj1gmcG12d4RSlRe/feRsuhexfV08tWbdIbDeRLx9EUPlArVtL/dKza55EOVt/
         Z8MHDFmUFXQGAzJJEX8FUf5iDhDkd/m6C4G3RSwM1qThQAlOYcR5+O98Lao6I5cXQ2ca
         KFvxtl9GFLr7P2YHXOWfTWP3CU/FlLXU2JArOUiLz5Gz8IuLkktmVUl1H/0oOkug4/wW
         +mDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275068; x=1798879868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdSj0kR0ow4YmztEAcTu64bxIm3onrZawlg3k+Ph7Yo=;
        b=GC+oEiMe3w06FHaD36ck8gis2PgZdzhipwvBwLDbMEIRybkVIoXO3SpbXr8lfHiRrJ
         /OCCbPTES6NzJKrBNKrAr0CSNhYuNLYfBuc4YxEwZIyun83X3wJmArgEjkJDiXG+eN73
         I6nctv7dIpso7hPmEyUS8S/JVPIETgsiPI7MkP/5UI5PS9pH247o6T5r/XKsHtcxTf5O
         jmnK5l5EWh6cck+sjaAfViETOOxc9jxRmJL0090LJ/GCjoFMWThM1P3BdYKjfsi0nLi6
         b6qLZ0Z1PWCZjCFbKGzjCwZWoR0/u8IS0nv8Z8bnafQzaFeG9kiaIsDgJ6DhuJfMNtOc
         qYFQ==
X-Forwarded-Encrypted: i=1; AL+hErFgmcnlNl7FMn2UK1l+yAeULXp7DC2Q+LFGhXgmEJ8IBL6qhDA0nP8M6LvPpRT11BdAU+kAuutAGYGcDTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkI9MNUDYRDgiaF7KtqVJqzym4IzEqYvu1qy0b9zGkRAk3fEky
	atnxtgxeJNRJaKA+Lktftc21Vb5qrIFMb4T9QfCrHm26h2SextEAFu0E
X-Gm-Gg: AZFdTZcVp1wyvi532QiwMXVWy9GnLiMs+jj94+RRGOINunnRCxdK8/0Aez13CwjeD5Q
	O7gED4ZeQepbutPP+nr3MSPDPkN/4v199TWWA1NY65rdL5ff/O6bMWhA1tnul1yDU5WKkJIAFzv
	iAdD6lTICMjmKjMur4Vbx7YRmNVhamfmvA3imdoFEZRxfBXwIgjVTIFqrIGSNm5PGTYPquv7zzT
	qpkgpQJaMeVsgyvijbKlpG0ON0+SzgMYYDwbFKNczKf7dRlpugDykNQPR1IBx67uHbLY5CG1Gcz
	or+nyl70v1NuAYo9fWagmHZ3sxKB7ohJgNJ6R1KAUEK3ITZZShdx9d3XvhUtRVTf4ZIr6tWsJE1
	X4CP+D+x8mCZ3Np16d6CYXVAd23nCF2D+CnSSTAYuwogHbWty8QWOxh8rhgKpWBGBEoOurxZ6+M
	/TjHEKRjZ0CujJmgy8LqddrfuQs3P5iVfAnGRHdXeWrB+aDMdRTRln8S2ouh0pjkcS4lbLZNAxZ
	qIsBo00DAAW6lHrQa6m2SAExZQcJ5ab4NeOKUld3gFZxGUSmm7kDi1jaWu3AU17SLOWcrRmzxUX
	dJWaXDWxyV4rbSKCqB8EE5XuviB8Wk82R/QSR8ajy4LjujGMmAtxwxJn2+gAHA==
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr24868936eec.2.1798275068238;
        Sat, 26 Dec 2026 00:51:08 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm83195210eec.24.2026.12.26.00.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:51:07 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: fix BUG_ON when mb_group_prealloc is set to 0 during allocation
Date: Sat, 26 Dec 2026 16:51:01 +0800
Message-ID: <20261226085102.4073327-1-flashhhhha@gmail.com>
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

ext4_mb_group_or_file() uses group preallocation only when
s_mb_group_prealloc is not 0.  ext4_mb_normalize_group_request() then
reads s_mb_group_prealloc again for the goal length.  If 0 is written to
/sys/fs/ext4/<disk>/mb_group_prealloc in between, the goal length becomes
0, ext4_mb_use_best_found() cuts the extent it found down to 0 clusters,
and the allocation ends in

  kernel BUG at fs/ext4/mballoc.c:4211!
  RIP: 0010:ext4_mb_mark_diskspace_used+0x660/0x800
  Call Trace:
   ext4_mb_new_blocks+0x922/0x48a0
   ext4_ext_map_blocks+0x1a2c/0x5240
   ext4_map_create_blocks+0xe3/0x580
   ext4_map_blocks+0xb47/0x13e0
   ext4_do_writepages+0x1e30/0x3ed0
   ext4_writepages+0x368/0x7b0
   ...

which is BUG_ON(ac->ac_b_ex.fe_len <= 0).  After that, other writers to
the file system hang.

Commit ebbe027797f6 ("ext4: use stream-alloc when mb_group_prealloc set
to zero") fixed the same crash for a value that is already 0 when the
allocation starts, but not for one that changes after the check.

Read the value once in ext4_mb_normalize_group_request() and, if it is
0, keep the goal at the length of the request, as set up by
ext4_mb_initialize_context().  Such a request is then allocated without
any extra blocks for the group.

Fixes: ebbe027797f6 ("ext4: use stream-alloc when mb_group_prealloc set to zero")
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Only root can write mb_group_prealloc, and the window is small: a single
write of 0 is unlikely to hit it (990 of them, one every 40 ms, did not),
but a tight loop writing 512 and 0 hits it in about a second.

Tested on ext4 dev aceadbccd428 in x86_64 QEMU guests with KASAN, with
8 threads writing and fsyncing small files during that loop:

 - without the patch: the BUG above on 4k, 1k and bigalloc file systems;
 - with it: no report in 40 seconds on each of them, e2fsck is clean and
   the file contents are correct.  A counter in a test build showed that
   the second read did return 0 more than 100 times;
 - with a constant 512 or 0: same kind of preallocation as before.

The ext4 KUnit tests pass.

 fs/ext4/mballoc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 81a4f45906d3..52ee96c7c7c1 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -4319,9 +4319,12 @@ static void ext4_mb_normalize_group_request(struct ext4_allocation_context *ac)
 {
 	struct super_block *sb = ac->ac_sb;
 	struct ext4_locality_group *lg = ac->ac_lg;
+	unsigned int goal = READ_ONCE(EXT4_SB(sb)->s_mb_group_prealloc);
 
 	BUG_ON(lg == NULL);
-	ac->ac_g_ex.fe_len = EXT4_SB(sb)->s_mb_group_prealloc;
+	/* it may have been set to 0 since ext4_mb_group_or_file() checked it */
+	if (goal)
+		ac->ac_g_ex.fe_len = goal;
 	mb_debug(sb, "goal %u blocks for locality group\n", ac->ac_g_ex.fe_len);
 }
 

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.43.0

