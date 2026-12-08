Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735674;
	b=wRu/D7aNlM19VOCUgTmMbgUzNpyUlwPa4v7cxStOIpfWoUnWv1anIQLHefildYKe+DjV
	 ErLqJ9gWgszqi8zwkjOYNk57oyIw7n5du3NgMFaLSN2SAnOcYUveDG9GY3SifpDppMLzO
	 NT+j7Mk05RAW+ObDa2L4w6zugAkDqGupyFLcuaTwPqGxM52tazuXWUgDZn7ZCSrxc1p+m
	 DhV+XASD3R1WBD86mqKDDoY+DFRJzcIJRK2OESBJBITldlpmglLsWRXWDtGiWMAgUwDl6
	 0eYMKesOVVdgDbpBM1dSYXWBswi3tAYfO8surk4qHg6cFeICTu1vrJdWGypR1KDm/LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735674;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=NBps1y2SxYNS32+FFjZA5KPHd6b8Cdb4dCgKnb9DR7s=;
	b=1u1ZUl3U7FHGKrXSl4JOMw0xi6Nhu0PuY5gLoHde2SwwoftrV/KliE5Z8uXhl/NYO2cq
	 h2BUzrn+daa8b2p6NPjNIPbk9OJYDEXn8w6lDztvBielTkIbvoXKzmlsDPaknmIK0XUcq
	 26+I6eodxtftdYUIQAsADMFt+Kr5N+56GNlFIEQNe0RbRyBgXADjFtveMazR0HyjC7CFG
	 +iuqlaQL51cYN7kVFQwQhosCyotnBq0YST1cqSrDTBvGoyHLpk6oIjYZEc3RmMh9DArBj
	 08YT97I+rbT04VWZT/LWhX35MlsbDDjlpQRuFgzY716Zp8cNIfTqtYSZIQTvAMe6+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vqQVYWqY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=VdXzuITp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DB8606A31D;
	Tue,  8 Dec 2026 13:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23DB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vqQVYWqY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=VdXzuITp
Date: Tue, 08 Dec 2026 13:14:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796735671;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NBps1y2SxYNS32+FFjZA5KPHd6b8Cdb4dCgKnb9DR7s=;
	b=vqQVYWqYJAys7NTglly77tJpKQnOJREy6t5kLlVYzksse0NvI5nXpfLH8dqhgi4g3EE1Af
	X/3FJAc7zBJvyn/kflD9yHo+z7XMjlFw5KrMV/GZhvBxPvrhLXMgV95pE3pWAs+0dR13WB
	X0wvdna5kT5dcrEh0ZKWCfRP7ctXU83NjBLyzFLOcm7cfkeHHevLg/i+fAIJubPxwbwgev
	eJZ/efGvlQ+UuAqIQuWdAwwVDC9PggLTNOBhuRzmp3U8seSuxKFCoQDjVY8xHeBuiO3sUx
	w00fT6bPJGj2BOpx10ohmobnMig53XyC28vhwDJNjuLtEfoXwWvPegev5atWRQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796735671;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NBps1y2SxYNS32+FFjZA5KPHd6b8Cdb4dCgKnb9DR7s=;
	b=VdXzuITpVfiG8V+VSthYXDPNtu2FeObD02R4eD7U0Adot+mshbZxokxD59ae6fENjrxZ1S
	dSPpNT4/MU9I3XAw==
From: "tip-bot2 for K Prateek Nayak" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/core: Use root cfs_rq to track
 zero_vruntime_fi for core-wide pick
Cc: K Prateek Nayak <kprateek.nayak@amd.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Mihail Mihov <mihovmihailp@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <62eceff0-a653-4511-b87a-6df547c78ef5@amd.com>
References: <62eceff0-a653-4511-b87a-6df547c78ef5@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673567001.2286038.16037034777480898236.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     ff8007b7c4a1c44253b9768ad665192e34254a63
Gitweb:        https://git.kernel.org/tip/ff8007b7c4a1c44253b9768ad665192e342=
54a63
Author:        K Prateek Nayak <kprateek.nayak@amd.com>
AuthorDate:    Tue, 08 Dec 2026 09:34:23 +05:30
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 14:04:44 +01:00

sched/core: Use root cfs_rq to track zero_vruntime_fi for core-wide pick

Prior to the introduction of flat cgroup pick, each cfs_rq with queued
entity used to track the zero_vruntime at the force idle sequence. This
information at common cgroup ancestor was used to select core-wide pick
amongst the fair tasks.

With flattened pick, all the vruntime tracking is done exclusively at
the root cfs_rq which should be the only entity tracking the
zero_vruntime_fi to drive preemption / core-wide pick.

Rename se_fi_update() to cfs_rq_fi_update() which now updates the
rq->cfs.zero_vruntime_fi. Rest of the core-wide pick already uses
rq->cfs for all the decisions.

During the conversion to flattened pick, the zero_vruntime_fi update in
cfs_prio_less() was lost. Re-introduce it since cfs_prio_less() can be
called during from task enqueue path when a new task is queued onto the
rbtree via:

  rb_sched_core_less()
    __sched_core_less()
      prio_less()
        __prio_less()
          cfs_prio_less()

The first enqueue to an idle CPU must ensure the zero_vruntime_fi is
reflected correctly in case the wakeup / migration doesn't preempt the
core-wide pick readily.

Following are tail latency results from cyclictest with these changes:

o i7-1185G7 (4C/8T) (PREEMPT_LAZY, HZ=3D300) credits to Mihail:

  kernel              no cookie  cookie
  v7.4-rc3            53         3290
  v7.4-rc3 + patch    53         54

o 4th Generation AMD EPYC (PREEMPT_LAZY, HZ=3D250, HRTICK):

  kernel              no cookie cookie
  v7.4-rc6            63        3160
  v7.4-rc6 + patch    63        64

Fixes: 85570f10a4c6 ("sched/eevdf: Move to a single runqueue")
Closes: https://lore.kernel.org/lkml/avt_mdiPQ5gwAisa@lima-fedora/
Debugged-by: Mihail Mihov <mihovmihailp@gmail.com>
Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Tested-by: Mihail Mihov <mihovmihailp@gmail.com>
Link: https://patch.msgid.link/62eceff0-a653-4511-b87a-6df547c78ef5@amd.com
---
 kernel/sched/fair.c | 28 +++++++++++-----------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index becbf92..96e6a3b 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -15272,32 +15272,23 @@ static inline void task_tick_core(struct rq *rq, st=
ruct task_struct *curr)
  */
=20
 /*
- * se_fi_update - Update the cfs_rq->zero_vruntime_fi in a CFS hierarchy if =
needed.
+ * cfs_rq_fi_update - Update the cfs_rq->zero_vruntime_fi in a CFS hierarchy=
 if needed.
  */
-static void se_fi_update(const struct sched_entity *se, unsigned int fi_seq,
-			 bool forceidle)
+static void cfs_rq_fi_update(struct cfs_rq *cfs_rq, unsigned int fi_seq, boo=
l forceidle)
 {
-	for_each_sched_entity(se) {
-		struct cfs_rq *cfs_rq =3D cfs_rq_of(se);
-
-		if (forceidle) {
-			if (cfs_rq->forceidle_seq =3D=3D fi_seq)
-				break;
-			cfs_rq->forceidle_seq =3D fi_seq;
-		}
+	if (forceidle && cfs_rq->forceidle_seq =3D=3D fi_seq)
+		return;
=20
-		cfs_rq->zero_vruntime_fi =3D cfs_rq->zero_vruntime;
-	}
+	cfs_rq->forceidle_seq =3D fi_seq;
+	cfs_rq->zero_vruntime_fi =3D cfs_rq->zero_vruntime;
 }
=20
 void task_vruntime_update(struct rq *rq, struct task_struct *p, bool in_fi)
 {
-	struct sched_entity *se =3D &p->se;
-
 	if (p->sched_class !=3D &fair_sched_class)
 		return;
=20
-	se_fi_update(se, rq->core->core_forceidle_seq, in_fi);
+	cfs_rq_fi_update(&rq->cfs, rq->core->core_forceidle_seq, in_fi);
 }
=20
 bool cfs_prio_less(const struct task_struct *a, const struct task_struct *b,
@@ -15315,10 +15306,13 @@ bool cfs_prio_less(const struct task_struct *a, con=
st struct task_struct *b,
 	cfs_rqa =3D &task_rq(a)->cfs;
 	cfs_rqb =3D &task_rq(b)->cfs;
=20
+	cfs_rq_fi_update(cfs_rqa, rq->core->core_forceidle_seq, in_fi);
+	cfs_rq_fi_update(cfs_rqb, rq->core->core_forceidle_seq, in_fi);
+
 	/*
 	 * Find delta after normalizing se's vruntime with its cfs_rq's
 	 * zero_vruntime_fi, which would have been updated in prior calls
-	 * to se_fi_update().
+	 * to cfs_rq_fi_update().
 	 */
 	delta =3D vruntime_op(sea->vruntime, "-", seb->vruntime) +
 		vruntime_op(cfs_rqb->zero_vruntime_fi, "-", cfs_rqa->zero_vruntime_fi);
