Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289365;
	b=Y1XntQ16iBplTxTd1HPzW2ib1eV2mGTUpIO5uriKjBh67q6BKhqk1pa3wek0GODg4uWQ
	 eTgH4IIw9/AbR93Vl7IXe9ZEDoTBzi19ehfYM5DJJQz0Abw3YLW10GKs7eGpbfuGgvc93
	 Zg+dBN4F8MydImCKnTL+iycXig7ESE40NmoEswQOJ3/xg+D1+eEnJ/oXp2tvtDaNuU3Ge
	 dblnqn2PXxli1qCmgRTA7zTWFe5nwyklQVppBur26SKrVd0jEYkSB/XVBVH84/9/mSgNC
	 A1MdTjShm8bTXzfU3QzEBKj4apWAYLTb4lKi1XyQaVc7JJrAMm8IJ3czilV1V5G3daA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kNmh/3Sr230uClVuXYaguMA/9SbYqF1V8eMuESylApM=;
	b=cJDlLNUOg2cVOx57g1AtImSHEJYUo3wuWO5eB2tnas9fO7sAVnub/vuL532IHiVDctWZ
	 rxTzsH7zmndmgQerPRWg0TfwbYLkxCqzhy1vSAVGXD7vIJd6aRe+RiAJ3ZL5Bx4dHqo6Q
	 IhmpJZjNLrTcuHteV5lSaA2sJTKy+Y8/VmcdKZnDRN1X3ykMCTzmbalmQjX+XLzHjs0G+
	 uDiMArSytg+sEivEPwl8cfuAS7MaMvkCiAIwEQ3iV8ogAfJq53AR4pbzZXTy2DhjPr56K
	 IlLAtS2h/Uw06UNU/d764pggG4GrGbf/GaS1GA707L4sZvbuQBPysjMwfleVRI1WoOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhengdaniel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IP3+Pmb2;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0F1606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0F1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhengdaniel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IP3+Pmb2
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so48358a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797289364; x=1797894164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNmh/3Sr230uClVuXYaguMA/9SbYqF1V8eMuESylApM=;
        b=IP3+Pmb2e++JsQKqAKhDyGNOsaJsLPtoRAoWwxMPFuZLU7TSpoCyaPb/Wl/Au37r1l
         UeD05wHLb/+M0XitLsf+CQvsy1LRi/JOA6Mc94faawl97zA72+eq2190Syd+XnRnw5Ia
         4Dy6tG4sU4XnslS3SuXxI7Z7Rqk8obVzyZwN107iVu0IuM9uQFmlgbVyqnLBEemfY6I0
         Gd64TjytC6I1avw3tHW1GEqNESA/6yiKrNMKMnTU9wjdtokR4oKxqVnKg8wKh9qDH1up
         UKbwuD1F5DsEp++dbF5DbqVHdYu/FpFuS3lqUyddtMghGSGE8ZaxI9fZ0glVrCxNEbcM
         cM7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289364; x=1797894164;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNmh/3Sr230uClVuXYaguMA/9SbYqF1V8eMuESylApM=;
        b=Z8z2VsUO9GuJcRcGOaCH4Mc5ZRR0V6b9N+0yCbs9BXUhuYCY7cMe3AtjACE8u761R0
         rjevF1kxNHiIDHT6aFdwWmQr90JuxuxjdheJ+uiFkYNug847FfFyJSpgrClLIGGjigyG
         boTOIG9CfUNIL5OuucMIRJoyjeJ211Mt7NBBBzSfPcH/g5Tr7S01K1tuofeCqPN+UXaI
         lq6keipixTALw6r1zViE/s/9ajqJfCDtfzy8qXgEp6JE1u9PU7QoSho05g61xgGpc7Zu
         jxJo71/UBto4AKm4q/GeLxvhqC7IYvbh7rn4IifaeePpSShzWEoaugM0ha77xC0yp7nq
         RrsQ==
X-Forwarded-Encrypted: i=1; AL+hErH1Sef22x2URo+ySgc9dkSveO+c4vnyyQv7MqK46J9K0gO/tzoP7ktjglLa6QK8O4gX1qAX4LXxzJthndA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Aw9DPvgZuN/1EdXp+BgKr4aovkdblGAiZl4ILWPenQSwVi2Ht
	KwRte+F6W8Wsoyf8ac6YtedO7mUqCJ7gw+QmxG4BgmgBQbp/cH0uV2acIIsMGSRCrU9910PIn72
	HLU/s6UjHp4BHWfktk92ZEVwd/Q==
X-Received: from pggo29-n1.prod.google.com ([2002:a05:6a02:829d:10b0:ce1:50cd:1de2])
 (user=zhengdaniel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:c47:20b0:423:5c29:1ab1 with SMTP id adf61e73a8af0-42708b2b21amr79559637.91.1797289363925;
 Mon, 14 Dec 2026 15:02:43 -0800 (PST)
Date: Mon, 14 Dec 2026 23:02:38 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214230238.4139665-1-zhengdaniel@google.com>
Subject: [PATCH] f2fs: fix multi-device resize div-by-zero
From: Daniel Zheng <zhengdaniel@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	Daeho Jeong <daehojeong@google.com>, Daniel Zheng <zhengdaniel@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

update_fs_metadata() updates nr_blkz of the last device with
div_u64(blks, sbi->blocks_per_blkz) whenever CONFIG_BLK_DEV_ZONED is
enabled. blocks_per_blkz is only set when a zoned device is present, so
F2FS_IOC_RESIZE_FS on a multi-device filesystem of regular block devices
divides by zero. On x86 this oopses after the shrunk superblock has
been committed:

  Oops: divide error: 0000 [#1] PREEMPT SMP NOPTI
  RIP: 0010:update_fs_metadata+0x110/0x130
  Call Trace:
   f2fs_resize_fs+0x45f/0x5b0
   f2fs_ioc_resize_fs+0x84/0xb0
   __f2fs_ioctl+0x74d/0x840

blks is also negative when shrinking, which div_u64() does not handle.

Only update nr_blkz when the last device is zoned, and divide signed.

Tested by shrinking the last (non-zoned) device of a multi-device f2fs
on an x86_64 6.12-based kernel with CONFIG_BLK_DEV_ZONED=y, which oopsed
without this fix. Build-tested on this tree for arm64 with W=1.

The fix and changelog were drafted with an AI coding assistant (Gemini)
and reviewed and tested by the submitter.

Fixes: 2e2c6e9b72ce ("f2fs: remove power-of-two limitation of zoned device")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Zheng <zhengdaniel@google.com>
---
 fs/f2fs/gc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index eaecad5e6..d2d62a188 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -2458,8 +2458,9 @@ static void update_fs_metadata(struct f2fs_sb_info *sbi, int secs)
 		FDEV(last_dev).end_blk =
 				(long long)FDEV(last_dev).end_blk + blks;
 #ifdef CONFIG_BLK_DEV_ZONED
-		FDEV(last_dev).nr_blkz = FDEV(last_dev).nr_blkz +
-					div_u64(blks, sbi->blocks_per_blkz);
+		if (bdev_is_zoned(FDEV(last_dev).bdev))
+			FDEV(last_dev).nr_blkz = FDEV(last_dev).nr_blkz +
+					div_s64(blks, sbi->blocks_per_blkz);
 #endif
 	}
 }
-- 
2.56.1.987.g2ec0ab4260-goog

