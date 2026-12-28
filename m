Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447575;
	b=v4yAmC9FkcptE19epIFLjlrDQHwj+SBuQTXUH1oH90BbtNKVMR9Vo+mwCQ5EO7ujNKQp
	 byaAU0tLJ4nuEMaw6WRNCeBhYeKPeAkBfJ30dw04urXwo/2ONvV87+/+ULfxObVeN2alV
	 W2ck1uTrGnY0Hnuk0fVUvsAdf5zxGicErUYjb/JEK4MTRekm8AxYy+ub8zUORd+tVdUb9
	 li6JVd44ahj4h4qkizkxNKDYqEqrxbeunj8HlzhHqlHBdsHA87isusqXlfVKQRG70qeYs
	 uYKjKmv3DxpxM2NWnXDZCXkieSfc1qdb6SUkdM95fnQ2/bwZ7xMohBYLT3qBNZJM17w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447575;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HawvpCPXGq2A7P2OYhqIJSKDjHqxI+CmppW4k9pNX/g=;
	b=krczfJen9xpHRxZsgASkwLo5SKi0Cue66zgIJ2u3ua7Ql94Z/OdOg/fFmv6c0Jtc7MEU
	 bMF1z3rdKWWRJtAsx9Sz4pTFLEx693DEVKozHLxqGelO3JmYIGIW46ou+iD3qRIS840CJ
	 jwQO7IkLBktIrs+QJPpsClcfECcvnCVwFWKKATmpaDHMrVQAvZsIQYk4meaMCUYM3ep26
	 FknoMr5XJnpFMhbPkI+nfvN0UGL/q1qfxK36EO8TWzk5aOLe7JrbTC6TBZvxHK4z1gP7D
	 f2eyW0u8j7nQr2uJbSXPcopZizCQSwSJjQgWbbC2Gu2ZJ1h2lpQBqRcNEEpk1zWB8IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF9B606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 1ec89894029b11f29a56ed5b684f684d-20261228
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5a75a088-f399-45b4-bb8a-4f0be33b6a47,IP:0,U
	RL:0,TC:0,Content:-25,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-45
X-CID-META: VersionHash:7db8b62,CLOUDID:ccfd64a826198645ac83e611f4905aca,BulkI
	D:nil,BulkQuantity:0,SF:102|865|898,TC:nil,Content:0|15|50|99,EDM:1|-100,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1ec89894029b11f29a56ed5b684f684d-20261228
X-User: fangqiurong@kylinos.cn
Received: from fqr-pc [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <fangqiurong@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1159412620; Mon, 28 Dec 2026 16:46:06 +0800
From: Qiurong Fang <fangqiurong@kylinos.cn>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: fangqiurong <fangqiurong@kylinos.cn>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] sched/fair: Check LLC idle scan hint before returning idle prev_cpu
Date: Mon, 28 Dec 2026 16:45:59 +0800
Message-ID: <20261228084600.2721255-1-fangqiurong@kylinos.cn>
X-Mailer: git-send-email 2.56.1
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

From: fangqiurong <fangqiurong@kylinos.cn>

Since commit d8fcb81f1acf65 ("sched/fair: Check for idle core in
wake_affine"), wake_affine_idle()'s final check returns prev_cpu when
prev_cpu is idle. It was tested with all hardware threads busy; Mel
Gorman noted the lightly utilised case was not covered.

nr_idle_scan is the SIS_UTIL scan hint: 0 at about 85% LLC utilisation
and larger with more idle CPUs. Half the domain is ~60% utilisation for
32+ CPU LLCs, or 74% for 16 CPUs and 80% for 8 CPUs after
commit c8d7d8951baa ("sched/fair: Expand SIS_UTIL scan depth for small
LLC system").

This RFC keeps the prev_cpu return only below half. At or above half
wake_affine_idle() falls through to wake_affine_weight(), which can
choose this_cpu instead of an idle prev_cpu.

Tested on tip/sched/core 225ee624ae3a8, arm64 Kunpeng 920 7265F (no SMT),
128 CPUs, 4 NUMA nodes of 32 (one LLC each), MySQL 5.7 + sysbench on the
same host, 425 clients, mysqld in a 16 CPU quota cgroup, 60 s rounds,
one warmup (base) + 5 ABBA blocks (mean +- stdev):

                                base            patched
oltp_read_write, 10 runs/kernel 1409.4 +- 104.5 1553.9 +- 118.0 (+10.25%)

During oltp_read_write nr_idle_scan was >= half in 99-100% of samples.
Wakeup placement: ttwu_local +9.2%, cross-NUMA ttwu_wake_remote -8.9%
(~-17% per tx), sum of se.nr_migrations over mysqld threads +20.4%;
the increase comes from wakeups that no longer return an idle prev_cpu.

Further oltp_read_write runs, per-tx: innodb_rwlock_x_spin_rounds
-10.9%, innodb_rwlock_x_os_waits -16.2%, innodb_rwlock_s_os_waits
-12.8%, lock_row_lock_time -19.7%, lock_row_lock_waits essentially
unchanged. Perf samples of mysqld had lower shares for
rw_lock_s_lock_spin, rw_lock_x_lock_func, ut_delay and
queued_spin_lock_slowpath. In a 5-50 s window per-tx LLC reads,
misses, instructions and cycles -4.1% to -5.2%; cgroup CPU time per
transaction -14.1% (8.27 to 7.11 ms).

When InnoDB releases an rw_lock with waiters, the releasing thread
wakes a waiter; if that waiter runs in the waker's LLC, the handoff
stays in one LLC, consistent with the lower spin counts and wait time.

Known limits: nr_idle_scan updates only at periodic load balance (up to
~1 s on a 32-CPU LLC), stays 0 when SIS_UTIL is disabled from boot,
and falls back to the original d8fcb path below half. Half the domain
is an initial threshold.

Signed-off-by: fangqiurong <fangqiurong@kylinos.cn>
---
Open point: would a mask of currently idle CPUs be a better signal for
this gate, if it can be read on the wakeup path without extra locks or
scanning?

 kernel/sched/fair.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce1..9616ffeabe95b 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8602,6 +8602,18 @@ static int wake_wide(struct task_struct *p)
 	return 1;
 }
 
+/*
+ * Requires rcu_read_lock(). nr_idle_scan is the SIS_UTIL scan limit updated
+ * at periodic load balance; half the span is 60% utilisation for 32+ CPUs.
+ */
+static bool llc_has_spare(int cpu)
+{
+	struct sched_domain *sd = rcu_dereference(per_cpu(sd_llc, cpu));
+
+	return sd && sd->shared &&
+	       READ_ONCE(sd->shared->nr_idle_scan) >= sd->span_weight / 2;
+}
+
 /*
  * The purpose of wake_affine() is to quickly determine on which CPU we can run
  * soonest. For the purpose of speed we only consider the waking and previous
@@ -8639,7 +8651,7 @@ wake_affine_idle(int this_cpu, int prev_cpu, int sync)
 			return this_cpu;
 	}
 
-	if (available_idle_cpu(prev_cpu))
+	if (available_idle_cpu(prev_cpu) && !llc_has_spare(this_cpu))
 		return prev_cpu;
 
 	return nr_cpumask_bits;
-- 
2.43.0

