Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478923;
	b=QLpZxgM+ytetdZmE9IW6TLuo+H8wZKZmIEvwROGxOqVh6NqPsbhb0fyPC+sZcHwew9iW
	 o6Aset/CJn3LyOWbnXw//0lpHdGak9NgorRN9UHRdxprumLq1UIZAjAt/AqqoptRPwJDQ
	 DzO2fms8yby3X61fChDqSdEEWtkenJZPpLdJaxv4vruCG4oWxe4D/EE4TEGTZcjc77t9W
	 lc7utz6eBSUQmgctptP0HEf4TWmSkwvOMi/sB8rLODCaeaHZfH2QAdz2Wr/sw2UhKnnzf
	 ZtG1dkndp4hIsUdtvHEOqVKkyjj3Xg8ksVVH2rTCgw6PoLE+o9vD/d3tVZKDSBqHd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BtdAZLAmJdNiizM7Sd28TI1A+9QjjkR5N2fuWcP2Xv4=;
	b=QCIOJuaYeXJtJs9YvJsy+RM5Em5e3lcGsf7TvN6MzBqHq7euuU9AcxJVjRqtdB/OedUi
	 9vD12XldLNF2irUzuZId9yUEwDjpb7iyZOTcM9ryTLOaIgdUT7AfG8U84p/uCFXorbVxV
	 hfRC4or7tMtRSQ8u2ZtBkRgdfYXWmN59eEyWmKPJ7/kPnhI1oaeAnLC9bLwjWwAvnGXG5
	 2th6ms1DUO0XTpcienAdFnb91IiDJFtTkjcHTifg0t/gLjLmBangHBx/GjhVSLL1RmiZe
	 pIfHkpjumvdN7K0yiK4bxU5LB3996wY7vN+xCWVm8anGO5ddcKT3mL0Kdg3jiXCmc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pTlgzxxE;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7661B606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7661B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pTlgzxxE
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b620482f57so191877c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478921; x=1798083721; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BtdAZLAmJdNiizM7Sd28TI1A+9QjjkR5N2fuWcP2Xv4=;
        b=pTlgzxxEM3cd2OuH2z/fpe90NJ6/FGz7gIP96zv7A1LvAHKu/Dw8FkH1n57ohLOqI3
         W6QQ1KEYUdR8lGyoBJkAj5Qti2UjL6y4spLVMEZaxT7m4DI/6OZxAipfQuKa34o7GGiJ
         TGJYiIG1F8j0t9qGlkoCNR8QD+XjGt+3BEQSuf+W5LP45urHs2tO+cYjdjeU85/V4tWO
         TPii6/DzVNnY4PG3XA+Fm0+cKPJEKQWtjPdUP6qPOndcKVZB1X3icDTyHGh0ZxGpRjfh
         0RzAeuj4XYE3w2hmXUVgKBreCGZ6C2iXNRbkqd9XAL0zXRvTsG+WW3E2RHBWtvtIXed5
         bSAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478921; x=1798083721;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BtdAZLAmJdNiizM7Sd28TI1A+9QjjkR5N2fuWcP2Xv4=;
        b=Jg7RKjY2vANpBWIPScaeMlARX/1Pl6usAHQy8wsckykd8cb/kBRMCWYXHymNJFNRRw
         PNkcjNaZb7AgHq8WUHaaguIMMe6sob7EVlpA4cijymTcHDPX8T5riUhCDoKKz9V0YNNU
         TfPT3ga0FsZTjcOR+iJY28MK787HFBA5Lc6no5FO6iOKe1CB3+Op03cd4vpu07yGwuFN
         C9Z7eKm8dGgyBy60PCBOCftDYdNy6Q6kdI+RWtlbnoGHytgP8D2SitX1XE9LdsvN0vBu
         Zka5DS984hWJSIVLCOrWXKs8CYr2edH/aiwzp0q0UICCSDtUKTZkeGaHa2E3pIRR9ZF8
         0R0A==
X-Forwarded-Encrypted: i=1; AL+hErH3rdjMCSlp6Wdj5V1ttuXLxzB+sMjMGYXEMbQJA2bCpyEK0JfaHrGXxzWki8vs1WEZ5V04r2I9SjHEqkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpYRgCMfo4VNCXXBiKrXoEu6f6TVo4PO8iJHYlygBps+F+aad1
	SUfM+QhpyLFW69b2hhKDsxGfYxnkib/f7lCty83SU54tEPFUDBNwtgGYpOv4xzq4A8DNgb9sS5C
	0b2W3UTfy4Atg67Tnig==
X-Received: from dlbvg13.prod.google.com ([2002:a05:7022:7f0d:b0:1b2:4da6:71c1])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:c9d0:20b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1bc0a6fbd31mr409639c88.16.1797478921141;
 Wed, 16 Dec 2026 19:42:01 -0800 (PST)
Date: Wed, 16 Dec 2026 19:41:57 -0800
In-Reply-To: <cover.1797477291.git.penghuang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797477291.git.penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <f3118be4892e7aafe2865fb30af7a5b408add480.1797477291.git.penghuang@google.com>
Subject: [PATCH v2 1/3] sched/proxy: Don't reset donor when blocking current task
From: Peng Huang <penghuang@google.com>
To: Tejun Heo <tj@kernel.org>, Andrea Righi <arighi@nvidia.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, sched-ext@lists.linux.dev
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, linux-kernel@vger.kernel.org, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

When a running task blocks on a mutex in __schedule(),
try_to_block_task() sets p->is_blocked = 1 while keeping
rq->curr == rq->donor == p queued. If pick_next_task() then drops
rq->lock (for example in balance_dl(), balance_rt(), or
dispatch_core_pick() under CONFIG_SCHED_CORE), a concurrent class
change can invoke sched_proxy_block_task(rq, p).

Because task_current_donor(rq, p) is true while rq->donor == rq->curr,
sched_proxy_block_task() calls proxy_reset_donor(rq), which hits
WARN_ON_ONCE(rq->donor == rq->curr).

Guard proxy_reset_donor(rq) with !task_current(rq, p) so donor reset
only runs when p is proxying for a different rq->curr. When p is
rq->curr itself, block_task() transitions it off the runqueue like an
ordinary sleep before pick_next_task() resumes.

Fixes: 57c75e3ae38c ("sched: Add helper to block retained proxy donors")
Signed-off-by: Peng Huang <penghuang@google.com>
---
 kernel/sched/core.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index f7a452123ef5..ef3cb61b080c 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6893,7 +6893,13 @@ void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
 	if (WARN_ON_ONCE(state == TASK_RUNNING))
 		return;
 
-	if (task_current_donor(rq, p))
+	/*
+	 * Reset rq->donor only when @p is proxying for a different
+	 * rq->curr. If @p is rq->curr itself (for example during a
+	 * mid-__schedule() rq lock drop after try_to_block_task()),
+	 * block_task() below transitions it like a regular sleep.
+	 */
+	if (task_current_donor(rq, p) && !task_current(rq, p))
 		proxy_reset_donor(rq);
 
 	if (!p->se.sched_delayed)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

