Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151709;
	b=oDklbGrPXUIlZv4WgzyDJUptNlkSD0qqGGSp/LF1eHX4dnGTgc8YX0QIGxBv9isQYhmL
	 ND1CWo/NgridMwrsore1jCQuOsxP52jFv5gTGQJV36oUp7rUkcbSlXBFoWSB6QwkXOPVg
	 64udeHdfN7b5/Zw/LB8LD2dC91lyr2/i/2n6pP6ODh6T9ZiF4L3wKESN6hMdRyIVNb0rI
	 Fho5FHfw2/R7uDMHKtDgMqWCSr+gp20Z/EJ8zicYx95AftUyL4sMfqpZG9OppxoFEctVU
	 HhXw5Na95rZr7+5dj6r2gacehP88lLYqOGGeMjI7Foz4QwT87UcYr/JzGrqqI6t13oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tVSN9SFiymO+1Sjvs89uyH/Xlo/GVuz2g0Yk3EzSLaU=;
	b=VztnJwRzF2d3GhUO/bskjqSjwVCLfMFMgxyy4g8YianA//9nCLJ/W5x+2SKL0oUgvuNE
	 j80NAhXF/MvEu/kB9ce0icE0BDBqtit9vH69ht3Qx/23QcZ/U63HAa4cD2kiC3pxqhyD4
	 tUtZF/s9PKw6xH1GOgB7Y6YNiAXpahT5EudbPqgHuRroEv/eM3at8N2C+yuxCRf+kxEal
	 LaU2+DAiC9gk8lwz+nzQxmIGswh68RdWlIsBLw6m9WQ7Gl/tmBkvKgpqWopzpRQmGwcO7
	 Dhy3AW1Y595x6zIYsf8/zB9uPXEac8QyaZP0Xqd7tKcbsDx3hox8Mc2fHXVu6IroZ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BEo6xa7+;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6395606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6395606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BEo6xa7+
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc36c77c23so4282685e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797151707; x=1797756507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tVSN9SFiymO+1Sjvs89uyH/Xlo/GVuz2g0Yk3EzSLaU=;
        b=BEo6xa7+5EdRIcrLicjRKIniUreZb1ShF7AAzSAKEm2X5XCTqAcAIkhvJ9yL37AbXQ
         JIs0Z3oz7cUqXQsNR6lOzv2OdBxYAXbXBmVtQPZdbo6WI0gagQmVNYhtP3xiAQrGipAa
         /taG4YxsT9/++G9fWwbi9I/RiC2jPPWWaBuTCHZyQgKp4oRVtKHbvz1Jf9VhltMKUfXc
         zim1ckoEfrzbHFsiMMcyOma3y5CFVvB89i7ej0+nihX/gDPpDWNGHNQ7uP0JvBMlgeAa
         j7JgQr3mlLWFxrqLKv/U1UyW+h6qyM1smKM3Ol6Xu+biOj3bxgKvQsneg7VCbDg8XWKS
         28ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797151707; x=1797756507;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVSN9SFiymO+1Sjvs89uyH/Xlo/GVuz2g0Yk3EzSLaU=;
        b=ifx79TRbz5dsrXC5g4RoLMp/fY5TXz9eXiLkuWAh31zY97f1GTb3oeWP6IxO1cLIQS
         M5LSwJNFD1TTgVrWZ8MU9/nn3k9EIRkI6vsXkXmx+X15/ylwqomf8xY0o3TdbqJQhxtQ
         BQ0xvbaa/w9rH4XygLw6GOLMS7rdmqdF+iqFzPG2WIOGLkquZXsUmg908y/mqIETAsSL
         COIpBBtxXXE/PS2HvqpNY4BPdezEi5a/25TCIS/r4mEL80YjjDU8fM92/i7bVVKFFwMi
         UuR2Fc+JBXw2EM/1twci7o7RxlhlsDMtabAFZQ78Q4k+L4wd/mlYoNnYtu6tcTLFlQ0O
         7MSQ==
X-Forwarded-Encrypted: i=1; AL+hErFQIB/kIv8BZIYekDM3NcjBnGfdYdvGNSZ8mE4TtxAytObbHHTFG3YxNCkjYXwxkz7hu4F5xoz/Sj8V+V4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y5rno59OphTkb+WM10EyE1t+IMcDvn0UjAIgqKg2y3r+HpH56
	IgVYMjfL0QOIfTpda4i042eaNXYvPCn3DgoTxcblfHMMuVm4xAYmufxRBibytkGyGrc=
X-Gm-Gg: AZFdTZepANKBa0EG0j2/qKF9T9hxRlxwn+RrK2bXjRZvHmjToodW5r+8uyG4NITAKoS
	Yj00PUipR1/zxyUEMqZtojhzmjg+SM8iDMe4QpAKPHHqD1B9hT4s+ffsTOKytRkwJbV/tAeFgAA
	SsT6E6hbIfYAJ1yoyOJt9uiGvTOrf0NNPTFQeAz+Ui33AkHoR9BkziOh6MmHO4Yw2iqMqh2K7GD
	hzckCa+UAGVE9wtjRMnCvyRbYZ83TECs7LvqEHoK2Y3bfgDSKlyuJlrGyu8L0RWkhK9mVXz2uCA
	JmD1cLq9Zs3ybaB3h+IfBG/SCWLHN3A9+gBlhQ8bnkG9GSV6wWBAh4azJctKrudt5mbCxF5P4BX
	0YyG/9THlzKfOmXAQ6oxtY4JukvvVWhqyo0g+W/1OX/9RxuMf6liVKwm4ZOpAMZMsxRziZF9NMZ
	uXKc2gdzDMN8A4YcNwfGbTPmShyLPjl68Fl6Q4iyynPxnrTes2JQklyFbRPFkRfm2HFlvUkU2wY
	sys6B6+bgUrYvOirvOhY9ZBr3huJ7Oi04RKbbm526Kn3WvYFaeLpf4a5iehe7AlgY6OQk/QNcq6
	ww5Iqpg6Z4kn3NrMZmINi7WKJZMiTdakNdt4r+zF4hVdBYybN9UVJbzjVTfLwxwfqV0qOJwfy3g
	QlmeA
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr60270935e9.16.1797151706585;
        Sun, 13 Dec 2026 00:48:26 -0800 (PST)
Received: from aerith (host86-135-109-125.range86-135.btcentralplus.com. [86.135.109.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm2448125f8f.59.2026.12.13.00.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:48:25 -0800 (PST)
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
Subject: [PATCH v11 0/3] Fix uclamp race against non atomic static key enable
Date: Sun, 13 Dec 2026 08:48:17 +0000
Message-ID: <20261213084820.388080-1-qyousef@layalina.io>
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

This series fixes the race condition due to non atomic uclamp_is_used()
enablement leading to uclamp_rq_inc() being called without
uclamp_rq_dec(). The fix is to detect the imbalance on switching to
idle; but his uncovered a number of races and inadequate handling of
dequeue under bandwidth control and RT throttling. The latter is hard to
fix as mentioned in v6 [1]. Patch 2 addresses bandwidth control issues by
moving the uclamp_rq_{inc, dec} outside of core.c and into each class.
RT throttling is being marked as broken and fixing it requires walking
tasks on the hierarchy since the current logic only dequeues the group
and updates rq->nr_running without actually fully dequeueing the tasks
from the rq. Since RT group throttling is being marked as broken and
only usable with cgroup v1, this is not handled.

Christian has posted an alternative approach [2] to drop
uclamp_is_used() from dequeue path which can incur a cache miss.

[1] https://lore.kernel.org/lkml/awMi01DePXqbdZ9h@aerith/
[2] https://lore.kernel.org/lkml/20261127111316.3321502-1-christian.loehle@arm.com/

Changes since v10:
	- Fix another edge case where boosted DL tasks can race against
	  the static key and uclamp_update_active()

Changes since v9:
	- Fix warning and build error due to missing define of
	  task_is_throttled() under some config combinations.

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
	index eb2e1b42be166..cc8eab526132b 100644
	--- a/kernel/sched/core.c
	+++ b/kernel/sched/core.c
	@@ -1910,6 +1910,11 @@ void uclamp_rq_inc(struct rq *rq, struct task_struct *p)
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
	index c3882e3fbdf78..e8e6e9aa5e5b4 100644
	--- a/kernel/sched/idle.c
	+++ b/kernel/sched/idle.c
	@@ -523,7 +523,7 @@ static void set_next_task_idle(struct rq *rq, struct task_struct *next, enum snt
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

 kernel/sched/core.c    | 69 +++++++++++++++++++++---------------------
 kernel/sched/ext/ext.c |  6 ++--
 kernel/sched/fair.c    | 20 +++++++-----
 kernel/sched/idle.c    | 19 ++++++++++++
 kernel/sched/rt.c      | 10 +++---
 kernel/sched/sched.h   | 23 +++++++++++---
 6 files changed, 92 insertions(+), 55 deletions(-)


base-commit: af472be82873f9e0f184a44ec22aabb3a88c9577
-- 
2.53.0

