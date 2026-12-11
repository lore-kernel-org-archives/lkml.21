Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981758;
	b=A7opoKUZZKjRwYSHfZSITQ+C9N5R+sQsajM+tsOBjR4hVf/oDBfpQnTTR2HNWQE4ULqm
	 CmysM05CWZ2StKJ3fUcjRNUSdPJDbWVimKi1SbQbMzbH8pWO1gykTu8uYVyYZHOFv+yE9
	 rl4Q12EI6gdz2iWE/QC85uYDG2kr86aRqJfXCyyU0ci+ct8DQMHf7bOPIMkFDrm1F4+Ae
	 GkEw0lZ0ItMGDmBhWEIakSXYl3xNOiQDQ7HgjGwKBBTewUv16EzpPagvwOjoP9kQ4xQbW
	 vMsKNODnEmG5vDhJfWeJLq8r7JZsaGndBEbfZAuDso3O7QJgRzOgAnQUHAxFMgKBEAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+/v67tzG8TfD2t1mPI9dJZX0J6fdJNr7EYP5zu2/nno=;
	b=tl7D3R9T0NgIkGBm8HIDBn/QcjAA8DEEQ/r4TPeNzbAH6GZ5ZzP0DHLd8J3dWnEdUxVY
	 kjmJwAGzMlLKdez+kbQ2MZZF16uhl8cNa0HPABzVvQltsfdR2F2oQZ42QibAkhaPQ8UTb
	 bC+b+YxEtOb9NZT3XCsqcNyodKXBV8q1lXhNnm7zV5E83kLf2sksHSJuT2LU/RQUSQd7n
	 /PQZRhdy/e94qNaBnPWMxSnIADw7ddaBrdffB5tagb8bcpElx7lsmdAx3BpgUK6q54IrG
	 GM/C3Cs6rmd0E0ut6srEqYezMTOnb1nMaoeCBxR97zQpmh0jeB4O3mIs+la8igWnsgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lH3WIINd;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C067A606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C067A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lH3WIINd
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so3413365e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981756; x=1797586556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/v67tzG8TfD2t1mPI9dJZX0J6fdJNr7EYP5zu2/nno=;
        b=lH3WIINdhAApzi2JO/zBkATu5lvCDlGx6h+NmwjOLoq7sTFCCnJtzQLw65SQZCoYWE
         6h8X/FYYdMWODSYkKnD4LPIkNUFGqpqsCejsu5TgG0piAOuO9GReb8aml5oj2C5L4bmW
         fkqoHdM0zlOtGvijqECL3CjcDrFeDYHppuo2MmmZ6fCIMHRgwdfHr4+SFympVFJrXxBR
         9FqbYL7dFnQXpq1nO6qb2TUVFDjxfSgtK8V0JNudX2OURGb2MMyR1zLM/hAz/5GWitit
         4L/PyEJ7yyck4pGnYKPRf/nz4WcRqJsxsGIrI/T3AhvxW57ApCQrsBPI2EWlgDWoDyq/
         wypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981756; x=1797586556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/v67tzG8TfD2t1mPI9dJZX0J6fdJNr7EYP5zu2/nno=;
        b=z0SMwLNjfZBTqbZRV8xn+6vAfRj1cE0CAWUi3QXfikXJzxMA4KLQrxJGDLhABAQeQe
         KyGTJxNnYMpzjurxvqk2BB58YDia4b5GXjNg0Itz/kmqz43VicFxM3G2qvliGlYpw+3h
         Xpk3W4rW/sUeeZPn/ta+Qw0NQi3ZH0+v9HHfi27aqgXZOyImfNonq31GL8FhYmYIKYUQ
         X/a3D4kPaeTUlh6pLa35rnTm8+ZUYwx3jBnpgDWr/4QxxCEt6yxwWIXRePPFdk/p/Pmg
         6LZ5A1pEBnEIUqhxr59+FXKUZlzpy27+XytkCFOeVpRFemA+RcStbwe7K4xp1DYgT+z4
         YxeA==
X-Forwarded-Encrypted: i=1; AL+hErG5PEaZ+v4fo+V67e7xqN5dEVO2PpyosPeW1SwjjzlLEjdkFmvmUwX24x1lWfuCI5I+5WvUmYlWtNeATwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m7VXpsuXFNu9raiPk04kYHMKAyIb9IhN+QcfPDLh6rdtILw1l
	8+nm2ZQJ3OXPWic9rMC7Rh/REMuRvDZMRlslsx0X03vfv5SGGi7EOY3u
X-Gm-Gg: AZFdTZc7zBzw8h59Yc/cJkCdv5i1EP6gP/HQlzzui0NOKGDRpgx32Tm/t5gfZIH72rZ
	A3kHc8bulb+l4oluJ++SSTHoj4TQYNvHVXUAxqtRDK0Su+NL8nELJJk0933e+T6boVaTcoiprVc
	gy8bmQyY5O3pDmFQYSXyRFPtqbxGIg+q7Lzu0Vt+VOgilcWluXcA82NPArAOE1JEUQNyKYnEpnC
	hASc6SeIBOFQtzR4U24zNimS7L/Nq5rk1Sosogtp7PW6duPtATSzFZz9jYzT+T3zNaBZ2KNclBw
	tR5li5lhBQpcnITOc5SmEiM834kVblb8IMlDhj8yi2fHuHOVoQTepkH6nscey/XhXeZIuO1DB5x
	rtClH1X5nbwEh0ATET1KdO2f9SCDd/fpMVy7SZkKFLaugny17QZloGfEFgl3lSsTKldRzzUsQ4Z
	V1xOGEk2NuLbIqGK7Oci8ba4Dqx1JcMkkiEtkwiwjmAY2XHBMeuYluu8NhI1Dsaxdv87twHn4xt
	KH83rOXE6s57maxj5bYjNwm+x49sxhttKRJ281CIi/7jTt74UDzuH0WKGvu2sFEGdB/V7LSRhwP
	0+7ZUF6P2pMOm9V+mUJLbGGhKp6zwCYQ4jdZ3klIZrixO11lg5tZZNCvY1AHAmWdypqhq9Xwa3s
	F4l6/Ir3aawJaQFLAyZYeD2HY2uJP0ldOWgrhVCBlpybnQYy6bJQyI8LVHKY1KE3mWOwppIHl1h
	Cx24PKM4CEeKpYC/uxX2EDWJ6vQpQLCcUt46j2Db54fGwGA20sTRDL91M0kuI=
X-Received: by 2002:a05:600c:8715:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc27a152f5mr38942315e9.16.1796981755808;
        Fri, 11 Dec 2026 01:35:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a836-1e01-34cb-171c-1459-9527.310.pool.telefonica.de. [2a02:3100:a836:1e01:34cb:171c:1459:9527])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm55836145e9.3.2026.12.11.01.35.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:35:55 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] sched/rt: Fix lost RT group entity on ENQUEUE_RESTORE
Date: Fri, 11 Dec 2026 10:35:40 +0100
Message-Id: <20261211093540.14512-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

With CONFIG_RT_GROUP_SCHED, requeueing a PI-boosted task in a throttled
group without DEQUEUE_MOVE can leave the group entity queued but off its
parent's priority list. Dequeue drops rt_nr_boosted to zero and delists
the throttled group. Enqueue raises rt_nr_boosted again, but
ENQUEUE_RESTORE without ENQUEUE_MOVE does not relist it.

The next pick can find an empty bitmap and hit the BUG_ON in
pick_next_rt_entity(). set_user_nice(), migrate_disable_switch() and
__sched_setscheduler() can trigger this.

Relist an entity whose on_list is clear. Empty and throttled groups
return before this point.

Fixes: ff77e4685359 ("sched/rt: Fix PI handling vs. sched_setscheduler()")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
Found during locking analysis, not from a production report.

Assisted by an LLM.

RT_GROUP_SCHED may soon be marked BROKEN [1]. HCBS removes this code
[2]. Still, this may be useful for existing users until the code is
removed.

Reproducer:

  https://github.com/kmehltretter82/linux-locking-formal/blob/rtg-pick-repro-20261211/kernel/sched/rt-group-pick/repro/rtg_pi_requeue.c

On arm64 QEMU TCG, each tested trigger crashed in 5/5 boots before the
patch and passed in 5/5 after. This covered v7.4-rc6 and sched/core
af472be82873, with PREEMPT and PREEMPT_RT. migrate_disable_switch() was
tested only with PREEMPT_RT.

Only delisting on DEQUEUE_MOVE still crashed in 9/10
sched_setscheduler() boots.

[1] https://lore.kernel.org/all/20261209-sched_dl-v5-1-2a3fa8558f35@linutronix.de/
[2] https://lore.kernel.org/all/20261109163616.195264-1-yurand2000@gmail.com/

diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 81a71aa5f09..263014eca34 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -1354,7 +1354,7 @@ static void __enqueue_rt_entity(struct sched_rt_entity *rt_se, unsigned int flag
 		return;
 	}
 
-	if (move_entity(flags)) {
+	if (move_entity(flags) || !rt_se->on_list) {
 		WARN_ON_ONCE(rt_se->on_list);
 		if (flags & ENQUEUE_HEAD)
 			list_add(&rt_se->run_list, queue);

base-commit: af472be82873f9e0f184a44ec22aabb3a88c9577
