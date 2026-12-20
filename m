Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769648;
	b=ra9LPrnwFjVFFMyhW+CwR9bRsbtxj4dSihT9GDI1AZbCrd3AW3Nj4uvmn9snD4Ztfrpl
	 ADr/pvyU0KHOg/kd9mGAj2MLue8H6clzQue/2vV//O253o7tS6+m1qM/LS1bPD3XR6PGH
	 hwper3Nsv7dpzhBtaNKJ19DCwjNcWtfwew3B9mNh3sRcXfRTZPRhKiE38ZK2I+9UNgFI9
	 zv4OasP20JHcMtk8DJuyxMBuaLtbOC2XiHDSIaWilQIydWfC4y2WQZ5C6gxGwTu0Nc7aW
	 mpeNzHT2/3xT2PdKP/VfZpVnwtEHTIs+LB3S0oPzqXBeMvmR5es6hcvNqqKqebNKFIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KeSP5G2krhFCQLL/76rx/PpN17ZpJERNKdt1iaAX/oA=;
	b=YPnI3V6zIUTxqTOudNJdtNovwvBJLJ6UrVws5NBU81IEzRHv1gjCK8t82h83WKB0eqIp
	 cYLxYtU+absJ1EN8d5X0JUNnlY/kDU1aOitctYAMFQlOck+5oGdAAHISy7zjYpMdv7qTw
	 J3vnyWQOfDctHENi0hPisOIm3nJ5L4Mn/9SChAM6GdW/w5rtRer/5L39JS7SSchuVpWUO
	 lNs8+P6UF6Oo7sKWBsdhC0JLgk6oeKutrgapV4MULVoJ+0XbAmLiU+Zt5aBj1fA3qO2fM
	 gQIs6JW1qyiyjembrLdc1pnz00OuQg3rCR0K0iMj/jzch4TafnNEj+UQiP5H1IzzoFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=g8Dxspi9;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAFC606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAFC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=g8Dxspi9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so34431375e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797769646; x=1798374446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KeSP5G2krhFCQLL/76rx/PpN17ZpJERNKdt1iaAX/oA=;
        b=g8Dxspi9y/tZfF04DBG+Sn9qh1SqdzvnMj7Gqq2DRoHIzrUNCVm2Li7YXEmp6RhhxG
         J2N7a+rBUwRNVGk0oMMxXjPfRx/7mdZatmYmQ5QfDxltuUUw5XlfbPdTwWQvRmpOBiS3
         01XJjXX2AUWDEGe/YuBx4OVgmiwYUI34uiq1efOOGzmBdM5T3X+DRiZcsFxJFxZeG2GV
         GADUntszV2M0LEpC5D2ANAcK7c+ZSalnlgta9WbvP/L4tkGKfLf7p+9wIIpUwNjbtM00
         cLFUq+P00JE5n6Xn1+vAElFnV6EF2czgC31anHUbSRyb4WL32mvMPljYAjrd/tI6y0aB
         X1sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769646; x=1798374446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KeSP5G2krhFCQLL/76rx/PpN17ZpJERNKdt1iaAX/oA=;
        b=R9ns3R3yUKZM4mt80WapEOk27IrnthuAE9jz7+xWMLNSUSq1kYzFy7xc4ELfHO5qpb
         BhY9ADBPzCxhP64E68xP3t8LlED4sQ9OSSh0Y3hbtD+x6JsbzTIFlWUqH1ErhnxbzV/r
         iDfUCnKTZu/iH9Bix83345N7IfsorFtLv74qMV4NNYXT9LcjjgLkroUjFm/rFii+/mGz
         TnBhKvsVm3wKZq7A160ohQCXfusB0seg1HGP6rXnyn6U4B1jiPa6h41YT+TeLsodUWcF
         VHKoc6WIF+i6pNvC/zYZLNeel7dLkF53EbrheM7FTJb+j573vTDS2LCD3xK6764bpBCn
         jz5A==
X-Forwarded-Encrypted: i=1; AL+hErG3RA+7N311CsF26lor1kSzerWqnktW8NR8ZHC5aYqqyuGQZag3eQhWNnDk7aePQWYagQi3rMACUorWvrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHafPNOnY3SAaZe3+NFxWmZQb/V/c6Ic0SCVB3waBSgYvtHmmYg
	L92wgUhFpafhoejpGrGv/7MECgQ8QFOQfj3U+J2HS4rjFj8HYHGL86q1kqNx/Fk1xw==
X-Gm-Gg: AZFdTZdWhW876wrsJCr3aawPS4eoQvwDh/snOm4sO6zKweQIlIbnyUsawACmtKnGs0L
	62gtBbS5mLsUoRfWMbmwYPOukOsFvzPrE4+C17UCVIUayo+NlV/Ie/PxKea2o55Uw8QaIM13omC
	YYT6I3ZZhEm20UiKbY87KSc/SvWtr2BOmn2YPXnj++METpEYFcVE8/GDk8+BoBhuM/bC9X0zmRl
	QAnFshEwVxWpx/6mLw3FsitnDju3ZgMe8RJ8NX41yztDLudmmnJ2wPD7tdbUsjtzQkLYChWPMbf
	4JOw2bAvqvKwfePSisRzwZ9+Qi9wh4jzFFjoZUuwPljDpmzEgoevNUseCJ9zpGppa1zMo1Hmj9D
	tEnNEO/i1d0D9Xu64uOTwu9Dk2oeBPcFPe8XWVPwhZD+0BXuBXvnmL2u3azgHlgahRXQ/kgyS+a
	wCDZIpTKeWvXLWAR6WvM0fhp82Hox0pLV2qx8oAxOmY8aNzEQlEVAW1T083q5KU8Vo238lD7Xpn
	dlfoLszDG/hPmgX31Oso+9RW/nXAJbAmraNh/jvqfnIEcsxvE/EvOFvLBoQRTq1DqcTSubqELJF
	dlPom9pkmxgiXW1Ny0U+Gi05/+0lpKt/gszsDmk=
X-Received: by 2002:a05:600c:a317:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdb73084e5mr38226845e9.5.1797769645907;
        Sun, 20 Dec 2026 04:27:25 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm139018455e9.7.2026.12.20.04.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:27:25 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Miroslav Cimerman <mc@raidlab.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] md/raid1,raid10: check for blocked rdevs after the bitmap flush
Date: Sun, 20 Dec 2026 13:27:02 +0100
Message-ID: <20261220122702.238346-3-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220122702.238346-1-mykola@meshstor.io>
References: <20261220122702.238346-1-mykola@meshstor.io>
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

If the bitmap write fails on one rdev, the data is still written to the
others, and the write completes before the superblocks record the
failure:

  wait_blocked_rdev()               // A is not blocked yet
  flush_bio_list()
   raid1_prepare_flush_writes()     // bitmap write fails on A,
                                    // md_error() sets Blocked and Faulty
   raid1_submit_write()             // A: error, B: data is written
  // the write completes
  // power loss before the superblock update

After the restart A and B are both In_sync, and the bitmap is loaded
from A, where the bit is not set. There is no resync, and the data on A
and B differs. md-llbitmap has the same problem.

New writes already wait for a Blocked rdev. Check for it again after the
bitmap flush, and if there is one, put the bios back on
pending_bio_list. raid1d or raid10d submits them after the superblock
update. Check all rdevs, because each of them has a copy of the bitmap.

flush_bio_list() can't sleep until the update is done, because raid1d
and raid10d call it and also do the update. While freeze_array() is
waiting, submit the bios as before: its caller can hold reconfig_mutex,
which the update needs. A failure at that moment is still not covered.

Reproduced on md-7.5 in a VM with raid1 and raid10 on dm devices, with
dm-delay holding back the superblock update: the rdev in slot 0 fails,
one block is written, and all rdevs are cut off. Without this patch
mismatch_cnt is 128 after the restart, with it 0.

Suggested-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Mykola Marzhan <mykola@meshstor.io>
---
 drivers/md/raid1-10.c | 42 +++++++++++++++++++++++++++++++++++++-----
 drivers/md/raid1.c    | 31 +++++++++++++++++++++----------
 drivers/md/raid10.c   | 31 +++++++++++++++++++++----------
 3 files changed, 79 insertions(+), 25 deletions(-)

diff --git a/drivers/md/raid1-10.c b/drivers/md/raid1-10.c
index 341a9785e3f2..ec8d65a7d301 100644
--- a/drivers/md/raid1-10.c
+++ b/drivers/md/raid1-10.c
@@ -176,21 +176,53 @@ static inline void raid1_prepare_flush_writes(struct mddev *mddev)
 	mddev->bitmap_ops->unplug(mddev, current->bio_list == NULL);
 }
 
-static inline void flush_bio_list(struct mddev *mddev, struct bio *bio,
-				  wait_queue_head_t *wait)
+/* Has a member failed and the superblock does not record that yet? */
+static inline bool raid1_has_blocked_rdev(struct mddev *mddev)
 {
+	struct md_rdev *rdev;
+	bool blocked = false;
+
+	rcu_read_lock();
+	rdev_for_each_rcu(rdev, mddev) {
+		if (rdev->raid_disk >= 0 && test_bit(Blocked, &rdev->flags)) {
+			blocked = true;
+			break;
+		}
+	}
+	rcu_read_unlock();
+
+	return blocked;
+}
+
+/*
+ * Flush the bitmap, then submit the writes in @bios.
+ *
+ * A member that fails during the flush does not have the bits, and after a
+ * crash it would still be In_sync.  So if a member is blocked, leave the writes
+ * in @bios and return false.  The caller retries after the superblock update.
+ *
+ * @force: submit anyway.  The array is being frozen, and the superblock update
+ * may have to wait for that.
+ */
+static inline bool flush_bio_list(struct mddev *mddev, struct bio_list *bios,
+				  wait_queue_head_t *wait, bool force)
+{
+	struct bio *bio;
+
 	/* flush any pending bitmap writes to disk before proceeding w/ I/O */
 	raid1_prepare_flush_writes(mddev);
 	if (wq_has_sleeper(wait))
 		wake_up(wait);
 
-	while (bio) { /* submit pending writes */
-		struct bio *next = bio->bi_next;
+	if (!force && raid1_has_blocked_rdev(mddev))
+		return false;
 
+	while ((bio = bio_list_pop(bios))) { /* submit pending writes */
 		raid1_submit_write(bio);
-		bio = next;
 		cond_resched();
 	}
+
+	return true;
 }
 
 /*
diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 95f2d78e434e..de2ca8d72049 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -927,10 +927,11 @@ static void flush_pending_writes(struct r1conf *conf)
 	spin_lock_irq(&conf->device_lock);
 
 	if (conf->pending_bio_list.head) {
+		struct bio_list bios = conf->pending_bio_list;
 		struct blk_plug plug;
-		struct bio *bio;
+		bool done;
 
-		bio = bio_list_get(&conf->pending_bio_list);
+		bio_list_init(&conf->pending_bio_list);
 		spin_unlock_irq(&conf->device_lock);
 
 		/*
@@ -944,8 +945,18 @@ static void flush_pending_writes(struct r1conf *conf)
 		 */
 		__set_current_state(TASK_RUNNING);
 		blk_start_plug(&plug);
-		flush_bio_list(conf->mddev, bio, &conf->wait_barrier);
+		done = flush_bio_list(conf->mddev, &bios, &conf->wait_barrier,
+				      READ_ONCE(conf->array_frozen));
 		blk_finish_plug(&plug);
+
+		if (!done) {
+			/* a member is blocked: retry after the superblock update */
+			spin_lock_irq(&conf->device_lock);
+			bio_list_merge_head(&conf->pending_bio_list, &bios);
+			spin_unlock_irq(&conf->device_lock);
+			/* freeze_array() may have missed these writes */
+			wake_up_barrier(conf);
+		}
 	} else
 		spin_unlock_irq(&conf->device_lock);
 }
@@ -1260,21 +1271,21 @@ static void raid1_unplug(struct blk_plug_cb *cb, bool from_schedule)
 						  cb);
 	struct mddev *mddev = plug->cb.data;
 	struct r1conf *conf = mddev->private;
-	struct bio *bio;
 
-	if (from_schedule) {
+	/*
+	 * If we aren't scheduling, we can do the write-out directly.  What
+	 * has to wait for a superblock update is left to the daemon thread.
+	 */
+	if (from_schedule ||
+	    !flush_bio_list(mddev, &plug->pending, &conf->wait_barrier,
+			    READ_ONCE(conf->array_frozen))) {
 		spin_lock_irq(&conf->device_lock);
 		bio_list_merge(&conf->pending_bio_list, &plug->pending);
 		spin_unlock_irq(&conf->device_lock);
 		wake_up_barrier(conf);
 		md_wakeup_thread(mddev->thread);
-		kfree(plug);
-		return;
 	}
 
-	/* we aren't scheduling, so we can do the write-out directly. */
-	bio = bio_list_get(&plug->pending);
-	flush_bio_list(conf->mddev, bio, &conf->wait_barrier);
 	kfree(plug);
 }
 
diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 01edde931cb0..f879188e352d 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -877,10 +877,11 @@ static void flush_pending_writes(struct r10conf *conf)
 	spin_lock_irq(&conf->device_lock);
 
 	if (conf->pending_bio_list.head) {
+		struct bio_list bios = conf->pending_bio_list;
 		struct blk_plug plug;
-		struct bio *bio;
+		bool done;
 
-		bio = bio_list_get(&conf->pending_bio_list);
+		bio_list_init(&conf->pending_bio_list);
 		spin_unlock_irq(&conf->device_lock);
 
 		/*
@@ -895,8 +896,18 @@ static void flush_pending_writes(struct r10conf *conf)
 		__set_current_state(TASK_RUNNING);
 
 		blk_start_plug(&plug);
-		flush_bio_list(conf->mddev, bio, &conf->wait_barrier);
+		done = flush_bio_list(conf->mddev, &bios, &conf->wait_barrier,
+				      READ_ONCE(conf->array_freeze_pending));
 		blk_finish_plug(&plug);
+
+		if (!done) {
+			/* a member is blocked: retry after the superblock update */
+			spin_lock_irq(&conf->device_lock);
+			bio_list_merge_head(&conf->pending_bio_list, &bios);
+			spin_unlock_irq(&conf->device_lock);
+			/* freeze_array() may have missed these writes */
+			wake_up_barrier(conf);
+		}
 	} else
 		spin_unlock_irq(&conf->device_lock);
 }
@@ -1079,21 +1090,21 @@ static void raid10_unplug(struct blk_plug_cb *cb, bool from_schedule)
 	struct raid1_plug_cb *plug = container_of(cb, struct raid1_plug_cb, cb);
 	struct mddev *mddev = plug->cb.data;
 	struct r10conf *conf = mddev->private;
-	struct bio *bio;
 
-	if (from_schedule) {
+	/*
+	 * If we aren't scheduling, we can do the write-out directly.  What
+	 * has to wait for a superblock update is left to the daemon thread.
+	 */
+	if (from_schedule ||
+	    !flush_bio_list(mddev, &plug->pending, &conf->wait_barrier,
+			    READ_ONCE(conf->array_freeze_pending))) {
 		spin_lock_irq(&conf->device_lock);
 		bio_list_merge(&conf->pending_bio_list, &plug->pending);
 		spin_unlock_irq(&conf->device_lock);
 		wake_up_barrier(conf);
 		md_wakeup_thread(mddev->thread);
-		kfree(plug);
-		return;
 	}
 
-	/* we aren't scheduling, so we can do the write-out directly. */
-	bio = bio_list_get(&plug->pending);
-	flush_bio_list(mddev, bio, &conf->wait_barrier);
 	kfree(plug);
 }
 
-- 
2.53.0

