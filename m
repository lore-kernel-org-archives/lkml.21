Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614213;
	b=HSqe7tDG1LRIbxZ0rSezQJuBDNZcHQTjlodOTdMlz0sFAXUiGCw6oExKR8triB4XHkEP
	 op31WJUv4qrPWvZWOz5DcbgX+HoH8qDXAOTd/YGWk4rRWt+/c9APN/4cIop9YtIVhos7t
	 VuRYCsgOHWYl/vbXewMpADJRDR0lXwT89iliXlcIPn48eYl8AOYWDiXQUgJUaGiNCGViD
	 7WvzX8hfjP74KZN9BLie1KOwr7ItyyB7IZi+ml+fqjd47pdZGkbtE+8vG66F/PH256ZBF
	 5blsdtwi2YFtyg+U/JOxSXAwOJti6FAHdFApM0xN9uuCbBNFJnVjegKYCuIMzK7R/Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614213;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qW6hWm7yGZf7SSptLEdSc3A4JcRkC77aXY5I7F4Krl4=;
	b=Nufp8GxRP0We1nKcSNvSOxzJYeLIide41F2FSQAH0d52Exhdl+QUTotHI8g946W01nFh
	 ztNlhWqg57cCD/uN7SifD4oktkiMKmJgcY/ExVWjivuF0kwawcRbuUpdtwWZQ114gcu9M
	 9egLI0YhA8IZXV2i/zD3FIg+UPP7SOnGTpl6waQF8PkPjB7aUOPS8Fegd86pO9JN8N2Ci
	 o3bG+pvP5Wu9OFTyEnoSnFnL1OH3AwvNJ0Qt851PdzDYDuXGR5Ct2zZVZQhQB+qT13YDg
	 P1JFxYlnPhCR1SRpHloT40cu5Ewl08uuJfsZt1BNkuhHmXG0aG/VmW7q0muxKVu4uEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=XCpQFzIH;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9142460A3808
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9142460A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=XCpQFzIH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614211;
	bh=qW6hWm7yGZf7SSptLEdSc3A4JcRkC77aXY5I7F4Krl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=XCpQFzIHgnL+oIoQR0o8HgZ0HmS8bqxLzjbE4jGaB9uGok6pDIOi4iYb+NSfp3hrg
	 pOe4q33b+fElNinecVTBOUBUlDaUVm2B98X9j34aDFS2+entaH+voi7S7VYgGRYyur
	 Gewv1P94oBpWUkhUDuyEh8hxmMyvlXwII9mz8Rjwl4ooE+/ANZBiJ3131WVCwp3urZ
	 fVEveE3K/ks5w959JQvp+wCYBX2R1iDvMPSmXix4VGLQFIi9luhjX4nUo9MHNXRx9E
	 7VF11m9RGhID/By15m1Yg0Yj9JltJJlUslNiI8qa3R6XVSsYVwjnzEa6mhffKrE70u
	 NyzSB1ITLSuwA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ831nT1zjL0;
	Fri, 18 Dec 2026 12:16:51 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 47/51] sched/deadline: Warn when a runqueue keeps the bandwidth of a task
Date: Fri, 18 Dec 2026 12:16:39 -0500
Message-ID: <7a1f306a90b3b15012292f80b8c97a4a52fa1727.1797611987.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

A task out of the deadline class must not have dl_bw_oncpu set: when
it leaves the class, its bandwidth comes off this_bw. The this_bw of a
runqueue counts the bandwidth of each task whose dl_bw_oncpu is set.
add_rq_bw() sets the flag and sub_rq_bw() clears it.

Two states would leave a bandwidth in this_bw for ever:

- A task out of the class still has its flag set, and moves to another
  CPU. Only the deadline class takes the bandwidth off the old
  runqueue: dequeue_task_dl() for a queued task, and
  migrate_task_rq_dl() for a waking one. A task of another class
  calls neither.
- The flag is still set when task_non_contending() or
  inactive_task_timer() releases the total_bw of a task. They then
  call dl_release_params(), which clears both the flag and dl_bw.
  sub_rq_bw() can then no longer remove it from this_bw.

Without a check, a test sees such a leak only later, as a this_bw
which does not return to its starting value. It cannot tell which
path leaked.

Warn about the first state in set_task_cpu(). Warn about the second
in task_non_contending() and inactive_task_timer(), before they call
dl_release_params().

The check in set_task_cpu() runs with CONFIG_PROVE_LOCKING only, as
assert_balance_callbacks_empty() does. It reads p->dl, a cache line
which the migration of a task of another class does not touch
otherwise.

No warning fires in the selftests of this series, run with
CONFIG_PROVE_LOCKING.

A review of the accounting code by an LLM suggested these checks.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/sched/core.c     | 9 +++++++++
 kernel/sched/deadline.c | 4 ++++
 2 files changed, 13 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 9ec9b070fb39..a21352e5706f 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3537,6 +3537,15 @@ void set_task_cpu(struct task_struct *p, unsigned int new_cpu)
 	 */
 	WARN_ON_ONCE(!cpu_online(new_cpu));
 
+	/*
+	 * A task out of the deadline class must not count in the this_bw of
+	 * the old runqueue. Only the deadline class takes a bandwidth off it.
+	 * Check it with CONFIG_PROVE_LOCKING only: the migration of a task
+	 * of another class does not read p->dl otherwise.
+	 */
+	WARN_ON_ONCE(IS_ENABLED(CONFIG_PROVE_LOCKING) &&
+		     !dl_task(p) && p->dl.dl_bw_oncpu);
+
 	/*
 	 * Proxy execution can move a blocked task's scheduling context to any
 	 * CPU without moving its migration-disabled execution context. The
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index af30898bcc9a..5fb6803a9609 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -993,6 +993,8 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 			if (!dl_task || READ_ONCE(p->__state) == TASK_DEAD) {
 				if (dl_task && READ_ONCE(p->__state) == TASK_DEAD)
 					sub_rq_bw(dl_se, &rq->dl);
+				/* this_bw must no longer count dl_bw. */
+				WARN_ON_ONCE(dl_se->dl_bw_oncpu);
 				dl_task_release_bw(p);
 				cancel_replenish_timer(dl_se);
 				dl_release_params(dl_se);
@@ -2993,6 +2995,8 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 			dl_se->dl_non_contending = 0;
 		}
 
+		/* this_bw must no longer count dl_bw. */
+		WARN_ON_ONCE(dl_se->dl_bw_oncpu);
 		dl_task_release_bw(p);
 		cancel_replenish_timer(dl_se);
 		dl_release_params(dl_se);
-- 
2.47.3

