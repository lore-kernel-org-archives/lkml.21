Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926621;
	b=iJlKJjvZmY/IHNq4yuQQAruMV1dNaXeUzLzbJzGVFPBCmnKey3kIAzDov/muwSijui77
	 dnQ9B60ZjJkDz4h9zkJiubJ8RV8Z4dzaM4h9U+3040xEsZRAVEESF6T+U6cb08SA4H1Jo
	 F48gQxtpEQ1qBSxHbRggyUUGv4iyJBfcKb6ahK3gaVZYanBzVWU/2YwV89BSbyUhV0EhZ
	 djbxV06TraUNaD0ImuPoqD4WvELzAryg/RuGJp2bCNy/O5Xzr8Pc5QkX5QoI+EesP9PVd
	 ICqpatF++rORdOFl13JnO1SLtEWmT9uFYOwsbOGPCSG2mHxWcbfccfG0EbmghlHc+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9/wUiL+9kNLVbQBf6+rZ3hB2lgjRDTNKViogEo4r+OQ=;
	b=pU3pd1Njco4UNtVsNaouYo7dgCgmMoDkOmxsNIX0TpEvsb+XQXCSVozbd9xbuECp4O2M
	 Cis6ngAvYWqMLxsV2P+iO1155ZEh2GbIgdWsjGn/+0qHNC6+Oq9R3l2hFJB+wHl37QZpu
	 pnr9fr5KBwTUw/b4sk7RHxqMmMgm2wH7RhSIRccwkEUY3ekX7N+mBLkjL910HZH4EnDrU
	 800hjCzYBGR7b2br/osJuZHlLsw7INzim2qSC1kbckr+7IEQggJNDcMqcOp0aP4fBJREh
	 /YleO6ErbMZz403qAiJAYQskbUGmWmRtv4vG1FT06bh7twpGma3wXJHxwmfZic0Bh6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsBKyEl5;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162AE606A696
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162AE606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsBKyEl5
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so58573a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926620; x=1797531420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/wUiL+9kNLVbQBf6+rZ3hB2lgjRDTNKViogEo4r+OQ=;
        b=NsBKyEl5QBStzoXZJe5ClqvkuFbJ4FDKH42sOc679oOtYD6HGaNUD6ROwlcJHHVlPq
         2BDR+ecyj4mgDAOOtGCIAOLmNMHXsLGiMG+VA6FrMSyeq2mmO9gzTwn5bdmojieeZ9wY
         39aBqv6Wpgyq1ZQc0EMhYI/u9J1UKoI9+L8ikxdqk8MizmizrkKO9u9bd1LuXlGqnOqE
         bi52OXJ9wt8f9K4zvpS5uxT5VNN9/0OMIPxo1RzgS8ePQpT2p1RKH7LeMgNtLuSbGWcB
         VQbtZh34E3tfyFTfo9Nqs/UST9tetJwPG1ZAFqpdHicAYtChwhS6zyiyfaJ3XBebC8oW
         rFGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926620; x=1797531420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/wUiL+9kNLVbQBf6+rZ3hB2lgjRDTNKViogEo4r+OQ=;
        b=iCc+dzAMB66Gagbj9O87zCClfoHF7bnpzsHbL74kXWumuXcQvD30QYSZTh36FIn+ul
         M7xahHjHOVubNN0sjmGtmugiRq11trKoc7VOiMs0jTjQE2BC4NquYB/ucMCq2veJdgnE
         KmF2wVaD87PYQlqs3J64ycORIIN6cmi7ipvbz5W3K00IXB86Z7NA2cIy+2baopIYgAi6
         lW7N1jbde2eVldCLnb4qcMzkMrRyzQz//TFwd3kyo1+tt/ay3VXVv/sdPufaBdRBKpi5
         TALr4wNtFEGVh5ilhNYgaLtdOF2ht9j6Z+El2Ew4E0LSoHc2mOrhMFgRgirza5fxni2d
         Qm1w==
X-Forwarded-Encrypted: i=1; AL+hErFQVWHcI8Sm4Y0ARqUA8Tx2KiTl5HqxV/DteWUoAC+vq9fKGwQbzqIo97Zs2GHrvSv8ObdgZ2GzHqCOXzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5RMI/Dh3J6PunmFThtMnX4WR9hs/7W3MldJbahE9qyeVOrv19
	OBDHchXlsr/xEX9e+gbzkQSHKamYCoGi0Yjl6DN3reysHKngxYr3eW46
X-Gm-Gg: AZFdTZdfAdXISGu7XdR/0JStip5Wr066W55oVkn3wmb2YfUUZTXczwMHGMZ8bzL4mln
	Njq5t5C2AhaJ/W/GjJQhCGRukEtnrJlh9lgtjjL5LlzDJGzKbnyBEWpN+WaHRpLOrph/Cguy767
	QZoA1YuA4/4xk9iSjm7yk6KP1kmcrXKXM4JYKAf2f3L7PuUBZLGLzaKCkq8nIUkjfMEYsPIBR8Y
	h8TAD6COM7n+00JbCoBMY1bH62yDscuw9siuMOEZdnDLJarMZ3iBZ/0oqY5G/CCf3Yd2TA2tQaB
	uOJa+q0J+zG4uB6z6g2PJgmi1DgazfBeJlsxMVbTiB22urCfT4CYdI/eWuNQQLnZ2I/uFyaDKmt
	fJcxvmh4QlQsKGSI36YkXQqLI59Xbog2f0Gv1w6QafgsvdzW8Q0qqO6B0oFv7JSMN3zvqla5ycT
	lhLJpQWNDv6C0sYDbFgFlGItc3A3HkNrYP3FpShRuoJP9TG6f2MlFeft870aDrjcV8ammD0xtyT
	hRg8GqSh88ScfrhfYZxiMYNDK9PkFmZXpsTJlsa2DtH+ogDOmjUv8EZTd3LmZPDchWxruEzpMSC
	I82dA7dk5LsR4SmPbhpcBg/5iUHkIPJ8FlY5th/BicKGlXFFQfhOUjr6IP5SY2hBMkflTKKwNUY
	PDW5wZkwEWGQLjjDc+tdvmUjOJ7vPWN6HJigAb35o87GKbio1yPlpMRtKHNxUYTWGBXIJubIS+Q
	==
X-Received: by 2002:a17:90b:33cb:b0:3b7:d30f:9ca with SMTP id 98e67ed59e1d1-3b89d1bb8eamr2810878a91.20.1796926620380;
        Thu, 10 Dec 2026 10:17:00 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:59 -0800 (PST)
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
Subject: [PATCH v2 3/3] tracing: Skip get_lock_parent_ip() for untraced preempt toggles
Date: Fri, 11 Dec 2026 02:16:25 +0800
Message-Id: <20261210181625.434538-4-s921975628@gmail.com>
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

The preempt toggle paths in kernel/sched/core.c and kernel/softirq.c call
get_lock_parent_ip() for trace_preempt_on/off() on every toggle, even when
nothing consumes it. It may walk the stack up to CALLER_ADDR2.

Skip it unless trace_preempt_on/off_active() reports a consumer, with the
same rules as for irq toggles. CONFIG_DEBUG_PREEMPT still computes the ip
for current->preempt_disable_ip.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 include/linux/ftrace.h          |  8 ++++++--
 kernel/sched/core.c             |  8 ++++++--
 kernel/softirq.c                | 11 ++++++++---
 kernel/trace/trace.h            |  4 ++++
 kernel/trace/trace_irqsoff.c    | 10 ++++++++++
 kernel/trace/trace_preemptirq.c | 15 +++++++++++++++
 6 files changed, 49 insertions(+), 7 deletions(-)

diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
index bdb6ee6bc3b9e..34f4568e64fca 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -1187,9 +1187,13 @@ static __always_inline unsigned long get_lock_parent_ip(void)
 }
 
 #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
-  extern void trace_preempt_on(unsigned long a0, unsigned long a1);
-  extern void trace_preempt_off(unsigned long a0, unsigned long a1);
+extern bool trace_preempt_on_active(void);
+extern bool trace_preempt_off_active(void);
+extern void trace_preempt_on(unsigned long a0, unsigned long a1);
+extern void trace_preempt_off(unsigned long a0, unsigned long a1);
 #else
+# define trace_preempt_on_active() false
+# define trace_preempt_off_active() false
 /*
  * Use defines instead of static inlines because some arches will make code out
  * of the CALLER_ADDR, when we really want these to be a real nop.
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 8f5e15af3c4e1..98374908705a9 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6063,7 +6063,11 @@ static inline void sched_tick_stop(int cpu) { }
 static inline void preempt_latency_start(int val)
 {
 	if (preempt_count() == val) {
-		unsigned long ip = get_lock_parent_ip();
+		unsigned long ip;
+
+		if (!IS_ENABLED(CONFIG_DEBUG_PREEMPT) && !trace_preempt_off_active())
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
+	if (preempt_count() == val && trace_preempt_on_active())
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 }
 
diff --git a/kernel/softirq.c b/kernel/softirq.c
index 7fc2200392cdf..f4f61505c70aa 100644
--- a/kernel/softirq.c
+++ b/kernel/softirq.c
@@ -414,10 +414,15 @@ void __local_bh_disable_ip(unsigned long ip, unsigned int cnt)
 	raw_local_irq_restore(flags);
 
 	if (preempt_count() == cnt) {
+		unsigned long parent_ip;
+
+		if (!IS_ENABLED(CONFIG_DEBUG_PREEMPT) && !trace_preempt_off_active())
+			return;
+		parent_ip = get_lock_parent_ip();
 #ifdef CONFIG_DEBUG_PREEMPT
-		current->preempt_disable_ip = get_lock_parent_ip();
+		current->preempt_disable_ip = parent_ip;
 #endif
-		trace_preempt_off(CALLER_ADDR0, get_lock_parent_ip());
+		trace_preempt_off(CALLER_ADDR0, parent_ip);
 	}
 }
 EXPORT_SYMBOL(__local_bh_disable_ip);
@@ -427,7 +432,7 @@ static void __local_bh_enable(unsigned int cnt)
 {
 	lockdep_assert_irqs_disabled();
 
-	if (preempt_count() == cnt)
+	if (preempt_count() == cnt && trace_preempt_on_active())
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 
 	if (softirq_count() == (cnt & SOFTIRQ_MASK))
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 77c8ab0508933..ded1ac37db6b6 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -2364,9 +2364,13 @@ static inline int register_snapshot_cmd(void) { return 0; }
 #endif /* CONFIG_TRACER_SNAPSHOT */
 
 #ifdef CONFIG_PREEMPT_TRACER
+bool tracer_preempt_on_active(void);
+bool tracer_preempt_off_active(void);
 void tracer_preempt_on(unsigned long a0, unsigned long a1);
 void tracer_preempt_off(unsigned long a0, unsigned long a1);
 #else
+static inline bool tracer_preempt_on_active(void) { return false; }
+static inline bool tracer_preempt_off_active(void) { return false; }
 static inline void tracer_preempt_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_preempt_off(unsigned long a0, unsigned long a1) { }
 #endif
diff --git a/kernel/trace/trace_irqsoff.c b/kernel/trace/trace_irqsoff.c
index 4b81ababfec62..1bc26b3d744c8 100644
--- a/kernel/trace/trace_irqsoff.c
+++ b/kernel/trace/trace_irqsoff.c
@@ -705,6 +705,16 @@ void tracer_preempt_off(unsigned long a0, unsigned long a1)
 		start_critical_timing(a0, a1);
 }
 
+bool tracer_preempt_on_active(void)
+{
+	return this_cpu_read(tracing_cpu);
+}
+
+bool tracer_preempt_off_active(void)
+{
+	return READ_ONCE(tracer_enabled) & TRACER_PREEMPT_OFF;
+}
+
 static int preemptoff_tracer_init(struct trace_array *tr)
 {
 	trace_type = TRACER_PREEMPT_OFF;
diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preemptirq.c
index 8bd51fd4ae511..009ff0622bf98 100644
--- a/kernel/trace/trace_preemptirq.c
+++ b/kernel/trace/trace_preemptirq.c
@@ -136,6 +136,21 @@ NOKPROBE_SYMBOL(trace_hardirqs_off);
 
 #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
 
+/*
+ * Whether trace_preempt_on/off() has a consumer, so callers can skip computing
+ * its arguments (get_lock_parent_ip() may walk the stack). The "on" side also
+ * covers a preemptoff section this CPU started, which must still be closed.
+ */
+bool trace_preempt_on_active(void)
+{
+	return tp_enabled(preempt_enable) || tracer_preempt_on_active();
+}
+
+bool trace_preempt_off_active(void)
+{
+	return tp_enabled(preempt_disable) || tracer_preempt_off_active();
+}
+
 void trace_preempt_on(unsigned long a0, unsigned long a1)
 {
 	trace(preempt_enable, TP_ARGS(a0, a1));
-- 
2.34.1

