Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410933;
	b=eIbMAjucb3cfx0RXOXcB96TNbYD9SzlDLjll+W66+yaKXOAuXCGjo7nw08uMtuRhLcdt
	 vjPKp5cJggn8MLPQjS4sXikkm6gixpE7w7NNezyiCFkP5y2Y+ipul3cX8yYKHWHjK2s1s
	 RLvt/PF34jXiRC1sF0Lc2h02tOVEgUae4dgGm+NcQ86WQkMO4B5vXJC1g6O0A/ZYJ4axA
	 ZqltTeUnVZT07/dxosblh5Qie6HwdgeEcX8lwo5MBqRjDsYsjx9iho0T8uitSns7h7GIK
	 DUmdpO8dL7ROlQ8G9PFDfET78qztMg0YeLQ6yp+nwiP/jBYel0pMZtLzh5YOFvTczMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aT2O66sAfgUuYlAczCe76Pv4NlZbWz0rzCEWt/DtTfk=;
	b=z4c8Wn5VSoSdjMg0nZGsv19TJkGW107aeq1H8vJrlpLb0cTwGPKT2APOc5fUPwpXXHIO
	 YuWklbh1DNY6tHctbObNUXmUu2lQ4bOfU0yzv/33Xe0TYOLrjLgXLpnVaGFRN4OBMj93G
	 ODrSxdyys5whHuf8y//sw+OL9qLrKOBOIuttkBumYTwp57u4Oxmt5X/Xek9+ys6l1ffhd
	 ke7uCU+q5sFCzw4W4Hr3/tTLQfPmXEkxNA0RKzbmCA3jK7itrjmcE0aAl83l9gsc7B5JS
	 0fW3WvYUTLLxVDwkYncGF04SQFpS3S7CAnBoPDp4dKW4A9jlyJmzB36boYL6A/0SnUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBPToGf2;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77221606A686
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77221606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBPToGf2
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so2560741eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410932; x=1797015732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aT2O66sAfgUuYlAczCe76Pv4NlZbWz0rzCEWt/DtTfk=;
        b=hBPToGf2kbVBjdR5wKyQx2wadcsFdz0LhhXCUyGAo5PG0axDF8/gC79eJWwoS19YtK
         JCaN5YXCFhhO3H7H7ySBTatWkpEznSnr35pYsi+NU3v7vLkkJ27t4peJWSaMrO8R3qPW
         gFHN2jSdD6IMYxXN+JihKW/D1Yv6mX4PPguAjfNWpjFXmQhEWB5jXFIrP6558YJklqIg
         MpVWOdpbhbMzIrlkqE0ek7n5F8Y9TBYCvHirj3XGPJSTptwIoXUCGn1/uJp1c5ONrEAF
         JwoiW7+XFhfNxZWE+Q8O1AschuzpCZCIcM3XersgzGEQMV5ET4TNYPK0E6enm9G6wbA9
         3q7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410932; x=1797015732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aT2O66sAfgUuYlAczCe76Pv4NlZbWz0rzCEWt/DtTfk=;
        b=dxV+InZh82yZnoMoHFCuR4aVfQUJKDiXeKkQTnzC36X9ez8ZV5iUtIKzFufgJ0rJvO
         /3FgFTydQav/l/hbvWdajLTySNOKelGG2Ylz28uK30NPxtBdHWfhIuZGmlSodxt6jfZO
         x6u4+I1bHIpFvd7oWrFhHjSMMYirQjL3RI38h+4+V/4owKhNQEupO9I2EA+C3CemIubb
         RHMbLWn4X0oSGm+LDXH50MKRJP+gSIkrhfxnhBH7s7U6x6X8UpqnrXFhKTjnqilo8VB9
         kNGPkyEC4rqW+uo+/jAM18nr/KDBTLiQIeNWqR5nh2/Qreis/EdLdq0sFe8qmsJDz5UF
         K4bQ==
X-Forwarded-Encrypted: i=1; AL+hErG+R8t1JOwfCLbvzFj7TEwmadAQ8XmGbAA055M00ohAMcrW6uTKWei3IZ5Zbl4RqiK8XMRna/aXI9ALmJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFboVHWbX5XIhcMg8FKD4R3N63h+06KA2MHjJ3aCTbgEA/2pVz
	Hn8/r5p961lRoMJChl+jpTBLETjX1WUBO3q+EfEsctQyyAoniCsFogSD
X-Gm-Gg: AZFdTZcpoQ+4ieQJ6CtMfU8KetIpGA0r1eWln3iztQicIsTHww9/I9PbM6FKUoGroBz
	RFv5kb9Yi925u+yT6A9z3Y5QCLj+ffhPu8/l3g0hXJ9w0ObTMUSTQ8kZJ9e/QS4k5shqRQKYe8q
	1nGxB+pz9/ahTMeR9+8u3PkKljIkuuRvmiR9kMm7xgR+ZWsd/9Rf4ws+2Qe5lnRRsw43Kay8Jg5
	Y0X9n/v5iUNzIwr0HSFubWWWU182jYTkeugmIonEXEww92UT/+6pqOMl/bTUfCq+gGd6ay5OnBj
	ErFtjiXbSFAHcxOrkurIC06putsZkSmvpjlFaoiBG0efiwILYzlXnkNBlTPg8RKcj65Oz+gnJnK
	SMBsW8nBL84Oe42Yv+Tsd2ti/tePhmpxCqrJxecuAl5i7CN5IS4mPy3hyViqZJtuvrezOYEOgrj
	0N5HRbgmqYmSKLgKpl0eYyDIdxgdIdkmgnZdfnTJr117/bilTiI/rvt5q+gxBLFYF2onXoHBxL0
	leyxIbJxANvrySjjIyMl2H0AjpB9b+Nde4LF8nqc6Qy5lfZXDGh8mJDA9d/nwybPC+oetjugO7j
	t6LW/Vdq2mX3z1ulft4s6Rk1+KlIG7+Tpb3TUVC5Qwv8ZpN3svA83jJCXqTI4QGzwuihhcCOhjU
	+kHS3H/AfeBpnNv7qC+SsPyyj04t6Q0JoCfZi
X-Received: by 2002:a05:7301:1:b0:386:a554:1074 with SMTP id 5a478bee46e88-387521cecc3mr2482133eec.25.1796410932433;
        Fri, 04 Dec 2026 11:02:12 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm10616966eec.25.2026.12.04.11.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:12 -0800 (PST)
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
Subject: [PATCH net-next v11 1/4] net/sched: sch_fq_pie: add per-flow statistics via class ops
Date: Sat,  5 Dec 2026 00:31:40 +0530
Message-Id: <20261204190143.633361-2-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204190143.633361-1-hemendranaik@gmail.com>
References: <20261204190143.633361-1-hemendranaik@gmail.com>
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
- vars.accu_prob

The changes here have a companion iproute2 change,
"tc: fq_pie: add support for printing per-flow PIE statistics".

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 include/uapi/linux/pkt_sched.h |  17 ++++++
 net/sched/sch_fq_pie.c         | 108 +++++++++++++++++++++++++++++----
 2 files changed, 114 insertions(+), 11 deletions(-)

diff --git a/include/uapi/linux/pkt_sched.h b/include/uapi/linux/pkt_sched.h
index 490efd288526..fef848eaaab2 100644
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
@@ -963,6 +978,8 @@ struct tc_fq_pie_xstats {
 	__u32 new_flows_len;	/* count of flows in new list */
 	__u32 old_flows_len;	/* count of flows in old list */
 	__u32 memory_usage;	/* total memory across all queues */
+	__u32 type;
+	struct tc_fq_pie_cl_stats class_stats;
 };
 
 /* CBS */
diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index 5982847df8f8..d66fd56bfaed 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -190,17 +190,17 @@ static int fq_pie_qdisc_enqueue(struct sk_buff *skb, struct Qdisc *sch,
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
 	q->stats.dropped++;
-	sel_flow->vars.accu_prob = 0;
+	WRITE_ONCE(sel_flow->vars.accu_prob, 0);
 	qdisc_drop_reason(skb, sch, to_free, reason);
 	return NET_XMIT_CN;
 }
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
@@ -563,7 +567,89 @@ static void fq_pie_destroy(struct Qdisc *sch)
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
+				((u64)READ_ONCE(flow->vars.avg_dq_rate)
+				* PSCHED_TICKS_PER_SEC) >> PIE_SCALE;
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
2.43.0

