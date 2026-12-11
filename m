Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016170;
	b=a0JG6dEnKFnVmFV9oXCol4t0x4KzxDhKes7ZBSIlMjZgdArjyQHqNFzzYL6v+vVNudeR
	 CO5Atpy9B5FARkwIu+b9xqOT0aW69NeS8ncwBjR0gYpHivw0cEKZMukb6aXb4ocZ1Ewvh
	 nGR7nrRv4c0ReFyHrwAmPUTYeF9PJ97uIahOI2R83Jr0WabRwHmAY2FbMs8XJv9WLynWB
	 4wWC5eDbiQNdqTPo2vUsuxklhjpy51XYYZ8IhJprLd3XIaL5xjg+LYJjOIjVtq0crEszQ
	 imVocs5q2Vy6DfWBLxjMPReEdSk73TCRNcEGKaI/HCOQDYfn9UEKDctgZmaYmdTrwqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tIHkEeirtFPxVvj4jgw834vgHXNrd9qfBCqqhbXkpMc=;
	b=zisma9WxuR/dMKfitCjF8z4uU4RjUb0TugYzdKJ6iGXHZ3BUF82u4BzdP72eI3gQFOAE
	 ouwhXtsK5p/rMq5O8n4Lk1UGfJP227CEusBiX3CHmR/YGItxO+adH4mR47RHi8a1MNTQE
	 NgmH2N4J8Z2FGuFBjwjWbX302LJXAPHLd1T9G3+kPt8BbVdLM5de2OYkw2AAbg9O2zHYe
	 MYwo45VEG3y239XNcsfBIP1GDO0W21wcUz15xb4srFXSWAVgpB7lw62UYcDjL5jyvqdek
	 pTRi6UIr7bsdpSYNnCISrfsBYc3kAFP/ut8X5tJgkEeMhJv2UVPv0ZOyFZ6DqsA0tbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VKMLnDvS;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FA1606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VKMLnDvS
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4cb2e59c263so694537f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016168; x=1797620968; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tIHkEeirtFPxVvj4jgw834vgHXNrd9qfBCqqhbXkpMc=;
        b=VKMLnDvSV8Q7aQ3TBFvC7I79CDaxFWPR8uevzLHOMZmcBKm9+SfDzgF4fbK44AuHcb
         Nfox06ySvQj75573yGiZBT++q8j3cQ2NcfVK9X+kOCcrX50veWDxwvrmlDMobiPWM7Wq
         vNgv/Det58JYnM8b8F6p5eDOFebWUB9LBzI8jD7VwB5vcoMSlqHMd497xmwmieKmjS0a
         25s7ikoc01ZwmZ3DfNnS2x5lHZqnas2KAPQUHX0yzquQsRvMBbJAzRC7j/GYaVaUs3GW
         wG17DalzG98/mz9jUnCk6juxJ15fknzrkj3/lUqW1IXv+ovw1u/NKHTGLxGcWV+/zki4
         vzSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016168; x=1797620968;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tIHkEeirtFPxVvj4jgw834vgHXNrd9qfBCqqhbXkpMc=;
        b=sw4Z+WnXPMdVjIHCVrBgaiuy9Ng/e7mzBd/JakilhM8SvmJm9A/IGAQQxdxod+rpkP
         0rP/SgtWMZ+RjCjbZn4hmdHGvOaO4PijD/+maeNmILiXadKn57D1ez69Ejiik1rJPqKL
         fCpkJvO3m0Fr0dI7wZ+mJdOeAWIxT2IureeSDraamJqYQEaa0PI5j9SqTU/VFrGv6tKz
         YVMusSF3YhlM/vWEteT0rksLxGz2wG3AgjshTLdDUc8jLS9gPtPHKRLzVrWkaWbGbYsG
         QOOeXO2zEyTvRXw+jUKtIqjVBgXT2b27HdED7XEEojiTRcN0Ijxi/JtmInSAG0wuLOmy
         qXqQ==
X-Forwarded-Encrypted: i=1; AL+hErF7frP44Y04UwNi+JopEoXv2eQdvZyRI3k2UBg4NzTEri4Ipdlkytae9iRa/xExjfonqd2HUafLNiX9Rmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+H1CwgepHXWj7cEBFVRidXMZY0qPIdQsP4Zvz2VDTetv+ly+9D
	oVlLVWezEkqbpRR5x9dZqaOYUZfn6F9Qs41TMitd+xhULWqsCHYpqbeOWA15ZpSkjQOmY/KZxSe
	UPLM3DWLhEF7eGg==
X-Received: from wrpy12.prod.google.com ([2002:adf:f6cc:0:b0:48e:8481:c6ad])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:870e:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bc277eef4amr80956715e9.0.1797016167853;
 Fri, 11 Dec 2026 11:09:27 -0800 (PST)
Date: Fri, 11 Dec 2026 19:09:23 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190756.2674089-1-jpiecuch@google.com>
Subject: [PATCHSET sched_ext/for-7.4-fixes] sched_ext: Don't lose kicks
 arriving during dispatch_one()
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dispatch_one() can drop rq->lock, for example to pull a task from a remote
runqueue or process an ecaps sync. Two issues cause kicks arriving during
that lock drop to be lost:

1) In __schedule(), rq->donor still points to the outgoing @prev task
throughout pick_next_task() and dispatch_one(). If dispatch_one() drops
rq->lock while switching out a higher-class task or during
ext_server_pick_task(), kick_one_cpu() sees
sched_class_above(rq->donor->sched_class, &ext_sched_class) and drops
non-idle kicks. By contrast, idle kicks are allowed regardless of donor
class if SCX_RQ_IN_DISPATCH is set.

2) On the non-core-sched dispatch_pick() path, nothing retries dispatch
when a kick lands during a lock drop. Once pick_next_task() returns,
__schedule() clears need-resched on @prev:

  CPU A (target)                       CPU B (kicker)
  -----------------------------        -----------------------------
  do_pick_task_scx()
    dispatch_one()
      SCX_RQ_IN_DISPATCH = 1
      ops.dispatch() drops rq_A->lock
                                       enqueue(victim) -> user DSQ
                                       kick_one_cpu[_if_idle](A)
                                         resched_curr(rq_A)
      reacquires rq_A->lock
      returns SCX_DSP_NONE / PREV
  do_pick_task_scx() refills @prev
    slice (if keep-last) or returns NULL
  __schedule()
    clear_tsk_need_resched(prev)       <-- kick lost

Depending on the kick type and the dispatch outcome, losing the kick can
cause one of three failures:

- SCX_KICK_IDLE or a plain kick: if the CPU goes idle, it strands tasks
  queued on non-local DSQs.
- SCX_KICK_PREEMPT[_LAZY]: if dispatch keeps @prev, keep-last refills
  @prev's zeroed slice or scx_rescue_keep() restores a rescuee's remaining
  slice. Either path undoes the preemption.
- SCX_KICK_WAIT: if dispatch keeps @prev, put_prev_task_scx() does not run
  and the waiter stalls.

Patch 1 allows kick_one_cpu() to kick a runqueue with SCX_RQ_IN_DISPATCH
set even when rq->donor belongs to a higher class. Slice zeroing and
kick_sync waiting remain gated on cur_class == &ext_sched_class.

Patch 2 factors __dispatch_one() out of dispatch_one() so that
dispatch_one() owns the SCX_RQ_* dispatch flags and post-dispatch epilogue
in one place, with no functional change. This makes adding the new dispatch
flags in patch 3 cleaner.

Patch 3 adds SCX_RQ_DISPATCH_KICKED and SCX_RQ_DISPATCH_PREEMPTED to
record kicks arriving while SCX_RQ_IN_DISPATCH is set and restarts the
pick via SCX_DSP_RETRY instead of keeping @prev or going idle. When a
preempt kick arrives during the lock drop, it also clears any stale slice
refill on @prev so the restarted pick honors the preemption.

Patch 4 adds the dispatch_kick selftest covering SCX_KICK_IDLE,
SCX_KICK_PREEMPT (both keep-last and ops.dispatch() slice refill), and
SCX_KICK_WAIT arriving while the target CPU has dropped rq->lock inside
dispatch_one(). Without patch 3, the selftest fails with:

  ERR: dispatch_kick.c:445
  SCX_KICK_IDLE trial 0: victim stranded (enq=1)

The patches were written with the help of an AI coding assistant. I have
reviewed the patches and verified the tests run by the tool.

Kuba Piecuch (4):
  sched_ext: Allow kick_one_cpu() during dispatch_one() regardless of
    donor class
  sched_ext: Factor out __dispatch_one() from dispatch_one()
  sched_ext: Don't lose kicks arriving during dispatch_one()
  selftests/sched_ext: Add dispatch_kick test for kicks during
    dispatch_one()

 kernel/sched/ext/ext.c                        | 105 ++-
 kernel/sched/sched.h                          |   2 +
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/dispatch_kick.bpf.c   | 295 +++++++++
 .../selftests/sched_ext/dispatch_kick.c       | 601 ++++++++++++++++++
 5 files changed, 969 insertions(+), 35 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/dispatch_kick.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/dispatch_kick.c


base-commit: 0919f8bea37e7e354b342c2dff52dd8f5b958d6a
-- 
2.56.1.987.g2ec0ab4260-goog

