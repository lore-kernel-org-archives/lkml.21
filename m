Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273098;
	b=BkpwnsQOI3+cnSHP8PbTZ5qhGqc6TwOz+3RXfQZuIHdDzIftJ8wKQm+Y4h8ZOTbL4TMY
	 dL1/fvjtHKpt57msZG7UjAi72eeEcBE+y2Dz/uWaB13CIqJzWP3a1cwEV93z62NuP2ncJ
	 L4DgbgiRafLxATNZTaNNDghQUmf1JRU2ZND9Z4g2jcutYJdG/cPeSVuwoIs43GISXaA98
	 3t28bltODpEuEjDCaTggf/Ifwqc5lgZdQqVFDFgP7ZiITsg/A/JdJsmJNXCIseDB9uQYC
	 yvV3o5nB2QinXTVsAtGoDSIa6N0XAPYcpeNEBEUQS00Qf6JE0Cf8azPfygTMvqenUYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/+B6HgNz8gDScQMFpFH3qRJaY7CrNb/XX7wyi/nJpcc=;
	b=z4ueJcLIR6IrR+VYPTsC141G1vCX5IDrPNIXef1BEX5hO9vOmt4YJY2BgRfU6LALjw0X
	 JCZU5y5r7kWGv+/ibcO12V1fXu9P2pk62LPH8tTbBgH87st/xD/9xPGlk2KdCgvmBIG6v
	 p6gglOuLS6bAe28bWzjkKTYQpUVbLsOiOdeDWerU/38VU9b9PSzK/4kzVTDRfwvOBCprK
	 Lo9KRiqjyfZ8qZVFl8iXJ6h5X9eumUfL5Yk1o9KJ2l/hJ0vGSTLaBUXs2VGJ+cpktmStm
	 SZuh93qpjd+9CIhzOjlGfL/aC87HX1zBU8Gh7maXvtaq/+uwg6kZxt+Dv1008uLBbDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUtRk8bb;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAA0606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUtRk8bb
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3edaso272237f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273095; x=1797877895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/+B6HgNz8gDScQMFpFH3qRJaY7CrNb/XX7wyi/nJpcc=;
        b=lUtRk8bbBTm7H3tC+p/Z9XcYcs6gRd1a9nkxUUlRZOkEycXlhZZwWamNxld/lbX7Fs
         KcrPeNlyosF9Z9xTOpuV9WcWM8wz5mFuzBt2jCLXBQeavpTdo57fCDav6YhgezErWj3C
         0mjeuQY074JK06fZZCqeUSI5Gh7lfCXXfpRYsuK8l7boEVq7cNKn63Whb5VgSN5WFMJ3
         89J0DrQGUSpv7cn9AADVvoTWefUgsRjy/C8HE+mef+5v9sIcqL7mY+yWCaAbgHEcMJL1
         PqGs8wdVUdN/ipzqFVsQU7DeFlUT2G9NfJS6C9ELN+OLrN8x+5r/ZbXSyULkh1Cs/cR0
         cyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273095; x=1797877895;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/+B6HgNz8gDScQMFpFH3qRJaY7CrNb/XX7wyi/nJpcc=;
        b=I7LmSvFRXd8tlK/TptCqgqYipei2NTNdop1uLD2REF+sZH7QZpSZgMj+ouKKKM8DeN
         RllQAjNQEgBKqk/6yWRfuAfMDofpOnG7lDxfa4yDnCiMuoE98cWFz24jJ9nOGvFsjGMZ
         2ocGRbncel49/nT+T3lfg/0bNfONK6DNtb4gLZ9UOlWXdaudziyyeWtX1mHGRuo8aUZd
         RD+VVv0UtMiqHLCTp1x4KhE4DuqmUjD8ZxgsJXb5fJSY2eJFaJsgoMwypZe8gYg4qJem
         nA3Ax0K1x81BibnMtgbyQ2aM+6jM0vuaDH6T5j/ZN44d9rDOVoK5IeQHyWvmYQHzzZUj
         STfw==
X-Forwarded-Encrypted: i=1; AL+hErEWLgCvBPUiki/Xx+Kb+fF6oPQrGoApVTGkFDs0B7Jbup6QvJecQeVHoFM+rvrmJoF52FNzpxSPNdgwn1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc0eMsb1B6sLvb1W8P+YmfGMFEPsDj9jeb5gfuC1oZUBy8rauj
	lUQPQmwrus9hhK3MRQgVB93QljHQ+iEx4M87Y97V3QJlWX0RoXwGTZn7
X-Gm-Gg: AZFdTZdE01nS6w1ptjnCwiwn6qqLUs+JEZ+h/TEtwB3EwnW/szAsZydSfhLF+Xl3Kni
	3PvWClaqAqWM1GqNfRGke+Ydp6MX1JI96gq/LBYs5w6dkDsJjgkKE33dBbsjdOuz2Pld5ObC+wk
	NX5wt4L99i8cZ3um+ObeR0XVLlVT07nftQOPowSBssFjElWy9Il6LjU9Wtc6HRA/ZE+EwXdoa6v
	oQh52BoZ+knEOh7eaou4kT886EPLnd9v/lJJWvIlqkriQyxGzmsPwFDXaGAMLKadDXhxTqwfi76
	xK7VbzLXMrOKqzpIv7Ay281d04x5JQUdOtx7RLYxsSMEWivW5H49KCRqUr1/JGzc/vXYANApJCx
	DTirKMqG9SffYW7f1/Ko76NhFMebEZaUaGcRpzC5rPkeJrBBm6s1NgpnLpzepgjgKRLFL4peVCT
	LruB8qa7N+RQgYrnWqOUs1GJkjhNidLXpgWhU+lPO8dUtCaoEsiX+Miq5d6/E/xW8uLfED2yOiM
	4DMKTIxyEYVe67/h5H5xjLvvayimnWdvDomh/cHEargbRERXRwH1+fxsOCt60gNd5BptB2rCbZS
	OlH9yh3wRxinn6RjMAoY2lHChlqSV8FewpmwxSRcl/2fbQ==
X-Received: by 2002:a05:6000:4a1d:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4e8a4ee80a8mr2321888f8f.4.1797273095143;
        Mon, 14 Dec 2026 10:31:35 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97c4sm10917642f8f.29.2026.12.14.10.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:31:34 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+fcf9c67a6e09a80570cc@syzkaller.appspotmail.com
Subject: [PATCH] buffer: use READ_ONCE()/WRITE_ONCE() for concurrent bh->b_mmb accesses
Date: Mon, 14 Dec 2026 21:31:31 +0300
Message-ID: <20261214183131.1314-1-kerem300yt@gmail.com>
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
mmb_sync(), and READ_ONCE() for the lockless/racy reads in
mmb_mark_buffer_dirty() and remove_assoc_queue().

Reported-by: syzbot+fcf9c67a6e09a80570cc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fcf9c67a6e09a80570cc
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Reproduced locally on linux-next (b9e6e5246) in QEMU/KVM (-smp 4) with
CONFIG_KCSAN=y using the syzbot C reproducer (3 rounds x 5s):
- Before fix: 24x KCSAN data-race in mmb_mark_buffer_dirty / mmb_sync
  and 1x in mmb_mark_buffer_dirty / mmb_mark_buffer_dirty.
- After fix:  0 mmb_* KCSAN data-race reports across all 3 rounds.

 fs/buffer.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/buffer.c b/fs/buffer.c
index 5b8d488a2..4eb232c08 100644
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
+	while (READ_ONCE(bh->b_mmb)) {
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
@@ -632,7 +632,7 @@ void mmb_mark_buffer_dirty(struct buffer_head *bh,
 	struct inode *inode = mmb->mapping->host;
 
 	mark_buffer_dirty(bh);
-	if (!bh->b_mmb) {
+	if (!READ_ONCE(bh->b_mmb)) {
 		spin_lock(&mmb->lock);
 		/*
 		 * For a corrupted filesystem with multiply claimed blocks this
-- 
2.53.0.windows.1

