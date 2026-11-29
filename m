Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918675;
	b=q9j4P3VJJ6r0bRkq098zJE9ZwtSYyeZHncqE8cMHXNa+k5wTnEwInRwHWnyrNArssLvn
	 Bnf7seX2Mme5YHTWkN98oM4H0sfq1eJknOcLHz54dfLIjZdVVWXxd6WY/mBzxZ73311rf
	 wYwPBbHp2FYxqksCEx/Ky73UeVIjZjDMsW3aTY0Q/jcUsLbzz8NOXEqEX4FA0w5jFIXky
	 U3cD1tgBjYlbqA3wyAeUQW8925/iqG2qsVFdjH9kYXfcfEicKSBd6x+tBI5PnxYS2/vmO
	 Axo5d1o2hxTIid764pXeeph9TWy/zd2GJF77IahXbnIPYkXJJKSx9FfFgOTEzIr/3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8KXfyfOfrIW3t00o/0YHGqic9xZ1fbfRS0g+gKQlyjc=;
	b=GOHAWxEAwrS0CyBEIdBuJPCdWdW9lisBTccaYYAhJBSGKcdo/ZRMIuanjIAjjvmgXOEt
	 5og+nIbsq8+qzGqYlzp0tb0+F9Ed3xPZ1Gwp5F0JPYdh4+5M7vOrXV5E0FgG+oT+ZHr+H
	 rDx5fnMmhJ0aDqxf8HejeFAsHZFjGBmSvCQvy8+DJiSh4MJ4TEG3tswSVae1kVfpjwoiS
	 J/WgzJq9jUsqCu6FA9jd1VVgonlmlyzFhJFK8x+aj7S2nwDkQ32vPTBzsSRCtqhO1ZuFE
	 dl7X7Mggkv84B7AkLz5xIZWq2J63Sm9uq8QLHBamYhY9ALkvw5OR1K7ZlejREO0u/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lqCuG1oj;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C29606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C29606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lqCuG1oj
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso66234235e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1795918673; x=1796523473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8KXfyfOfrIW3t00o/0YHGqic9xZ1fbfRS0g+gKQlyjc=;
        b=lqCuG1ojawEWGjgG1BSpV2GSVEs079K2sX3CQedRCs1yY7RhkJERFFht7PSk6pw6Uj
         hA9eGC+6uh4p/GL+nFyzr2HiHPOA5vBv/zqmAN1gTIURsxE5wszn+pb/pi9hjze4qo5o
         gCJciK47ULDpHLspsC4l5V6Uq2zgegTgH/vk/JB6JaV3BByNthFFlkk44HHx8xhF9fNp
         EBDzdyFEkkhcFIEYX+HV9SANiKhnBQoANxcGFlr1bY59VWshYwcJ3zXRIK5AjzOmftFs
         TR4dvmOuKEZfCcd6j95AQyAtFrpXwDFN/uPgy0ilYbbIzVcPCDxitl26sRfUksRFy1Ud
         Xw5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795918673; x=1796523473;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KXfyfOfrIW3t00o/0YHGqic9xZ1fbfRS0g+gKQlyjc=;
        b=zuBdKkil5S2kAMZkCWMMVpQEEfenqrU/idGyB4btjef2WjkPP76dW+CCM8sAnbcjJ7
         7tDrQSL7r6C+8xXCQEiUUYPMNORxoaizSqSk2D2mNO1Qi7WE5eGabr9jeHUf+PJ7ZrzY
         bIgcqPbZP6Jhv2vPFYGYIwywPDZWWeVFlNqeNETy6snBUAssTagN2ZCwYTznYrehfU7O
         MkRiIEU2pS4xy4SlaLW0FkAwuDpWkg3WL64yMD18OobJuwIWQ7ID1Vg/OArq+giI6KZd
         sDa5rWSTPRZw21GPlbg4hnDWBOOXG0bsHiWPktAZ0S+O62qhNH7PlXCP3UixoVBEOzGI
         ndrg==
X-Forwarded-Encrypted: i=1; AL+hErGqBzU3/F6rbGMEjdeeeJ2qnlhB3HztjAB6syvE+tWPkEFF3KTwr0B6q/nba7dUAk9fQUReQ7EFUzcIo6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XOmi/M53bkBZSBzb346raJioAlBKSJ8RMSsgZqlaoWfWRlm/H
	abCU4aNONmRo8cbwpCYXWwqjvjPvh6AisCIcXTbbpMwI3M0Qo6so6gV9XpKpAG20llw=
X-Gm-Gg: AZFdTZeKX0+K0V1Rx+4VIL9BEJSrjtEEB53qxEPm93rfFCLRg54M0WT/5l/pbpQMefO
	yPvXvKjw9Nrlh9H7lZrRbGb6H0UsRz4W20R6gOrrjTZWFEJ8fAk6OAo73SYagiOjXw5VKn226A3
	uyTce01ziIeCcqBDarOXf2rPIBMqqzV06TUJ8mXFdevATsbqiZ8ObwCKiAfZxqUOxbit5nDvZ9G
	sGr/EjdfBRZaZbMCcpdBjUry11DiUyqAsZTbTRxtVcDZfBFYWIMTSJLidREDGZiJ12RpRAawjpN
	AmPHV0iKbqoTOUz4bdjqxFZcxaq89GdDyYjJCKRRS21NTLx1pNmK05q+IZVKFFgm0160E3j+GSD
	JsUhcRWDqSc698slGuyjwgR0A/SxV9f1AU4U4b+unJDM4LDN/C0nFm73dCyvsr6Oo6Tn/lkItWF
	oWFs04xmjRQXOwTYdVQqhyTa6r6B1pv2nggLEuSiNhbzgX51N7O7lJIF2HQxBosHesc0WzKpK1b
	90l8ldx1fLvKZzPrDH0CrLJM356DOCDR9cHyTkqfVcgkeNuIM8JKrSASyFqXHgOGNyevpnmn3Y8
	P0CDUIuq7oPmXyqxNQYLBG2R2CoZirc0mh25i8o8LtSP+lTFe9g4tdqF229dfcqib2jwOew5XCb
	mEn0J7FYu
X-Received: by 2002:a05:600c:530f:b0:4bb:68b9:f615 with SMTP id 5b1f17b1804b1-4bb88810b22mr584753115e9.17.1795918672547;
        Sat, 28 Nov 2026 18:17:52 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm750281535e9.9.2026.11.28.18.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:17:52 -0800 (PST)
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
Subject: [PATCH v8 0/3] Fix uclamp race against non atomic static key enable
Date: Sun, 29 Nov 2026 02:17:45 +0000
Message-ID: <20261129021748.8707-1-qyousef@layalina.io>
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

Hopefully no more problems to come up this time. Christian, I should
have addressed the WARN_ON_ONCE() problem too, please help verify it.
Thanks.

I re-introduced the Fixes tag, but not sure we want to go LTS still.
Whole series must be picked up then.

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

 kernel/sched/core.c    | 65 +++++++++++++++++++-----------------------
 kernel/sched/ext/ext.c |  6 ++--
 kernel/sched/fair.c    | 12 ++++----
 kernel/sched/idle.c    | 19 ++++++++++++
 kernel/sched/rt.c      | 10 ++++---
 kernel/sched/sched.h   | 21 +++++++++++---
 6 files changed, 80 insertions(+), 53 deletions(-)

-- 
2.53.0

