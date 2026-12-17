Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497490;
	b=ov6JEV3+fKzNaAUNNj7rmdEHs7jAHC1EPlZoiUVu9Y5BYai99g+AJYFMVzaM76rDGVQr
	 z09OOrxHyCCt+0aK+BOzhjqxtbZxDR02E8fESLRjqB0IZtGSmdl2Z5kYVcht4tCDKqIu/
	 sLXCEmWDc/ibP8jtmgCX/ZLn9UssdU5xdR7QuvfMtpZBGHUxDfyFa/OBvAryGKJ49ZDY+
	 zmzckxCqkjQjkl1cWTTxWQZt9CS+PCnhTLjePFAg1hcHIdrd7TaYmnGYmmOjkwtlUEOHZ
	 8hQBRZpbLI7zRbqR3kI7m3Ph2Uz3d1VS+paPUgR3rkW9AtcUD+QkCm60gAsmHU9GJVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iJXbeT61MqncOIqSPAj5nbJsWL8qvV/mWCs8vagmpQk=;
	b=bh7fOPqTt+SOkzcGcfjVMZpU+6HZjnmfLtoX5d6Ehys0kSby6DxZS6Tf3N6MQ+cyCJwy
	 2N9myOtuV0n3vQb/KcmM99UQCcDSpr2odKUnEe5rqIuBwZOSuFs98R5X+XmTbav/SGz0F
	 0Fkj+ZTcQZ85WjYqRbDGb1U4xKM0kiLS3ypqwT0doW1QY2J8Y7XCUBxq4M0+BT+1+Eyzw
	 7NEiEX7gdOdyjfWf8NLVGs+IR46jIvzI5A+NlW2FhpgeGkSgvpiw+J9zZPnKC2Ia2giF1
	 SvOfu6UZX/DCEcjnoiMA5Rt4uBnzEaDlOJB6jkr9lnS3jmEubNKMrExmWO9cpXi4PnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfPvOKRT;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EC7606A697
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EC7606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfPvOKRT
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so3754665e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797497482; x=1798102282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJXbeT61MqncOIqSPAj5nbJsWL8qvV/mWCs8vagmpQk=;
        b=kfPvOKRTLb9L2w3MxuXMQqqsxg9lyYvvlsbtmBR90+Q2Tsa3CHpXvXXqC9umK5eSlv
         IBcCOZ9abEHCl75wwe6qLZrtOQuunEYVQFoKKlhdYF5XyA+8XVD/Ok82QxGlpLDq5Srx
         0xOfrFKqzpHA3NgaoGqgjIFKsQxFSIt1Bstc8+QdqUUJZs5EwI5jGyJKgg9Eofp0CLX5
         r5u273y6Asjbse2PgVDKx6Q2kgPHcKPMa6rIKQ1rCa/201H5PbjFT+iZ0Q8/7DHQa9fX
         eS8V6RuOq8IPle1dc5VXbj2XNTKWOHaiYNIm9gTysw4nCFcXEW1NlSi57JHQDpOCewux
         SPIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497482; x=1798102282;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJXbeT61MqncOIqSPAj5nbJsWL8qvV/mWCs8vagmpQk=;
        b=0yqnRmbh5psShq043OjLUHopEkVPcoNOsTrAUu7ReARpHr8TU0omIjfRwoWILkSvWj
         mf7WVIOnUMrjJkvD7euKlhHY52PXGEKZ42riLZHH7u3dmIMvLn5vCTJg0toiHsZexZkR
         NMvUukF6flTwUvJLLgGaAKKo6/DHV1vjHEBq5a8o0b1poI4TeZX2WgPar5a3bQhse2nJ
         OW2GwZhbqgcF3rraqI8i5dRFApJ+piaIpVEuklWoKfU4FjFl71qxuUDj4SzTOoQyqLq8
         /lkxejGdiUgrap0sMPd+xULy17CRuYq76U2VpEuibZvQyZj1YvtAh3HmJbFS9hjSKMHg
         /JZg==
X-Forwarded-Encrypted: i=1; AL+hErH4qREykQffkygba2kuMB1MSZ8rer5FkVfkLgSq+S2XAC/zdy8yESWj0MUG7MwXUFZkucL2flP96xvfTyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEddSKnIsDZ+3IYCepnyWeKlNTZyg+OuX6fICWC+fLM3cVk41qc
	SF4umqyBoQMqt7QkPql1/NHuaTvSdAQEJjuDotwplC0HaYOXBHu1n85o
X-Gm-Gg: AZFdTZdTF3TLQpcFusX4kitXTOhG1STnXKAT8hVKYQcWqcSosHVm0QIEDGEd62e/URG
	SrZj7dSI+uFPVr1xakc2q7vd+lJ3cW+4FXPU3YeHqR7y/5RKrNUG3eu6qy0jNSfa87wqgCsqhEv
	DhSppRBYIOKjTRo9kTLbMpiCcaiHWffswf3ljV4H+0JB0SZX+t3HGfWBLabAIXll7Z2AQJBAVzZ
	eA1Z3g2qOlUfI6sWOs8Gay0e6toL1dN7BPBY5YEwFhqCZXAt8u7yh/aLqu7bmUvkn8nSpa/bCLW
	A0lKX0327IL1b3XIJDKJAq++AMNeU8TmfiPCAEJk1qfFQo2uHwEKTrf65PZhck1HgL/FJM+cy0Y
	lXu8F1/cf+57w6UO6huLEzMusqblFOE91LtYz58bkw+PRzfhP52BgdZW1iKA0RmQUd1zsIznEev
	AR3xF65NzMxVwPJLZ6szvdU7NovapOMSdvTT+xXTo1WbULvpVloR7Kd2pSJvZuoR+ReSRRGoDA1
	VzvjOXpUCIbwzrbcPfK1ieL+XvjepbEVlR2HT7JIN8S3UxaOVEDqpQPc4J6HzDj92XKe/OIqsGQ
	FCsfzoD/lTPPS/1ydJi86EYMkhTPepidoIsoG0smNvB8jjEDn+UOxXKp7Aqtk1x8zls=
X-Received: by 2002:a05:600c:3f0d:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bd9e0e85d7mr18407385e9.33.1797497482034;
        Thu, 17 Dec 2026 00:51:22 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.134])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd928131b2sm108350085e9.0.2026.12.17.00.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:51:21 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+fcf9c67a6e09a80570cc@syzkaller.appspotmail.com
Subject: [PATCH v2] buffer: annotate concurrent bh->b_mmb accesses for KCSAN
Date: Thu, 17 Dec 2026 11:51:19 +0300
Message-ID: <20261217085119.317654-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

Syzbot reported a KCSAN data race on bh->b_mmb between mmb_sync()
(calling __remove_assoc_queue()) and mmb_mark_buffer_dirty():

  BUG: KCSAN: data-race in mmb_mark_buffer_dirty / mmb_sync

  write to 0xffff888105e1c350 of 8 bytes by task 3644 on cpu 0:
   __remove_assoc_queue fs/buffer.c:473 [inline]
   mmb_sync+0x14d/0x5f0 fs/buffer.c:544
   fat_file_fsync+0xa0/0x100 fs/fat/file.c:197

  read to 0xffff888105e1c350 of 8 bytes by task 3643 on cpu 1:
   mmb_mark_buffer_dirty+0x2d/0x140 fs/buffer.c:625
   fat12_ent_put+0x118/0x180 fs/fat/fatent.c:173

  value changed: 0xffff8881181c8f18 -> 0x0000000000000000

A similar race also occurs between mmb_mark_buffer_dirty()'s lockless
check of bh->b_mmb and a concurrent cmpxchg(&bh->b_mmb, NULL, mmb) from
another task calling mmb_mark_buffer_dirty().

While remove_assoc_queue() and mark_buffer_write_io_error() already use
READ_ONCE(bh->b_mmb) when reading bh->b_mmb locklessly, plain reads
remain in mmb_mark_buffer_dirty() and remove_assoc_queue(), and plain
writes remain in __remove_assoc_queue() and mmb_sync().

Use WRITE_ONCE() when updating bh->b_mmb in __remove_assoc_queue() and
mmb_sync(), READ_ONCE() for the recheck in remove_assoc_queue(), and
data_race() for the lockless boolean checks in remove_assoc_queue() and
mmb_mark_buffer_dirty() whose values are not used again.

Reported-by: syzbot+fcf9c67a6e09a80570cc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fcf9c67a6e09a80570cc
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Changes in v2:
- Use data_race() instead of READ_ONCE() for the lockless boolean checks
  in remove_assoc_queue() and mmb_mark_buffer_dirty(), as suggested by
  Jan Kara.
- Add a brief comment explaining the data_race() check in
  mmb_mark_buffer_dirty().
v1: https://lore.kernel.org/all/20261214183131.1314-1-kerem300yt@gmail.com/

Reproduced locally on linux-next (b9e6e5246) in QEMU/KVM (-smp 4) with
CONFIG_KCSAN=y using the syzbot C reproducer (3 rounds x 5s):
- Before fix: 24x KCSAN data-race in mmb_mark_buffer_dirty / mmb_sync
  and 1x in mmb_mark_buffer_dirty / mmb_mark_buffer_dirty.
- After v2:   0 mmb_* / remove_assoc_queue KCSAN data-race reports across
  all 3 rounds.

 fs/buffer.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/buffer.c b/fs/buffer.c
index 5b8d488a2..d5555e6cc 100644
--- a/fs/buffer.c
+++ b/fs/buffer.c
@@ -469,7 +469,7 @@ static void __remove_assoc_queue(struct mapping_metadata_bhs *mmb,
 	lockdep_assert_held(&mmb->lock);
 	list_del_init(&bh->b_assoc_buffers);
 	WARN_ON(!bh->b_mmb);
-	bh->b_mmb = NULL;
+	WRITE_ONCE(bh->b_mmb, NULL);
 }
 
 static void remove_assoc_queue(struct buffer_head *bh)
@@ -484,12 +484,12 @@ static void remove_assoc_queue(struct buffer_head *bh)
 	 * opportunistically acquire the lock and then recheck the bh
 	 * didn't move under us.
 	 */
-	while (bh->b_mmb) {
+	while (data_race(bh->b_mmb)) {
 		rcu_read_lock();
 		mmb = READ_ONCE(bh->b_mmb);
 		if (mmb) {
 			spin_lock(&mmb->lock);
-			if (bh->b_mmb == mmb)
+			if (READ_ONCE(bh->b_mmb) == mmb)
 				__remove_assoc_queue(mmb, bh);
 			spin_unlock(&mmb->lock);
 		}
@@ -546,7 +546,7 @@ int mmb_sync(struct mapping_metadata_bhs *mmb)
 		smp_mb();
 		if (buffer_dirty(bh) || buffer_locked(bh)) {
 			list_add(&bh->b_assoc_buffers, &tmp);
-			bh->b_mmb = mmb;
+			WRITE_ONCE(bh->b_mmb, mmb);
 			if (buffer_dirty(bh)) {
 				get_bh(bh);
 				spin_unlock(&mmb->lock);
@@ -584,7 +584,7 @@ int mmb_sync(struct mapping_metadata_bhs *mmb)
 		smp_mb();
 		if (buffer_dirty(bh)) {
 			list_add(&bh->b_assoc_buffers, &mmb->list);
-			bh->b_mmb = mmb;
+			WRITE_ONCE(bh->b_mmb, mmb);
 		}
 		spin_unlock(&mmb->lock);
 		wait_on_buffer(bh);
@@ -632,7 +632,8 @@ void mmb_mark_buffer_dirty(struct buffer_head *bh,
 	struct inode *inode = mmb->mapping->host;
 
 	mark_buffer_dirty(bh);
-	if (!bh->b_mmb) {
+	/* Lockless check; races are resolved under mmb->lock via cmpxchg(). */
+	if (!data_race(bh->b_mmb)) {
 		spin_lock(&mmb->lock);
 		/*
 		 * For a corrupted filesystem with multiply claimed blocks this
-- 
2.53.0.windows.1

