Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376857;
	b=B3/n/XWruBYRQuYX+xdwMpo3cgL84RfIz6PvK5sCVrdOp+tMorKNtOa2Du1jGSRWYg8+
	 82xOGtOU3jw98Ao5uCUA6zfMf8i7Sjui1Wm4GONuy7QLdF/YrovQqWGBcceptforTtyjN
	 f0Vi8o9wIYYp9dWr3VQeLMTeg8anHTMrLGR2OQ3UFGr//OQVEcofJ2DPZDdtjbN3XBG1r
	 BymtH24zP8x2ZKrPPYLv+c2suvJnZ/S0LKpPaU9OohXeLDEuNMY8ivURoptdRYUmk2wqL
	 M3WG5de+cMz054Nl/gQ2jEM2acO+fHdzvK+6x7uV81YpCG9awJQLZiqTpJ92yI9ac+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376857;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=xgNuMi1+4RgC8G/FH2tjnGbw/HIuEVVcf3LO76EHJwk=;
	b=Y2dgeTgpSYKhdSrsQ6EsHo853+adUDIa88Jf/DkJQX15cWrMhQwSmCv1nX+v4stZK4e5
	 QRvdcqFi+VHC7XOpgwSN62LJn3TzwP5CjG6tCPkiRdbzRRHUEcIs9JqW5QvbOkZc1iTpn
	 /NYlhFWPucs7oFzLa6pmozL+9AXbL9nb6lFRU14CaKQSiEIiEAsfcnYBA1EaPzpC9lHog
	 RFPLRCyk1g9M3N0H8mz9ElJxo9JQfu5pyBlbvIkHcM1VA1cLPUydTru/UZni0uWwHqa4f
	 UblCtYbLMrn0KaMCHdASRW0ohAFMP51iG7h/3J1nLbNBGy0lujRfQARVV/jGPL3qEHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kSp2YH6A;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mGVot1Ac;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11ABF606A32C;
	Fri,  4 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11ABF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kSp2YH6A;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mGVot1Ac
Date: Fri, 04 Dec 2026 08:59:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796374752;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=xgNuMi1+4RgC8G/FH2tjnGbw/HIuEVVcf3LO76EHJwk=;
	b=kSp2YH6AZIRjud1E9rYdDkBnq7DAPxJYsv885f19pBepXMXz9245OK9fiSSGa6fST3Ze6a
	ErrpBHd8iH+kLqJ3D1XMXuAK28972yFCw9T3WStsS9JLyvINv1F0TGBDYmO3kxnPsThZe7
	DmAu9+ZfpCsT99U6ESdE2XEbxE/Dvj6PaeYlsKNYrI+LrwdEXmLtyUl4uIENAYxOGPp8Su
	m/G1uH+1wrj56XCxwmNelOHvtddE5BycTKiWL5IFadLF2vyVyKgVeCSY7Gre6Kri1cQyNR
	oA+E0smz//XbRJPxGj5ILyN/IifTfqIrNhI7JelYB+ETkTAhJw7aEx3xFFm1Iw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796374752;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=xgNuMi1+4RgC8G/FH2tjnGbw/HIuEVVcf3LO76EHJwk=;
	b=mGVot1AcMoZ2VVMOwBuZwUaChGyYNSJRKl/YpIcON5lDTPdITSIleRYXXsOx2mPVGoIYGk
	iw32q0eHz3ZVLVAw==
From: "tip-bot2 for Peter Zijlstra" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/urgent] sched/core: Introduce __select_fallback_rq()
Cc: "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, linux-kernel@vger.kernel.org, x86@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179637475076.2082270.5980943521746151519.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/urgent branch of tip:

Commit-ID:     2ed334c78bec18a411f7a6a55f91408dee2274da
Gitweb:        https://git.kernel.org/tip/2ed334c78bec18a411f7a6a55f91408dee2=
274da
Author:        Peter Zijlstra <peterz@infradead.org>
AuthorDate:    Thu, 03 Dec 2026 15:42:01 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Fri, 04 Dec 2026 09:39:11 +01:00

sched/core: Introduce __select_fallback_rq()

For use when p->pi_lock and rq->lock are already held.

Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: linux-kernel@vger.kernel.org
---
 kernel/cgroup/cpuset.c |  2 +-
 kernel/sched/core.c    | 10 ++++++++--
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index db32d33..7359308 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -4305,7 +4305,7 @@ bool cpuset_cpus_allowed_fallback(struct task_struct *t=
sk)
 	rcu_read_lock();
 	cs_mask =3D task_cs(tsk)->cpus_allowed;
 	if (is_in_v2_mode() && cpumask_subset(cs_mask, possible_mask)) {
-		set_cpus_allowed_force(tsk, cs_mask);
+		__set_cpus_allowed_force(tsk, cs_mask);
 		changed =3D true;
 	}
 	rcu_read_unlock();
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 6db2ad9..c379642 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3631,7 +3631,7 @@ EXPORT_SYMBOL_GPL(kick_process);
  * select_task_rq() below may allow selection of !active CPUs in order
  * to satisfy the above rules.
  */
-static int select_fallback_rq(int cpu, struct task_struct *p)
+static int __select_fallback_rq(int cpu, struct task_struct *p)
 {
 	int nid =3D cpu_to_node(cpu);
 	const struct cpumask *nodemask =3D NULL;
@@ -3671,7 +3671,7 @@ static int select_fallback_rq(int cpu, struct task_stru=
ct *p)
 			}
 			fallthrough;
 		case possible:
-			set_cpus_allowed_force(p, task_cpu_fallback_mask(p));
+			__set_cpus_allowed_force(p, task_cpu_fallback_mask(p));
 			state =3D fail;
 			break;
 		case fail:
@@ -3696,6 +3696,12 @@ out:
 	return dest_cpu;
 }
=20
+static int select_fallback_rq(int cpu, struct task_struct *p)
+{
+	guard(__task_rq_lock)(p);
+	return __select_fallback_rq(cpu, p);
+}
+
 /*
  * The caller (fork, wakeup) owns p->pi_lock, ->cpus_ptr is stable.
  */
