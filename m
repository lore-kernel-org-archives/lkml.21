Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114520;
	b=ztAdYKbOI2WFWqSBI0KSiI7B3xsEE7h1hT/FF6ZrvxalFLPZlRj5KF0vbRljmHZG++NQ
	 ePYcc6wz82QwZgz37OVwzpDFhcO0+DMLFILGjq/0IMqYOYvMBSzfVaJ890K3wcapDBzFf
	 1rFvRVra6anS7IXNev9bVCBD+6vkOMpzlbzzR6l4ZrQ8Zc2gFBkBG0p61mYrsW/bFzwh5
	 /izGRrkHvhxqxGjXRKbae1RxGG7UypGJbrXF7LvfHxpYKNAlzcC8Eo+sjxXLiXbnc6dVn
	 5QBGeXYfshcJtpX3xIml4WvaUA3pov31Dt+p6EXw2V6o49W2s9kqCKYTM40PHEdakZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dmr7LXtUH6IcDLr8ne3xxpOmftKO50mrJUwN890aO6s=;
	b=XORyN2SHAe6CU1YYAWSaieOtNzQwIO3OTLsCl3B6cIii4io9kF1YN60VHAmkGNqBSuy3
	 Hme0FBPK8cQKeVh+Y2l/Pebaug9aSkxx0GQ7XXhTJ+qOzgAFSdoxmstLP4r6eVYRRZHIF
	 BZyT3L00e0kccS0GYQ8ABuwBvY+5iM8btROmnGEYA9odQCULBw9vrD0ZPIZSDHCqkL3HY
	 cvP3sbpoXZKeBUjaSScgLV88/oxL9FyDfa+qFgJUN9PSN/Rm5/QxuLyrTqiMRCuQpXGze
	 ANTw03pHvz3wp5t6DY07tM/VbhWqiVczQ/SFMjqYYB0MoUn3EDZXYLH68di2fprrPvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj3MPB+e;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4639A606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4639A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj3MPB+e
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so2067642a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114519; x=1796719319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dmr7LXtUH6IcDLr8ne3xxpOmftKO50mrJUwN890aO6s=;
        b=yj3MPB+eFoMhr+G8ysLFN12rmSePrb8cHbS9ipc951zsd8HpQp2emgMmpsQJQLvWhl
         X6KgIPeTmf8JqeUybQSl4g3WItVZ53W5ODooTIdbgX7yuoAaRIKDboEK9DmeFT7QgYH0
         LY1RJY4PMmGc8zbe8mfFEgSGsXQG14VWbV51cvlOvP+x7TVG28vUjECrVnwF8pfui4dT
         ioHFgzggPd7C/OmrWCD7qTZrp/atUxqlcfFBXc3BGytRpiieRzSObnyOIvGpjBZu1q4E
         Lbo19mjOGsQErj9qfXciBrTsuqHmY+WR4XcRU0CeQXp/maC7gSWzWDtH2oE5ewvO55Ic
         raug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114519; x=1796719319;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dmr7LXtUH6IcDLr8ne3xxpOmftKO50mrJUwN890aO6s=;
        b=ZkMmHjFHMZWMg5ieMqRS4pwVFmw7M5ZLcKbs88iP8XJmeUkNawYPVAyqVXWnSXaTpG
         Op1UAX6I2YMXdBKc666AXaHb53JzRTY0f2mzuILzd8yfpXEAJC7gHzeu8t/dqgRq1rv3
         hsQboNC+k+LMz3P9TilvQ+hoTj6GA3qc6t+D9mleisL3YynNUX56RdFJTa4Rn00YPmn4
         tQAzrNOzATh8PzeC0pJYTFGLQzNcOAA/zNmuw0PbDNa2KGJbOWHpx7DQlrpygLPS/5ZY
         jBFbNVz8e/uVUaO4scVP4TB9Cd9WVax6wi3lZvxqdU07CP/WR6Y1UdFYXvsSFXlwaTmZ
         DbGg==
X-Forwarded-Encrypted: i=1; AL+hErGl8oKV2fb6uYXZQOo7FNzEO7CsQnR7fyBlUi/jqlkf7dK3Eq69ud8jiGIsfxBs171ZUb1tlA2rp7LPHhw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+neAYe/Mkgoa0aauwfAX9123sni+25+NiJ2JbjTV3F3ZPGKZcQ
	mTU7chtUj7Kt4iljU8zdo5iJ8XBS3GmaAHu+29wyt3MOY73hZadqWQXx
X-Gm-Gg: AZFdTZdfUelU83vY/19BwfxMHjP0/wUacBchHDtTEiahKdxkzzR6+3auqnOKwsmVUuM
	+r3qUgc7emS84o77mFjkvR+jou+s3ewaPoeLYqxC3t1jNNMr/RHicQ9AqZFWew51LfZ3APeUBtg
	ZJp6TTlchs4fRXoyqwRhRtv4RP5EfSbOMR48RcNQFtlz051geE8QAXVLNqGKdElZuUXEY0lWpwH
	rUPRlFKzfLb/3aRN/1tqpyxgQGWwGP+VEz/awBpJRMPyfzLcQGAVohb62RbaAxz3S0Up3zSRwkf
	fX5D/Ys6l3OuFsUrlfJ7p+8asdQ1NZy3wlZ6oCiLBGwUzSmDqynBOB/MWvSSAiAc9ikwDSVOHW/
	w+SQP31UDmpM8AHHxDgseeqkYzIEfhXCWPwWLQF8pYIaUqN8sPpdG6dtcPgLcyZH9Vl8RVhM1vV
	2aCQ3JQAxjb8GCevMwXFEp21ZP70QedqOdY4jyuPNpskLpHKXCNP5unZO8jIR35x4NPdK5dic51
	lAjg6d9j+W8ZH3RqrM7UNEkfYfDNGxNCGwg7jY44DUfWA1LDUOo+oZpPRqBJo6G9xwKsPLDN7QD
	qTT4tHnXkklKhHDJsc2l6PdAip5eDu7NU9GTB6be5xB6qg==
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr37296131a91.26.1796114519342;
        Tue, 01 Dec 2026 00:41:59 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:294a:adcf:603c:1c4d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm59369428a91.17.2026.12.01.00.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:41:58 -0800 (PST)
From: Thanh Nguyen <thanhnguyxntester@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Thanh Nguyen <thanhnguyxntester@gmail.com>,
	syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Subject: [PATCH] md: flush running sync_work in stop_sync_thread()
Date: Tue,  1 Dec 2026 03:41:49 -0500
Message-ID: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

In md_start_sync() on the not_running path, MD_RECOVERY_RUNNING is
cleared before calling mddev_unlock(mddev). After mddev_unlock()
releases reconfig_mutex, both mddev_unlock() and the remainder of
md_start_sync() continue dereferencing mddev (e.g., mddev->thread,
mddev->sb_wait, __mddev_resume(), and mddev->sysfs_action).

Meanwhile, stop_sync_thread() fails to wait for a running
mddev->sync_work in two ways:
1. If MD_RECOVERY_RUNNING is already cleared, stop_sync_thread() returns
   immediately without flushing mddev->sync_work.
2. Even when MD_RECOVERY_RUNNING is still set, it checks
   work_pending(&mddev->sync_work), which returns false once a worker
   has dequeued and started executing md_start_sync().

As a result, do_md_stop() can finish stopping and cleaning the array and
allow mddev_put() -> mddev_delayed_delete() -> mddev_free() to kfree()
mddev while md_start_sync() is still executing inside mddev_unlock(),
causing a slab-use-after-free.

Use work_busy(&mddev->sync_work) instead of work_pending(), and also
flush mddev->sync_work when MD_RECOVERY_RUNNING is already cleared so
stop_sync_thread() does not return while md_start_sync() is still
running.

Fixes: db5e653d7c9f ("md: delay choosing sync action to md_start_sync()")
Reported-by: syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=58beac388fb46ea52592
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyxntester@gmail.com>
---
 drivers/md/md.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a..81c6318d1 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5200,8 +5200,14 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 	int sync_seq = atomic_read(&mddev->sync_seq);
 
 	if (!test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)) {
-		if (!locked)
+		if (work_busy(&mddev->sync_work)) {
 			mddev_unlock(mddev);
+			flush_work(&mddev->sync_work);
+			if (locked)
+				mddev_lock_nointr(mddev);
+		} else if (!locked) {
+			mddev_unlock(mddev);
+		}
 		return;
 	}
 
@@ -5213,7 +5219,7 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 	 * never happen
 	 */
 	md_wakeup_thread_directly(&mddev->sync_thread);
-	if (work_pending(&mddev->sync_work))
+	if (work_busy(&mddev->sync_work))
 		flush_work(&mddev->sync_work);
 
 	wait_event(resync_wait,
-- 
2.56.1

