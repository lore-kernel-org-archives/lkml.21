Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265303;
	b=avZys+VI1faYxvDkzwObqWo1u0dzFmEI7+ZD0HIeUtkz/YguNObaI0R+0USsvUNz489X
	 M0XGuwR8hUlkEs5nBM0Pk6gG/mB3GTcv4k2Myw5LEyYpy3ND2voKUfWjWy3URQgc0W28x
	 +hp1K7DSaR+TpiWUXppAH4pBqKmplCaaKjDxFAxCusN6ArbIJ+uC/CzZTlQe74jFu+jwU
	 7t8DFhLlwGUtK6Gyn3JQqQ3ZAINKYH1asgZy/TSGkDyweipZPyC1eAb3RHs4yBodB+OzG
	 ZJCHztWGVbg4uHy1HBZeZNEX0M5oDSqjJtfNVjdTm/HXb3J1dZjKo669yzPMqDGvE0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265303;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=I+5kZHtGhuu4MpQ8y6X3tqe93ZV+UsbKVGgEuahH8Hs=;
	b=r25bulL4TloCF4l3NdL8okW3hv2zZ5ljrlbuNg0rVfp1MYq+dZmmbqBIAOuh/b+TGFxu
	 dswkL/Y82/hokJ0PropKKZE9tiIyn91RiU2msdLhNgSlmjBbasSMUCKdCXWaI62fDIKMQ
	 rCvamEUqceZEb+xVq+vVKEKj7r8AM24MGSD6W7J7ny7gw8eFqSrjWq7KuNriYQknLLIUF
	 BSpagx+0tyao6ovC9HlxRXDkliS3pzGbrvKiF6cUFeeBP0KwdgGhpx2UcYct4vAPn0z4R
	 NhHStoVhMwFmCZX8nQj/lwWl02SuD0vHKtZ2kktpHLrvFk1rr1LKNZXxzOD0KQW7x2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yh07TJ9u;
	arc=none smtp.remote-ip=95.215.58.207
Received: from mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEFB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAEFB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yh07TJ9u
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LIuYBMu1Nmi6AN+E91pDFB7x6QfqfrUMEEYP14hp634=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265300; v=1; x=1797870100;
 b=Yh07TJ9u0EZqQfEgvGZ1QVq1V094CPO4zlK2U423Z1GcrK8DLwlse5lvPjY/A2d0zqf+WSlJ
 qdLeJCXgkg+JXrRPpCgeYxPdLdHu1C2zC54hp0+TOyunqrnA8bQofjY+KRR7b44t2OmNiOv597f
 m3zIEV6atgMZHTfeNHLz/CjM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 93937b096f44bdc8;
	Mon, 14 Dec 2026 16:21:39 +0000
X-Mizu-Trace-ID: 93937b096f44bdc8
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 11:20:37 -0500
Subject: [PATCH bpf-next v2 3/3] tracing/perf: Skip the tracepoint
 unregister wait for uprobe events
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
Message-Id: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-3-b14fc1b976d5@linux.dev>
References: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-0-b14fc1b976d5@linux.dev>
In-Reply-To: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-0-b14fc1b976d5@linux.dev>
To: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Jann Horn <jannh@google.com>, Oleg Nesterov <oleg@redhat.com>, 
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

perf_trace_event_unreg() unregisters an event and then calls
tracepoint_synchronize_unregister() before it frees the per-CPU
perf_events lists, so that no callback still walks them.

For a uprobe event, the unregister already ends in
uprobe_unregister_sync(), which waits for a tasks-trace RCU grace
period and for uretprobes_srcu, the contexts the uprobe and uretprobe
callbacks run in. The second wait for a tasks-trace grace period costs
about 20 ms per uprobe event released.

Skip tracepoint_synchronize_unregister() for uprobe events.

Exit time of bpftrace after SIGINT with N uprobes attached through perf
links on a 32 vCPU VM, kernels with the previous patch and with this
one among four kernels rotating over 3 rounds of 3 runs each, median of
the per-round medians, range of the per-round medians in parentheses:

  uprobes       before (ms)      after (ms)   change
        1     170 (170-170)   159 (159-159)      -6%
       20  1069 (1060-1070)   780 (780-780)     -27%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/trace/trace_event_perf.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_event_perf.c b/kernel/trace/trace_event_perf.c
index 51eed24fd58b4..e11d353432e95 100644
--- a/kernel/trace/trace_event_perf.c
+++ b/kernel/trace/trace_event_perf.c
@@ -165,10 +165,12 @@ static void perf_trace_event_unreg(struct perf_event *p_event)
 	 * Ensure our callback won't be called anymore. The buffers
 	 * will be freed after that. Kprobe handlers run with preemption
 	 * disabled, so a normal RCU grace period is enough for them.
+	 * Unregistering a uprobe already waited for its handlers in
+	 * uprobe_unregister_sync().
 	 */
 	if (tp_event->flags & TRACE_EVENT_FL_KPROBE)
 		synchronize_rcu();
-	else
+	else if (!(tp_event->flags & TRACE_EVENT_FL_UPROBE))
 		tracepoint_synchronize_unregister();
 
 	free_percpu(tp_event->perf_events);

-- 
2.43.0

