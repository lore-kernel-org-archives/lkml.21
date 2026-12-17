Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478922;
	b=0lMjCP3sRRUjzTWQQOnO8avMJFWFgzf7v9yAw8Fy/1giyskDHweqLTUxSTPp68wHKHEg
	 2ldqsjO246MphglRfwBtnJSWbnsV9Z8uV+1oyxB0A/4Jd1Fvv9XdN3ClTHnl123q8bPFj
	 JX2Gq9dztYREkGXmuust6v3Wl2aQaKTXUaeQi91X3Go8CyXeXrWQWi/sEWxqf/KXGAsx1
	 R4K76L26zxDy902sj3B3SmSwZM1JJcALAvMTntCw2Dhj+STmGc1mJeoSufndOakcNF4JI
	 3fy9t4qAIqaHb2PRq4mm2+ew924j9fkPbEGi9qvEkDx5TTvlpOp5ZDAacodK8EC64Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=47rfLw/n81q5Yzj9XTfboLvbdQziVhLNKP7A6jt1Bpc=;
	b=sltE6TSDJXCGxMmd41+4RUR9E3dIK/qoEcEYvAGRNAdenTHW8UHfW+nlBc7rV4o040CW
	 QefOcraBTb26NL1LtfSnlKX8QYproP74+Z4tKt/oC0BaN/gbDQnfk/wt3NRrdhq+TQYLi
	 VWn8mFYgF+RuhiL7JC9OVoTaYmo3l+waw6vCSOs7P03yltm7qY7lUO8JaXwpMIAb5MG0q
	 +wRyja/qQPJs8pXBzyIuRNux5qMH4BYLt5FMMOig+fkd1ScRQvf85Vh2wnLm8yTF0zXCi
	 4L+PIer10RQ9DaPVoQU+3YqwX65hG4/znO8tE/O4g2EHYJySwKTDUY51NiTAp1+YKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XeIbVETk;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64141606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64141606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XeIbVETk
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so297198eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478920; x=1798083720; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47rfLw/n81q5Yzj9XTfboLvbdQziVhLNKP7A6jt1Bpc=;
        b=XeIbVETkkEh0UK5Yk4bgyjOuATwrrZBTKeSE97VG8tmHheDP0uDRmiY0DJJ9zjixfR
         GCVP3/gKuAdtDjyj6YIKsS6hW7+hqn81VCGUCbp2tjOYYoNYvQEprY6/CugCd/Elah+3
         ByHYDU4upVymBmULQQFpAXhVU7qCJ1MTBQWu0Dn44KUBIyDs8lBCly/hGGA5KrGUUNod
         UtjaZrgkPZC3Qg9fZxvQJRtxoWXDDqfgK+iw0sqvhDCzUlzAg7btzIyk6k6GpOcO+fBl
         Z850y4ZUIMfxrDTy0pnJKrVzb4uJlY92dIAJBHyBHBqXYFyl/JlvegWaZlr9ZloEqMHF
         Wdtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478920; x=1798083720;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47rfLw/n81q5Yzj9XTfboLvbdQziVhLNKP7A6jt1Bpc=;
        b=l6Ct4cPXhUhpQS6qFsTuhOmaki10CUzRkwDSNDbIdkuQH3aBEH4UvcpJLlzA54xuW1
         nGXwSx6JXzcqYCVQbZMzSh9yL4cQS107KddIYuQnRRme6DWDcbLOKVmkZ+/c9fpjmBpt
         CyWdSt0E91srR+0D2pWj/mK4KcdZ68D5whsy3xkpZjEjqOAv5GiWWQaqrML4XpJQh5nZ
         l8ZpcICxlxgEihwIpK2b2oIj1RpYVc41pWTXnTZNrX86hmDQVtTD4JQ4nRFxytvbnrG5
         LWcMnPd61jHpy3ur8g+78JMKpAiCbENMofd/uwL3WFSO0mrwmuXbOsm0OyfEsZYgrEkv
         Kjfw==
X-Forwarded-Encrypted: i=1; AL+hErFwfC0RdGxsUxV/GIV3HuPMpx01JewnRvdGNtKaDm+kMqxSSAgiM7LpXoMOhfpQ1QEPSlB9+NYXgKofdvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuLuTRaHLDZjZ+dNKTSAhqIt2R0a+Pb8KOEgUgDMVOpngz2HM0
	FToq0tJdN3kuCF2FEn7wWA1fgKnm93xjgsatCKJH8HnLA85zvvBZ6vfBHDGU0WkWIiFCs8uw2kz
	o9s9Up+IVDfDu4S+mXQ==
X-Received: from dybic53.prod.google.com ([2002:a05:7300:c735:b0:387:27c3:7fd9])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6147:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-38a72215163mr646040eec.1.1797478920034;
 Wed, 16 Dec 2026 19:42:00 -0800 (PST)
Date: Wed, 16 Dec 2026 19:41:56 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <cover.1797477291.git.penghuang@google.com>
Subject: [PATCH v2 0/3] sched_ext: Fix proxy donor blocking on class switches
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

Commit be8be8acb268 ("sched_ext: Block proxy donors before taking
control") blocks retained proxy donors before entering sched_ext so a
blocked task is not carried across scheduling classes without sched_ext
admission.

This series closes the remaining class-switch gaps into ext_sched_class
and fixes two latent issues exposed when blocking proxy donors across
all class-switch paths:

1. Avoid calling proxy_reset_donor() in sched_proxy_block_task() when
   p == rq->curr (for example during a mid-__schedule() rq lock drop),
   which otherwise hits WARN_ON_ONCE(rq->donor == rq->curr).
2. Defer blocking a retained SCHED_DEADLINE proxy donor into
   sched_change_begin() so switched_from_dl() still sees
   task_on_rq_queued(p) and runs task_non_contending(&p->dl, false)
   before __block_task() clears p->on_rq.
3. Replace scx_prepare_setscheduler() with scx_prepare_class_switch()
   in both __sched_setscheduler() and rt_mutex_setprio(), keyed on
   prev_class != next_class && next_class == &ext_sched_class (and
   guarded against SCHED_FLAG_KEEP_PARAMS in __sched_setscheduler()).

Changes in v2:
- Add patch 1 to guard proxy_reset_donor() against task_current(rq, p)
  in sched_proxy_block_task().
- Add patch 2 to defer DL proxy donor blocking into sched_change_begin()
  so root-domain bandwidth is properly released via switched_from_dl().
- Replace scx_prepare_setscheduler() with scx_prepare_class_switch() in
  __sched_setscheduler() as well, fixing the scx_switched_all() gap
  (RT/DL to SCHED_NORMAL/BATCH/IDLE), PI-boosted SCHED_EXT false
  positive, and unguarded SCHED_FLAG_KEEP_PARAMS class-switch path.
- Rebase onto sched_ext/for-7.4-fixes (c65f28c86c4b).

v1: https://lore.kernel.org/r/20261122042605.2996910-1-penghuang@google.com

Tool disclosure (Documentation/process/generated-content.rst): an
LLM-based coding assistant (Gemini) helped review the series, identify
the prerequisite edge cases, and draft parts of the patches and
changelogs. I reviewed, verified, and tested all changes and take full
responsibility for the series.

Peng Huang (3):
  sched/proxy: Don't reset donor when blocking current task
  sched/proxy: Defer DL donor blocking into sched_change_begin()
  sched_ext: Block proxy donor on all class switches to SCX

 kernel/sched/core.c     | 80 ++++++++++++++++++++++++++++++++++++-----
 kernel/sched/deadline.c | 11 ++++--
 kernel/sched/ext/ext.c  | 14 --------
 kernel/sched/ext/ext.h  | 24 +++++++++++--
 kernel/sched/sched.h    |  7 ++++
 kernel/sched/syscalls.c |  7 ++--
 6 files changed, 112 insertions(+), 31 deletions(-)


base-commit: c65f28c86c4b80643df67e5835c2f6fc3e9dbefa
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

