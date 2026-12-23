Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031910;
	b=vq5ZwnS9RFdVyyVFbClcdbXLUmfxfm981l83+feNc4o/vxSrsJQ3lX+6eBMZ8qduoVdt
	 a5M5hsIXb7a3xwvkHFAoWtmLwtJm3Y6MNPa1W2b4p0Ock9Mv4VmYDQvEzpwHsE8y7rwgp
	 MORpIpJy/xoBjfOIjtsXt1qVBS9fTFGViVPkE0TsG8VeCV/A6WjcPRh7dVxxotdYR2ehm
	 P9VbjqorTYqU/nE8fowJ9QRtMucWCR5BWZGPy0gNlQmlO7jwcB40fS//uGIwoYO1biKX4
	 PAUpLebqPa5xTZytIX5WNfXCCi51v8qqBkh7lX24gbiWhM3ixx2NA1Hef9JSPGLzA0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031910;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rcZ0XmeqsmR7AOM+9YK4w9OiBELKxVu+OQUQIg3qVBw=;
	b=4qi1iK4gdrki+obC+cBRqTcmQfSevp07KVF/UC0+BPXZoUmEHKX/VBsbR3qQcLEMl3+2
	 djox14j4uTIMnxDE/BCz3OM0DeZ+vZs5HAg370kUBLZv19NWQ1t+1M7HWcBGqFs7Rshbe
	 T2kKmgMCAIci83P9a5c/nGQkPhcw3NHQjLgdrhB0U0I+Rhu7VQtc+arImao64zCmco3Cp
	 dNt1gsQydFZHFEQ8ON6ZuKNU5dc74r4YLlZrl6dWQ1N18l1abrAgqJefS4AxiofFZ3Lkq
	 QfPkbbiKTR3FDodqfagUeDR1f/Zkd9fn5VTt5fBl0sPg4Lo81Xrox0S195C67oct8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=A7qw6IaD;
	arc=none smtp.remote-ip=203.205.221.249
Received: from out203-205-221-249.mail.qq.com (out203-205-221-249.mail.qq.com [203.205.221.249])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649C8606A31A;
	Wed, 23 Dec 2026 13:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 649C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=A7qw6IaD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798031906;
	bh=rcZ0XmeqsmR7AOM+9YK4w9OiBELKxVu+OQUQIg3qVBw=;
	h=From:To:Cc:Subject:Date;
	b=A7qw6IaDZx3meh7rFX//KdriMH8gVBxHmVPYZGSvmmu9lpqLbCULGe+tJHW35lAj7
	 /OtO8+d6LW6+96PA6Y2yctwKMFQW/Ts0E0qx9bY2CW3tMhS/5a/4fdzpGXzmBnWVeA
	 ViDHDqzkFRhfUSiIQG5EXuiv8V+sWD9PelDLrXbU=
Received: from [192.168.3.119] ([2406:280:1003:bf72::a7f])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 49785E9A; Wed, 23 Dec 2026 21:18:23 +0800
X-QQ-mid: xmsmtpt1798031903t0ocnhire
Message-ID: <tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com>
X-QQ-XMAILINFO: NWz9UcDegcjfZmHUtCQc67RTc9OE39zmjACqZdJS3DWJXVIOMHfwzrcp45TYTx
	 F6IwXwxag2NsQ1KD9j2cRADpijiUA1esFxiW+HKjcDucPy7f1Ph56gQzSVRQtz5HuHrlTB7BQ1vT
	 qwjh1nKZw1p9cPKf4erxn9dSXeonYIbmeFd6WilSeF6YmmwZctyTanEZzs+MMlmCU25Frm8eMz7I
	 1E8edc0B1O3CGMAF1l+o4Oq/Y4opwAxzdAAzJkuThvpMmU/WjlrPhUBbmXcg3bptRV2751hmQ62U
	 Vtrh9vscBjkickxlE56nXts2TmaFAAafhqqaAcsGZZkb72E2BU+iqxyRtfBZoXT9r9s83dSIubiX
	 nxzZEZYCiZsY8FwIclEoIRdYHtIBJcopfvMS3mwOlaDOnkhwsMITpeuUJZMLYrqLSVNHP1xnnqKr
	 /kk5kUs9lmXworaXZ6rV6eZJSC+uBWPe14bSOcIZJx/lfGhLE5c81s7LAvg681tR4659JkYBKCDG
	 v8+EXzb6f/t9y8HEvkriAH0bUH1J5BhT62pAqKa4aAL9LZ0Slbmjpq9Pa4vW/ovjI4pxAmKKnhJb
	 18TLClKxeslcLU7ncNBDdhI4vfhQ1Ek+1Kec6vPRAZQhO14tfLBqVlfzXTxTj/C8J7FgwAzksit1
	 eEh3oglHaxd9jqupnRNe8EOUe12KtDSkl/GAHglHTg5AznrXt8dEk5nmAr05pFx0GMwUsl+uVFF7
	 l5Npn0JbKgDXe+AX/KVK+vZ89nqIw5o0+IcoOjae+4VzInmm0st6jm3bkmtNBoZV0NS/uJ3ncsq0
	 lWqkUoA+68d/MOazsNa+05Ki/5nB6IbbCPlFlIf30V6OyLdsbXaJeyTpbP+Z5Wq+SspyYx7+OaNK
	 6tReNH7ftCF8Z7w0503A9DyNwy5bkziXWfdNKATNFE8DkKBR0vR7bChaRAuAhjxfaOuSy+d2cwm0
	 L/FZtFMxQDsjDWX57grG5a69OC0Blm0uYIQc3ud6zuk9PTg8ZVFyB01WvWbbCbneFWXFncpg95oB
	 cs/Vqiv5iXiSVW4tPur6DGKOqzZaIicoWShENYzWGoRoobPsi5ZWqxRoKXoJH3cPLoD/2nQXMZeP
	 QDuJK52ij8LDgp/yQPV9ZZW0yyQHihFdtujNFW0zGX9IYyf0dwlXmYwIKcZMT30pt8OOXRSCAxWJ
	 oRd/WyCgW5oHuKCOWmf8SJL7al2hjAnmACklj/cQh0a1eZxw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-USESPAMBG: true
From: pikaball <pikaball@foxmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>,
	pikaball <pikaball@foxmail.com>
Subject: [PATCH net] net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()
Date: Wed, 23 Dec 2026 21:17:32 +0800
X-OQ-MSGID: <20261223131732.b251d18a-1-pikaball@foxmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

qfq_dequeue() caches q->in_serv_agg in a local pointer before calling
qfq_peek_skb(), which invokes the active child qdisc's ->peek()
callback. A child qdisc may drop its last queued packet during ->peek()
(for instance sch_netem feeding a zero-limit child qdisc) and call
qdisc_tree_reduce_backlog(), synchronously re-entering
qfq_qlen_notify() -> qfq_deactivate_class() -> qfq_deactivate_agg().

When that occurs for the last active class of the current in-service
aggregate, qfq_deactivate_agg() already charges it and selects a new
q->in_serv_agg via qfq_choose_next_agg(), unlinking that newly chosen
aggregate from its group slot with hlist_del() (setting pprev to
LIST_POISON2) and advancing grp->S.

Once qfq_peek_skb() returns NULL (len == 0), qfq_dequeue() continues
with its stale local in_serv_agg pointer and invokes
qfq_choose_next_agg() a second time:

1. If another aggregate is eligible, the second qfq_choose_next_agg()
   overwrites q->in_serv_agg and strands the previously chosen
   aggregate: it still holds active queued packets, is no longer
   q->in_serv_agg, and has already been unlinked with LIST_POISON1/2.
   Subsequent class deletion, qdisc reset, or netns teardown enters
   qfq_slot_remove() and faults in hlist_del() on LIST_POISON2:

  [    5.827915] Oops: general protection fault, probably for non-canonical address 0xfbd59c0000000024: 0000 [#1] PREEMPT SMP KASAN NOPTI
  [    5.830230] KASAN: maybe wild-memory-access in range [0xdead000000000120-0xdead000000000127]
  [    5.832782] RIP: 0010:qfq_deactivate_agg+0x1a3/0xc40
  [    5.842289]  <TASK>
  [    5.842538]  qfq_qlen_notify+0x1b8/0x260
  [    5.843489]  qdisc_tree_reduce_backlog+0x13f/0x440
  [    5.844013]  qfq_delete_class+0x24a/0x530
  [    5.845912]  tc_ctl_tclass+0xf5e/0x1230
  [    5.851647]  rtnetlink_rcv_msg+0x37a/0xab0

2. If no further aggregate is eligible on the second call,
   qfq_choose_next_agg() returns NULL and qfq_peek_skb(NULL, ...)
   dereferences a NULL pointer.

Reload q->in_serv_agg and retry whenever q->in_serv_agg changes or the
peeked class becomes inactive across qfq_peek_skb() (bounded because
each deactivation removes an active class and reduces sch->q.qlen), and
return NULL when qfq_choose_next_agg() finds no eligible aggregate.

Discovered by an AI code review agent and reproduced in QEMU (KASAN) on
an unmodified kernel without error injection: attach a root qfq qdisc
with two classes on lo, place sch_netem (delay) feeding a zero-limit
child pfifo under the first class and a normal pfifo under the second,
enqueue one packet into each class, let the delayed packet expire on
peek, and delete the second class.

Before this patch, deleting the second class faults on LIST_POISON2 in
qfq_deactivate_agg(). Tested against the reproducer in QEMU after this
patch, confirming clean packet delivery from the second class and clean
class deletion and qdisc teardown; tc-testing selftests were not run.

Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR cost")
Cc: stable@vger.kernel.org
Signed-off-by: pikaball <pikaball@foxmail.com>
---
Note: A separate stalled series on netdev from Nov 2026
(https://lore.kernel.org/r/20261112164954.2786444-2-Jeremy.Jean@oss.cyber.gouv.fr,
currently in changes-requested due to issues in its deferred_enqueues
replay logic for duplicating netem) also touched qfq_dequeue() peek
revalidation. The crash fixed here does not involve netem duplication
or recursive qfq_enqueue(); it triggers via ordinary drop-on-peek ->
qdisc_tree_reduce_backlog() -> qfq_qlen_notify() and needs only the
minimal qfq_dequeue() recheck above.

 net/sched/sch_qfq.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
index 3e2b40b..bdade13 100644
--- a/net/sched/sch_qfq.c
+++ b/net/sched/sch_qfq.c
@@ -1104,17 +1104,24 @@ static void qfq_schedule_agg(struct qfq_sched *q, struct qfq_aggregate *agg);
 static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
 {
 	struct qfq_sched *q = qdisc_priv(sch);
-	struct qfq_aggregate *in_serv_agg = q->in_serv_agg;
+	struct qfq_aggregate *in_serv_agg;
 	struct qfq_class *cl;
-	struct sk_buff *skb = NULL;
+	struct sk_buff *skb;
 	/* next-packet len, 0 means no more active classes in in-service agg */
-	unsigned int len = 0;
+	unsigned int len;
 
+retry:
+	in_serv_agg = q->in_serv_agg;
 	if (in_serv_agg == NULL)
 		return NULL;
 
-	if (!list_empty(&in_serv_agg->active))
+	len = 0;
+	skb = NULL;
+	if (!list_empty(&in_serv_agg->active)) {
 		skb = qfq_peek_skb(in_serv_agg, &cl, &len);
+		if (q->in_serv_agg != in_serv_agg || !cl_is_active(cl))
+			goto retry;
+	}
 
 	/*
 	 * If there are no active classes in the in-service aggregate,
@@ -1151,7 +1158,11 @@ static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
 		 * choose the new aggregate to serve.
 		 */
 		in_serv_agg = q->in_serv_agg = qfq_choose_next_agg(q);
+		if (!in_serv_agg)
+			return NULL;
 		skb = qfq_peek_skb(in_serv_agg, &cl, &len);
+		if (q->in_serv_agg != in_serv_agg || !cl_is_active(cl))
+			goto retry;
 	}
 	if (!skb)
 		return NULL;
-- 
2.56.1

