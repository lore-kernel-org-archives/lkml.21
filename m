Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783174;
	b=r9AJFSA86DN2l1q8wYVeSUz5zrvBLhVq1dv0F/Ad3knkRwwXTx/s+D16ft1dOD4o47NS
	 aSE0+c/HPBl0rhAsxesaPkKKE7REZBqbWvrHSK6Z9Y4T+pnRN7QlD5WAUAjZ9voKdxb2M
	 tdBGY2y5eMuPI/rX5fK3jJrArtmDPt3+dstkpyueBn0LGNjSkVmbaDR6DRIMG9QG3sN3K
	 20tpb9d2XZ5rwLByU5zAt725CtjjhUoFc40fSKjA6/Md+Rk2Q8PptpnVIPKH6CTcT37Vz
	 TPjVneDPAJbMmljJqMDXumg3dsWdvWDbAMm2qZZY7YoxMqt5PB/S9NY5sIHXxO0NHfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date:Message-ID;
	bh=b/0VW1N5vVWU1aEnr5GFrVDQ/NmMVLhnJmd8qhYOlFs=;
	b=Z/4aG5ZQ0VOxrt0w1slhpT/CTVL1LfodSPud1mYqd8FItoUkXbVtIloguT2thYQ6RDwx
	 2qBisnLmWgGWAp2euaPg6nd3jbye+DYr43g7HHC00uyxeO6MFvf3U8iAAq3jYJCwJbUs+
	 9pq0ZRXLbty5WV6syV4HCqqRLYozTjNI/Gtuhbb0M9/iYFjGt8l6nJUy8oGxkeqJOBU6A
	 0UD6cmZmdUGoDX3dwDiSWVwPRPttuhw1YYyqHTYTogV0Xs/YvVNyDqUBpXr7/Mv9CKCnu
	 gLp4VQlADqh7AHkzF4AoVw3JvWjOdMuNKE7vgXE76uBTjX2SA+xr1qFhebOtIEXVBIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVVQfIbk;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B130C606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B130C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVVQfIbk
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso273045a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796783173; x=1797387973; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/0VW1N5vVWU1aEnr5GFrVDQ/NmMVLhnJmd8qhYOlFs=;
        b=IVVQfIbkLM1qF9HDSg3IRGMRTMDFvrW2fHrlsKw+981AzRdd/8iEug5tGQnPvCIuKz
         XVHBcuzkzEeH+YDbyoao/soLoa09ou9iZp6jybHRrBIyEizNBNkgyqp5GCG7AY+sGLEL
         WQ46F9+UtmgMnLFeVpQpuVER3/uwOb9U4lS+sbsjcqRUWJEbw4i6lFEdOBCkF4XbYY57
         3qBT+bpvYyklmnhEpqWFS603/EwTwnHWyzMkEDGgaCt1vTEWmp7z7uk4YMjQmmUKxdii
         /5Ks7Z/xeygM5Eqw4ydsYQUOkkk7j7gvCit2+o+0LorXel70HH8Vgl1MfsyLFcgxxR6+
         6oog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783173; x=1797387973;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/0VW1N5vVWU1aEnr5GFrVDQ/NmMVLhnJmd8qhYOlFs=;
        b=wnTXcnP8pW9oTssON8Brm5PN9Chv2UYJvoi+o6cTqOuwzzCID1HaPhR/ihhalykuA5
         otKkVkn9n/m0c8B4UYBGj048C+2Dplzo9Wh2f3GPK/7isb77p7MlYPESTRJXasTxhtdK
         gJyRH5VYOsNqT9SKu9OCGG/whyEChpHEaej07hvsH/xDUesFUGqGAzxWZJLlmaL3EhQw
         /YDTrLeeLTOowOX3WoQtG6Cs5TAwrQ3t/rKAayv2iQ487BvqM35bWFHdh3jcIS8N7M3H
         4CK4XLJi86fIhZrS2bMMcr+4WJtnsdfqGlEiLOXwguAEeAv9fDeSUN3FESKkFFZNLg7g
         ghcw==
X-Forwarded-Encrypted: i=1; AL+hErFni8hQKECTaimymZWurJiLUbFB7YzTheDZs1nMbOLmY1VXpDNk2Jq1fbUd/RXAF4pWt7z7Kz3bzo3dcOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEebbKQqSY0eq1W7f7e3Ct+z1c/BpYIcS42ku3IvYSoe7roGWCS
	dCfHldoKKqClUHQd1sD5btNGahLiQwrmP6/mBQNpqxvAd+HfcCtplFQU
X-Gm-Gg: AZFdTZcXHVSbX5mDFBt0TjQzK04dZYn9XbwIBazdJ4vpjib65bGwWxXMepclrD+gdNK
	pG3cPu2htTTxGCaRUsYnKBjG7Uu2UVb7eJh/F/B4y7Kfn6cVRkuMjTGKPMBCfCeHWmV6gD9Hea6
	t41ql0HhzdRXMsuaKbiyKLXHjZdxnJwaHLkqLt4DIlI4BbQvHgJ34814JcNngRkfmTM/GbmaGgy
	8NP16jggEypVp5afh3aznKYQO3AKC+9v9iH76vtT3O/Srnhl3reKA37uETyAuI6JrgKsBknhOJd
	QDjWn+DljwtEpjjiQ9uPaQWWtpjnM+inwZc6wJBFyuJCA9L9pbvaw4MEVo0nbM38agCgWjI8MUT
	UoxnuTKH2YR7wi/Vu8TT1V3rwE0PkwhVAAJmlf9/vO682nk/30ZHmQx1gGlMOBi0NFZN4ikvu86
	meFhpCLtAPSkAYtc4QMFuZYQevPz+XGOOlWikPlEY3VTmkpt80T8ogNobWOgefOuwPEPMi7IYr0
	wsI9joF+NGR5YB7uwd8x/adxQ5vfDGxNm7LaB9f+FGEMtSaOiG5AEV8s4gDbkcNEcUJA0v3qTT+
	Jw9+SDrIa0EZOHbkAAB+0NYXCoNFEFKNE7P4pyAFtO80hKySAY7OGQ==
X-Received: by 2002:a17:90a:c88d:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b86f38ca64mr1705472a91.31.1796783172949;
        Tue, 08 Dec 2026 18:26:12 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc440esm6766997a91.10.2026.12.08.18.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:26:12 -0800 (PST)
From: Liujie Xie <xieliujie92@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	linux-pm@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>
Cc: John Stultz <jstultz@google.com>,
	Todd Kjos <tkjos@google.com>,
	linux-kernel@vger.kernel.org,
	Liujie Xie <xieliujie@xiaomi.com>
Subject: [QUESTION] PM: runtime: priority inversion while waiting for an
 in-progress runtime PM transition?
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:25:43 +0800
Message-ID: <179678314342.2040957.11224958491818700368@gmail.com>

Hi all,

We see a priority inversion in the runtime PM wait path on Android
devices, and would like to ask how the community thinks it should be
handled.

When a task calls rpm_resume() (or rpm_suspend()) synchronously and
finds the device in RPM_RESUMING or RPM_SUSPENDING, it sleeps on
dev->power.wait_queue in a prepare_to_wait()/schedule() loop until the
task running the callback (the "worker") updates the status and calls
wake_up_all(). Nothing in this path records which task the waiters
depend on.

The worker is either a pm_wq kworker (async request; pm_wq is per-CPU,
so the kworker cannot migrate), or any task doing a synchronous
resume/suspend. It may be a low-priority task, while the waiters can
be SCHED_FIFO or latency-sensitive threads. When the worker is
preempted, the waiters stay blocked.

On our devices this happens with the GPU SMMU (arm-smmu), whose
runtime PM state is shared by every GPU client:

1. A SCHED_FIFO render thread waited 28 ms for a pm_wq kworker running
   an async suspend. The kworker was runnable but preempted for 28 ms,
   and RT tasks occupied 25 ms of its CPU in that period.
2. A SCHED_FIFO render thread waited 112 ms for a CFS app thread doing
   a synchronous resume (no workqueue involved). The worker was
   preempted for 109 ms.

The CPU time of the callbacks themselves is well below 1 ms. The
traces were taken on Android common kernels (6.12 and 6.18 based).

Proxy execution and rt_mutex PI need a blocked_on relationship to an
object with an owner. A wait queue has no owner: the waiter sleeps
until a condition becomes true, and any task may make it true.
wait_for_completion() follows a similar pattern, so this does not look
specific to runtime PM.

My questions are:
1. Should a generic mechanism be considered for wait queues, similar
   to proxy execution, so that a waiter can boost the task it depends
   on? Is that feasible without hurting the performance of the
   existing users?

2. Or should this be handled only inside the runtime PM core, e.g. by
   tracking the task that set RPM_RESUMING/RPM_SUSPENDING and exposing
   it as the owner of a blocked_on relationship?

3. Or is this not something the scheduler should handle, and the
   problem is rather in the driver's design?

Any comments or suggestions are welcome.

Best regards,
Liujie Xie
