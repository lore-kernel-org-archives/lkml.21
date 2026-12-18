Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614213;
	b=ifK63PnwBv3b1qChH5mEB5tWI81cZKSnZxlEHnUVj6ITyDKo2NyyrhuBclTdiElshukr
	 +oI7qcNm7ThR9HGKMH48DJ63nTAINg+N+1zE+BBrPCBByylgPdfEaDTfyVcb/bPh6sZ2E
	 nZfs+A+Ghj7snONZIyxjLSkLM1hJYJ/FX+VgzkFjERscEJdmHGTUMtC/ee5oXv1LTlDQe
	 Ltk47MiG9eU8CKrpYwkDwhRYxp4UPuuI98D/jCMtCIbEz0lBU6V1ehYDTaUflpmlUuG9t
	 44sHtfkTOF6lmjwIfJAQz0OKTOHZRAMaa21sE6YFx+kvBS6IYICTRq7lSgsQMMPHYJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614213;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cOAgk3Mxkh6wULkW7YiJ1w/uk8Q9iLXJU91L/GojJ0Y=;
	b=IaaF31mZtXi0GSJfJnEBCBFFbi6glq9JwSVCiD01JGqaeujlbCZLUPrPWD7XTjCPnygD
	 op0RFK+eUi+mYQKa+2lp1H8G1SQ9shCQ9iZvssvWcTa+hFCeplT5Iwt5cLmQDGR3HbqrQ
	 GiGIHib2g1K7MtlsWj6rlB13ZwxPDiPNHd+5a1WcXqpAfRAhoBUqKZnF6xQegFDEL1vQN
	 y9gSYcKmUN3DXNKog+hCKJyOidZ9zGwfZbgBhyHANnxSmQPsj3Zz0WJNrlwANN+grxbBO
	 LNakr7sxYz1+N21r/aLrmbaRXD0Qphk8ImDR7JNjubXvOE0aTuc5cOU1TMSTCaW7QlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=qvsuATe5;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7404E60A3801
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7404E60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=qvsuATe5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614211;
	bh=cOAgk3Mxkh6wULkW7YiJ1w/uk8Q9iLXJU91L/GojJ0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qvsuATe5/1/6tiqI8ZryKM6MvAmPkn/HkUumegDBRcdWLvYZpouo1VdqnNk9X/Oa3
	 lCbp+FGh90soUCgZZLrsweE3tly7Pb/OEF5mMGLDpzEX5QdTJJYtAHBwxLG0zgUu2B
	 4PWU+Nudj1sWOsjtuCwRzKR9BBBdDWH/qZAtHYL0CAGf1cBWIG/PuOF1Nb6fIooU5c
	 BbZbKBgTY7O1YRjwV6xvpETt3oWJ6TiFq5iQJaDpPQgKN7qp+9rdxtY/oUYcoOFrqP
	 Fdl6PGEnuVFZzzU5BcY/MLdlxxQNv9KZLxRXVIzhgyi0I4sUs+fgJcBYZWg6hB+SH1
	 imS94uqrjHi9A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ8312gNzjKy;
	Fri, 18 Dec 2026 12:16:51 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 46/51] sched/deadline: Count a task that departs as its CPU goes offline
Date: Fri, 18 Dec 2026 12:16:38 -0500
Message-ID: <f1f4d692f2264a5648765197b384f96644bfa270.1797611987.git.mathieu.desnoyers@efficios.com>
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

A task that leaves the class, or dies, before its 0-lag time waits on
dl_departed_list. After a rebuild of the sched domains,
dl_clear_root_domains() puts its bandwidth back in the root domain of
its recorded CPU. The rebuild moves an inactive CPU to def_root_domain.
The clear could then not find the root domain from it, so it drops a
bandwidth recorded on an inactive CPU. So, before the sched domains
change, dl_bw_rebuild_begin() records another active CPU of the same
root domain for each task on the list. The bandwidth is then dropped
only when its root domain has no active CPU left.

But a task can leave the class after dl_bw_rebuild_begin(), before the
clear. A deadline thread that exits while CPU hotplug takes its
recorded CPU offline is enough. Its record stays on the inactive CPU.
The clear would drop its bandwidth, although its root domain still has
active CPUs. Until the 0-lag time of the task, sched_setattr() would
then admit deadline tasks into that root domain beyond its capacity.

Fix this by counting such a task as if it were still in the class. The
clear then counts it on the CPU that the walk of the task list would
pick. A task that departed earlier may run anywhere, under another
policy. The clear keeps such a task on its recorded CPU. A task that
departs during the rebuild ran in the class on a CPU of its mask until
then. dl_task_depart() marks it through dl_bw_skip_gen.
dl_task_undepart() clears the mark of a task that a boost takes off the
list before the clear. After the clear, a stale mark would make
dl_task_depart() count nothing if the task departs again before the
walk reaches it. dl_task_undepart() also marks an exited task that a
boost brings back during the rebuild. The clear now counts it on the
CPU of the walk too. Before, it counted it on its recorded CPU, or
dropped it if that CPU was inactive.

The mark covers two more cases of a task that departs during the
rebuild:
- Its recorded CPU stays active, but the rebuild moves that CPU to
  another root domain, such as a new partition. The clear would count
  the task there, in a root domain that did not admit it.
- A boost brought it back into the class during the rebuild, after an
  earlier rebuild dropped its bandwidth. The clear would skip that
  bandwidth as dropped, and no root domain would count it.

Earlier patches of this series keep departed bandwidth across a
rebuild, but leave this window open. Before them, every rebuild dropped
it. The bug was found by reading, and was not reproduced.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |  6 +--
 kernel/sched/deadline.c | 90 +++++++++++++++++++++++++++++++----------
 2 files changed, 72 insertions(+), 24 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 947dd49e75f8..f4118cb672d9 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -785,9 +785,9 @@ struct sched_dl_entity {
 	 * @dl_bw_skip_gen is the value of dl_bw_gen when a rebuild of the
 	 * accounting left the task out. Before the walk of the task list
 	 * ends, a move of the task can then count the bandwidth. So can a
-	 * boost of a departed task back into the class. dl_task_undepart()
-	 * can also set it one ahead, to ask the next dl_clear_root_domains()
-	 * to count the task.
+	 * boost of a departed task back into the class. dl_task_depart()
+	 * and dl_task_undepart() can also set it one ahead, to ask the next
+	 * dl_clear_root_domains() to count the task.
 	 *
 	 * @dl_bw_resv_cpu is a CPU of the root domain where a cpuset attach
 	 * in progress reserved room for the bandwidth, or -1.
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 12c271b6ff42..af30898bcc9a 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -243,22 +243,26 @@ static unsigned int dl_task_count_cpu(struct task_struct *p);
  *  - One less: the clear wiped the bandwidth. The clear puts back a
  *    departed task, and the walk counts a task in the class.
  *  - Older: an earlier rebuild dropped the bandwidth. A departed task
- *    that is out of the class stays out, unless dl_task_undepart()
- *    marked it one rebuild ahead in dl_bw_skip_gen. A task in the class
- *    is counted again. So is a departed task that a boost brings back
- *    into the class.
+ *    that is out of the class stays out, unless dl_task_depart() or
+ *    dl_task_undepart() marked it one rebuild ahead in dl_bw_skip_gen.
+ *    A task in the class is counted again. So is a departed task that a
+ *    boost brings back into the class.
  *
  * Only equality is compared, so a wrap of the counter is harmless: a stale
  * value would need 2^32 rebuilds to compare equal again.
  *
- * A rebuild still drops the bandwidth in two cases. No root domain then
- * counts it until the 0-lag time. If the recorded CPU goes offline,
- * dl_bw_rebuild_begin() first records another active CPU of the same root
- * domain.
+ * A rebuild still drops the bandwidth when the root domain of the recorded
+ * CPU has no active CPU left. No root domain then counts it until the
+ * 0-lag time. If the recorded CPU goes offline, dl_bw_rebuild_begin()
+ * first records another active CPU of the same root domain.
  *
- *  - The root domain has no active CPU left.
- *  - The task leaves the class while the sched domains are rebuilt,
- *    after dl_bw_rebuild_begin(), and its recorded CPU is not active.
+ * A task can also leave the class while the sched domains are rebuilt,
+ * after dl_bw_rebuild_begin(). dl_task_depart() then marks it, and
+ * dl_clear_root_domains() counts it on the CPU the walk would pick. This
+ * holds even if its recorded CPU goes offline or moves to another root
+ * domain. It also holds if its old root domain has no active CPU left.
+ * Unlike a task that departed before the rebuild, it ran in the class on
+ * a CPU of its mask until it left.
  *
  * release_task() can take a task off the task list before its last
  * schedule. The walk would then miss it. So dl_task_unhash() puts a
@@ -456,9 +460,11 @@ static void dl_task_count_bw(struct task_struct *p, int cpu)
  * leaves SCHED_DEADLINE or dies before its 0-lag time, or release_task()
  * reaps it. The root domain of the CPU recorded with @p keeps the
  * bandwidth of @p. Do nothing if no CPU is recorded: no root domain counts
- * the bandwidth then. If @p is on the list already, leave it there. If the
- * last dl_clear_root_domains() left it out, count it now, unless the sched
- * domains are being rebuilt. The caller holds the rq lock of @p.
+ * the bandwidth then. If @p is on the list already, leave it there. While
+ * the sched domains are rebuilt, mark @p, so that dl_clear_root_domains()
+ * counts it. Outside that rebuild, count @p now if the last rebuild of the
+ * accounting left it out, or has not reached it yet. The caller holds the
+ * rq lock of @p.
  */
 static void dl_task_depart(struct task_struct *p)
 {
@@ -469,6 +475,30 @@ static void dl_task_depart(struct task_struct *p)
 	guard(raw_spinlock)(&dl_departed_lock);
 	if (dl_se->dl_bw_cpu < 0)
 		return;
+	/*
+	 * While the sched domains are rebuilt, mark @p, so that
+	 * dl_clear_root_domains() counts it on the CPU the walk would pick.
+	 * Every caller has @p in the class, or just leaving it, so @p ran on
+	 * a CPU of its mask. Without the mark, the clear goes wrong in three
+	 * cases:
+	 *  - The CPU recorded is going offline. dl_bw_rebuild_begin()
+	 *    recorded an active CPU only for the tasks on the list at that
+	 *    time. So the clear would drop the bandwidth of @p.
+	 *  - An active CPU recorded moves to another root domain, such as a
+	 *    new partition. The clear would count @p there, in a root domain
+	 *    that did not admit it, and that the mask of @p may not reach.
+	 *  - A boost during the rebuild brought back @p with a bandwidth
+	 *    that no root domain counts.
+	 *
+	 * Until the clear, only a release can change the record or dl_bw_gen
+	 * of @p. Every count and every move waits for the end of the
+	 * rebuild. A release takes @p off the list and leaves the mark. That
+	 * stale mark is harmless. Outside an admission, dl_bw is cleared
+	 * right after the release. An admission waits for the end of the
+	 * walk, so its release cannot run before the clear.
+	 */
+	if (dl_bw_rebuilding())
+		WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen + 1);
 	if (!list_empty(&dl_se->dl_departed_node)) {
 		/*
 		 * Count @p now if the last dl_clear_root_domains() left it
@@ -574,6 +604,13 @@ static void dl_task_undepart(struct task_struct *p)
 	 */
 	if (!p->exit_state) {
 		list_del_init(&dl_se->dl_departed_node);
+		/*
+		 * Off the list, @p needs no count from the clear. Clear the
+		 * mark: after the clear, it would make dl_task_depart() count
+		 * nothing if @p departs again before the walk reaches it.
+		 */
+		if (dl_se->dl_bw_skip_gen == dl_bw_gen + 1)
+			WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen);
 	} else if (dl_se->dl_bw_gen != dl_bw_gen && dl_bw_rebuilding()) {
 		/*
 		 * Mark @p one rebuild ahead, so that the coming
@@ -5040,8 +5077,9 @@ void dl_rebuild_rd_accounting(void)
  * back the bandwidth of the tasks on dl_departed_list, which the walk of
  * the task list can miss. Count a task that still runs in the class on
  * the CPU the walk would pick. Put a task out of the class in the root
- * domain of the CPU recorded for it. If that CPU is not active, drop its
- * bandwidth. dl_add_task_root_domain() then adds the deadline tasks.
+ * domain of the CPU recorded for it, or drop its bandwidth if that CPU is
+ * not active. Count a task that dl_bw_skip_gen marks on the CPU the walk
+ * would pick. dl_add_task_root_domain() then adds the deadline tasks.
  */
 static void dl_clear_root_domains(void)
 {
@@ -5110,15 +5148,25 @@ static void dl_clear_root_domains(void)
 				goto left_out;
 			goto count;
 		}
+		/*
+		 * Count a task marked through dl_bw_skip_gen on the CPU the
+		 * walk would pick. dl_task_depart() or dl_task_undepart()
+		 * marked it while the sched domains were rebuilt. It was in
+		 * the class then, so it ran on a CPU of its mask. The mask is
+		 * read without the locks of the task, as above.
+		 */
+		if (dl_se->dl_bw_skip_gen == dl_bw_gen) {
+			cpu = data_race(dl_task_count_cpu(p));
+			if (cpu >= nr_cpu_ids)
+				goto left_out;
+			goto count;
+		}
 		/*
 		 * Skip bandwidth that an earlier rebuild dropped. It is not
 		 * counted now, and its release removes nothing
-		 * (dl_task_release_bw()). Count it anyway if
-		 * dl_task_undepart() asked for it through dl_bw_skip_gen: a
-		 * boost brought an exited task back into the class.
+		 * (dl_task_release_bw()).
 		 */
-		if (dl_se->dl_bw_gen != dl_bw_gen - 1 &&
-		    dl_se->dl_bw_skip_gen != dl_bw_gen)
+		if (dl_se->dl_bw_gen != dl_bw_gen - 1)
 			goto left_out;
 		/*
 		 * Drop the bandwidth of a departed task whose CPU is inactive.
-- 
2.47.3

