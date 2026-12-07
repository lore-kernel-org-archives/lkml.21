Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680374;
	b=joerj/fqUUCgmUUuU70ccTYgU0fezO103DnL1sRrENJYkeheopD9xFP6wgObqyIH0jl/
	 zwQ35VT1p1tU87dWCMvMFg6C77fZEvg8zR/dNurjkYYaYxY4VX4YXIiOWrsYKtxcPG1k8
	 npgSzKCOyRR3Hrjv/nEa0UixaDuocZr1ZeWwz3WSIKR8F7DXYq1OVV8brosBCymZ8T2cR
	 cBSQ0t2Thtr3IVfel5InP3sYF5BFaXXjm+vcC6FOPPb758nL3/BqIYGdWcHtz8zfs5EVu
	 JpJ7yiL15X/WJN0umGotlTdHPPqC+gu2/0WBIj1hT91Ij2YES5soSRZX98nRkjASb8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=IBCXmxc/NxjyZuHG1vKUfKc1gpt3F1+KMhXHhFjeJzM=;
	b=zPk3XV9wKmTbwsna61w5sgXUHdYAkZSjT1n7xRINf3opFPWlvePBVjWxf/zJf/5BH1Qv
	 D0Kq26p7o6EIpYaCxBQZ/AXAD3LSUzj/OEImBGwKphUkxWoz0X9AsGfkY4YxBIg+fHMia
	 304cagZWcyjuhqeTcjFm9d7JS7OoIe9Wn7Y91i8HQRWCT29tHujK29kXqKNo26Knt0xZu
	 APK+kXk7ITb3qM4QPhzW1Y67/j+JHvqo3eZSe9WxzIffnuYymV8hPEJPzFDh3QHmyW0NY
	 /d2urI5CpYFr6SV047jg7EFkP8qvBUedncqzOGc6pJXx8WgIDvBgja+le+dx8tFlHDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Tq3katfp;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7626F606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7626F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Tq3katfp
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWF6w847448
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:52:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=IBCXmxc/NxjyZuHG1vKUfKc1gpt3F1+KMhXHh
	FjeJzM=; b=Tq3katfpUFVRfW3XpRHIanVFVrUkUdPMIS5v8rECMoJKcfzkXm65y
	RTXEdSenQSE2Jp15KaCwdvB+bolHHZ4lNJZ/mBFjX5gLBrNZ9j0etJQcT3xZZvO7
	yrVw/A45sGyj7/SQ4zsoU2Te7dzj5O/Rl600jkmNYBVQaI0OuNKsYXawXflUbJdZ
	ijlcCkmkPKtwDBYnJMWsk8Cmw7yplnlbeqFHxZCc0K0qFza0tBei4sleiCQ+mZ7c
	Hz/YeX/tgwBIVnkBfSatd36rN4FvhNQHy3yVuMe+4jv5XQKC2e41L/BfMOSkJ3ma
	GDdz9MIcm+SltlJisdTtLDkS2KNtfzmKQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd58a8xp1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:52:52 -0800 (PST)
Received: from twshared98787.15.frc2.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 21:52:51 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id D06F0304BC5B0; Mon,  7 Dec 2026 13:52:34 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>
CC: <linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>,
        <changfengnan@bytedance.com>, Keith Busch <kbusch@kernel.org>
Subject: [PATCH 2/4] lib/irq_poll: add timer driven interrupt polling
Date: Mon, 7 Dec 2026 13:52:18 -0800
Message-ID: <20261207215220.2842115-3-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261207215220.2842115-1-kbusch@meta.com>
References: <20261207215220.2842115-1-kbusch@meta.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX6zHdmd35Yo/h
 j6cSbaSrdLzoUW6vHV2mXDpGlK/czKiT/6FSh4SyM7JUPdw3rs2SkwabrmEv+OPRsnSrXxqOhrn
 uJN43SH+bRMgApdb8IUfoNgObZg81aPsKxRMij15YsXZ+lLmNoP7VJ2O34pqcM05lsnrlb7XnWm
 XheQrtKdsYPtVg4x3JBdApVyeG5wGn42jJFd3K0mjBzeKGzAPZKmqsMPjnxmWJsRBFTlZj2545h
 zmS+h0onslZXWuXypEPP8+verF8JSYn/ZktGcQmqrCI6dvJGXEF3YfHjdR9PgxxVQzTfFdCnXSH
 k23E7xPDDE2vb6gA1AGnO7ZxZuhbUPY0WxVCXgMa8yRUOZCLT3GBrZS4EFlJxF7WIGtkCg7maL0
 xCQUY69h4n4+DUxUT9AeIkVwx8rGsX+10N7+ak7fYNVe7ZARZAf2h/bTeolGojiymeQMSZD4pjk
 1u1kDO5ZE1UFNQ0u/xg==
X-Proofpoint-ORIG-GUID: SjUq5gDMNUKmcfLEMXfKm61-TNoOCXgr
X-Proofpoint-GUID: SjUq5gDMNUKmcfLEMXfKm61-TNoOCXgr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX4Bl5SdAovITC
 M+LpVHa2y+LCg/Pz2Rkbx0KKr9JwBcB5jv0ibG0XypF3k6me+2E5ioytBI4ijYhIVtKet14th0L
 h67ub9avvQhyFk2/fffStJbQdmBxI78=
X-Authority-Analysis: v=2.4 cv=A5f5rKWG c=1 sm=1 tr=0 ts=6b172ab4 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=U_y8lYiYyhHBU5rMqhb2:22 a=VwQbUJbxAAAA:8 a=CJDXbXiJGSXbp4RTwtQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

Add irq_poll_timer, which lets an interrupt handler switch its source to
polling: the interrupt is masked without flushing, an hrtimer schedules
the poll function, and the interrupt is re-enabled when the poll
function reports it is done. Drivers keep only the policy of when to
poll.

Based on work by Fengnan Chang.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 include/linux/irq_poll.h |  25 +++++++++
 lib/irq_poll.c           | 114 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 139 insertions(+)

diff --git a/include/linux/irq_poll.h b/include/linux/irq_poll.h
index 16aaeccb65cbd..db9828d090f83 100644
--- a/include/linux/irq_poll.h
+++ b/include/linux/irq_poll.h
@@ -2,6 +2,8 @@
 #ifndef IRQ_POLL_H
 #define IRQ_POLL_H
=20
+#include <linux/hrtimer.h>
+
 struct irq_poll;
 typedef int (irq_poll_fn)(struct irq_poll *, int);
=20
@@ -23,4 +25,27 @@ extern void irq_poll_complete(struct irq_poll *);
 extern void irq_poll_enable(struct irq_poll *);
 extern void irq_poll_disable(struct irq_poll *);
=20
+struct irq_poll_timer;
+typedef int (irq_poll_timer_fn)(struct irq_poll_timer *, int budget,
+				bool *done);
+
+/*
+ * Timer driven polling of an interrupt source: the interrupt is masked =
and
+ * the poll function runs every period, or again right away when it used=
 its
+ * full budget, until it reports @done.
+ */
+struct irq_poll_timer {
+	struct irq_poll		iop;
+	struct hrtimer		timer;
+	irq_poll_timer_fn	*poll;
+	unsigned long		flags;
+	unsigned int		irq;
+	u32			period_ns;
+};
+
+extern void irq_poll_timer_init(struct irq_poll_timer *ipt, unsigned int=
 irq,
+				int weight, irq_poll_timer_fn *poll_fn);
+extern void irq_poll_timer_start(struct irq_poll_timer *ipt, u32 period_=
ns);
+extern void irq_poll_timer_stop(struct irq_poll_timer *ipt);
+
 #endif
diff --git a/lib/irq_poll.c b/lib/irq_poll.c
index 08b242bbdbdf2..fd54b1fb3061f 100644
--- a/lib/irq_poll.c
+++ b/lib/irq_poll.c
@@ -185,6 +185,120 @@ void irq_poll_init(struct irq_poll *iop, int weight=
, irq_poll_fn *poll_fn)
 }
 EXPORT_SYMBOL(irq_poll_init);
=20
+enum {
+	IRQ_POLL_TIMER_POLLING	=3D 0,
+};
+
+static enum hrtimer_restart irq_poll_timer_expire(struct hrtimer *timer)
+{
+	struct irq_poll_timer *ipt =3D
+		container_of(timer, struct irq_poll_timer, timer);
+
+	/*
+	 * Only the poller's exit and irq_poll_timer_stop() cancel the timer,
+	 * so a restart can never race with the next irq_poll_timer_start().
+	 */
+	irq_poll_sched(&ipt->iop);
+	hrtimer_forward_now(timer, ns_to_ktime(ipt->period_ns));
+	return HRTIMER_RESTART;
+}
+
+static int irq_poll_timer_run(struct irq_poll *iop, int budget)
+{
+	struct irq_poll_timer *ipt =3D
+		container_of(iop, struct irq_poll_timer, iop);
+	bool done =3D false;
+	int work =3D 0;
+
+	if (!test_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags))
+		goto complete;
+
+	work =3D ipt->poll(ipt, budget, &done);
+	/* irq_poll still owns @iop and runs it again */
+	if (work >=3D budget)
+		return work;
+
+	if (done) {
+		/* the poll function's accesses must precede the handoff */
+		smp_mb__before_atomic();
+		clear_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags);
+		hrtimer_cancel(&ipt->timer);
+		enable_irq(ipt->irq);
+	}
+complete:
+	/* release SCHED last so irq_poll_timer_stop() can wait on it */
+	irq_poll_complete(iop);
+	return work;
+}
+
+/**
+ * irq_poll_timer_init - Initialize a timer driven interrupt poller
+ * @ipt:       The irq_poll_timer to initialize
+ * @irq:       The interrupt that @poll_fn services
+ * @weight:    The completion budget per poll
+ * @poll_fn:   The poll function
+ *
+ * Description:
+ *     @poll_fn returns the work it did, and sets @done to switch back t=
o
+ *     interrupts. @done is only honored when less than the budget was u=
sed.
+ *     Polling masks the whole interrupt, so it must not be shared, and =
its
+ *     irqchip must mask and unmask from atomic context without a bus lo=
ck.
+ **/
+void irq_poll_timer_init(struct irq_poll_timer *ipt, unsigned int irq,
+			 int weight, irq_poll_timer_fn *poll_fn)
+{
+	irq_poll_init(&ipt->iop, weight, irq_poll_timer_run);
+	hrtimer_setup(&ipt->timer, irq_poll_timer_expire, CLOCK_MONOTONIC,
+		      HRTIMER_MODE_REL_PINNED_HARD);
+	ipt->poll =3D poll_fn;
+	ipt->flags =3D 0;
+	ipt->irq =3D irq;
+}
+EXPORT_SYMBOL_GPL(irq_poll_timer_init);
+
+/**
+ * irq_poll_timer_start - Switch an interrupt to timer driven polling
+ * @ipt:       The irq_poll_timer
+ * @period_ns: Time between polls until the poll function reports done
+ *
+ * Description:
+ *     Must be called from the handler of the interrupt @ipt services. T=
he
+ *     interrupt stays disabled until the poll function reports done.
+ *     @period_ns must not be zero. Does nothing if @ipt is already poll=
ing.
+ **/
+void irq_poll_timer_start(struct irq_poll_timer *ipt, u32 period_ns)
+{
+	if (test_and_set_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags))
+		return;
+	ipt->period_ns =3D period_ns;
+	disable_irq_noflush(ipt->irq);
+	hrtimer_start(&ipt->timer, ns_to_ktime(ipt->period_ns),
+		      HRTIMER_MODE_REL_PINNED_HARD);
+}
+EXPORT_SYMBOL_GPL(irq_poll_timer_start);
+
+/**
+ * irq_poll_timer_stop - Return an interrupt to interrupt driven mode
+ * @ipt:      The irq_poll_timer
+ *
+ * Description:
+ *     Waits for the handler and any running poll function, and leaves t=
he
+ *     interrupt enabled unless the caller has disabled it. The handler =
may
+ *     start polling again afterwards unless the caller prevents it. May=
 sleep.
+ **/
+void irq_poll_timer_stop(struct irq_poll_timer *ipt)
+{
+	disable_irq(ipt->irq);
+	irq_poll_disable(&ipt->iop);
+	hrtimer_cancel(&ipt->timer);
+	/* a poller that used its full budget may still hold the disable */
+	if (test_and_clear_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags))
+		enable_irq(ipt->irq);
+	irq_poll_enable(&ipt->iop);
+	enable_irq(ipt->irq);
+}
+EXPORT_SYMBOL_GPL(irq_poll_timer_stop);
+
 static int irq_poll_cpu_dead(unsigned int cpu)
 {
 	/*
--=20
2.52.1


