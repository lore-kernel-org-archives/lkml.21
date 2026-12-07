Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652976;
	b=qqHS/ZJrQmZC0vkVNlsuuNb4XK5Q3CmNjNJS+3HoOkEdyEaG75K8FzohqcXaTm59C7Ps
	 wGDCutRV2a5DcHoU1cFpcSi3QbdT3JRv+oD2379twULsZ7KEbjsxWMoIr2mSjtsSPeBWU
	 UtkRG8vCJsqY/ci8QpJWs0yNq2Xsy9FBparRefnMbYhhTlrLqMVfK2hnoYi1aCjm8KcEo
	 ZRjGCFW7yDxrzeQ8KCIJy4vXpCJ+Z462dO3imuG0nuuO2Gh9hio/sk9PmGN7GQLqe4mJV
	 rR7kSozA7zt0xhp3ZUh9BPxRmq3H5ZVV0Xr3O4wAZ+p6WsIp72x0foF4s8NpZhBdgCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=mdup+8R6lEoDrupjOtUDR+m6NE7/qqlyx3xV0M1DI3g=;
	b=gimJgRKi4Oejf48fgQHIf9TI1jExboTUREJlmlI8VI4xoH0d0yfQdL96zTyow6f4UnFI
	 lPT612jnSmQQgIueke6HSCwIcH1U1QdDbQdR4lM55Za2Ap5PAvhOvemyJ6DW7aH/XDwoo
	 6e/lJse794V0A5VSVs0AYi1mPX5OM1Zkvd9NV4Cu3rO49lwgWWS4Eer/1GEmZmTZ2vvhB
	 t137ToCrGS0HGgPbriFftX5kcm5cINmFZEHnONPpaLt29VWngP+MTU/A1Bc6rsDfnCgVC
	 IRgBNCBcj2po7qtWOIDRjBQpa4rnv/wONhtzLO2PiyyPOHqD2AsKMWv5XTVFZQlaS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvAaU4Et;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAC4606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAC4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvAaU4Et
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ccca948203aso1647970a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652975; x=1797257775; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdup+8R6lEoDrupjOtUDR+m6NE7/qqlyx3xV0M1DI3g=;
        b=rvAaU4Et9XtQQNcTkOPQQOScVnEdxeesVb6HZ8pAU/DC37tCQJvkal+cxSoVx2bwM9
         dwVRBcUzBjPvQKpK6iNhHDc5fm8X41HNoXLeOulUAOJJsy1mIcbH1y6tNPXkYeR4e0nq
         TJP/Mx2sWVXVuBQ58MIObCJSMgsxVasjM6GQ/tJ3S/XhCkpywTo8jOEB+uVcLVbnQJUB
         JX043/GvTkzT/d8R9y53/EwJ2vjIiQvuQ1HMEyVp8ZDGmrs1acCLASdN+7xpCQwMfyuy
         QPjJ0lZX3wBjnBPiNe4g+cGdFIx/lF1uWM/X089FqciRrm59ok6fRb4iPGZCR64v9qny
         2b5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652975; x=1797257775;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdup+8R6lEoDrupjOtUDR+m6NE7/qqlyx3xV0M1DI3g=;
        b=YOYsPrWT3tMwR+u0SdTCCNldq4bc0j96XpAB9nxj/qOSGcCaabwGErTFR3KrzHxP9E
         DdgB7KIQIIGiLTR7Y1g+sd8wWAjK62s1qP8XTjYLCiro1X/a5umlwr8fxuQl2lhu78QA
         4IwZsoZoon6fTMoU1mzjB3dj1QBwxAxOa5y+hHzPU0RNaEUgHVgAIWTg1GoRbgUV0Hnj
         UhUGg8HpCDiqLrIhSx9zj2npC/aB1tX/mUkCoOYXlOQfE3ln0uCbouUVXuc5F1lbKSyg
         XBpTOGTxPHbWuFQT0JBNzGkgLF/PuglhKKXa3V3eYkCwLIz6e0YKuqhkEKXEV2K+7v0p
         USDA==
X-Forwarded-Encrypted: i=1; AL+hErFhqnQ6Wy5v4X7fS3S4f05M3ax9gO7taq2eSglQ3SNQeWKF9cnF8gxIaYLzlkPe1lTlLRUKx4bivoYX52g=@vger.kernel.org
X-Gm-Message-State: APuU4Z84DdZZ4D9ylxsz++6h+WCEhvyrXAD8fmVfG20RPiZpNbWsGLvP
	GVPFUjX+Yd7jCVC90gR5AGWIRkTYGkOWoMLKrAXrC7VY2Itt7xsHQmDU
X-Gm-Gg: AZFdTZfo7Y/KuMfz+hjWtI+RRB3OgmoNb7qM7jWTIy0Yu0uCU5DJJe0pb7XqGpn1xrq
	2G18x9L6UjR/f8yGUA7COQFION/j3Ht4lcx08/q4lj8r/pa4vHu305FPmilqb36bVNDIzkfgtki
	8gXMprineb99zj907ItO/Ix0Mbj6xe/JYgYa27tS5Rdq5fjWMYZdBk5xMdAael2drbQ3i9L1HxG
	GAV+3RvgpdQTds6qQ2Msuh+SlwJx/b/9Xqt/v/CDifom6P8HjRn5+FAlcsLQEBzDi1vEK+P+2OU
	T74KimMOslgMS0MpaAfX3vwvfMrMOqhDn+t2HzofG7bz3sGLQAtRRSzr1RFrwXJjHCdiS8JMaSi
	FaFjNgl/vYSOM2T5N1xzIDLp2sfIctTviIKrfiMt0vrfKDYv4bx0lQEXtAJVU2ykY+37kVI5PWD
	mBsFkofJbwMGYwy/URPbXX2kHJwRLbATLSD+/Vs6DcaB2xZ5VYbWviFUu6iq+yn3XLpBNRoj1Cz
	miY8Cinh/gYoqSv1b+oBmg5LgXDdszFIsbCY96XF4GJkKnmISBZQUjBE0uAbghIZHkOEKnJ1Cf4
	qJNI2hpLjRJxRqeS0aq0tKxTWf8g2xt7elcIzvQI
X-Received: by 2002:a05:6a21:a8d:b0:3e2:b17e:40e6 with SMTP id adf61e73a8af0-4155ef15739mr11257090637.4.1796652974833;
        Mon, 07 Dec 2026 06:16:14 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235c40e5sm4977587a12.16.2026.12.07.06.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:16:14 -0800 (PST)
Subject: [PATCH] dm thin: Add a presuspend_undo hook for noflush suspend
From: Alex Guo <alexguo1023@gmail.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 14:15:42 +0000
Message-ID: <179665294268.1166597.16688573948862661343@gmail.com>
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
interrupted by a signal, the core calls only
dm_table_presuspend_undo_targets() and skips postsuspend. The thin target
has no presuspend_undo hook, so requeue_mode stays set.

The device is then still live, but thin_bio_map() completes every bio with
BLK_STS_DM_REQUEUE. DMF_NOFLUSH_SUSPENDING is already cleared by then, so
the core turns the requeue into an I/O error or keeps requeueing it,
until a later noflush suspend completes.

Add a presuspend_undo hook that runs do_noflush_stop(), as the thin-pool
target in the same file does for its own presuspend state. The hook must
not test dm_noflush_suspending() because dm_queue_flush() has cleared the
flag before the undo hooks run, and requeue_mode is only ever set by the
noflush start, so clearing it unconditionally is safe.

Fixes: 738211f70a1d ("dm thin: fix noflush suspend IO queueing")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
	d67ee213fa57 dm: add presuspend_undo hook to target_type
	pool_presuspend_undo() in the same file (dm-thin.c:3652)
	raid_presuspend_undo() in dm-raid.c

 drivers/md/dm-thin.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
index 358ed77ffb2b..4d0f250611e5 100644
--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -4374,6 +4374,17 @@ static void thin_presuspend(struct dm_target *ti)
 		noflush_work(tc, do_noflush_start);
 }
 
+static void thin_presuspend_undo(struct dm_target *ti)
+{
+	struct thin_c *tc = ti->private;
+
+	/*
+	 * DMF_NOFLUSH_SUSPENDING is already cleared when this is called,
+	 * so don't test dm_noflush_suspending() here.
+	 */
+	noflush_work(tc, do_noflush_stop);
+}
+
 static void thin_postsuspend(struct dm_target *ti)
 {
 	struct thin_c *tc = ti->private;
@@ -4498,6 +4509,7 @@ static struct target_type thin_target = {
 	.end_io = thin_endio,
 	.preresume = thin_preresume,
 	.presuspend = thin_presuspend,
+	.presuspend_undo = thin_presuspend_undo,
 	.postsuspend = thin_postsuspend,
 	.status = thin_status,
 	.iterate_devices = thin_iterate_devices,
-- 
2.43.0

