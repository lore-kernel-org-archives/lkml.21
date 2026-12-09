Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814176;
	b=KgBuZ7eJW7KAcBBzUvj4bFNiSF8GL8PmmB00JwoCbx3NEoY4zmfSex8EouzsoYb0X04r
	 EEu3W7K5Zposq+LlGUf2hwsVVfhFSwqyfMQ1RKX/K1gXrC4WGFt9J0dZXUK9x6LN4GN2w
	 RFqAiT3ARdooXv6D8HshFmz+OUTSU6SZ2StWAaVXU3FeZiDPsh2BvEObwQvnBvelqUIiC
	 hH9q/INXUAOApYm03wSYfCFqbZHrNI5Nbiady/pplYMH7gYrrxfUb5oViHZpWLmoPUdxo
	 lX4BVo/Tm35UxeR2opTYsCmVyICnRFvEfXHvGsVlhFXrnQQUEVvMTdboPMfb+n8dRAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=zT14WVxnf3RuA9NQKvJ+faOA/ptjgZgDWBR0qNCXbHE=;
	b=txQQ3gY2tATQIyjp6zPqIfxoyMIgknccbhPIZsrueaW4f3STqwaHxt1jM4JiHR/BPWP9
	 E0buiRcvdbwDt4sJDxUbVmm0HZBXycfsvUtqPIjZ61Mlm7xJ9QctWxiw7sx8Y2IHQa30f
	 +xGXQCRfKRdEE9dGt3sGa2PCqjPdVf2ebKFiSyPlC0BPY529VEfAxMIxTYZOa3fO2qKd2
	 dwhy41n1nXjccwIX3NEcIahm6oppSUP25zdYKeU+XfYvpKGlZ8FzgMrhQvjOQZqezlNG3
	 vJ8HeeoUllBNosz0mvBGzB8qOVn5O9sOmWchij2EU70t7Z9tbQnqRP1JLOw8o0JohRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lt5NearU;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 224A5606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 224A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lt5NearU
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f046b0adc0so5807545ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814175; x=1797418975; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zT14WVxnf3RuA9NQKvJ+faOA/ptjgZgDWBR0qNCXbHE=;
        b=lt5NearUbCbI/tHN0UGOXEu9BBNA9FoSACLURVbohIBBqVAYFGt9KB2eE2aeGxZAbV
         KDd0XzktFQ8jZ+ZU7aZ+6F6HkzPKTnn97oo8A9d3QBZbE2pNQYp4EabtcdqvPRCrhiQn
         1VmhL8rD+q0V+Br26Br/yYLHOB6BKMc1W5eX3hzDSEzAjeLzcIAGI/O8OBsr2nKFkE+w
         qmAF+EDUug/M10X4ZO+GvIVn9NDsr7QQDVNdCBnln45YIUDP61YYhN5yc4N9EUxwC/kr
         jrUUdavG77dR7YbDqs4OwKshwjfGh24RdZbm+N59kMKvCUDqIlwk27SQ/jsqfZsCO/AY
         ytEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814175; x=1797418975;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zT14WVxnf3RuA9NQKvJ+faOA/ptjgZgDWBR0qNCXbHE=;
        b=SbrUm44E3YOIlXy2kw3d4VMJ5/9F3fL3CB2DKQ1Q97A/vxHtnfib7ibQ14ooUgfau6
         hqFPA8pr0EuVvpVgVVmT4XfOcJop8Lx3/vcUV40kui5P+GQco4k7N2lqzIeg06JDny4g
         BsappuEMlmqWoDxVcWe9zjdnkmTsJnXBHY6pSMo1ztWASeTar/nScaEJL2LoIuZLXOyo
         Qh7sXH0/8UnEbCT1xSzPhZ95Zq5L0grUlKpSe8TTYAX6568ta1LnjrYaulo5I4s7Q/jp
         expaUYpGCtEt39BWa2S/qsH8Vwrm5np0bL/EWLPUaKak9TfobLU6sfg7dSd3gkHHc8M8
         wLrg==
X-Forwarded-Encrypted: i=1; AL+hErHGCyrzOAlbzYgPCTYrD1Hihk1oO1jQ+Z8XpB+hsWTXlwY8rE+E08jDkL8iVkXgS1kQL0zL3CPr6DDwXoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq8aTU1jg01Y0dEAHSb0UA5dkmbehrrWvQ/H8zw9SuMHV64n6z
	JgbK1srDUI1PJAKBfNlq3hJcF+ziwrdmT8ayyw9B9mlASgDumePWqv9h
X-Gm-Gg: AZFdTZdGmMibsrpG/saFtx6fAT7VVLl8MTMFTT3Y25J+UV0djWLSZvz8TscSFkMCtmf
	UdFML1geUNMkxpSJqA5/uIsZlWclYggbDz+bVw/L4l3FtmUGzj7aX4CSXUEFwiI3gxOXT+9cEp/
	LRQ0PImsDy2JBNURHDlHHNxNDjtLhExcrrkPsqQqIWkiDQTbCv0BO9TTuzQ0XJq0kVArMyxy+Rf
	+kBY9ScwnhXaXeU9NoFP0H0OqaE394WmImKzKvbk/liLOMX8FOfGXl7tD/IUBMuO2SZDlarIDYF
	X6Dj3RpLxUDI11Ori5d0QLMh0amX51XbfgF67z2BjfaTvsasKCPspyftRDCdFk7/eZYtvnU8/OM
	xXpsE20Guv636CtVxvj6v/qokedfYBY9DsDiOjDFNttfI42YhRxD6if+TQiDQxdni4HQEr9sZaE
	NJujd97zowObR7uM7ER6l36XxXAszioXSDN7cwNJ7EQZKPwbMKCRu+h80KfH+GB9r9gZRnHC+dO
	i8QtOonJ9DjWIxheVyIIRfphZAU4RXD95quySOqFOOMeJTdsaCakC+kks+RwaM8Bjk5wxvKlwad
	uG31u0SqT5aESg0Zykqml3gyP0+MBkmyo6ZPjjTg
X-Received: by 2002:a17:903:22c2:b0:2e5:a355:56e4 with SMTP id d9443c01a7336-2f42c3f6afdmr23252155ad.11.1796814175391;
        Wed, 09 Dec 2026 03:02:55 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3ddc8fsm14470815ad.48.2026.12.09.03.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:02:54 -0800 (PST)
Subject: [PATCH v2] dm thin: Clear requeue mode when a noflush suspend is
 aborted
From: Alex Guo <alexguo1023@gmail.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 11:02:49 +0000
Message-ID: <179681416908.1708632.2074102990169050815@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

thin_presuspend() starts a noflush suspend by setting tc->requeue_mode
through do_noflush_start(). The only code that clears it is
thin_postsuspend(), which runs only when the whole suspend succeeds. If
__dm_suspend() fails after presuspend, for example when the wait is
interrupted by a signal, the core calls dm_table_presuspend_undo_targets()
and skips postsuspend. The thin target has no presuspend_undo hook, so
requeue_mode stays set.

The device is then live again, but thin_bio_map() completes every bio
with BLK_STS_DM_REQUEUE. DMF_NOFLUSH_SUSPENDING is already cleared by
then, so dm_handle_requeue() turns these bios into I/O errors, starting
with the bios that were pushed back during the aborted suspend, until a
later noflush suspend completes.

Add a presuspend_undo hook that stops the requeue mode, under the same
dm_noflush_suspending() test as thin_presuspend() and thin_postsuspend().

For this to work, __dm_suspend() must undo presuspend before it lets I/O
through again: today it calls dm_queue_flush() first, which clears
DMF_NOFLUSH_SUSPENDING and replays the pushed-back bios while the
targets are still in their presuspend state. Call
dm_table_presuspend_undo_targets() before dm_queue_flush(), in the same
order as __dm_resume(), which resumes the targets before it flushes the
queue. The existing presuspend_undo hooks (thin-pool and dm-raid) only
clear flags and resume the pool's thin devices, so they do not depend on
I/O being unblocked.

Fixes: 738211f70a1d ("dm thin: fix noflush suspend IO queueing")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Call dm_table_presuspend_undo_targets() before dm_queue_flush() in
      __dm_suspend(). With v1 the hook ran after the pushed-back bios were
      replayed, so those bios still failed with -EIO (pointed out by the
      Sashiko review of v1).
    - Only stop the requeue mode for a noflush suspend, so an aborted normal
      suspend no longer waits on the pool workqueue.
    - v1: https://lore.kernel.org/r/179665294268.1166597.16688573948862661343@gmail.com

 drivers/md/dm-thin.c | 9 +++++++++
 drivers/md/dm.c      | 9 ++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
index 358ed77ffb2b..6fb4baf0c441 100644
--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -4374,6 +4374,14 @@ static void thin_presuspend(struct dm_target *ti)
 		noflush_work(tc, do_noflush_start);
 }
 
+static void thin_presuspend_undo(struct dm_target *ti)
+{
+	struct thin_c *tc = ti->private;
+
+	if (dm_noflush_suspending(ti))
+		noflush_work(tc, do_noflush_stop);
+}
+
 static void thin_postsuspend(struct dm_target *ti)
 {
 	struct thin_c *tc = ti->private;
@@ -4498,6 +4506,7 @@ static struct target_type thin_target = {
 	.end_io = thin_endio,
 	.preresume = thin_preresume,
 	.presuspend = thin_presuspend,
+	.presuspend_undo = thin_presuspend_undo,
 	.postsuspend = thin_postsuspend,
 	.status = thin_status,
 	.iterate_devices = thin_iterate_devices,
diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index 1881d86111fb..86cbbbf2e064 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -3041,13 +3041,20 @@ static int __dm_suspend(struct mapped_device *md, struct dm_table *map,
 
 	/* were we interrupted ? */
 	if (r < 0) {
+		/*
+		 * Undo presuspend before I/O is let through again, as
+		 * __dm_resume() resumes the targets before dm_queue_flush():
+		 * targets still see DMF_NOFLUSH_SUSPENDING, and no bio reaches
+		 * a target that is still set up for the suspend.
+		 */
+		dm_table_presuspend_undo_targets(map);
+
 		dm_queue_flush(md);
 
 		if (test_and_clear_bit(DMF_QUEUE_STOPPED, &md->flags))
 			dm_start_queue(md->queue);
 
 		unlock_fs(md);
-		dm_table_presuspend_undo_targets(map);
 		/* pushback list is already flushed, so skip flush */
 	}
 
-- 
2.43.0

