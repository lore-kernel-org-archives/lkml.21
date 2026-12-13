Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177048;
	b=1Z6mZwWlmKR1ffdr+F5k9LA5oH7LcZARxaNJn9uB/FDG/XLw44G0bO6CurWgZxJvs+lb
	 hMTqwKgg+nOkztQ/L8xefK7pDZH0YVuvMhKXCVqUNQRyUNQSrMYA+1gvzLE2/EQCFaKgH
	 6ITAZdN2Y2Y+BX/8jW8xWsnagqtqdoqOY41bxiy/NuMjkrBUzAl4LBr+Qaq+Ng5u113kL
	 Cp19aqAVHY2Vz1x76PZkUdmcWWHVymvzZbVezqYeiRJdgAnMA+Y4KU9CrrcwCdLZ3Cvda
	 dOrH3X3SJ/Ss2MhrjQtRq6/dUv2xqld27FFTo7Mdz0sRDxx97sM4s5EfeR9evJ4G8mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6iz7IF4Zl1E7OJ372pi5ZU2ziogVBUk4H/Pljmz6Dyw=;
	b=xta/ESnfrW12QN2PYHWQ4SBdb4X/r1lNRmR76wQYicFg3aSwwKP5s3RjNqFmFH9mkgTg
	 sTVqNR9TDHRReCz+0tTLfcok2R/iTmaQTOK737uHoOKl+1sL27vH8LLWEeL/nFpR00Jje
	 KDmaKNMiyaLyAbkdNLJx57PmjGNsfVuShv8dGAcN2zCPbz/lp8qdv/wBSpfZ/cpR/0w5l
	 MYCe+HdsfH3SGATuayBvQrBPi/KGXiibHn3q6monsE7+IohZ/klg8/etWMe7+oz7qEWTT
	 jiKbBT7e8M83s2llAapzmVytR0/2qYTtKg3wM7GrlJJk09hzyACKB32xMiaz8/xK0JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrJp9mWK;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE15606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE15606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrJp9mWK
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so3262871c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177047; x=1797781847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6iz7IF4Zl1E7OJ372pi5ZU2ziogVBUk4H/Pljmz6Dyw=;
        b=ZrJp9mWK1rwhlacWgTuGlT2RQKVmf2OZa56afuyOrR4MXBP0d4dogsBlOGtNOuHnEe
         7Xjgd9ut9Gv0bQJpDuHf+MWm0KtjV9A57K2wr7Ha/HpOcDmSrKj0DPCCxhuOTiIE0TcI
         716wW/531BHFTq+S/1HgQSqhO/D0e6rVOsOHYpuSq+ySM5BciGsKSoSQtU6+iwWhhyRS
         7BuUeU8zJNTKf4vuMngOF9Rib+z6xjwO6V4u73HQ6gugv15CptUH8AhSreFV+7DnMFPt
         c2yJoVo6i+Vxev3PldOROFkuqXMUt9acUWCaKhW8S6+tsgV9zDz4QypXc15+4KUYPkbF
         uvLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177047; x=1797781847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6iz7IF4Zl1E7OJ372pi5ZU2ziogVBUk4H/Pljmz6Dyw=;
        b=2ed8qiOs6HQDsmkdolT7WFGTvT2xvcLywX8Z95I1a1e1CIEFEP+EbHVNBATv2EN9lj
         YzDzIQGWImntHUxeb7Q26RLDuR9GCQhnxTrDaR58SuQJeOBkyS/ftcKatuB612rzvlF0
         40kp9H1e2iFOzkMzHWNuQVq+lkVl0eTzsChBWPuI4331aUvrVNilcLnL2yPyjFVeg5/q
         9BYQ8f64HeW1PvygbrQdVTfS9WMX8Bgrc6mX2QWqu92vUiEnHlFzm77EvMAy6PigWKXt
         Dqt3rchTwSTGLY6PkfX/RuxsRVbS+B+1/n5oWYp5rwgooi81EWVtCOcN+TN24XeKGFSt
         3mIQ==
X-Forwarded-Encrypted: i=1; AL+hErGTbqATp82yN3fYk08StirnVnEcYNGe0Ksuwi+/DhxO6x3CIKs6zhLizHNJIhsQB4f4k96DJ61r2XihwIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEi//qxE29qsf0qbOgRiD5Joc8pWKYsb/6e+k7KSQ0XOD9RbWm
	Teq3kuoYkqF33enH5xfSX+eqxTno5umgvv1cMiEAaTAxIYD8tdNneyAz
X-Gm-Gg: AZFdTZcrn4UZLX6HhZSAkfBtNuCaWrZI9Y++cbUoQG2W8WcNuRrHqPyn8qayxW/1N6v
	sUFjCz0XKbgEs+vGSEfqK8LdaE4s2hVl9o/2KlBEYHKGTdzCtRFZylfACrUrf5EQNWQo2GnH5v5
	sorVc2o/kFfb5r2SwcQ0vEhygA4Ygv1F+06sO+RSy2Il7HahN12UyUEkgtC3KERzCjnDhj0xYev
	2XIa74mtzFOVa4vp4IL/ZlGohr7ZIXqza35Wd+omY6OuQRlL6cPB23NNa09Oag1GKADKZsybvZE
	Tzbf0q2k0WtqENb3PwEgSxKA1H4PUHC6sjkwtI1tCOuEjKr2cWVvueStWZjBG7EAHxvH9OVvD9Y
	Cmvytxj5QzODWPaZRu3wKCQT4QUqJdG47bAF9pPyqlUWIpjmWlkQIARjNlmSwwiSTbka4T/p8qY
	uI7IFXunMhuntHpQ04hX/JziFT7xIu7OojzkUHBSLZotK/RmuyDqw3vbiwtPQbtE1MBUt6ghBGz
	ufpJjyvJg4rZMNJPzUnRcp7eXIQd2XNb0Pa3ysh4B+5FAsU/fmQCw45M8c/p3p0JXMJX+UEAGSa
	G9RKHgnR4uHZgftLBbks+XdulYPQ3GanlEcFSIJmv3nkThGnhBvZRMEKcBteoZYKr/iqC5u4vQi
	5SQ==
X-Received: by 2002:a05:7300:1899:b0:387:4b48:637c with SMTP id 5a478bee46e88-389f6372657mr5303501eec.8.1797177047041;
        Sun, 13 Dec 2026 07:50:47 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18822834eec.22.2026.12.13.07.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:50:46 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>
Cc: linux-bcache@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] bcache: cap allocated extents to KEY_SIZE
Date: Sun, 13 Dec 2026 07:50:37 -0800
Message-ID: <20261213155036.3258809-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

bch_alloc_sectors() stores sectors in the 16-bit KEY_SIZE field but limits
the allocation only to the bucket's free space. With 32 MiB buckets, a
64 MiB O_DIRECT pwrite() to a flash-only volume allocates 65536 sectors,
truncates KEY_SIZE(k) to zero while advancing KEY_OFFSET(k) by 65536, and
passes 0 to bio_next_split(), whose ERR_PTR(-EINVAL) return is
dereferenced:

  Oops: general protection fault, probably for non-canonical address
  RIP: 0010:bch_data_insert_start (drivers/md/bcache/request.c:229)
  Call Trace:
   flash_dev_submit_bio (drivers/md/bcache/request.c:1314)
   __submit_bio (block/blk-core.c:680)
   submit_bio_noacct_nocheck (block/blk-core.c:723)
   blkdev_direct_IO (block/fops.c:275)
   blkdev_write_iter (block/fops.c:707)
   vfs_write (fs/read_write.c:575)
   ksys_pwrite64 (fs/read_write.c:774)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Cap allocations to the largest cache-block-aligned value representable by
KEY_SIZE, leaving the insertion loop to allocate the remainder as another
extent.


Fixes: ffa470327572 ("bcache: add bucket_size_hi into struct cache_sb_disk for large bucket")
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reported-by: Xiang Mei <xmei5@asu.edu>
Cc: stable@vger.kernel.org
---
 drivers/md/bcache/alloc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/md/bcache/alloc.c b/drivers/md/bcache/alloc.c
index 3ec240ec685d..6f911011b746 100644
--- a/drivers/md/bcache/alloc.c
+++ b/drivers/md/bcache/alloc.c
@@ -637,7 +637,9 @@ bool bch_alloc_sectors(struct cache_set *c,
 	for (i = 0; i < KEY_PTRS(&b->key); i++)
 		k->ptr[i] = b->key.ptr[i];
 
-	sectors = min(sectors, b->sectors_free);
+	sectors = min3(sectors, b->sectors_free,
+		       round_down((1U << KEY_SIZE_BITS) - 1,
+				  c->cache->sb.block_size));
 
 	SET_KEY_OFFSET(k, KEY_OFFSET(k) + sectors);
 	SET_KEY_SIZE(k, sectors);

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
-- 
2.56.1

