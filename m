Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622666;
	b=iKl4vEzCRBAu9JGi3LeNQco3yBEsRVDMAFIvhoRUYVpObPrdrzrho8OQKY0kX9YgClj1
	 65sDMwWcryVs0DVh9HRWthVH08ofdMfzDvCs8wvMg8S46mqvS7fJDXgDSdXAaUtpQ8teN
	 P9Jj6lS9v/yMgjiLuCb8MwLQ23jgs15HTEB4qCy7bU/yJQ3oGGnIa0LkCjIY1RxPBui4f
	 UgNlBgkSM1qIUWkd+kiFzKaSZSS9F6m9hI1HjbEc8LMwnolR9mXU0uxNOiBuojaujUSDD
	 EuqqfkR3yPnWJ/7uK3q2ddGYABxwvSq2onBW0A8jDvALEWb+lZ9AyxYnU12j1zSKKSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622666;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=VejN6SyQksqgMDz3oOf1gjiUWTBsoo0AF00gZWGtayM=;
	b=z5YGbYQXYCsqe3SpvGfvjJjRLjQJN5IVh0r6I+hCxeahgDhSutF5hyEQsx/Ky9zHfRP3
	 AI1CsGQ/0R0fTEe4+/CWom+6hBl+/y64uhJA+l1s0+dfn4zrYAq2ERLr38D0HFZMenjcW
	 9mL9BlRkopBAWtUChGxEJTI0NR8o0R1fOKdM8s1LIssEPnLi2Cc8FXcZlKeYjWAfkqEQ3
	 GUTMTMgVzUUSWBx3jhTWNYPu6P4NgsDg9aXeYoxarC0ku2TRln0t+nfVlyX7Rtp1PezTh
	 4AL0M4yTTMqnZFd1npFGOUYqEc/I+6Ng69L3zcvopAKPf7tHgtSoJYklB+Cw8UyONww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VvMr4svD;
	arc=none smtp.remote-ip=91.218.175.150
Received: from mta0.migadu.com (out-150.mta0.migadu.com [91.218.175.150])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22A7606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D22A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VvMr4svD
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GRj65SmekR3yAUz+agaZSNkR5kHWhx7Bs8lg7dc93rs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796622664; v=1; x=1797227464;
 b=VvMr4svDhRMWcjJQS5063V3IwKyGYQVvvMBB5ThHjQtyAOghe884BffWRdx9nlGCO+C9hwfz
 s+IQSavoJPYH1DVfTUGURMMdNQH+bJ+C2Dl2z7Nqbun7yztbrww/PJpX51QuKN1e5pjBJPPA2IQ
 Hmmt+FBN0j1z5ITo79m9V254=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 616e0d992b2179aa;
	Mon, 07 Dec 2026 05:51:03 +0000
X-Mizu-Trace-ID: 616e0d992b2179aa
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 07 Dec 2026 00:50:46 -0500
Subject: [PATCH bpf-next 1/2] bpf: Skip the tasks-trace grace period on
 kprobe detach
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
Message-Id: <20261207-wip-bpf-detach-kprobe-gp-bn-v1-1-8aaad463796d@linux.dev>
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

Since commit ef1b808e3b7c ("bpf: Fix UAF via mismatching
bpf_prog/attachment RCU flavors"), perf_event_detach_bpf_prog() waits
for a tasks-trace RCU grace period before putting the program: uprobes
and faultable tracepoints run programs under tasks-trace RCU, while a
non-sleepable program is freed after a normal RCU grace period only.

Kprobes run programs under normal RCU, and perf_event_set_bpf_prog()
rejects sleepable programs on them, so the put already waits long
enough. The extra wait takes about 20 ms per kprobe a program is
detached from, and adds up when a tool that attached kprobes one by one
through perf exits. perf_trace_event_unreg() waits for a tasks-trace
grace period right after, so on its own this removes only part of the
time; the next patch deals with that wait.

Skip the tasks-trace grace period for kprobe events.

Exit time of bpftrace after SIGINT with N kprobes attached through perf
links on a 32 vCPU VM, base and patched kernels alternating over 3
rounds of 3 runs, median and range in parentheses:

  kprobes      before (ms)        after (ms)   change
        1    189 (183-203)     181 (172-200)      -4%
       20    883 (822-942)     804 (790-823)      -9%
       60  2344 (2264-2435)  2095 (2057-2152)    -11%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/trace/bpf_trace.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c37273203..1af667a0803e1 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2046,9 +2046,11 @@ void perf_event_detach_bpf_prog(struct perf_event *event)
 		/*
 		 * It could be that the bpf_prog is not sleepable (and will be freed
 		 * via normal RCU), but is called from a point that supports sleepable
-		 * programs and uses tasks-trace-RCU.
+		 * programs and uses tasks-trace-RCU. Kprobes run programs under
+		 * normal RCU only, which the put below already waits for.
 		 */
-		synchronize_rcu_tasks_trace();
+		if (!(event->tp_event->flags & TRACE_EVENT_FL_KPROBE))
+			synchronize_rcu_tasks_trace();
 
 		bpf_prog_put(prog);
 	}

-- 
2.43.0

