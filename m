Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910783;
	b=dBSHtr5igWeSH1Mg3cH6U83K5OPK9hOaTT7xakP81Mos4mITcDQXzOE6XCl0GxvBTcsG
	 DTK1HWVaUEb6O38ee1NpG8f+AwL0sIen9QnABtPbuvC2NL/PySoq5Lx1pVhrP+kWqSt+R
	 9aBzbyf9K/tDSbUx/hSWdcivILgUT40UlszTIPl/KXjZCECqjGkb6Mc2RaPb3neq41z7r
	 +Zl6dRyUnILEQiukLDKnTovUL5b5HErmT40xbDgf85oDwpbdkiUKSlkz7GhEYYloGIYQG
	 2je6u9QIclWb7SnuaqrRGm4AGunCIbzMTmhrwjMcINdz/FsCjDeTybBmhV2I/ggZd/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RuODpf4l0ngjWYrvnc+pZJE0fvCLwD8Tta3ddrlh/Fo=;
	b=L7rj2SB73ecR+7wJa5h2xCRE86kLLoovFODtaZyyzxsgO785FlS9OQig8LILdwio1EVW
	 1ncdkVjWaOLv89MdWGaJmEPZ7QAAB4xy2Wi3IdI6PduFOVfHgH4Hs+o1ShVsL2hNBTZoj
	 9ujBjrvOkQaRmwfRRKzd6vVhiT9e759GMu7qwXvDzzD18fAzIM77mFAlq2VNtgpoYX4Jo
	 CnftIHHWju4Wm/6xFfZCbKzLOy8OmvQjlQRy98Ihsy/jAagQzIU1oqDBuJAqRfjC1j0g1
	 LTZEGLeCHYnhCo+4ycoGxcJbyaE4eEH5KL0QnG/bBzO3LlJGoBpIra3tSO+oDaeTv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDdPs0IL;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E8F606A321
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E8F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDdPs0IL
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so5622297f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795910781; x=1796515581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RuODpf4l0ngjWYrvnc+pZJE0fvCLwD8Tta3ddrlh/Fo=;
        b=LDdPs0ILvfXuMt/mUrTILEX+ZYF8yP7SxJBNlL08fLNYU4TOoVI093tKGYlZrqNe0x
         pR9IGM8gzdwJMdeFGMX4MfPyrTvtt1FVv/3jnhx7JAH1E8+uIToFjI4Em9UAEQkuca1D
         ZUUYyD564B75vQ0RCLfRt7WbUZ4Ox6VrGpHqIhBCVLdNxriPOgqoIdz8Jc/m0xvr7IjG
         z21H4ALBiXhFGYJSUOKGoMZdxOqWNqTZ75QmQLEpNUDylfIzMo6Vfz4udXBV9Kjsfhz1
         M/UghvEc9AxqHgc/qlqDpLS+9TeEWMJaWZXmkVKqbPO0obhxp7Jk+wLCx4PAkQfhXVit
         jNXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910781; x=1796515581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RuODpf4l0ngjWYrvnc+pZJE0fvCLwD8Tta3ddrlh/Fo=;
        b=QA5FixOORx2borE27esJexa0siPXy0EaHPUeyEKdg0jVO/ALzjWPZurLZvd8hF2elB
         HjqBYY3KekbWXMUlOg3fgmoz1ryh//f0h4xzgfp8vUxiEDxNbWY85UWnofVJ5AjQYCYW
         wZOfwWZarIr1msXN7izlEp7Z3yd3g+YmGonOY4himduPrpiFTQQP+b3TS6QMgowgrETA
         azCoD5HkfMTQZneMXLtou04LNnY7vCFEl/41f2UavCl43uRgyVP88KNmLsPpAGhe1exd
         TCv7kmy94neOT7GcguSwGJBfEfKojZuh719c9Ne/hfyGhJgLbrzit340gdg7FvojUeed
         yafQ==
X-Forwarded-Encrypted: i=1; AL+hErEIu2xrQE4Fvnsof3fL5VSfT96QgyUmsi9/7t0wIsuSxggeVCohRH14CfMDVhlxbOe03nzqV5n5h2oHKDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vbksxLiTeQIwZEKWbE7XJJjQp2cM+85yZ6Cfy1kDnpKz9W9AB
	75SlImT2QhLQa3C6rCBZ5j5RMJuDN8xq4ABRhVFRs7CuyOg677WeBEMc
X-Gm-Gg: AZFdTZcq+RLT8/1MOcQqojiPvaIveDLBG33JkGjaomTiZI/hBsqY2rOAixVokJJ8V+X
	dPkRyQH+ISsQb88Qcu7FuA19rSLoK88eGAS7T2Ac+30XuhPil2kptNApW/L9eiHobXWgJ1RVQ4i
	kIGj726bzpaR0m7mwUOJseKRJPuWf5tTWbemad/I7UZ4sCUBhRyfD32XdLZq85zP+7QIdr4HTIk
	t8r/SMOchmVVp+j7FDBcYvTljQx558mY+FtfZxYVmtibsu0Ej0ryukaOygOaTC1BR0VhHQ5y2t2
	aUrhkqeHNvc3N86DPh/VPoFwfEH8CLmjFJYRy6vcZ/7RSXcREhsCTDr9ueSjC70EJ/ThYBJ5JNd
	h4EEvtvOKXkQLfYzmXfxMkx3PB1YaYLQVB0CbM9w/Sm/t19AfwoxP/qCPugG7Xdr+Xj2Ouh/QCr
	Ms/5SFf+nt/GlA/vzUkq+daCNhRzIjRwqcMqs8qmOj0J/+QtqVgYRwaeXl9CQX9LwSFcYe/aRym
	L32SOvVT0IecQEPBeY0j2xsp5tE9xyLvHo/6gwQn2DwbdRMkxIICdt+7NElO7Uwmp2rjf2Tp/6Y
	xKs2WBz7X5XHgeoEAouDRPKvLbv4evmhtzBhQFYIoKd+Qi6/Cvc380Jv8BBc2BfXBOM6upHfb8M
	i45OSfGo0ZexVil4+O+hRPj1JGffjgyPoo8TOj8uPr0Hk+yna3Xmj7xBanVKTXnvBGbTvXwNCo3
	gQ97dadq0SUo3AlRZu2xl2onY9kKCYVuxN
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id 5b1f17b1804b1-4bb889323a1mr569152625e9.25.1795910780783;
        Sat, 28 Nov 2026 16:06:20 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a9a0-e301-d19e-76f1-f69d-bf77.310.pool.telefonica.de. [2a02:3100:a9a0:e301:d19e:76f1:f69d:bf77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm543547495e9.0.2026.11.28.16.06.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 16:06:19 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing: Don't use TRACE_BRANCH_BIT as a mask
Date: Sun, 29 Nov 2026 01:06:09 +0100
Message-Id: <20261129000609.45955-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

TRACE_BRANCH_BIT is a bit number, but the branch tracer uses it as a
mask on current->trace_recursion. Instead of its own bit, the branch
tracer tests, sets and clears bits that function tracing uses for its
own recursion protection.

While a function tracing callback holds one of these bits, the current
task's branch events are lost. This includes events in an interrupt that
arrives during the callback.

Use the trace_recursion_*() helpers, which take a bit number.

Fixes: 6224beb12e19 ("tracing: Have branch tracer use recursive field of task struct")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
Assisted by an LLM.

In mainline, the mask only covered unused bits until v5.7, when commit
5412e0b763e0 ("tracing: Remove unused TRACE_BUFFER bits") moved the
function tracing bits to 0-3. TRACE_BRANCH_BIT is now 15 (bits 0-3) in
mainline and 6.1.y to 7.3.y, and 10 (bits 1 and 3) in 5.10.y and 5.15.y.

Tested on v7.4-rc2 with PREEMPT and PROVE_LOCKING in an arm64 KVM guest
on a Raspberry Pi 500+. I ran function and function_graph with the
branch option set while forking processes. Test-only counters recorded
skips that were not due to recursion.

Share of non-recursive branch events skipped, three boots each:

                      v7.4-rc2                + this patch
             function     function_graph     (both tracers)
  hardirq    7.5-18.8%    10.6-11.0%         0
  softirq    4.0-5.4%     6.3-7.3%           0
  task       0.1%         0.4%               0

The branch tracer alone shows 0 on both kernels. Recursion is still
caught with the patch. These are debug kernels with test counters, so
other setups will show different rates. NMIs and other architectures are
untested.

 kernel/trace/trace_branch.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_branch.c b/kernel/trace/trace_branch.c
index d8e97ad798f0..ed19e69f9294 100644
--- a/kernel/trace/trace_branch.c
+++ b/kernel/trace/trace_branch.c
@@ -38,7 +38,7 @@ probe_likely_condition(struct ftrace_likely_data *f, int val, int expect)
 	unsigned int trace_ctx;
 	const char *p;
 
-	if (current->trace_recursion & TRACE_BRANCH_BIT)
+	if (trace_recursion_test(TRACE_BRANCH_BIT))
 		return;
 
 	/*
@@ -52,7 +52,7 @@ probe_likely_condition(struct ftrace_likely_data *f, int val, int expect)
 		return;
 
 	raw_local_irq_save(flags);
-	current->trace_recursion |= TRACE_BRANCH_BIT;
+	trace_recursion_set(TRACE_BRANCH_BIT);
 	if (!tracer_tracing_is_on_cpu(tr, raw_smp_processor_id()))
 		goto out;
 
@@ -80,7 +80,7 @@ probe_likely_condition(struct ftrace_likely_data *f, int val, int expect)
 	trace_buffer_unlock_commit_nostack(buffer, event);
 
  out:
-	current->trace_recursion &= ~TRACE_BRANCH_BIT;
+	trace_recursion_clear(TRACE_BRANCH_BIT);
 	raw_local_irq_restore(flags);
 }
 

base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.39.5

