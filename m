Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258490;
	b=cunScOIIVBfxgKg469d1PBEV+CK5G1HBPRum1vAqEU9JA0qWBsIpv6tWGWKlCOVz4ZIs
	 NOzxYC40+Qfid53jmWOwLXqWJKWDwCj7AKeylpv56pIEImvhmXAQpQuLK3ILQEyzvjpWc
	 l1Wobe+22CniH1xec99ROgThmbmvo4hV/CWV6MU8rMMiW7l/i2SBPIYLw/3HILK+OPbip
	 B6VQB9Qd8rVa+mqqeS0QWjSS3lvGipHWrG7v3PA3qZHvpkqWxeUtT/WHZXRnGlhMm1bat
	 aHN+ieIoB6r+ouAMKANl2U1DJ3SzDSzameJyW1P4iCgF1gH656Ss5KZ+I6TcgImwDZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=g11oaW+S+z80pGUpKTT1xfvmT8HI4a8+S7a6e9/By20=;
	b=2q4gYHm3vzDCypH9ABv0plZm2cZzTuGi6fY3i7iYsOEKFvJeFmyleFvQrnPQPp++a2CM
	 JFio8DcEgRStZIycOYYieUOqYgRjxhdLbWoiqv3NGc/xVNEEKmgmYZhTErtP73frQj+jj
	 +wOazImYIJ0jV4oRQiy3k3W+9VxiiFBryC0ljeYJlmyz4CrcaqJ+SsTCMNEoGUePKZzvG
	 Cm3xhxz5s0hgWX2/h3VaSYGFsnRm/e7EerAqxfcS4qAAkN7Zn4E+VTOhV5DBCV9hP8dyY
	 QfI8Hz29u+fp+nRFZaoFf2VyH9zv+OpTq456OFqEJLrtp7KxIqgpCELLxLIWJ+XXMkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RCcgTo2g;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61B3606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61B3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RCcgTo2g
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc2948c6a1so23654785e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797258488; x=1797863288; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g11oaW+S+z80pGUpKTT1xfvmT8HI4a8+S7a6e9/By20=;
        b=RCcgTo2glaDbTdw0G0ZgLDWTSHhTjcxQ36xRvIlPN23fwb3N9oHaKfg36ofSX69yY3
         deigNVJoFDXLMYxwKwXBQa0V+9fYolfswMXsTQ42oqFMsguuGJq1CC99nnxkAQHVeJCX
         nD61N4/pe5ZPVyAtEI3wtYtvv2bLvc8db8e4iFfCff7z0dTyVPZx4y7JDzsV8FiRx4ph
         +YEQMioYgMnd6NunyB3PJHccKNoaFqjIameHIZVSBo37ZczdhLv4aDhvkmN7NDi3Hr+l
         C1sp++EbAYy6RHhoHH8VEBRNvug+nULoSRc/8fyrsCNCeJTD0HqWQ0e9fsqAdeS7qgSO
         7X5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258488; x=1797863288;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g11oaW+S+z80pGUpKTT1xfvmT8HI4a8+S7a6e9/By20=;
        b=c7JCj/oO/UxPV2F4P4wEGQYYjIYq8vLXE4/0FLKpdpwD7UfpsacsONm0vs7x8nImMc
         s+MyDj8hM/mSfb3fRKxDQpA0p5e37/qnzUoCXs644OrIo4ZJ+v5f2UCwd0RR62k+7eQV
         cMMQHKtSFdJ+lhzzXF+n0446ENrsv7SL9ewL964AfNsCsLtyPX2HDIkPYfVSuvQdKF5J
         DjsNyDUEorY0D0nT+eEDdBhSjppbdSzJNLW7TtmFytxn3fzaVCREb/LGQl+Tid3FtVPs
         K4T5zepqcIoJJF+a3iYZxNzFRBNkQPBtEi5RSmdHDfeyhK1vjKV2Poc/MRHyHZnIw4ug
         fRJg==
X-Forwarded-Encrypted: i=1; AL+hErEmHBJd7jcahNZ52ynrsuSoBzqnNlrWve3R3I7M0Wbb4A5GHxNei+FhXbfkQjJAIUQMw9NOpiuj5VpJetQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JFk6s0o3WZW3g5Cntw0CEeaDm6CxkYobKZ0852wlegvAGaNih
	OnBkD/BPzm8BPUsL5j4L2qhX1wLdaRfsZuIXO0GSzXdMT6pP+IgMBnYGaekl39ImO1Ufzk62sB4
	l11i0VPPbiq0EJA==
X-Received: from wmqt13.prod.google.com ([2002:a05:600c:198d:b0:4bd:8131:2517])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3e0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bc34d3da67mr125879335e9.7.1797258486678;
 Mon, 14 Dec 2026 06:28:06 -0800 (PST)
Date: Mon, 14 Dec 2026 14:28:05 +0000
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
Message-ID: <20261214142726.3217537-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y] sched_ext: Drop unlocked scx_rq_clock_invalidate()
 from scx_root_disable()
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kuba Piecuch <jpiecuch@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Tejun Heo <tj@kernel.org>

[ Upstream commit d44093323131a42a85184315bb9b6da4813cc39b ]

scx_root_disable() invalidates each rq's clock before taking the rq lock.
scx_rq_clock_invalidate() is a plain read-modify-write of rq->scx.flags and
every other writer of the word runs under the rq lock, so the unlocked
update can race a concurrent flags update and lose one side's bits.

The invalidation doesn't matter in the first place. The cached clock is read
only by scx_bpf_now() from a loaded scheduler's BPF programs, nothing can
re-validate the clock while sched_ext is disabled as scx_rq_clock_update()
is gated on scx_enabled() too, and the usual rq lock cycles under the next
scheduler refresh or invalidate it before it's practically observable. Drop
the invalidation instead of fixing the locking.

v2: Description and comment updated - the invalidation is unnecessary rather
    than subsumed by the rq lock cycle below.

Fixes: 3a9910b5904d ("sched_ext: Implement scx_bpf_now()")
Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Changwoo Min <changwoo@igalia.com>
[ jpiecuch: Adapted path from kernel/sched/ext/ext.c to kernel/sched/ext.c.
  On 6.18.y the for_each_possible_cpu() loop in scx_root_disable() has no
  dl_server_swap_bw() work and does nothing else, so drop the entire loop
  and the now-unused local cpu variable. ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/ext.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 793a4e0e509a..ed1a4465b32f 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -4094,7 +4094,6 @@ static void scx_root_disable(struct scx_sched *sch)
 	struct scx_exit_info *ei = sch->exit_info;
 	struct scx_task_iter sti;
 	struct task_struct *p;
-	int cpu;
 
 	/* guarantee forward progress by bypassing scx_ops */
 	scx_bypass(true);
@@ -4165,15 +4164,6 @@ static void scx_root_disable(struct scx_sched *sch)
 	scx_task_iter_stop(&sti);
 	percpu_up_write(&scx_fork_rwsem);
 
-	/*
-	 * Invalidate all the rq clocks to prevent getting outdated
-	 * rq clocks from a previous scx scheduler.
-	 */
-	for_each_possible_cpu(cpu) {
-		struct rq *rq = cpu_rq(cpu);
-		scx_rq_clock_invalidate(rq);
-	}
-
 	/* no task is on scx, turn off all the switches and flush in-progress calls */
 	static_branch_disable(&__scx_enabled);
 	bitmap_zero(sch->has_op, SCX_OPI_END);

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.56.1.987.g2ec0ab4260-goog

