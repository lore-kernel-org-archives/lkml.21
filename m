Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803677;
	b=f9Q7qLNUVrT5g/TqMOK6v47XKwt5pnMO3Yh0p4lbuNAN9y7RDESIbuS75IfIQhSlK9Jc
	 5fSv/o90bj8k5w7WHTbUKlC9zOhES3FKxhyT8i1YBDIYaY8pnKRSgDJQCaF24GqRWamky
	 67CnuLNMMlBxdoZLXc6TviSNAdEtLnobBkglcUCWTykl6GFFeWiKIBJS65BOa/5onfpiq
	 pP/W6a7o7hF6Wquamnm2l/ZZbA4fAeDFwSUbOL/08H75iiIw2CdSdiW3ELeZAf+I+taro
	 4yay4ID/MvNa8NV2IV83kavPX3HUW/79zPXggowopk/ZUOZNcU/LGCp9Rz0qZ2F8Ucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l9ro/RBUGyBeE77vE/O+J0HeH5mWTwgsU4z1YlLqgxg=;
	b=ODVMZozAfGpcIaBHlg1zU8JlvQ4gTzNDZJ2AOZ04VfOSjobnUazD3/leWV1xgMZ8RZCP
	 57L2OrC1HNTHOXtpgJ8mjMuAzqcwCSlw0R0JAYXXK+FgdPrEZ5/EVXLOdTDmVVxIOpjIH
	 CyomThcSIeiv/q/V268XXwG6t6a/I1IxrrWjF+TL9JGgKWNbNyfqHbhg6sdxZqIiuvlQ2
	 O4Gg+T3dqi9P/tmEwN2BJNcGCRGuSjNA1BpvtmHxlNWnkltnSNPvmtyiM7U/gwROHUnzo
	 a57evgC0hB1WCAyDbXERtCgPG5ivpoD24W9xtJ5AkfjUDoGSHskx3E+oA688djHNOVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvkLci1d;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F24606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 11:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F24606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvkLci1d
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso35392635e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 03:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803675; x=1799408475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l9ro/RBUGyBeE77vE/O+J0HeH5mWTwgsU4z1YlLqgxg=;
        b=DvkLci1duSDeMlw/fHTW/6HUd5TKdF4J6DTudNL0x0tzmzbHA9VPiqt84Q8HHa5xyT
         +mRDoy8fKJm+dE2BrcZpa+rZGvwgrySNbXwt7Lxp8wFpUI6XXrQYOu8LRVfnIOinkq4V
         x4XrPXgrDif7SJ3fchAcWUn9JBQu49cNyO9bCABVLRcBsI4nQZRcjMoEcVMC8xE2IB7E
         pugMiTYkGsSJwmjsOYaLmod6zObSQF0MNrsLAh/q1AXpJmCl3K7ZEwQKhPgjA2tzJK+0
         fj+jtXNqHvwiOmj+q4w/94NuS89ItJT33au6hpLkijipwELdFB07SfQSpW5HE2P0cUG5
         pO5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803675; x=1799408475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l9ro/RBUGyBeE77vE/O+J0HeH5mWTwgsU4z1YlLqgxg=;
        b=fED8QQrWLb8dXUQSqBGn3qjEpHzDxv/Aju1JlkvwqT/YIrNP4mtO/YNQSeNaDfj617
         XnXFnmRB+8PGrYBkyXofH+pqPLJUJVLHQabiYRBTKAXgbbDDWZ+XVLvxXdJ2/ii18Tap
         EERf58uT34Dje7jFkHywzgxc5KBwyg8nYHfEsP7Yj5OzRHyGL/ar03xtvr30jL3jbhg6
         7lmk9rAzJy7hknsTUVD41iiJT6mGbiKTwhFooUStvFLadSGXhAB8BejMKQ9xdas4ag92
         Flr9VVrI6giq6R1MRrQE4OpuY79i+HOPC0ksIl7qAmQPmz1pQNT2UzsvHiaWXqYjTwcl
         xo/Q==
X-Forwarded-Encrypted: i=1; AL+hErGqUtQfSLSvT5zOh78bvkXyHV+uZGUMXGFRYs1Yo7hOYJA3n8I0vpa3a0b0asK9rjH2prGqFnDQudVqSa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF+de2nT3B6+nPghkMSkhgJC0IL+lk9G5YKZ8suj+lRI43JCwx
	2B1AU3rqHrr6j8Rhm/2gw5B1aA22NXxYrEHG23AgfeNTpaAHfIZUKOK/
X-Gm-Gg: AZFdTZdIQxezUxDfc0ipJTZpAXTzY5dgLok1WCKmR5n9hToi4HK4ce0YPTVVP5vnxpy
	+jLgR+ThsoOIGbxrTUhu/ES2bqWKcVVAksrEGO5+5r0u1jl1rclOqOl9hDVsz85Dxsrl2tq/Hdf
	KewwufwhQloo1AR+gIN6TAtoUlQEmWZhgyfjP/zW3Ia33jVLw+l5S3EzzGiOZ042aKa86Nr9XcR
	fVasHd1H1k4kfRyzS2dortON80fweb/oi6kzwBpCHRTWULeZYoRoqNPHyLnsXaJKFNw6MiSHvHv
	kTvFhHdC69okMs9BZN30g8RnsTqWLGD58By68k32KMjY24X+0hEGvhHeJsf42ibz0z4XnwIWBuW
	jD+Gk6M9tzrlTxLd4fyKxJiuG5Kuur9nn+T6Amna+uXq40N/bbvZkxVYPz9s6AEGMQHRF6mnA2d
	9a54gDKzfCBk0eOSkMtiXsCSjZ4TnqCcTWjXiyE8a8pVCz9vnZ0KOoUa5mNZbepjEdTECxKITL/
	pRL26pAm6TJEPnkhYKehCPfvgxwgDarVtgET889Ur96yA9mq27CQfU+c4+RpPZ/TgenHnXCLle9
	RVTmSaIk1buaF5etpjUfeh81zjTSL5gcavBC
X-Received: by 2002:a05:600c:1381:b0:4bf:3357:2eef with SMTP id 5b1f17b1804b1-4bf335730e7mr256025965e9.33.1798803675206;
        Fri, 01 Jan 2027 03:41:15 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1198588255e9.3.2027.01.01.03.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:41:14 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] f2fs: punch holes that start at or beyond i_size
Date: Fri,  1 Jan 2027 13:41:10 +0200
Message-ID: <20270101114111.455182-3-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101114111.455182-1-karimjobeily@gmail.com>
References: <20270101114111.455182-1-karimjobeily@gmail.com>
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

fallocate(FALLOC_FL_KEEP_SIZE) preallocates blocks beyond i_size, and
punching a hole is a way to give them back.  f2fs_fallocate() returns
without doing anything when the hole starts at or beyond i_size, so
the blocks stay allocated:

  # xfs_io -f -c "pwrite -q 0 4096" -c "falloc -k 0 64k" -c fsync /mnt/f
  # stat -c "%s bytes, %b sectors" /mnt/f
  4096 bytes, 128 sectors
  # xfs_io -c "fpunch 4096 61440" -c fsync /mnt/f
  # stat -c "%s bytes, %b sectors" /mnt/f
  4096 bytes, 128 sectors

XFS, btrfs and tmpfs free the blocks.  ext4 has the same early return;
a fix for it [1] and a generic test [2] are under review, and that
test fails on f2fs for the same reason.

Remove the early return, which commit 14cecc5cd6ed ("f2fs: skip
punching hole in special condition") added.  The first block of the
hole can now lie beyond i_size too, and punch_fill_zero() skips it.
An inode with inline data has no block beyond i_size, so return early
for it as before, instead of converting it for nothing.

With this, the second stat above shows 8 sectors.

An AI coding assistant (Claude) was used to find this and to write this
patch and its description.

[1] https://lore.kernel.org/r/20261213152842.56121-3-dingf3ng@gmail.com
[2] https://lore.kernel.org/r/20261212075112.90119-1-dingf3ng@gmail.com

Fixes: 14cecc5cd6ed ("f2fs: skip punching hole in special condition")
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
 fs/f2fs/file.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 23a77ddf2..79925501c 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1538,6 +1538,10 @@ static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 	loff_t off_start, off_end;
 	int ret;
 
+	/* an inode with inline data has no blocks to free beyond i_size */
+	if (offset >= i_size_read(inode) && f2fs_has_inline_data(inode))
+		return 0;
+
 	ret = f2fs_convert_inline_inode(inode);
 	if (ret)
 		return ret;
@@ -2393,9 +2397,6 @@ static long f2fs_fallocate(struct file *file, int mode,
 	inode_dio_wait(inode);
 
 	if (mode & FALLOC_FL_PUNCH_HOLE) {
-		if (offset >= inode->i_size)
-			goto out;
-
 		ret = f2fs_punch_hole(inode, offset, len);
 	} else if (mode & FALLOC_FL_COLLAPSE_RANGE) {
 		ret = f2fs_collapse_range(inode, offset, len);
-- 
2.43.0

