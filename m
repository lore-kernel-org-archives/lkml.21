Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363903;
	b=4u6nu1WjQZzq2pvxf5BjQsAwsIEm4/lutWa9efpw94qrkuegiBgrtnNugoolQy27bhzh
	 mC/ZTEdVj1YuLrdWnUpGC+kB7EBQh0lPNOx3GVCnUHx0YpcxZg3OpvdZDyvUZPqXiuMHF
	 4NqyqLwZfb00cV9ngI+ELDBF/XJDrRakxTvLIEjiYJaXxHjufAWvwC+MoFxOWzHC1k8JF
	 HgK2vNUfWHZQrgPCyLZzrexRBVYOQJbdHi6dKh7iJpG04yoWgvlkbWQDyDpa1+MOu8CwH
	 tNRYmKutX77Idn2ISG4yUr6qBhPB0JuzCs0fCF2fuvZSzH26xYyFoVRj1TnMYEeXdoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V6dDENrhOdh+KYP32XAJNKAbn3892wDHiuod+cqVjrw=;
	b=WXQPfh+hL+bt4IilFn7hX25LfurmUD7pv/wc5+IXhUEB7tzxWwnJGb8uFR9UjiHQGVuF
	 X5sICeiUKz7O0ge3zE6AjFWftqE5tAsWI9Zb0w8LQEnME2DQkXAV+wYR/U1achuJVFsVm
	 /O+/FO4Q5Lb0TijilmKq0wFgxUdsTgBTwLCW6difZT0jtlfHQpIsd60B0fpBBUglSQ+1b
	 7P6JoP0uEyINdRWwTI0PXPYW7PECVTRM8g+K+Uu6uHsJr7cx8TIw5f6OyEFNrDaCZtJrb
	 Lr5FjqgnOs1LVwaE0b9I5qeapKXqsZfEJ4uytSsl5nGXXtVv4SLmgh01sbfvGCa+sYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFRf3ceg;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA05606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFRf3ceg
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2f59de176so3154171b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798363903; x=1798968703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6dDENrhOdh+KYP32XAJNKAbn3892wDHiuod+cqVjrw=;
        b=JFRf3cegtM/qYx28TaUZ200+iZmZ2X0NHG539wod1kNw/rS6CTxUKiEYuCRCBdAs0c
         k3gAeyeZmQlcuQFnOPbaW1wkOob6uiVEqtUQdskFtCuhwcesHreWtI0OjsaWVwwVDH2s
         TD4uRnmZ7qrUjgAQxK7nOSU7jhsSVVT78UI6xZMbdcjBaCcpf/r61eTi0Oe5Xa2SW8P4
         nZKpgp4IEkywKTcCvaJrAeGbt8soSPzDoUnB4DoKwN9dzCF0Rjn24aHQM+SSlD0tY6Wl
         BSNC1cbgWQaTBTLgqftmI2/D6405SLl/+BdaaAqC+rqbdKGqIXUQeNihokFwXVn3crCP
         rh/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363903; x=1798968703;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V6dDENrhOdh+KYP32XAJNKAbn3892wDHiuod+cqVjrw=;
        b=NUaMNNAWnfnL4ezaWvczpBPULuaGg5YQ6MiqF8mFcsRdxLYNvQ4I5v3dNAKK/VnSPO
         598Sj2ffOQydDBnb1wSb5akLgoPxU0PZEGufOlbry9oHzGMLQkNirNUSxBU6Q+xmNcsv
         SO+guOWYgSbDD0t/ibAR1fBzC58wL16S84+zhPKZt8/gBZMFDf2WP8ABVVSC7hbEode/
         T5DOT5s2q8AXEmkx758J4njw4BPwL4JzgJMo2FUfKooulKwSewErUSWBzgehHI/c5yk+
         ZfSubhovS/MB5PZV+B5UZ4n7sHXIx/4IAeO+rbOmJ76k+DAOG18C3VgcId3HDwdUEx1H
         SzOg==
X-Forwarded-Encrypted: i=1; AL+hErFz9D+R5FzBGuKyXB3bD1XdJ1o097EivhAIMG8g1zZ59KCDYZdsPZQkwiIyz1mZdus5IWOJOQ+sTYhDaFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKF+D3lyWFlbX4jQZ5OC2o4yyrQrI56GU0Jd3vStHJqiPNLIVr
	/o8FKS1xvyqkHZLQ33c3au3uJXG6PkT6d4A5fXbcyoHcTug4DPhbVqjwRxW877N8pSEi8Q==
X-Gm-Gg: AZFdTZc1HU6xwEVmDLzA6T44AsL8selNCh5s6eIGfRl/UQjCf76wmw/L76d/b+zGjq7
	oruy7XS5fNi04MJABoFc2NDpseA6rUYwlsMtEnxPKsmLSRhu8GdyYeCa0KnUZ2/PWrurhr+UJaj
	bg/XWOKeIBxdsjmHu9kcrxKl+r+UWPz5ClwT2zWBQaQfWxwkn7CjTZkTaWPMdvHYd8Nqa3h5w8c
	c327vA4HgNIg9Ano3BAkRypZKj/BjaCwkJ6ZTu6JsPEdiH1k5HcCooTjL0h90JN+7iDtjramSe/
	y6qngkAsV9pydZtK6Rrrr40YMdg1UotgD0BipQdiO01j6NPnGV/dcM/rrWe2vN/WcTJDgBsfRR9
	xkVkRIdLTQIliGqmXhVkH10JV/LUtyDNIpJwsX7QszYrGoZsjbCd5w8+V/tGI0E1qijqKAd65NY
	7xDkPFPPbm1qbbn7k5QCIgcboCfJXBwQQmhjCzGkSQaLx9sX093L7aNixj5fAIy/UNoaSpmVFWv
	T8ajwrBtyEUCIbxpwbE5panSs2wHH12GCBsGG4CKi0X1Z+Eo3t5hbizhRr0PRVHm9foXuFrE9kL
	QQGFe4dPooc6DjNOCiBeR/cp4kdYSTT9xT8wbMzV0G57VBQ6sdXhGjBMnA==
X-Received: by 2002:a05:6a00:9095:b0:8f2:2cad:1d10 with SMTP id d2e1a72fcca58-8f274dd335emr14316983b3a.14.1798363902890;
        Sun, 27 Dec 2026 01:31:42 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm17800658b3a.18.2026.12.27.01.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:31:42 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, syzbot+026667137bdee0b9e030@syzkaller.appspotmail.com
Subject: [PATCH] f2fs: initialize io_sleep_time when current->delays is NULL
Date: Sun, 27 Dec 2026 17:31:24 +0800
Message-ID: <179836388405.35864.16810262343044717981@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs
rwsemphore") added get_lock_elapsed_time(), which records ts->io_sleep_time
under CONFIG_TASK_DELAY_ACCT only when current->delays is non-NULL.

When task delay accounting is disabled (the default, when delayacct is not
passed on the kernel command line and kernel.task_delayacct is 0),
delayacct_tsk_init() leaves current->delays NULL. As a result,
get_lock_elapsed_time() leaves io_sleep_time uninitialized for both lc->ts
(declared on the stack in callers such as __f2fs_build_free_nids()) and the
stack-local tts in trace_lock_elapsed_time_end().

When the f2fs:f2fs_lock_elapsed_time tracepoint is enabled and a lock hold
exceeds sbi->max_lock_elapsed_time, trace_lock_elapsed_time_end() computes
io_sleep_time (and potentially other_time) from those uninitialized values
and passes them to trace_f2fs_lock_elapsed_time(), causing bogus trace
output and triggering a KMSAN uninit-value report.

Zero ts->io_sleep_time when current->delays is NULL.

Fixes: 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs rwsemphore")
Reported-by: syzbot+026667137bdee0b9e030@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/35e9d2ab-ed29-4b49-80e6-09ad44fb25c8@mail.kernel.org/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KMSAN uninit-value report and corrupted trace output in
QEMU x86_64 using the syzbot C reproducer, writing the fix and changelog,
and verifying the patch before and after the change.

 fs/f2fs/checkpoint.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index 5c5b45d3c..de80e9b40 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -36,6 +36,8 @@ static inline void get_lock_elapsed_time(struct f2fs_time_stat *ts)
 #ifdef CONFIG_TASK_DELAY_ACCT
 	if (current->delays)
 		ts->io_sleep_time = current->delays->blkio_delay;
+	else
+		ts->io_sleep_time = 0;
 #endif
 }
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

