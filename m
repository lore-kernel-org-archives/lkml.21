Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560953;
	b=EMJL6uwti30/uhJKzsmCOcS4O/pQLGAYRioN2oTTSRmV3ecOSxepAB21hKdKyYlCXCUY
	 pu6p/KQffVLPAIOUM4ZNdSWW0U55/UDUMNXgyCqGfMRJobn6vxBotmb0V6E3jh0fKS896
	 tc7+k3JxUECk0PoqkY1KFNZGioL+bvazxsXXF+c09Yrewy4FyFL0NlXZ2I+chkp7L4239
	 vmqM9i9r312bFyJEx1T7PDlbBmWZa1PlkG+kgGWmVqpTA7KRK8NTgVCQH6asd71Fd4+y0
	 C//z+EfoEmNG2rlVOlkh/rhXRnRCD25Ms+k3ghQ5IzAV3PjEpnPP4px9+HaQcwPzf9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OONATEbdWHFIiU0xg12AtaLeT+4AnmmePbDOWCvFSb8=;
	b=0pgzfvcjgyXKrEV5rfQii/9n1jUK1JonqRHx6Kbv8BhiRYCiI/KqqmXkSjJoo0DvzAJf
	 2XdEDBlIRGgSPRPs5qaeFCw4RVy7i52QM/8Kn+hSySmthz5SYTits94imob/wrg2WN7gq
	 vWmojQU3wW+a0br1roQHXGfbHroDkg8WeEY01yEvWdg9r1Tu3mXUBth6HhAm7A+xS6xhj
	 q2YrGTUhHUGBPw3pB63Jp8Yft4QV5g0qMUGOQa8RLLVbKv3AIpmCmKgfZqnMkKcjQ3S9Y
	 a+o8wBEtwlZp/tYsC26byd56qLMGXsaHLBLxoQWW7dkkdghF4Gx2Gv2GXqoshnwZvCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RwTpsXvS;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D939C606A339
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D939C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RwTpsXvS
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5452116eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796560952; x=1797165752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OONATEbdWHFIiU0xg12AtaLeT+4AnmmePbDOWCvFSb8=;
        b=RwTpsXvScrjn0mYAVQpMQEBEqjd4VYMc8Uy22cIlZ9uClC17d6aFmIdGp8u/SL60SY
         NG7hO8ncUO27DfrznKrc2VQdAKJUoOdQIe5SusqTZsq4OyYjUsPbzHnrZyXTCxOwh2JK
         j1cmGOJ0n2MrYysg4iG+0xk2Z9Teoarq0fizU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560952; x=1797165752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OONATEbdWHFIiU0xg12AtaLeT+4AnmmePbDOWCvFSb8=;
        b=BW8N/NPSX5O4DD9SpJ6vCzn6Y/2Q1hNgNV3o8/7qdnkr3Kba46n0v+XG5eztxnkb/i
         cNVpN/5FRoD080zdcWUFOBGPgImfgQO4978Zzo+VbBQApzHgXaWSqSyYndayod26qQTP
         GEd5W7X2+VpC6Ui05xhB34HMfvCTabUXJ6hGDh+KggQ2Alrac9b9XMHZ0On9F42+yV1a
         uWXpeNTFC+Mjmw9pG2SF3A7fmy5AVSqbyaQp7FZ6bD50eR81zWkbeiOOVn+FZEJIygdY
         qFYvUXeoX186pdQD0b8VkYxEHudFHvhewU4Xoie/qcohxY3oeZJqGX1FA8kWyX3P9wcN
         Y7sQ==
X-Forwarded-Encrypted: i=1; AL+hErHdCTQmT9MRpmMoNRFp3brF6d67mTHVQFfkm90TNs/gRU54UVLEFytTx6pE9Th5l7YI3hmbPKYzYYbHZd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDT+MikhIpgbWAMnyIbmYxi05hGP9fal0HhkmvcNcJAxyvwSYX
	f8s701YfdCJ5wCkg3loqD6O3z77quH1guacznqut9VphbdgApL7CySnur19idg1na5E=
X-Gm-Gg: AZFdTZdtpu+QoiRzyjcVfOpaURcYCW0U3drqF9umo3cLIUK1fZuGD6spsv3ZA+B9Iyn
	atVs7ZmiyvB+VD/PWrZ6cwvxSIQA9SRp070drnmf019R6S1oLV+7CM4PVtZioFrmgbjTzo7ej0h
	zYIYa7uoLCLs5yGdnWjTD1iBIsusv4E5rntJW+wSZtS1WDl+mOsYa0jkY+2WuftDZkLOaZ1Y9Ne
	GBAs4Ld0uAcEtaaZdIi5KhrZ0GbWW4JQasdlOk1somV3MmtZa7omtYgVah/UJdPp1h9Bk0zBGaN
	3o034629QUT70uIuXQjUByYAvtJY1E2y4FCK+yy2esO2iv2TKTREUTos3mLWaPvnm+buEoGf0ON
	dGhfGxdcQibmYs3HA8Vw8Z+sNKkD16El8U6lxhDq7TyyIjFK9OzTn7owd58LiCFmErFZrKm6rjG
	rfWNpCVKy64BRQFxo+sHicQc6qDNAcQVDgwkPHG0fIH4Cjilf7tdOBrcpVK/YIAtCwFmu+TtIOI
	UvjSgFWDZEMZeXH5aLaTYVv9cP9jg9ZdifVX/NFu71E3NkmVk6jcDZwzEGRel+Iq6UCigtOw2pg
	ergEinZuBtrrbsZqXYpxp/8JTC3SZScCZHPjrh1qYmbH24o1OF/xIvb532WOnCCfHtOuSom07FX
	JpJVTpMp9I7vxgNm9eZK8zUuoCSWpW7LOwRedZOLV8ZAQP5gn7mjKXJXEripaFGWNnClGU9dP0y
	wgGCsoXYgSZw==
X-Received: by 2002:a05:7301:2a16:b0:386:2184:42a7 with SMTP id 5a478bee46e88-387520d0570mr8503537eec.10.1796560951873;
        Sun, 06 Dec 2026 04:42:31 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm28906404eec.6.2026.12.06.04.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:42:31 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: check the inode log item's region count in recovery
Date: Sun,  6 Dec 2026 18:12:26 +0530
Message-Id: <20261206124226.1308793-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-log-inode-regions.20261206@iiitd.ac.in>
References: <xfs-log-inode-regions.20261206@iiitd.ac.in>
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

xlog_recover_inode_commit_pass2() takes the inode core from ri_buf[1]
and the data and attr fork regions from ri_buf[2] and from ri_buf[2] or
ri_buf[3], as ilf_fields says.  ri_buf[] has as many entries as
ilf_size asked for, the item may have been committed with fewer, and
ilf_size and ilf_fields are compared only by ASSERTs.  With ilf_size 3
and both a data and an attr fork flag, the attr fork is read from
ri_buf[3], one entry past the array: first by the bound that
commit 9232301894a0 ("xfs: bound inode fork length against the fork
size during log recovery") added, then, as since before git, for the
copy itself (:560, :561):

  BUG: KASAN: slab-out-of-bounds in xlog_recover_inode_commit_pass2+0xb47/0x1720
  Read of size 8 at addr ffff88804956c638 by task poc/9458
   xlog_recover_inode_commit_pass2 (fs/xfs/xfs_inode_item_recover.c:523)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
   ...
   xfs_log_mount (fs/xfs/xfs_log.c:621)
  The buggy address is located 8 bytes to the right of
   allocated 48-byte region (kmalloc-64, xlog_recover_add_to_trans())

With ilf_size 1 the core itself is read from past the array.

Before reading the buffer, check that the item has the core and one
region for each fork ilf_fields names.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-log-inode-regions.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6) and to xfs/for-next (ab1a77ab136c),
where this applies as is; KASAN, the same config and image before and
after.  A dirty log with one field changed and the record CRC
recomputed:

  before   ilf_size 3 with data and attr fork flags: KASAN at :523 in
           3 of 3 runs; ilf_size 1: at :369 and a fault, 1 of 1
  after    no report; the mount fails with EUCLEAN and the message
           added
  control  the same logs written back unchanged: both kernels recover
           and mount

This touches xlog_recover_inode_commit_pass2() as our patches "xfs:
bound logged inode fork roots and the fork offset in log recovery" and
"xfs: check the inode log item's buffer offset in recovery" do; the
three apply in any order, and the check of a logged root the first one
adds reads the ri_buf[] entry this one makes sure exists.

 fs/xfs/xfs_inode_item_recover.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/fs/xfs/xfs_inode_item_recover.c b/fs/xfs/xfs_inode_item_recover.c
index 8da95131ab55..fd86715f9ec3 100644
--- a/fs/xfs/xfs_inode_item_recover.c
+++ b/fs/xfs/xfs_inode_item_recover.c
@@ -320,6 +320,7 @@ xlog_recover_inode_commit_pass2(
 	char				*dest;
 	int				error;
 	int				attr_index;
+	int				nregions;
 	uint				fields;
 	struct xfs_log_dinode		*ldip;
 	uint				isize;
@@ -348,6 +349,25 @@ xlog_recover_inode_commit_pass2(
 	}
 	trace_xfs_log_recover_inode_recover(log, in_f);
 
+	/*
+	 * ilf_size sized the item's regions, but nothing ties it to
+	 * ilf_fields: after the format come the inode core and one region for
+	 * each fork that ilf_fields says was logged.  Make sure they are all
+	 * there before they are indexed below.
+	 */
+	nregions = 2;
+	if (in_f->ilf_fields & XFS_ILOG_DFORK)
+		nregions++;
+	if (in_f->ilf_fields & XFS_ILOG_AFORK)
+		nregions++;
+	if (XFS_IS_CORRUPT(mp, item->ri_cnt < nregions)) {
+		xfs_alert(mp,
+			  "Bad inode log item, ino %lld: %d regions, fields 0x%x need %d.",
+			  in_f->ilf_ino, item->ri_cnt, in_f->ilf_fields, nregions);
+		error = -EFSCORRUPTED;
+		goto error;
+	}
+
 	error = xfs_buf_read(mp->m_ddev_targp, in_f->ilf_blkno, in_f->ilf_len,
 			0, &bp, &xfs_inode_buf_ops);
 	if (error)
-- 
2.34.1

