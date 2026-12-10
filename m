Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917535;
	b=zzSI/u7zQdZV3inU/IRj8q3WJ0H65SzVEdkXsgLv6UuytK1zegP35jc2HcObxgclbeiM
	 snYpDXEZUxX0jZKv2OYeStdwuK4l7bF+4l57COZ3bwOk45El7ZWCS+AAxeWV4R2mMroyu
	 yN2UcHUxfaGyPRlU71F303cAGX2AXeRqZKBCgXAAPKONPuc+Lxkf68FKIpYoDieekQRCx
	 lz8IFg79/7AzX3QJixCCoKT+Nze6ZsT4gCFG2Fe2pKRz1bUKT+Ivkd3c6h6OpfyKbvQI8
	 7bzFw5eo1q0k2nyJnncZOVaJ1Cpz3qSmwgJcEPrn6TMCyWhSq6AmpXOtEK+ns7VxzDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sG0SjTIYiLB213anoTcz27H4570vHLEpNG1HMw6Sis4=;
	b=QHUg+jDQlc6bjQ7oEOFJPSc2zZnA+1epcK9/Hlh5UFHAp1RGEe3nokJdzHRfB6tE1w9p
	 x/KsQ495qEq2c/Hk0nemUHk84+34LrvWQgKMolxXDi8j/YGVy4WBhSr4X04VpXgrNvaw7
	 rKGup3QzEHLTOrCDwz9+TDKsiOTaHTFCpQWoYswM8v6BC5WV66jL4hp7qmqWk2CdQ+xvN
	 K6OoNZi7Ryt/qW3RBdxnHnYeDNPec8vm8vTON67WyvslVPi29gv9H92vqZX8uPiWB6+ug
	 BvJ/qYcSATGd2RkxRCgysBy67dtVg/jhihKjSKdE0FL7nQYHgfUOgkio532rH1K14Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IDiaLX5;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E90606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E90606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IDiaLX5
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0213202fdso14694365ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917535; x=1797522335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sG0SjTIYiLB213anoTcz27H4570vHLEpNG1HMw6Sis4=;
        b=0IDiaLX5OYvpyeOmOR7iN94BwKUg5dcXnxcGsduoCCs+2O7cdqMWmEf0uhuC5kADKs
         TfMq16yTcVBxbIlBlyogEmQ41hawr3/NBdNo8iZIQUUpatho1VQ6Gt+sSm95AMLOeA9H
         nxOw2Ntg93p5bVZswlv23+KiNRq7GnuO+oLJ/YsNit/2Xk5tC3Cxygi4/9/hfXOqmN62
         w+zRX6iDxWK+aBDlk1biiiMUT5q21cmhoDh65f09NXEK1ighHRXvYUHorq9A96hsn4st
         EiqHbaxYqwWZJtuM8yDzqjsoA7aKkxMgGUWbvqlQKg28Bqzs+vaxZRrrJ9Yojv+kIMCw
         QWhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917535; x=1797522335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sG0SjTIYiLB213anoTcz27H4570vHLEpNG1HMw6Sis4=;
        b=vFzGEyALbQ0s37ZPf/wO2BMY90nIiKCbHRt5UYuYuPhGgRuq2xQPEQdGU7ZOB4nxJR
         3aE+HyUFkGwyYsU++ANF4LXueEYiiZ33NRMAZUFGqjDaM38/v5qQP/CVlBnh/IL1ajP5
         yu5ruFXb4AnAY1LW4xOSBg5vjytHLsdV/IBeVYhlbothzZ7xgJghipPSu2Y20TyRnfIh
         02Z92Oute6pmnjJb2QrMDbCVeNJ9lOYsdKW63SXMfD9tz1L1GCvcNG9wHmuaQlu06XNB
         qMcOY5aWT3ZD39Rd5FoblOsW1OW234+fm7fKh+wld4uHm2tzZWDZJiDIRcWVvkc20CUi
         aSrw==
X-Forwarded-Encrypted: i=1; AL+hErFaRq3stxYYx64DGcQWvdjz61S6jBBbP4n+QMLhHzxDdVQtZ463SDDRPpbh81xot8oTTJU52B/wiB8XGtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeo6uuMbjwHG2vdam3ZmuDKl9cyQOjDcASGf3xbIiZmPm7E8nP
	8MkiM1QbdPg/rPHEvvEN/cpNJvYrVZr87bv6VFum3ZpB6ItngcHttW7F
X-Gm-Gg: AZFdTZcBzU9ySzBN1arGHJZ/tiQw/+Wv0ESQ1kw4kvPh1jgEk039tEM3abu782NPQOo
	WC9Q92lVVhk+nlyfU9vJ3Kg0r0bCykjv7OH8fpTiEXOCjkp3rfz9g0XA89rWJps0iQR6bwcfK8i
	3E56wPFun+ajDIa3704qeh1M5ubuuGliBZPZTqR+cCOv7lpvqDmODYdzR6yaPOwuK3d8htphgVK
	d4sy9ELFb9Yly3aDPrTBKhuMqC0CUJpk6drff25XLnkc9SHA/BEl0gHWzDIIVMx4SBAhTiuPo6g
	oweTOWOA0Hws2ERU77TPZK4k1UQO9A3oYjj7/XUDNWKz2/nC8ZGFEm0GF3qDYZd+zSGfuctN6Ip
	hhXd6LqJ597QvrhTIz8oh9wDarqtYKyGzhv+luqVuDvtJ0c5rLPekpqgq0Z7Tsut9TR46yp+Cmr
	pIab5OoV7jsvEYozV/du0Epmu3cZs+hEmR45TcR9AqP/DgGk0V2VPn6/sFp7YOuWnf+mOPKQN8D
	YPJAyjLgfjK912Umuurj5TNR8RQt7TeAGUTcTlFrMFhIk1ITdLM+zYNAxsfP2LENztks5If3StV
	RtvQVh6xxyg9TSn4gS/2c0iSYtWHeS1yoUL9TMVLw3WfJZQSlPemaWzwHBNT/qqsGdGaXlx478R
	bx/8AVgZHZvyunxZeItNmKj8CEOJknkO3bl3rTydQbKiT
X-Received: by 2002:a17:903:22d0:b0:2ef:e130:1505 with SMTP id d9443c01a7336-2f42c421e60mr71667575ad.10.1796917534645;
        Thu, 10 Dec 2026 07:45:34 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm43375905ad.30.2026.12.10.07.45.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:45:34 -0800 (PST)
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
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiwei Lin <s921975628@gmail.com>
Subject: [PATCH 2/2] tracing: compute get_lock_parent_ip() only when a preempt toggle consumer is enabled
Date: Thu, 10 Dec 2026 23:45:05 +0800
Message-Id: <20261210154505.50598-3-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210154505.50598-1-s921975628@gmail.com>
References: <20261210154505.50598-1-s921975628@gmail.com>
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

The preempt_count 0 <-> non-zero paths in kernel/sched/core.c and
kernel/softirq.c always evaluate get_lock_parent_ip() before calling
trace_preempt_on/off(). It calls in_lock_functions() and may walk up to
CALLER_ADDR2, a stack walk on arm64, even when no consumer is enabled.

Add trace_preempt_active() and skip the call unless the preempt tracepoints
or the preemptoff tracer are enabled. CONFIG_DEBUG_PREEMPT still computes
the ip for current->preempt_disable_ip.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 include/linux/ftrace.h          | 6 ++++--
 kernel/sched/core.c             | 8 ++++++--
 kernel/softirq.c                | 5 +++--
 kernel/trace/trace.h            | 9 ++++++++-
 kernel/trace/trace_preemptirq.c | 7 +++++++
 5 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
index bdb6ee6bc3b9e..1af1ca06056ed 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -1187,9 +1187,11 @@ static __always_inline unsigned long get_lock_parent_ip(void)
 }
 
 #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
-  extern void trace_preempt_on(unsigned long a0, unsigned long a1);
-  extern void trace_preempt_off(unsigned long a0, unsigned long a1);
+extern bool trace_preempt_active(void);
+extern void trace_preempt_on(unsigned long a0, unsigned long a1);
+extern void trace_preempt_off(unsigned long a0, unsigned long a1);
 #else
+# define trace_preempt_active() false
 /*
  * Use defines instead of static inlines because some arches will make code out
  * of the CALLER_ADDR, when we really want these to be a real nop.
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 8f5e15af3c4e1..b8e3f1f227c53 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6063,7 +6063,11 @@ static inline void sched_tick_stop(int cpu) { }
 static inline void preempt_latency_start(int val)
 {
 	if (preempt_count() == val) {
-		unsigned long ip = get_lock_parent_ip();
+		unsigned long ip;
+
+		if (!IS_ENABLED(CONFIG_DEBUG_PREEMPT) && !trace_preempt_active())
+			return;
+		ip = get_lock_parent_ip();
 #ifdef CONFIG_DEBUG_PREEMPT
 		current->preempt_disable_ip = ip;
 #endif
@@ -6104,7 +6108,7 @@ NOKPROBE_SYMBOL(preempt_count_add);
  */
 static inline void preempt_latency_stop(int val)
 {
-	if (preempt_count() == val)
+	if (preempt_count() == val && trace_preempt_active())
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 }
 
diff --git a/kernel/softirq.c b/kernel/softirq.c
index 7fc2200392cdf..946522d8250fd 100644
--- a/kernel/softirq.c
+++ b/kernel/softirq.c
@@ -417,7 +417,8 @@ void __local_bh_disable_ip(unsigned long ip, unsigned int cnt)
 #ifdef CONFIG_DEBUG_PREEMPT
 		current->preempt_disable_ip = get_lock_parent_ip();
 #endif
-		trace_preempt_off(CALLER_ADDR0, get_lock_parent_ip());
+		if (trace_preempt_active())
+			trace_preempt_off(CALLER_ADDR0, get_lock_parent_ip());
 	}
 }
 EXPORT_SYMBOL(__local_bh_disable_ip);
@@ -427,7 +428,7 @@ static void __local_bh_enable(unsigned int cnt)
 {
 	lockdep_assert_irqs_disabled();
 
-	if (preempt_count() == cnt)
+	if (preempt_count() == cnt && trace_preempt_active())
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 
 	if (softirq_count() == (cnt & SOFTIRQ_MASK))
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index c786faf9ed912..e10a54e86b59e 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -2363,15 +2363,22 @@ static inline void do_allocate_snapshot(const char *name) { }
 static inline int register_snapshot_cmd(void) { return 0; }
 #endif /* CONFIG_TRACER_SNAPSHOT */
 
+#if defined(CONFIG_IRQSOFF_TRACER) || defined(CONFIG_PREEMPT_TRACER)
+extern int irqsoff_tracer_enabled;
+#endif
 #ifdef CONFIG_PREEMPT_TRACER
+static inline bool tracer_preempt_active(void)
+{
+	return READ_ONCE(irqsoff_tracer_enabled);
+}
 void tracer_preempt_on(unsigned long a0, unsigned long a1);
 void tracer_preempt_off(unsigned long a0, unsigned long a1);
 #else
+static inline bool tracer_preempt_active(void) { return false; }
 static inline void tracer_preempt_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_preempt_off(unsigned long a0, unsigned long a1) { }
 #endif
 #ifdef CONFIG_IRQSOFF_TRACER
-extern int irqsoff_tracer_enabled;
 static inline bool tracer_hardirqs_active(void)
 {
 	return READ_ONCE(irqsoff_tracer_enabled);
diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preemptirq.c
index 5d1a09b6d203b..6aeedf5939b68 100644
--- a/kernel/trace/trace_preemptirq.c
+++ b/kernel/trace/trace_preemptirq.c
@@ -134,6 +134,13 @@ NOKPROBE_SYMBOL(trace_hardirqs_off);
 
 #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
 
+bool trace_preempt_active(void)
+{
+	return __trace_preempt_enable_enabled() ||
+	       __trace_preempt_disable_enabled() ||
+	       tracer_preempt_active();
+}
+
 void trace_preempt_on(unsigned long a0, unsigned long a1)
 {
 	trace(preempt_enable, TP_ARGS(a0, a1));
-- 
2.34.1

