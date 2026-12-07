Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622673;
	b=OwC48/QLyleeX/JVAF7PB9Z8GMmWNSJi0ji61EqPnsMFZgDLZIxFro0b9aCZgS4AAxQ9
	 yOigFmSXVmH6pDxzDmmpy9uKmgiyHiOLcw37bYgwLh/bl46Qx6f0EpLzMkeIcHe7e/aGC
	 OA8t8o/JBYdKWS6SViILHdWhFUl5rs+hekOpBzU5wiMzw7sdtCPMVYUMXeg0PCpsdBNIQ
	 vCOI/+MvKf8srlJ23Jmtfv9Sn6eIWdKvo1pDuUg2LL70mDNvgukFbNtTJIjKZ6YxvnZWo
	 I7rNBqcAFGo1kwV9nOAOCEQyWJN4K8Zzj9sXh3cfw1gNZEhaprY9xs7ZiebyUo0QNGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622673;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=QeawTGnMtykfaF3w6qtDhp3qO5GLk6LxdU1JrgldDG8=;
	b=QEcvo45x0GVyHRzcaW22xhLMOVSJlbA/cax+CC6FFHvLZLy0/3mbU4cGpWLP1LXOqddP
	 tixt1TLK57wX7FCggEk0KOFVy1hScAO6gG1mjqXEiOGXcRu8f5FCPs8Wzw1deElH4TmDV
	 rlGgZzBKMyrq6m98d0qhXYCzmfpeaHms1Fh5YPtbVZ5X6EHur3mHGXtyZNNsxum5aCmz1
	 nY9/O5nLu0z/0PKXwAyErmrNohBUyVm5Q900MlMwHzVebjxgt8ePuVTaCCKGvLdDdwI+C
	 k59rTtWoZsCp67S0MixbN73GZUHBQMScvzRPiXjnB2lziQhJFeu5Ze5C5TRNtI+BE/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ew8qexWp;
	arc=none smtp.remote-ip=95.215.58.158
Received: from mta1.migadu.com (out-158.mta1.migadu.com [95.215.58.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534BF606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 534BF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ew8qexWp
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fp5oxNJfVRMj+65B36/XHByySySKBWlMV9WEnzY160U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796622670; v=1; x=1797227470;
 b=ew8qexWps5jBUR3bKPS/CYPykbNqeum1kRHO5QXRKB0dkCVUYVuQ9tg7l+Q7U0suu+HpFD70
 CyJPFDggSWxk6B+tkKJrOAjKt16/7XIiK2pi6o2dtd39Pt0ww+AtwYpESQyvbthZ8bWzcEe2Kqb
 4FBC7OdkeyCLgPhD0V8icr6k=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c98d7fa43d866ad4;
	Mon, 07 Dec 2026 05:51:10 +0000
X-Mizu-Trace-ID: c98d7fa43d866ad4
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 07 Dec 2026 00:50:47 -0500
Subject: [PATCH bpf-next 2/2] tracing/perf: Wait for a normal RCU grace
 period on kprobe unregister
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-wip-bpf-detach-kprobe-gp-bn-v1-2-8aaad463796d@linux.dev>
References: <20261207-wip-bpf-detach-kprobe-gp-bn-v1-0-8aaad463796d@linux.dev>
In-Reply-To: <20261207-wip-bpf-detach-kprobe-gp-bn-v1-0-8aaad463796d@linux.dev>
To: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Jann Horn <jannh@google.com>, bpf@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

perf_trace_event_unreg() calls tracepoint_synchronize_unregister()
before it frees the per-CPU perf_events lists of an event, so that no
callback still walks them. That waits for a tasks-trace RCU grace
period, which faultable tracepoints need, and for tracepoint_srcu.

Kprobe perf callbacks run from the kprobe handler with preemption
disabled and need neither, yet every kprobe perf event released waits
for both, about 20 ms per event.

Wait for a normal RCU grace period for kprobe events, which covers the
preemption-disabled handlers, and keep tracepoint_synchronize_unregister()
for the other events. Update the comment in disable_trace_kprobe() that
refers to it.

Exit time of bpftrace after SIGINT with N kprobes attached through perf
links on a 32 vCPU VM, kernels with the previous patch and with this
one alternating over 3 rounds of 3 runs, median and range in
parentheses:

  kprobes      before (ms)        after (ms)   change
        1    181 (172-200)     164 (157-165)      -9%
       20    804 (790-823)     598 (566-610)     -26%
       60  2095 (2057-2152)  1514 (1432-1540)    -28%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/trace/trace_event_perf.c | 8 ++++++--
 kernel/trace/trace_kprobe.c     | 5 ++---
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/kernel/trace/trace_event_perf.c b/kernel/trace/trace_event_perf.c
index a549897ee408f..51eed24fd58b4 100644
--- a/kernel/trace/trace_event_perf.c
+++ b/kernel/trace/trace_event_perf.c
@@ -163,9 +163,13 @@ static void perf_trace_event_unreg(struct perf_event *p_event)
 
 	/*
 	 * Ensure our callback won't be called anymore. The buffers
-	 * will be freed after that.
+	 * will be freed after that. Kprobe handlers run with preemption
+	 * disabled, so a normal RCU grace period is enough for them.
 	 */
-	tracepoint_synchronize_unregister();
+	if (tp_event->flags & TRACE_EVENT_FL_KPROBE)
+		synchronize_rcu();
+	else
+		tracepoint_synchronize_unregister();
 
 	free_percpu(tp_event->perf_events);
 	tp_event->perf_events = NULL;
diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index 1dd6a6942eb7d..1d08b72551b56 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -438,9 +438,8 @@ static int disable_trace_kprobe(struct trace_event_call *call,
 	if (file)
 		/*
 		 * Synchronization is done in below function. For perf event,
-		 * file == NULL and perf_trace_event_unreg() calls
-		 * tracepoint_synchronize_unregister() to ensure synchronize
-		 * event. We don't need to care about it.
+		 * file == NULL and perf_trace_event_unreg() waits for an RCU
+		 * grace period. We don't need to care about it.
 		 */
 		trace_probe_remove_file(tp, file);
 

-- 
2.43.0

