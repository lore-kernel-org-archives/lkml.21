Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820524;
	b=kapp09pjp3dhXj7NoHYWoakwjuXlz+Enxfi3pJ1t2NCmXambNMWg20ywxWUEMLTMOHA4
	 AY1LzSXcZhWGKX3gKZ7bv1DOqQWY6GhQocOF9QcaXVSJlWQPUUEvP1ATXL9DhwCDsqMgH
	 0rhmkTTLuZr2LOkKlQCHCv3sf3J3HtoTU6WcRB6xl4Hf2kh7qLVszf+hPWN6FzulFcyza
	 U3rLwB8v+lQyXX1qbl2M9zmxp1UNNFqM8ikekE2KOvtjmDRlhJ6gxScS3QtWyEAsCaaDy
	 qW4jk+DAu9Ro0m3ykhKKIJQEL6rN1fYU2flxJwCsRKPOYX3sOVrnSDayKGpQD/559nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820524;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=oO8InRZ4ubLnTUCpgpqwJSTG7T855Dn/y6Rtkpc5btk=;
	b=4tbMTlOMeCpIV6z/hZPP6x+za95EkuJq+e7kp7n3dUw6KHPbbBCHZQNTsMzZVth3Zx4V
	 30WA6psk4S0bSbvSDFL5QLOcj8vkMvi8/coTeIlM0mgJvudlZtwxie/l68dDBahMRuvgl
	 sKNXXa1phmSHs/XKfxhj6fgHbQLzhS9d73AEHsB0VYpemkf38kwVf5zIRWpN4bHcmLz6N
	 DihT6effrOZd/59HM1ngFJoQvGabzNcgGhIryhGESrDmfplll/IaN+8HG23i8FX6kn3lM
	 vGgF2o7+Ja/I0o8179Gw2Ol9P89XB7ae8sAd1qHu9O4LMpE2S6J/umVTAbK6Bb1uAAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sggmaiFk;
	arc=none smtp.remote-ip=95.215.58.230
Received: from mta1.migadu.com (out-230.mta1.migadu.com [95.215.58.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7993C606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7993C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sggmaiFk
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IVinZR3gAdWr9wk3TzFq2OKc/wj6KEa326fTbxvyP8Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797820521; v=1; x=1798425321;
 b=sggmaiFkAJ4l1xvWJekBbxhwP3wb6x4W9u1/hKr1d/L9K4VzK5hhxIzklqs/i2vMejKKjUB0
 irYYmX4hJ3I8hwk4aY+qw3M1xRmoJYV6aYrLOw0MDkgtO4WZ8grXLZja2MjeB+rJCsnuVfsipGi
 FK78Vwn0Gfk4Va++HH6dFix8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d56f10cb67c8bac4;
	Mon, 21 Dec 2026 02:35:20 +0000
X-Mizu-Trace-ID: d56f10cb67c8bac4
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 20 Dec 2026 21:35:15 -0500
Subject: [PATCH] tracing: Drop the grace period before resetting a ring
 buffer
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
Message-Id: <20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev>
X-B4-Tracking: v=1; b=H4sIAGKQKGsC/x3MQQqDMBBG4avIrB2IsU3Rq4iLGP+ks1GZhFIQ7
 25w+S3eOylDBZnG5iTFT7LsW0XXNhS+fktgWavJGus6aw1H+MJFfQArMgqng4cY8Oo/b7O4lWp
 5KKL8n+s0X9cN1/KZHGUAAAA=
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

tracing_reset_cpu(), tracing_reset_online_cpus() and
tracing_reset_all_cpus() disable recording on the buffer and call
synchronize_rcu() before handing it to the ring buffer reset helpers.
Those helpers disable recording on each per-CPU buffer they reset and
call synchronize_rcu() themselves, so that in-flight commits finish
before the pages are reset.

Every reset therefore waits for two grace periods back to back. An
off-CPU profile of tracefs operations showed the time in both of
them, and clearing the trace file, switching trace_clock, changing
the tracer or removing a dynamic event that has been enabled all go
through these resets, some of them once for the main buffer and once
for the snapshot buffer.

Drop the outer synchronize_rcu(). The grace period in the ring buffer
helper comes after recording is disabled on every per-CPU buffer
being reset, so it already covers the writers the outer one waited
for.

On a 32-vCPU guest, tracefs writes take (median of three boots of
twenty runs each, range of the boot medians in parentheses; trace_clock
x2 switches the clock twice, the kprobe event cycle adds, enables,
disables and removes one event):

  operation                     before (ms)           after (ms)  change
  clear trace           16.92 (16.82-17.91)    9.93 (9.15-10.25)  -41.3%
  clear instance trace  16.94 (16.48-19.57)    9.98 (8.79-10.23)  -41.1%
  trace_clock x2        47.35 (47.02-47.62)  31.21 (30.47-31.37)  -34.1%
  kprobe event cycle    58.65 (53.78-60.76)  49.16 (48.94-50.14)  -16.2%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/trace/trace.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f3d603b80a6e2..c7906943d382d 100644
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
@@ -1570,9 +1567,6 @@ void tracing_reset_online_cpus(struct array_buffer *buf)
 
 	ring_buffer_record_disable(buffer);
 
-	/* Make sure all commits have finished */
-	synchronize_rcu();
-
 	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
 
 	ring_buffer_reset_online_cpus(buffer);
@@ -1589,9 +1583,6 @@ static void tracing_reset_all_cpus(struct array_buffer *buf)
 
 	ring_buffer_record_disable(buffer);
 
-	/* Make sure all commits have finished */
-	synchronize_rcu();
-
 	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
 
 	ring_buffer_reset(buffer);

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261220-feat-trace-reset-gp-9fce43750b6d

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

