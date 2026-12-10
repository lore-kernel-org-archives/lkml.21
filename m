Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926613;
	b=oVodDGVjKS+NeYxtvriOZ6jG6DzGIb8h7eghTC1pTILH/DVb2E2DG1CwSb4cI8JeqVam
	 f6rNkXqflGgBVP4KOqhoaeYuNwYL79zMoni6yZHFWBMzVGiV95yr8/s7Mf3nbwybDiiFD
	 asSXIY3YwAkLsU1m4A1OWE/KYS5iHf3CiA9rX3A2my5V2uK8LGqoJIeFalpTKgTLRTJdb
	 mTHoVqe+RxuOeSI/vz+MU57nhTJLy/du02UgEXxlkqAv2r5yRi2zkVXfnjcxxVadulyQ+
	 B/Lrzpl//6+krVED2TgTlXPg1YcjCfqIXs0VaMGH7H2hqxq8g6UIFPeuksNEj3g6yHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NZBLuLncm+eaf6Ahh0id/pXZULawO8q2eIxOP4WEdDk=;
	b=XABCa1l73I3JSnK/VeVF+jq5B6pBvxFvw5H6Xq7tVlsF1amYSHlUDE62MOoHRpaMaxUX
	 ELsHzuH5VlkT+mcOufsgJAHe7wgDw/jfPZWivTpCLPIfdZIIaxHOVdAr28QXYX8LDCEfk
	 mjaXn225ROZB8chcnIPXsD3ZvKK9kgPF17xXEutywrapiCM4CIKQldvm4mSzV1kylLqgk
	 wse6N/9bO8YBTEphC7IetNk4zJGhq5IhPqO11ogWsB1H9n+Q1oyUPgkbOgZsG8Uoo0wwQ
	 Wk4J3yl95uW+8/GqATvJI3wi13qMjWvLfuZllPt2ENUr9r07jkd6aKVS6MryZc2H72Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSjMF95Z;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E421D606A687
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E421D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSjMF95Z
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so806537b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926611; x=1797531411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZBLuLncm+eaf6Ahh0id/pXZULawO8q2eIxOP4WEdDk=;
        b=kSjMF95ZhI2u/l9tmKGvtQH/boNQbV/NBwg5M2RcMXZJKbi7riDbXLW/abCEYfpyCw
         XF/ZWMcgHWLwgTV5n8HEqhZubItK4h2E/ckON5scwrHe0H63AtMrD3eXTyxU+v1uyVyp
         0EDx558V3cnqAezjxvP7i4VRfUKEYC7hYidprJPaZlDdlK3t8cLHjB7KKDsgh7Wlt7nk
         wOck5RS2aTPlTDabaTONqsYD54IR1Z0X352sDiHl+tmX83ubnSFuVeIm9pG+6keGYump
         fNrpmCfLWMqkjYYmt273HrmTGSZqUk6QtpitKvQd54snGJzuDcqJ+mfVr5vQKk+fN9z3
         sJzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926611; x=1797531411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NZBLuLncm+eaf6Ahh0id/pXZULawO8q2eIxOP4WEdDk=;
        b=QXCXqRsMKGM5B3REDbmXS121NAPrblThziQ9KehfZoeV8IFzr1hhE/678l+iVX2iWx
         9B/ibGBIERBGJTAJBffjLtZLYAyl0MaQC9csV8xm4QwK0g5hi2j74P7uDiVPPrMl6DQb
         CbTKbXiqKHzUqs+ukkkS9ibMEaJK/QvomJsfWZyeq357KOLdYtOhDoej2SnxuAcrTI8D
         dGbjZa9aJEXkgEmk8b6bVpmj9JQnwCZt0iAPFrtZNdCdePx/WwF6w8MYGQs1d8WY526n
         q8nQ/oEY3v3xewzLtthpczUYMtxsOveO75sFdEYo2zm+/r8Adrr9IrO5iDL6IucD2xdp
         1ZsA==
X-Forwarded-Encrypted: i=1; AL+hErHSeC6DVW3mSzMOdVIv6o2ef+RPjbnzoF/dXnrMba9aiMi5jt+r8JMwQl2XTnOiwFSzRvHP+NTG39jiiZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj+p4tKeapVroZtV3YGzoVEEJ0pdqes4YuH0ief5tG7Vh3Y+He
	mXfPRfZj+vNvf88A225kvdPyMiB/fNJf6t77YYRyLqivPE0Hv5S4qNcvh8HaiP6g4Ic=
X-Gm-Gg: AZFdTZfv9EqFUX3SPw32XCSrDvRMk/8Dvje9CqTksEyzxfEKXEu1DgSwv916g6jFovt
	wQdTc8qwJcrYn4ktAUwd/j7FRdZHN/qhm8bUZoTMNNm42I+D4QD3WPi0eThsEgkeER+4qV/ZeZW
	KBG2InS/cACi7rImnH5oVdCxE/80DK2m37E+h4whke/IpOCEsQKZ3e5EMnGt/Dp3NbRqGohP0J4
	Yip0D7WpiG64Nv8aNea2UFvoHdNKvbeVVh0uJFkAuvrgWp6TB0wnavnKkHs9flwiUabTp3pzmBu
	wjj2syrAIw2wHJVOTqrnMe8ZcBIg8CZEsIojZNWF+Rz1RdTK9SSli54vFUIfe0ft/jsBBF20loX
	FTqV4Xmjr0ro5iwmTJVzeDblNT6gHxQlL5Fc7DbDhFXkDrVRf0WrLepHzzq/1ecxyLrChJygJzu
	YaYBS6UaBuL9FKRQSSXgLB/yTI3s3d8H/38h5FEuckVfdaDKOJ9ia117qcJPAuK2Mwz5OYiNkTI
	zWkX7hDAhnpk75o3hPxHTyJ848TJOQ6DUPkrsk7lTI4abPXFTvr6UBiKBYmci0D1DdMUhMaPjAM
	pCrUj82NOX11fTtbCTQ3wi8ehVhvafxs7wNcDec7kmJn5fyvhmdznubqHEtv3e6N2NElCM6irEt
	xeGkCjdG1fSmB5QvUDYF0r7UZZaaJnLLiGpy2mFpYUprukHjb1sOHBVieUpqv/H+Ul9MDFiV6jg
	==
X-Received: by 2002:a05:6a00:2990:b0:8e1:d518:a2d6 with SMTP id d2e1a72fcca58-8e7c3fb2d8dmr410473b3a.7.1796926611185;
        Thu, 10 Dec 2026 10:16:51 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:50 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiwei Lin <s921975628@gmail.com>
Subject: [PATCH v2 2/3] tracing: Skip CALLER_ADDR1 for untraced irq toggles
Date: Fri, 11 Dec 2026 02:16:24 +0800
Message-Id: <20261210181625.434538-3-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210181625.434538-1-s921975628@gmail.com>
References: <20261210181625.434538-1-s921975628@gmail.com>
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

trace_hardirqs_on/off() pass CALLER_ADDR1 to the irq_enable/irq_disable
tracepoint and the irqsoff tracer on every IRQ toggle, even when neither
is enabled. On arm64 CALLER_ADDR1 is return_address(), a stack walk.

Evaluate it only when a consumer needs it:
- irqs off: the tracepoint is enabled or the irqsoff tracer is running;
- irqs on: the tracepoint is enabled or this CPU has an open irqsoff
  section, which stop_critical_timing() must still close.

To tell irqsoff from preemptoff, tracer_enabled now holds the tracer type
mask instead of 1. On ARCH_WANTS_NO_INSTR the tracepoint check keeps the
lockdep rcu_is_watching() check.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 kernel/trace/trace.h            |  4 ++++
 kernel/trace/trace_irqsoff.c    | 26 ++++++++++++++++-------
 kernel/trace/trace_preemptirq.c | 37 ++++++++++++++++++++++++++-------
 3 files changed, 52 insertions(+), 15 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 32997b58a8a0a..77c8ab0508933 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -2371,9 +2371,13 @@ static inline void tracer_preempt_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_preempt_off(unsigned long a0, unsigned long a1) { }
 #endif
 #ifdef CONFIG_IRQSOFF_TRACER
+bool tracer_hardirqs_on_active(void);
+bool tracer_hardirqs_off_active(void);
 void tracer_hardirqs_on(unsigned long a0, unsigned long a1);
 void tracer_hardirqs_off(unsigned long a0, unsigned long a1);
 #else
+static inline bool tracer_hardirqs_on_active(void) { return false; }
+static inline bool tracer_hardirqs_off_active(void) { return false; }
 static inline void tracer_hardirqs_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_hardirqs_off(unsigned long a0, unsigned long a1) { }
 #endif
diff --git a/kernel/trace/trace_irqsoff.c b/kernel/trace/trace_irqsoff.c
index 17673905907c0..4b81ababfec62 100644
--- a/kernel/trace/trace_irqsoff.c
+++ b/kernel/trace/trace_irqsoff.c
@@ -396,7 +396,7 @@ start_critical_timing(unsigned long ip, unsigned long parent_ip)
 	struct trace_array_cpu *data;
 	long disabled;
 
-	if (!tracer_enabled || !tracing_is_enabled())
+	if (!READ_ONCE(tracer_enabled) || !tracing_is_enabled())
 		return;
 
 	cpu = raw_smp_processor_id();
@@ -440,7 +440,7 @@ stop_critical_timing(unsigned long ip, unsigned long parent_ip)
 	else
 		return;
 
-	if (!tracer_enabled || !tracing_is_enabled())
+	if (!READ_ONCE(tracer_enabled) || !tracing_is_enabled())
 		return;
 
 	data = per_cpu_ptr(tr->array_buffer.data, cpu);
@@ -558,16 +558,16 @@ static int start_irqsoff_tracer(struct trace_array *tr, int graph)
 	ret = register_irqsoff_function(tr, graph, 0);
 
 	if (!ret && tracing_is_enabled())
-		tracer_enabled = 1;
+		WRITE_ONCE(tracer_enabled, trace_type);
 	else
-		tracer_enabled = 0;
+		WRITE_ONCE(tracer_enabled, 0);
 
 	return ret;
 }
 
 static void stop_irqsoff_tracer(struct trace_array *tr, int graph)
 {
-	tracer_enabled = 0;
+	WRITE_ONCE(tracer_enabled, 0);
 
 	unregister_irqsoff_function(tr, graph);
 }
@@ -621,12 +621,12 @@ static void __irqsoff_tracer_reset(struct trace_array *tr)
 
 static void irqsoff_tracer_start(struct trace_array *tr)
 {
-	tracer_enabled = 1;
+	WRITE_ONCE(tracer_enabled, trace_type);
 }
 
 static void irqsoff_tracer_stop(struct trace_array *tr)
 {
-	tracer_enabled = 0;
+	WRITE_ONCE(tracer_enabled, 0);
 }
 
 #ifdef CONFIG_IRQSOFF_TRACER
@@ -647,6 +647,18 @@ void tracer_hardirqs_off(unsigned long a0, unsigned long a1)
 }
 NOKPROBE_SYMBOL(tracer_hardirqs_off);
 
+bool tracer_hardirqs_on_active(void)
+{
+	return this_cpu_read(tracing_cpu);
+}
+NOKPROBE_SYMBOL(tracer_hardirqs_on_active);
+
+bool tracer_hardirqs_off_active(void)
+{
+	return READ_ONCE(tracer_enabled) & TRACER_IRQS_OFF;
+}
+NOKPROBE_SYMBOL(tracer_hardirqs_off_active);
+
 static int irqsoff_tracer_init(struct trace_array *tr)
 {
 	trace_type = TRACER_IRQS_OFF;
diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preemptirq.c
index b63e3558948f7..8bd51fd4ae511 100644
--- a/kernel/trace/trace_preemptirq.c
+++ b/kernel/trace/trace_preemptirq.c
@@ -27,7 +27,9 @@
  */
 #ifdef CONFIG_ARCH_WANTS_NO_INSTR
 #define trace(point, args)	trace_##point(args)
+#define tp_enabled(point)	trace_##point##_enabled()
 #else
+#define tp_enabled(point)	__trace_##point##_enabled()
 #define trace(point, args)					\
 	do {							\
 		if (__trace_##point##_enabled()) {		\
@@ -47,6 +49,9 @@
 #endif
 
 #ifdef CONFIG_TRACE_IRQFLAGS
+#define irq_toggle_traced(point, tracer)	\
+	(tp_enabled(point) || tracer##_active())
+
 /* Per-cpu variable to prevent redundant calls when IRQs already off */
 static DEFINE_PER_CPU(int, tracing_irq_cpu);
 
@@ -59,8 +64,12 @@ static DEFINE_PER_CPU(int, tracing_irq_cpu);
 void trace_hardirqs_on_prepare(void)
 {
 	if (this_cpu_read(tracing_irq_cpu)) {
-		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
-		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
+		if (irq_toggle_traced(irq_enable, tracer_hardirqs_on)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			trace(irq_enable, TP_ARGS(CALLER_ADDR0, a1));
+			tracer_hardirqs_on(CALLER_ADDR0, a1);
+		}
 		this_cpu_write(tracing_irq_cpu, 0);
 	}
 }
@@ -70,8 +79,12 @@ NOKPROBE_SYMBOL(trace_hardirqs_on_prepare);
 void trace_hardirqs_on(void)
 {
 	if (this_cpu_read(tracing_irq_cpu)) {
-		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
-		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
+		if (irq_toggle_traced(irq_enable, tracer_hardirqs_on)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			trace(irq_enable, TP_ARGS(CALLER_ADDR0, a1));
+			tracer_hardirqs_on(CALLER_ADDR0, a1);
+		}
 		this_cpu_write(tracing_irq_cpu, 0);
 	}
 
@@ -91,8 +104,12 @@ void trace_hardirqs_off_finish(void)
 {
 	if (!this_cpu_read(tracing_irq_cpu)) {
 		this_cpu_write(tracing_irq_cpu, 1);
-		tracer_hardirqs_off(CALLER_ADDR0, CALLER_ADDR1);
-		trace(irq_disable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
+		if (irq_toggle_traced(irq_disable, tracer_hardirqs_off)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			tracer_hardirqs_off(CALLER_ADDR0, a1);
+			trace(irq_disable, TP_ARGS(CALLER_ADDR0, a1));
+		}
 	}
 
 }
@@ -105,8 +122,12 @@ void trace_hardirqs_off(void)
 
 	if (!this_cpu_read(tracing_irq_cpu)) {
 		this_cpu_write(tracing_irq_cpu, 1);
-		tracer_hardirqs_off(CALLER_ADDR0, CALLER_ADDR1);
-		trace(irq_disable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
+		if (irq_toggle_traced(irq_disable, tracer_hardirqs_off)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			tracer_hardirqs_off(CALLER_ADDR0, a1);
+			trace(irq_disable, TP_ARGS(CALLER_ADDR0, a1));
+		}
 	}
 }
 EXPORT_SYMBOL(trace_hardirqs_off);
-- 
2.34.1

