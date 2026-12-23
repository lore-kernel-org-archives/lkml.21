Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993367;
	b=l97lroNzQufWWxSMr4zgsL5RImUxEcbEjKi51nLSV8hrog6WR2ifMCNubyu9yzr632Jk
	 uhRBSCZA3GCHAmx6cM63aj8z0ylvFh9/LlAcX3TsliVrkWdmx29F9mjf3uW+mLijpjetZ
	 Yb8AIlPxQFxWJVUUfdgPsR2rc53XWiSqsQCal84tICzPU+1p4LRXD7WTHJqeU2S2bohM7
	 RCe0orQbcxUolss6eRgWomPXxzC7AI5yR9OM0UV0zfSix4GYvM/wHWu4ZnIVdeeDjR93T
	 Szzj8wJNKKi65Jw7e3lcce11uNGd+Zazreg9F6DhO47d+TZxpkVJzn78E+uiSlLwW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993367;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=2RqBWYetYVenOCGdL3wWWrtf56Wc8y1rfKjGpaScc+E=;
	b=YVh4ukNeUpa04NQe193m/Dk7+HoVeDRSGMeU0mhlkfqEa3WdVrMNgjN1QOIa+O2IV3Zq
	 jq6S2r+hFmBYMd0rtVd2EgsKbwswZXjY6dOt4bvDs3uUqdYhPiMPoRClbS+yiqbu0Y25m
	 bjcQ2Kui/hvWbnxWIk4fqPHDINbQsFsNiCE5RuiKRbEdBTC3MDEIRGILJSYMtZluwN5SF
	 EKQBkjdgKViUvVpc7glEHAmBNMTOqbTsrPceFpHG/53jcAL6yZaV4SoAMZuw8UVLGub7L
	 0tW1fvsJKL9bG3SLEdcmPxF5Vhncxpw+FOf7ziDQPGVaMb7FfiabLVgpZmj5UEe0TiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gdk8XrYV;
	arc=none smtp.remote-ip=95.215.58.175
Received: from mta1.migadu.com (out-175.mta1.migadu.com [95.215.58.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03827606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03827606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gdk8XrYV
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bRPwAZXo7+8qHmxk0RYmYfyhVUuaUrVxyQWNZPFVQlE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797993364; v=1; x=1798598164;
 b=gdk8XrYVs2fHdeSKQsAA9eWZNofw5PXjXtQw/4GzTe+F5zPf+dG7qPsiL8++D56KNLJRuaKu
 oPCB/h88CTwyz+aFvXuSmRpW7kPQ9u2oseZSzmx3QUzWYz5xhJwKwGYPOjdxt9CawnUTLBkyCgz
 xxh8E1zlHDYneVNgNW7x4KJ8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8fd666ec8520aa00;
	Wed, 23 Dec 2026 02:36:04 +0000
X-Mizu-Trace-ID: 8fd666ec8520aa00
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 22 Dec 2026 21:35:45 -0500
Subject: [PATCH v3 2/2] tracing: Drop the grace period before resetting a
 ring buffer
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
Message-Id: <20261222-feat-trace-reset-gp-v3-2-c9d213a6d8af@linux.dev>
References: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
In-Reply-To: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Vincent Donnefort <vdonnefort@google.com>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

tracing_reset_cpu(), tracing_reset_online_cpus() and
tracing_reset_all_cpus() disable recording on the buffer and call
synchronize_rcu() before handing it to the ring buffer reset helpers.
Those helpers disable recording on the buffer as well and call
synchronize_rcu() themselves, so that in-flight commits and per-CPU
buffer swaps finish before the pages are reset.

Every reset therefore waits for two grace periods back to back. An
off-CPU profile of tracefs operations showed the time in both of
them, and clearing the trace file, switching trace_clock, changing
the tracer or removing a dynamic event that has been enabled all go
through these resets, some of them once for the main buffer and once
for the snapshot buffer. Tracing tools go through them on every
session: Perfetto and atrace truncate the trace file when a session
starts and again when it ends, and trace-cmd record clears the trace
file of every instance it uses.

Drop the outer synchronize_rcu(). Read time_start after the reset
instead of before it, so that an event committed during the remaining
grace period on a CPU that went offline, and thus was not reset, still
predates it.

On a 32-vCPU guest, tracefs writes take (median of three boots of
twenty runs each, range of the boot medians in parentheses; trace_clock
x2 switches the clock twice, the kprobe event cycle adds, enables,
disables and removes one event):

  operation                     before (ms)           after (ms)  change
  clear trace           14.42 (14.20-16.03)  10.22 (10.22-10.55)  -29.1%
  clear instance trace  14.93 (14.49-16.64)   10.30 (9.74-10.57)  -31.0%
  trace_clock x2        47.02 (46.26-47.46)  30.36 (30.28-30.44)  -35.4%
  kprobe event cycle    52.03 (51.16-56.46)  45.55 (42.90-45.97)  -12.5%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/trace/trace.c | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f3d603b80a6e2..cb66edbe3d2f8 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1553,9 +1553,6 @@ void tracing_reset_cpu(struct array_buffer *buf, int cpu)
 		return;
 
 	ring_buffer_record_disable(buffer);
-
-	/* Make sure all commits have finished */
-	synchronize_rcu();
 	ring_buffer_reset_cpu(buffer, cpu);
 
 	ring_buffer_record_enable(buffer);
@@ -1570,13 +1567,10 @@ void tracing_reset_online_cpus(struct array_buffer *buf)
 
 	ring_buffer_record_disable(buffer);
 
-	/* Make sure all commits have finished */
-	synchronize_rcu();
+	ring_buffer_reset_online_cpus(buffer);
 
 	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
 
-	ring_buffer_reset_online_cpus(buffer);
-
 	ring_buffer_record_enable(buffer);
 }
 
@@ -1589,13 +1583,10 @@ static void tracing_reset_all_cpus(struct array_buffer *buf)
 
 	ring_buffer_record_disable(buffer);
 
-	/* Make sure all commits have finished */
-	synchronize_rcu();
+	ring_buffer_reset(buffer);
 
 	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
 
-	ring_buffer_reset(buffer);
-
 	ring_buffer_record_enable(buffer);
 }
 

-- 
2.43.0

