Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977659;
	b=QCTZzHAvpz/6S8177F4wrXNF+OVZypxO4fHGWXNAmUHiIUe+XQzT2/WV0I3I8MtAN7Bm
	 nmEKvekGsHRDySatui600cwCvwtR3Lm1uiJRdJ5/vdppSBDbtXYU48S3pVjhAuYgV90on
	 vhTuzl+YFzQbARre2fxErNO2ZyY/6hPJCiJ4kmCyilPy94LoLKDcY07+ihFeeRxPSjt60
	 lhe3mfcetoSeuyzpgU8tCDGEs2VfiF1g7VdIc8f8loTwnHCY9tdZ8nkZnjUAeJaFsh4sV
	 5lVvIGq6Zr5yBb8vC8hSUuj2AMead3aX3s4Bn/u6WQloqTh9T40MEM3NwMJI5yl8moQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2mYu/D2Q8uAv/MyzaVa2x3VUiTxuFK5+ZR8Jt7QO8Yw=;
	b=WG03p9OcYGCeQw8W0mZHvy/idHw1bA9nbSAVXc9Ye8SFzq6VCqVk1IqG7UrVFJIiQrcg
	 A6g4Nb6aASXV6UWC8JhZcKVFvD5AbJPaUPZKA8BqqZ3OFs9THBQiTwcoFD5hDxJkM6R3k
	 yZD2F5qpZmpKjNTITQK7dSehAn6kB/DCbk+gwtHOx7RUT/bqEGRi/7CRpOoVXQwHCMUNL
	 lmRAsH9HqsvuSmLmB94VNctjpl3HuEZ2CNgRgvQc6F3DoZYRRz+IhDpQ72p2HBfp61jJR
	 qHmHOmX9NxNNaXcmaOYGquW7VOn1KiZLhqheDpiDZQVK28Ojm+Sr3XsjQR9ycIXUJrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BjEnbndy;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABE5606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BABE5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BjEnbndy
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so39260845e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1795977657; x=1796582457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2mYu/D2Q8uAv/MyzaVa2x3VUiTxuFK5+ZR8Jt7QO8Yw=;
        b=BjEnbndyMhHRu4908rL3d8sXLDOOWAuTzkerv/LWbGN/kFx7P/MthGih8PK07tBE8G
         UdwXxyEzzx+F567SEdGpsgVMbvyQqmE/dJGb2rsMR7VOtlhU5pd8YjgaORxWNiFXugdS
         oJOEMQwV2sReLYyJWG6zqQXKdcBs5MmAqgnSxenSUExzSCzodZ8/uxleO3PBiEAsD+nB
         yLKDJR0/4lyHL1oNVZ/vW7Wnh8f4le9vYzwfrBnMwI9BHPXok2+QxSJc6lJgbZN/dhis
         3SI5nxOTGZJKS7Shc2n57r4/6joBAU4seEsGrUNN5K70C9LmrDiF/0b8uYnX09bEI6am
         Zeqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977657; x=1796582457;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2mYu/D2Q8uAv/MyzaVa2x3VUiTxuFK5+ZR8Jt7QO8Yw=;
        b=yerdH1dC+Dd+PbG/MGCkVI5xe3e8hdYCWgnIamp/9n+V2j/NC7o1ZmL+LAszn0BngP
         JWnSueCjt8mhXFUxBnuDFu+WxJnhE64Se3/qmjZkvKXgSbuuvuW5v/c7Da29cXIDCM5s
         hRWNjrvRThLyqw1F81c0emZokRn/yg4r4dw9s5G6tfZvnf2NdBwwWYQmTVrwHhK92TZp
         S5BfsM4sZcxDnm/kb0yV7Vl/5Dnr2ONucJj/DJEngXju8ncqkIFPxA/dsolxcCA7DwpV
         Zoy6WvMfn9R7MaBhPQ97mIgz4Oo0K9Qf2N1n6YoZ3TkJI1OynqpabQkcu3C+r/bR5N4a
         p+kA==
X-Forwarded-Encrypted: i=1; AL+hErE4DdKqpGCENZ8OAUpF/J+CSn2IqmoGXB3e45+63TXv6n+WJw9VO0arPNA5TvE1OIjTxDTrqW7x0m/DWUc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2xBxsCcUrVzCI1n3+SZKkEu/0QpUdEPezIxMjgTyeIFRoXsPl
	NA9tanDujb+ZzPtVJt5RZQjI8xXlr12gKMjdDiBMdFsSF/blw6opk6eQG+Lk4D0ZZ+w=
X-Gm-Gg: AZFdTZdDIl82z63SjADwwuQgL6WWTBTpD0vpcd66M2fPoJFIiqGqSMSBWmRS7v1E3JO
	8Xd9AyLYGtIuDTivElV0SGRx6d6DUHyviZHBGplCtqUm1M4eLLQETw5ABv/t/hYXXoyCqZmXZ3k
	f4R0qd7liY04e4vELHy2LjFCbz0u4pCcSWtNY7Grpfjfl+3pn4Zb0plDl9rW6nQ/H9AZBq47vQu
	KDjed9hYkidaOPYW1xSSntcmt7UtLI85Ftlint79ku3TQGEG1z9V102qGDmiExfWrjYmVoM3uJc
	84OUSE5lnTdI0UeOSyqk5mb4uzB5aw/kieQfZN/gYRlTMc4Z4MbXEUcH0Pj1AuPqjjGMV401wHR
	StGSmzMbh6Laf6ZBaAfwnrNokg6J16IExZgVX4XHrYSJGu/E3QjEBSb0xWDtLBT/AqLoz1JE0aZ
	LPkaAHTyTFYl5EHJTgaFpKuwScuaM/zyBINSq6BEU77TFe2XvRx0f3LDZ4P03Dd1DbbMQlwpOa0
	Iao+zv62WFJ0A76lETsIE2019HCXPnb0oxC4+iLHVkN5cZK9GRRRdRE6CvsGM5aqztk7xFPAA18
	G+8iYi33RT8pA3RJmmRULAm946ZAKSmdGFXErU/LmjmsyD7a69Fwh//d7WM1S00LbFcRORBVCq9
	qZIhCG7h1
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bb8893a89bmr630397065e9.28.1795977656587;
        Sun, 29 Nov 2026 10:40:56 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm490361645e9.1.2026.11.29.10.40.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:40:55 -0800 (PST)
From: Qais Yousef <qyousef@layalina.io>
To: Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	linux-kernel@vger.kernel.org,
	Kayra Cizmeci <kayracizmeci@gmail.com>,
	Qais Yousef <qyousef@layalina.io>
Subject: [PATCH v9 0/3] Fix uclamp race against non atomic static key enable
Date: Sun, 29 Nov 2026 18:40:49 +0000
Message-ID: <20261129184052.15594-1-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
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

More sashiko races addressed..

Changes since v8:
	- Hopefully fix the last race reported by sashiko in
	  uclamp_update_active() for delayed and throttled tasks.

Changes since v7:
	- Reorder the series so the fair bandwidth control fix is before
	  the static key fix.
	- Address Sashiko's comments about potentially missing cpufreq
	  updates and not handling delayed tasks properly.
	- Handle Christian's point about the WARN_ON_ONCE() if
	  uclamp_update_active() is called when a sleeping task has
	  imbalanced .active set due to static key race condition.
	- Re-introduced the Fixes tag.

Changes since v6:
	- Use uclamp_rq_set() in init_uclamp_rq() to preserve
	  WRITE_ONCE() annotation

Changes since v5:
	- Drop patch 3 to partial revert subtracting rq->nr_running for
	  RT throttling.
	- Drop fixes tag from patch 1 as the series now is partially
	  fixed and not suitable for LTS.

Changes since v4:
	- Fix problems in fair/RT throttling logic that were exposed by
	  the original fix.

Changes since v3:
	- Fix Sashiko report about force_idle paths where
	  rq->nr_running is not 0 highlighted by Christian
	- Update patch 1 commit message to reflect jump_label call
	  sites on the same CPU might not be updated atomically too

Changes since v2:
	- Use uclamp_rq_is_idle() instead of scanning buckets to detect
	  imbalance
	- Do some cleanup on accessing the flag as an additional patch

Changes since v1:
	- Fix kernel test robot report due to missing static inline in dummy
	  definition of init_uclamp_rq()

Tested with the patch below to force imbalance via sched_feat. I could see the
warning appearing and frequencies spiking during imbalance. Correct behavior is
restored when sched_feat is disabled where the idle entry reset fixes things
up.

I had a mix of uclamp_max mainly used in the system via schedqosd.

	diff --git a/kernel/sched/core.c b/kernel/sched/core.c
	index a2035d66270b9..14f9f1e419e02 100644
	--- a/kernel/sched/core.c
	+++ b/kernel/sched/core.c
	@@ -1889,6 +1889,11 @@ static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p, int flags
		for_each_clamp_id(clamp_id)
			uclamp_rq_inc_id(rq, p, clamp_id);

	+       if (sched_feat(UCLAMP_IMBALANCED)) {
	+               for_each_clamp_id(clamp_id)
	+                       uclamp_rq_inc_id(rq, p, clamp_id);
	+       }
	+
		/* Reset clamp idle holding when there is one RUNNABLE task */
		if (uclamp_rq_is_idle(rq))
			uclamp_rq_clear_idle(rq);
	diff --git a/kernel/sched/features.h b/kernel/sched/features.h
	index 8f0dee8fc4755..b59e532500fd9 100644
	--- a/kernel/sched/features.h
	+++ b/kernel/sched/features.h
	@@ -142,3 +142,5 @@ SCHED_FEAT(LATENCY_WARN, false)
	  */
	 SCHED_FEAT(NI_RANDOM, true)
	 SCHED_FEAT(NI_RATE, true)
	+
	+SCHED_FEAT(UCLAMP_IMBALANCED, false)
	diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
	index 84301fc49e699..dbc3f5e1a7e01 100644
	--- a/kernel/sched/idle.c
	+++ b/kernel/sched/idle.c
	@@ -519,7 +519,7 @@ static void set_next_task_idle(struct rq *rq, struct task_struct *next, enum snt
		 * are still queued.
		 */
		if (uclamp_is_used() &&
	-           !rq->nr_running && unlikely(!uclamp_rq_is_idle(rq)))
	+           !rq->nr_running && unlikely(WARN_ON(!uclamp_rq_is_idle(rq))))
			init_uclamp_rq(rq);
	 }

Qais Yousef (3):
  sched/uclamp: Use wrappers instead of open coding UCLAMP_FLAG_IDLE
  sched/uclamp: Move uclamp_rq_{inc, dec}() from core.c
  sched/uclamp: Fix race condition leading to imbalanced uclamp_rq

 kernel/sched/core.c    | 68 ++++++++++++++++++++----------------------
 kernel/sched/ext/ext.c |  6 ++--
 kernel/sched/fair.c    | 16 +++++-----
 kernel/sched/idle.c    | 19 ++++++++++++
 kernel/sched/rt.c      | 10 ++++---
 kernel/sched/sched.h   | 22 +++++++++++---
 6 files changed, 86 insertions(+), 55 deletions(-)

-- 
2.53.0

