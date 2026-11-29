Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960840;
	b=jrhKCd9D2RnRXoGknYQGC9VH0YB+LcRfSDC28lzzHZcBl0Q2rJJcZV6MXItOdcGnBsdp
	 tFhNhLJ57YhL4XW45rLehyb1/rvJOmIU3g8Dyaw75n6Kfv25SyyPf5u3u9GcFCt7ybpA4
	 GeRNWnQ7N8pI64c9kXBet4ZJyFJIknrMPCDLkkU6Z7kYoW0mmE/H0sS0DpuyB2vCmnBAv
	 PtFGyRrsUGsQNOUsf1JiiredV/jyijZSzn15DfQsg1+g1LcWyE9a/ZMkjzRL4dDJaNQNO
	 +Csnn95yXvcNqOTTdVfbgXoLZwvZRfRHrqDBmhE47s03XkjXtj8bYrtwjFI+4zd4M2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960840;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=8C4+I1c8YWubiVAPcuYxakrcDrJhLLtF4NJHsjW6YxE=;
	b=THW0yglZCbKUeK4lJYNj+hfFuUpDkxXNZRRlFLWVA4A/uo0POXnwFolzxfj470VPJRZG
	 4CD/LfmPwHnruQkIYR0ZD5tdJOBpE8gQ3hB5d3sAjJ6dMdzt5eEzVH+B1HKhdzTKNfVYg
	 uJVkW9R0fIifLvJDnx6JazNUOP7+KmnzykhlEk1r6JiV3fuFdY/vCR7z1b+XX42zhwlWC
	 ou6wbt10hHtKFQ8TP3le8yiRdtZbWqhCWXNTbT/vNuQ6re06XRP5SDTDb3YzWSAFtQRlc
	 7PpEl8+uGcp1SC24egLNVODrGFoeVMpsd5qRRNJjZr9ODzy44FTYpft31Cjhw/OIWkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OsGk2qo2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GeaUOsJN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5124F606A32E;
	Sun, 29 Nov 2026 14:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5124F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OsGk2qo2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GeaUOsJN
Date: Sun, 29 Nov 2026 14:00:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1795960830;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8C4+I1c8YWubiVAPcuYxakrcDrJhLLtF4NJHsjW6YxE=;
	b=OsGk2qo2xtIuwTrdrre0/7LseRBzAudbbaOXBByQ5neIlCse5dvnL4JWeeRooRFZM7UMZo
	3nI28a5SIoUcTYQO5uitO8d2R4EpaATmt5LEatBH4LrwF6nWOpn6MKOr7BKGeZVECWl6U9
	Y6ZPHisyGK8B1DyVn/ybYqGySzDBKn1pvjdrgus2MrZjamZDpLOPMfOtZGiXMQr2xZytVA
	cnUsvZ2wBPPcKy5PUxcywcdE7NpCrhjqVSLzE223Nj4ua86oXDjrv/u6Sm7k0ZXgfrDO/r
	/MSSdLsekB3GgqNLZFdHBF9SCEqtDAg6zMxkipmsReOrkSp4J0XLLAPNcj19oQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1795960830;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8C4+I1c8YWubiVAPcuYxakrcDrJhLLtF4NJHsjW6YxE=;
	b=GeaUOsJNV27vcObGVU1UJymkNzuRTd2ooD3almFfI9ahprSDyx4Q6ZBgNrK0dLpkXINeCC
	a3DHWTaCGCxErDBw==
From: "tip-bot2 for Fernand Sieber" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/urgent] sched/core: Rank DL server picks as deadline in
 the core-wide pick
Cc: Fernand Sieber <sieberf@amazon.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112161548.78189-4-sieberf@amazon.com>
References: <20261112161548.78189-4-sieberf@amazon.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179596082758.1190409.3375537221335737018.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/urgent branch of tip:

Commit-ID:     edf8ee40167473828c1ae20ab9c6442f2e66dded
Gitweb:        https://git.kernel.org/tip/edf8ee40167473828c1ae20ab9c6442f2e6=
6dded
Author:        Fernand Sieber <sieberf@amazon.com>
AuthorDate:    Thu, 12 Nov 2026 18:15:46 +02:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Sun, 29 Nov 2026 14:54:20 +01:00

sched/core: Rank DL server picks as deadline in the core-wide pick

Commit 4b26cfdd3956 ("sched/core: Fix priority checking for DL server
picks") made the core-wide selection rank a task picked through a DL
server as deadline, so that a fair task competing with RT tasks under
core scheduling still gets its server's bandwidth. It keys on
p->dl_server, which pick_task() used to set.

Since commit bd9bbc96e835 ("sched: Rework dl_server"), pick_task()
records the server in rq->dl_server and p->dl_server is only set once
the task is switched in. The core-wide selection still ranks each
sibling's pick with prio_less(), so a task the sibling's server has
just picked ranks as a plain fair or ext task and loses to an RT task
on another sibling. The server's CPU then runs a task with the RT
task's cookie or is forced idle, and the fair task gets none of the
server's bandwidth for as long as the RT task runs.

Rank each sibling's pick by the server it came through, rq_i->dl_server.
prio_less() keeps using p->dl_server for the core tree, whose tasks are
not being picked.

Fixes: bd9bbc96e835 ("sched: Rework dl_server")
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://patch.msgid.link/20261112161548.78189-4-sieberf@amazon.com
---
 kernel/sched/core.c | 51 ++++++++++++++++++++++++++++++--------------
 1 file changed, 35 insertions(+), 16 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index c9890ed..07ec834 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -196,12 +196,13 @@ __read_mostly int scheduler_running;
 DEFINE_STATIC_KEY_FALSE(__sched_core_enabled);
=20
 /* kernel prio, less is more */
-static inline int __task_prio(const struct task_struct *p)
+static inline int __task_prio(const struct task_struct *p,
+			      const struct sched_dl_entity *dl_server)
 {
 	if (p->sched_class =3D=3D &stop_sched_class) /* trumps deadline */
 		return -2;
=20
-	if (p->dl_server)
+	if (dl_server)
 		return -1; /* deadline */
=20
 	if (rt_or_dl_prio(p->prio))
@@ -223,12 +224,19 @@ static inline int __task_prio(const struct task_struct =
*p)
  * ge(a,b) :=3D !l(a,b)
  */
=20
-/* real prio, less is less */
-static inline bool prio_less(const struct task_struct *a,
-			     const struct task_struct *b, bool in_fi)
+/*
+ * real prio, less is less
+ *
+ * @a_dl_server and @b_dl_server are the DL servers @a and @b run on
+ * behalf of, if any.
+ */
+static inline bool __prio_less(const struct task_struct *a,
+			       const struct sched_dl_entity *a_dl_server,
+			       const struct task_struct *b,
+			       const struct sched_dl_entity *b_dl_server,
+			       bool in_fi)
 {
-
-	int pa =3D __task_prio(a), pb =3D __task_prio(b);
+	int pa =3D __task_prio(a, a_dl_server), pb =3D __task_prio(b, b_dl_server);
=20
 	if (-pa < -pb)
 		return true;
@@ -239,18 +247,13 @@ static inline bool prio_less(const struct task_struct *=
a,
 	if (pa =3D=3D -1) { /* dl_prio() doesn't work because of stop_class above */
 		const struct sched_dl_entity *a_dl, *b_dl;
=20
-		a_dl =3D &a->dl;
 		/*
-		 * Since,'a' and 'b' can be CFS tasks served by DL server,
+		 * Since 'a' and 'b' can be tasks served by a DL server,
 		 * __task_prio() can return -1 (for DL) even for those. In that
 		 * case, get to the dl_server's DL entity.
 		 */
-		if (a->dl_server)
-			a_dl =3D a->dl_server;
-
-		b_dl =3D &b->dl;
-		if (b->dl_server)
-			b_dl =3D b->dl_server;
+		a_dl =3D a_dl_server ?: &a->dl;
+		b_dl =3D b_dl_server ?: &b->dl;
=20
 		return !dl_time_before(a_dl->deadline, b_dl->deadline);
 	}
@@ -266,6 +269,12 @@ static inline bool prio_less(const struct task_struct *a,
 	return false;
 }
=20
+static inline bool prio_less(const struct task_struct *a,
+			     const struct task_struct *b, bool in_fi)
+{
+	return __prio_less(a, a->dl_server, b, b->dl_server, in_fi);
+}
+
 static inline bool __sched_core_less(const struct task_struct *a,
 				     const struct task_struct *b)
 {
@@ -6316,6 +6325,7 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 	__must_hold(__rq_lockp(rq))
 {
 	struct task_struct *next, *p, *max;
+	struct sched_dl_entity *max_dl_server;
 	bool fi_before =3D false;
 	bool core_clock_updated =3D (rq =3D=3D rq->core);
 	unsigned long cookie;
@@ -6429,6 +6439,7 @@ restart:
 	 * Tie-break prio towards the current CPU
 	 */
 	max =3D NULL;
+	max_dl_server =3D NULL;
 	for_each_core_cpu_wrap(i, rq) {
 		rq_i =3D cpu_rq(i);
=20
@@ -6452,8 +6463,16 @@ restart:
 		rq_i->core_pick =3D p;
 		rq_i->core_dl_server =3D rq_i->dl_server;
=20
-		if (!max || prio_less(max, p, fi_before))
+		/*
+		 * p->dl_server is only set once @p runs; rank a pick that
+		 * came through a DL server by that server.
+		 */
+		if (!max || __prio_less(max, max_dl_server,
+					p, rq_i->dl_server,
+					fi_before)) {
 			max =3D p;
+			max_dl_server =3D rq_i->dl_server;
+		}
 	}
=20
 	cookie =3D rq->core->core_cookie =3D max->core_cookie;
