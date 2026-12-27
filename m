Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346003;
	b=rGERznFIotgr4Cw4dE2wyiGrnSBBW/70V8wv4GAhuCArFepNL5nEoRIFEpUlYZwWn2By
	 bmXD5XPFIrbEjkNt2SUeu3irtU2jw+t1NpeF2TLrl6v8rKmyqTeR9mlWMpJWAfRfPzouq
	 zcaLIKvKSXuJN0zKQWabLv3wT7fcbmk40kBcPXpQ9N1qCmM9dCVFmfw0Pgh3TfoFPEL7K
	 8B3iVKhktrELDodFh4MfCLVA3RRkqthk7q+Vw1QlfgzM7ShX7LEZxAbT/8CO41lPkxKHO
	 X3A50w6LFKXIsUGuteibfoJm31+UjfNEV86MOMLQE5PsypcMLxBoeGzEki+I007aMRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yePxMKfr5oTZ3jt1wnl/ARWAUNAduMFioaRssdmz6tU=;
	b=Bbq8lHtI6GPY9r+m0fUpfP7PrbyZJ/sR2iDxfGptNyrFUWbMrYhwQGH/xtfuv5U00ETV
	 ChO7FJcJEsibXrY0cq7zV4i6DlD+9YtPmclh/uV2k4621HCG7eaht5ut7EuD4YlF8yq/c
	 ebBRbUS54CLDbHt+1zTpImuD3Xqf8Xho1h80YDwxr/YnC+nA7qn80MNNL+skxe+BnxYl5
	 dfieVUafvpuKR7poddIsOufWh19Af4i3FU0Vk9cJZKkvwWJXQF4X30U8yKImnPjc9Yg5G
	 Jz5A/Y8gJjtCckloXgqsNJx5WylQY6l7DuYxMeJGjL8KJZ4dVSJUn6kg13qCwXn9EQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLDMQgGQ;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96F1606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96F1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLDMQgGQ
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso439448b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346002; x=1798950802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yePxMKfr5oTZ3jt1wnl/ARWAUNAduMFioaRssdmz6tU=;
        b=rLDMQgGQ2xZvXdotqBwIHagiat5fvPp9ODhoKOgXPi7gzy40X6DW4bTr3b7pAiHNhg
         0353SPdk+VXAkVBJaZy+Ubz41tXa5zZVb7V2OPKHO7ysxJxGQjgM7bJOPfZ4nWnk0Q3w
         xDKQp16xBHgw4jTPILttyh5MBRkhNk82gWlYnPlDj4HsX32HaUg75AYsUBtPjtm9IZNf
         KDTm6oo5XcRs45z+7kmsriSxbPH+Ap4xUMm9/xvqMA9iqpzxNIcL5CuwdjXa7OvFNW21
         GqitQ6JZMl0bRlGt4x649Fjqve5vJb2Nb9OiNI0Icc70fxr/TFsBNzQK0TydtFGDobky
         VtDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346002; x=1798950802;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yePxMKfr5oTZ3jt1wnl/ARWAUNAduMFioaRssdmz6tU=;
        b=feeI3bw2Gf3LRAHFudAEO5DMyhndJpmTx7LFd4cwwYF25fTvjIjLdp76QhKfaUabEh
         oo66J50jHgEtD/RySKewAeH4MQQqKN7z9LwGO4hZLXaoj+nGiZ5X/qGpo1uNjNaihtHb
         5pg2B1wq5b7FEjTxc/iF0xDteDEDA5kn/qRK9mJfZN7nHwMR4bDIYMaaU51kt+FiTYTR
         DgOGal+RBpDOvzNXSI7F9rDfbo2W6pxzQ31XkQ0G23Tb6/Sf/fmjNxzgOjpYfW2Vknaa
         duJKnoOlmo2Es2D3nRROv3vu/VOWLMu7SvFApXZ/NytOue/6P0iBOzyq7QR3Qff47PCQ
         MCgg==
X-Forwarded-Encrypted: i=1; AL+hErGeuYYqqO98H12iT9d4diIg/reD915hOmpyeqcFIwtYkc88TCMhYC8bucYcQW9qLVr+RlXEM32YLmPU/8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQe46zGDLn/T1TMPGK6O628V66lXBUnngPDhEkSk5Wa3SIpt9E
	aLkSMGbPJszrdmeKdLmzy0cQHl+HWIMWnL/C8aflIS46WvJQmfuZ5wOH
X-Gm-Gg: AZFdTZcPZZLhDKJ3VqqpekOMGyMK40O1an7ePetMaNtwOSRTCubBqoGeIUD8U9eUAps
	WrrZl9ir19Ngx1rR6HLrmwEgsrI8J487dDRaLh902aROokNyt3oNyyLidxfLV2Qtg0yfMdfwqyh
	hVS+mqhyfjTFYyDvcRjOlIBoQJVmpwwIA1pUyMEPYGkZ7/qh7DRg0wPIJgI0DwM7V3TISy9Xvhh
	QRyYLD8doq7Oef5v+DK4bmcAaWMjL9nmwgR7qlFviWt99aTta6B+eJnTwuI5EnYGuSJ4cz8UJEv
	3+GHvJmnqOi8OXR4Irp1D227mVL7VkAlk3iCwCx09S0ybgj5o1zRinD5lg+rBn714668Qsg/3/2
	1c9FEkWGe7Ry4xo1RerTMSm7pt8fLe8qOSsnZ+Yd8UzW0PO/KLGWVM+76x1F9doeryf+dqzxZcv
	naRGSxauXGjy29kexg6tMEf3ypejGu2tg/50pqtiSxoV1G93JrjxkCKH26rF06r0Ye9n8uuaJRG
	4Yv0sFxo9d0nFtt5Dw6Iy+u2WSFwEMpY1MV6Bm7nKkrXyD3Tq4vRjNydEsgtNdmCED2Id3oBSuU
	n45bDb7+hn1JOrxQqQL+oAREeQHlxeDfAM77jsLWpNHVoIlEcXGnUKfvismC71g=
X-Received: by 2002:a17:90b:4b89:b0:3b9:6402:1e5d with SMTP id 98e67ed59e1d1-3bbbb49da5fmr14259066a91.34.1798346001996;
        Sat, 26 Dec 2026 20:33:21 -0800 (PST)
Received: from [127.0.1.1] ([116.231.106.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db38120sm24958702a91.3.2026.12.26.20.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:33:21 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Martin King <martin3kx@gmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, David Fisk <lord.xidious@gmail.com>, regressions@lists.linux.dev, linux-kernel@vger.kernel.org, linux-rt-users@vger.kernel.org
Subject: [PATCH v2] sched/rt: push a queued task when its priority is boosted
Date: Sun, 27 Dec 2026 12:28:48 +0800
Message-ID: <1798345728.74227.127490358758355@gmail.com>
In-Reply-To: <CAJiLh+0QvskU67x2y8mpryq1XHg+f68o=ofynyX_0+bb=myA5w@mail.gmail.com>
References: <CAEB5A_91hob8ddOhW=PrO1=O7GrFmSxY3r1-_Ard6x8KHHuJGA@mail.gmail.com> <20260814183652.611e7ecf@gandalf.local.home> <6db9c47f-a1f8-49dd-9e80-f9014d75f9e8@leemhuis.info> <20260903092037.5b739980@gandalf.local.home> <20261015061915.126442-1-chaosheng.qu.linux@gmail.com> <20261015084615.05957ae3@gandalf.local.home> <179526068763.97100.12205093734161349836@gmail.com> <20261124120829.53F8ppqc@linutronix.de> <1795844918.22303.56574936672463@163.com> <CAJiLh+0QvskU67x2y8mpryq1XHg+f68o=ofynyX_0+bb=myA5w@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

A PI boost can make a queued task the highest-priority RT task while it
still cannot run on its own rq. prio_changed_rt() only calls resched_curr()
in that case, so the task waits for the current task to schedule out.

The pull side may not rescue it: pull_rt_task() only picks a task whose
affinity includes the pulling CPU. With RT_PUSH_IPI off, a task whose mask
excludes the idle CPUs can wait behind the hog.

Queue a push when the priority of a queued, non-current RT task goes up.
Refresh its pushable entry first, since it still carries the priority from
enqueue time. push_rt_task() then decides whether a target exists.

Tested-by: David Fisk <lord.xidious@gmail.com>
Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
v2:
- re-add the pushable entry at the new priority before queuing the push; the
  stale priority could make pick_next_pushable_task() return another task and
  kept highest_prio.next from showing the boosted task (Sebastian)
- queue the push only when the boosted task still cannot run locally
- add David's Tested-by for the November 28 version

 kernel/sched/rt.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 81a71aa5f094..c61cf34544e9 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -2510,8 +2510,18 @@ prio_changed_rt(struct rq *rq, struct task_struct *p, u64 oldprio)
 		 * greater than the current running task
 		 * then reschedule.
 		 */
-		if (p->prio < rq->donor->prio)
+		if (p->prio < rq->donor->prio) {
 			resched_curr(rq);
+		} else if (oldprio > p->prio && p->nr_cpus_allowed > 1) {
+			/*
+			 * The task's priority increased, but it still
+			 * cannot run here. It may be able to run on
+			 * another CPU now, so refresh its pushable
+			 * entry and ask for a push.
+			 */
+			enqueue_pushable_task(rq, p);
+			rt_queue_push_tasks(rq);
+		}
 	}
 }
 
-- 
2.43.0


