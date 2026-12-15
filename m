Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360906;
	b=yLpaiH9x+sKIImBCc/EHutvvsS4XRVdY6hFee+KNYRjZXdWP4x3JbkTb03uawGfqb+fy
	 Lr1BC7LOeC5ifzAvimsVwMW7Un39amU4YrjH2+gbxqYAmgd+glnviTKbAI21RFqrOp1WH
	 AizvXD1dT8UHXuJt9xNUUQ5DaslLMmAGI8JGehOL2h9UYOgFFXmF6bzM8tiZmu1tUAT1I
	 YLYmJM5J6Tcomv4oZmUHulbwtCKMD83ufC7HZPl/f4rhalKtIx76ZUhfV52bUdRVTU802
	 J0aO0F0+6NzChqIhs9bYB4ALVq/ZCSD02L0w8juSHt2T7/uvO82Ug3nCSSa21UoNZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7SRLKOdnSag4GYpFsYi2BT1MgETUeluZdSaPq6+hTRQ=;
	b=3LcQpgLuH9A8QNSR3vefaaXCOPVWnrfPfwJA9Cw5AmltYnBnIDc6WqN6aOO/yNJrtgJS
	 1ce4TEBv6ndaYKNXRuQa1sC6B/VotMO6L/R8xQN+VIb5Map9Xp4c0eK3s8BN3qr9F9g3S
	 89O6PRd9UANr7PDStkxM+PXiX4m3XDyUEm5oXj2e7wEzPC0UZgP8wkNBjIZXs7rurCES8
	 +uFUgpUISpYSM52PBAE5q8jc6hMNyxrrs6ijBwT+LNYykOsZoiB7UXQzFR+mO0mi5RV++
	 adjgY35v3FptlEI51J7sz2yfIJfphtB0hxomMSMAk+IU2FhwJ/8ONY2viBlvhhqP7+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+wp2BcI;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2871A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2871A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+wp2BcI
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so512913b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360905; x=1797965705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SRLKOdnSag4GYpFsYi2BT1MgETUeluZdSaPq6+hTRQ=;
        b=l+wp2BcI/5bO8OlHtuIRn1Ql6Nqje7Nj52Okhiegz0DAvI3DMgkqPO9eEJyAfHpPVZ
         ZAqI4aynuaoCrWwNjhGvzsBgf0j8z2YzAIc6Q5Cz7ZbS/6WOJSiWLhqL3346FIRRkhpx
         3ZBSF64+ygOBKPbkNQRZZE08173iDCgRkVK35VTWsA8It3EaGb7NeMNsmEHVgFKQLSUr
         XlALFhUPFyld0UBehjfos+K8BKXO2iKFhALAUuT21xFtdciTEZXoJi83qw34Q+uZO27t
         eCh4Xl6bT0WutFWL32QmXIBxw6U4fMxjGMKQEyFEMNCkjVI4T1/hooYGP35C+n+THDDr
         c1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360905; x=1797965705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7SRLKOdnSag4GYpFsYi2BT1MgETUeluZdSaPq6+hTRQ=;
        b=V+Tf2bN8jYN71+3tPEVs+cz9JdBXa81OMJhv/RCFi5C86Ud7aOOpKMwQ8v/J0XWrRD
         G9yzZiOYCk2sbhNVdzhETZCF7YOQ0blvbu4DdgpLzs1I4Vx8TlA9CiszyqubD6PF18LB
         ZNNkVQK70CnxV05XeKZGgnjiKZiqa7CJf/wO3W8p3wC7vl56rCG7KGoYkRuIOoHEQR4X
         4h4WvytEs2IaO3fNJ3NHnzt5bO1hT2Sb++E5vDEgQNoLvRAyn8387bAzR3oRf8ZC6OAa
         hSYubEaodreaHB9uYgWO0jR4wxyiOLHjToS5JxdxT2mSwbcaFP1b+WN1pcIgMyZYBF+k
         fmKg==
X-Forwarded-Encrypted: i=1; AL+hErGU02fvibiB0D6SIkf7ttpHvneYlInCVAJAjXn5WKMtcObiVSMmhmDnT4P+YNS2eVFKsQFWfX7/FgFBrf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBmgDGj2ciMXHyQB4y66QU0o4G5v5ipSretng7sLfCSsFmd6TF
	y49Bl6SMPPwima7LtYKk8kxR6UYBvQRGRPWy0VaDu8+H9ooTMqzFum2h
X-Gm-Gg: AZFdTZdLNK/9X/VVowIU9vE85FGBSYyguXGp+H00CHoXV5lrg+zfruYO+bJcwH+uruW
	3wN9YXd5nZy1EGGqiHu0g4N/K9Ugoeq8FtrqtE8PJbY5UHtWdMtp/EPvUko2WeTgrnFyeacGcko
	y4CY8rTCWeMQC3SRv4NrC42TUdT0vV0Fcy5AHYVWb4HjHvJihuujz0gQT4NwuLkdZwP2agdYnhS
	OuZJwJsWk0E+XoVxcEwL2k8VShsLR1lwGb58z0t+ttbiI273vtv/OWJw/CG6cRGY0PZt3NGGN0b
	OM32vBiVMiDMKGsakvEXzW5VkrQgahjPOid0NLuZM1pcXyKvgE7PIMPwUpSMfMGwDQ/g3Ar0PMc
	Wj9y2kDx2vw6Zm599tCBruw4msY3mMkYDqNKeJeWfwg+sSyAf28KIlDS6qvWNaKXHacSIImM0Rc
	gcQbEwv70KgUB6mrsXOxaj4oLIFryam02GhdsfWlFpQA5jN/bj3TONBpZk8JLVRgNxlWdam88Eh
	epRv1XJ8IioS4xB2b/XItK8sKELbXCJuOCbqeexLgp4GE6KP8Lm898fiaSB14QxrVcDXnqthcvj
	OZMOc1wVzVQzCSrVLtA2E++pZcg6CrT29OzfMjp5zmYzldu5MxbISq7nVwRM6WNLVU3WQgP+zLF
	rcE5pH13XTyu8kfef16u1URsR65Y=
X-Received: by 2002:a05:6a00:3cd2:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8ef4f308728mr2675510b3a.38.1797360905290;
        Tue, 15 Dec 2026 10:55:05 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.54.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:55:04 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v12 1/4] net/sched: sch_fq_pie: add per-flow statistics via class ops
Date: Wed, 16 Dec 2026 00:24:31 +0530
Message-Id: <20261215185434.389210-2-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215185434.389210-1-hemendranaik@gmail.com>
References: <20261215185434.389210-1-hemendranaik@gmail.com>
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

FQ-PIE schedules independent PIE controllers per flow but exposes no
per-flow AQM state. Without class-level statistics there is no way to
observe the per-flow drop probability, queue delay, deficit or dequeue
rate from userspace.

Extend tc_fq_pie_xstats with a type discriminator and tc_fq_pie_cl_stats
for per-flow metrics. The nine existing __u32 counters keep their
offsets, type is appended at offset 36 and class_stats follows it,
growing the structure from 36 to 64 bytes.

Wire up fq_pie_class_ops with walk, dump, and dump_stats only so that
'tc -s class show' reports per-flow state (prob, delay, deficit,
avg_dq_rate - the last if dq_rate_estimating is enabled). leaf and find
are also added, but as required stubs. Filter attachment callbacks
(.tcf_block, .bind_tcf, .unbind_tcf) are omitted.

Used WRITE_ONCE() macro to guard following variables:
- deficit
- qlen
- backlog

The changes here have a companion iproute2 change,
"tc: fq_pie: add support for printing per-flow PIE statistics".

An iproute2 without the companion change in this commit still calls
fq_pie_print_xstats(), which only understands the first 36 bytes.
Those are always zero for a class dump, since fq_pie_dump_class_stats()
never touches them, so it prints a plausible but misleading all-zero
class instead of refusing to decode. The reverse direction is safe: the
companion change's fq_pie_print_xstats() copies only the bytes it
receives into a zeroed buffer, so a 36-byte payload from an older
kernel leaves type at 0 (TCA_FQ_PIE_XSTATS_QDISC) and prints the
familiar qdisc counters as before.

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 include/uapi/linux/pkt_sched.h |  19 ++++++
 net/sched/sch_fq_pie.c         | 110 +++++++++++++++++++++++++++++----
 2 files changed, 118 insertions(+), 11 deletions(-)

diff --git a/include/uapi/linux/pkt_sched.h b/include/uapi/linux/pkt_sched.h
index 490efd288526..257c78013e12 100644
--- a/include/uapi/linux/pkt_sched.h
+++ b/include/uapi/linux/pkt_sched.h
@@ -953,6 +953,21 @@ enum {
 };
 #define TCA_FQ_PIE_MAX   (__TCA_FQ_PIE_MAX - 1)
 
+enum {
+	TCA_FQ_PIE_XSTATS_QDISC,
+	TCA_FQ_PIE_XSTATS_CLASS,
+};
+
+struct tc_fq_pie_cl_stats {
+	__u64 prob;			/* current probability */
+	__u32 delay;			/* current delay in microseconds */
+	__s32 deficit;			/* number of remaining byte credits */
+	__u32 avg_dq_rate;		/* current average dq_rate in
+					 * bytes/second
+					 */
+	__u32 dq_rate_estimating;	/* is avg_dq_rate being calculated? */
+};
+
 struct tc_fq_pie_xstats {
 	__u32 packets_in;	/* total number of packets enqueued */
 	__u32 dropped;		/* packets dropped due to fq_pie_action */
@@ -963,6 +978,10 @@ struct tc_fq_pie_xstats {
 	__u32 new_flows_len;	/* count of flows in new list */
 	__u32 old_flows_len;	/* count of flows in old list */
 	__u32 memory_usage;	/* total memory across all queues */
+	__u32 type;		/* TCA_FQ_PIE_XSTATS_QDISC (0)
+				 * or TCA_FQ_PIE_XSTATS_CLASS (1)
+				 */
+	struct tc_fq_pie_cl_stats class_stats;
 };
 
 /* CBS */
diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index a5e2a83efb67..15605155207c 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -190,12 +190,12 @@ static int fq_pie_qdisc_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		if (list_empty(&sel_flow->flowchain)) {
 			list_add_tail(&sel_flow->flowchain, &q->new_flows);
 			q->new_flow_count++;
-			sel_flow->deficit = q->quantum;
-			sel_flow->qlen = 0;
-			sel_flow->backlog = 0;
+			WRITE_ONCE(sel_flow->deficit, q->quantum);
+			WRITE_ONCE(sel_flow->qlen, 0);
+			WRITE_ONCE(sel_flow->backlog, 0);
 		}
-		sel_flow->qlen++;
-		sel_flow->backlog += pkt_len;
+		WRITE_ONCE(sel_flow->qlen, sel_flow->qlen + 1);
+		WRITE_ONCE(sel_flow->backlog, sel_flow->backlog + pkt_len);
 		return NET_XMIT_SUCCESS;
 	}
 out:
@@ -254,7 +254,7 @@ static struct sk_buff *fq_pie_qdisc_dequeue(struct Qdisc *sch)
 	flow = list_first_entry(head, struct fq_pie_flow, flowchain);
 	/* Flow has exhausted all its credits */
 	if (flow->deficit <= 0) {
-		flow->deficit += q->quantum;
+		WRITE_ONCE(flow->deficit, flow->deficit + q->quantum);
 		list_move_tail(&flow->flowchain, &q->old_flows);
 		goto begin;
 	}
@@ -276,9 +276,9 @@ static struct sk_buff *fq_pie_qdisc_dequeue(struct Qdisc *sch)
 		goto begin;
 	}
 
-	flow->qlen--;
-	flow->deficit -= pkt_len;
-	flow->backlog -= pkt_len;
+	WRITE_ONCE(flow->qlen, flow->qlen - 1);
+	WRITE_ONCE(flow->deficit, flow->deficit - pkt_len);
+	WRITE_ONCE(flow->backlog, flow->backlog - pkt_len);
 	q->memory_usage -= get_pie_cb(skb)->mem_usage;
 	pie_process_dequeue(skb, &q->p_params, &flow->vars, flow->backlog);
 	return skb;
@@ -511,7 +511,11 @@ static int fq_pie_dump(struct Qdisc *sch, struct sk_buff *skb)
 static int fq_pie_dump_stats(struct Qdisc *sch, struct gnet_dump *d)
 {
 	struct fq_pie_sched_data *q = qdisc_priv(sch);
-	struct tc_fq_pie_xstats st = { 0 };
+
+	struct tc_fq_pie_xstats st = {
+		.type	= TCA_FQ_PIE_XSTATS_QDISC,
+	};
+
 	struct list_head *pos;
 
 	sch_tree_lock(sch);
@@ -547,7 +551,7 @@ static void fq_pie_reset(struct Qdisc *sch)
 		/* Removes all packets from flow */
 		rtnl_kfree_skbs(flow->head, flow->tail);
 		flow->head = NULL;
-		flow->backlog = 0;
+		WRITE_ONCE(flow->backlog, 0);
 
 		INIT_LIST_HEAD(&flow->flowchain);
 		pie_vars_init(&flow->vars);
@@ -565,7 +569,91 @@ static void fq_pie_destroy(struct Qdisc *sch)
 	kvfree(q->flows);
 }
 
+static struct Qdisc *fq_pie_leaf(struct Qdisc *sch, unsigned long arg)
+{
+	return NULL;
+}
+
+static unsigned long fq_pie_find(struct Qdisc *sch, u32 classid)
+{
+	return 0;
+}
+
+static int fq_pie_dump_class(struct Qdisc *sch, unsigned long cl,
+			     struct sk_buff *skb, struct tcmsg *tcm)
+{
+	tcm->tcm_handle |= TC_H_MIN(cl);
+	return 0;
+}
+
+static int fq_pie_dump_class_stats(struct Qdisc *sch, unsigned long cl,
+				   struct gnet_dump *d)
+{
+	struct fq_pie_sched_data *q = qdisc_priv(sch);
+	struct gnet_stats_queue qs = { 0 };
+	struct tc_fq_pie_xstats xstats;
+	u32 idx = cl - 1;
+
+	if (idx < q->flows_cnt) {
+		const struct fq_pie_flow *flow = &q->flows[idx];
+
+		memset(&xstats, 0, sizeof(xstats));
+		xstats.type = TCA_FQ_PIE_XSTATS_CLASS;
+		xstats.class_stats.prob =
+			READ_ONCE(flow->vars.prob) << BITS_PER_BYTE;
+		xstats.class_stats.delay =
+			div_u64(PSCHED_TICKS2NS(READ_ONCE(flow->vars.qdelay)),
+				NSEC_PER_USEC);
+		xstats.class_stats.deficit = READ_ONCE(flow->deficit);
+		xstats.class_stats.dq_rate_estimating =
+			READ_ONCE(q->p_params.dq_rate_estimator);
+
+		if (xstats.class_stats.dq_rate_estimating) {
+			xstats.class_stats.avg_dq_rate =
+				min_t(u64,
+				      ((u64)READ_ONCE(flow->vars.avg_dq_rate) *
+				       PSCHED_TICKS_PER_SEC) >> PIE_SCALE,
+				      U32_MAX);
+		}
+
+		qs.qlen    = READ_ONCE(flow->qlen);
+		qs.backlog = READ_ONCE(flow->backlog);
+	}
+	if (gnet_stats_copy_queue(d, NULL, &qs, qs.qlen) < 0)
+		return -1;
+	if (idx < q->flows_cnt)
+		return gnet_stats_copy_app(d, &xstats, sizeof(xstats));
+	return 0;
+}
+
+static void fq_pie_walk(struct Qdisc *sch, struct qdisc_walker *arg)
+{
+	struct fq_pie_sched_data *q = qdisc_priv(sch);
+	unsigned int i;
+
+	if (arg->stop)
+		return;
+
+	for (i = 0; i < q->flows_cnt; i++) {
+		if (list_empty(&q->flows[i].flowchain)) {
+			arg->count++;
+			continue;
+		}
+		if (!tc_qdisc_stats_dump(sch, i + 1, arg))
+			break;
+	}
+}
+
+static const struct Qdisc_class_ops fq_pie_class_ops = {
+	.leaf		=	fq_pie_leaf,
+	.find		=	fq_pie_find,
+	.dump		=	fq_pie_dump_class,
+	.dump_stats	=	fq_pie_dump_class_stats,
+	.walk		=	fq_pie_walk,
+};
+
 static struct Qdisc_ops fq_pie_qdisc_ops __read_mostly = {
+	.cl_ops		= &fq_pie_class_ops,
 	.id		= "fq_pie",
 	.priv_size	= sizeof(struct fq_pie_sched_data),
 	.enqueue	= fq_pie_qdisc_enqueue,
-- 
2.34.1

