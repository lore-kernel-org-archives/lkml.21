Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199302;
	b=DnQMfVc1NPX9t0rkCGWUmYAo2QOqJIij0hiDnQ4bIqmBMrYJ6YiK04jIhKRKGPbkjWfy
	 U9+iTty9V6sjCPWSa4TAOkhYyL2YmgHrJFuw/5iJMqrSchnJzKDBmX4r1d4HVDCl68Hmc
	 rwo3UD6bqIApHv4hAY4RA1M6wg1++wukaJXfrhPAiFfqr8qngJY0Wa307xaWtJXLcbyDC
	 pTDKO1fLP4dRw4Jx6hQ3z2yyxzSahfRh1Jz+rP+tQaWsR5PRb8ltTF1PqSSVx/AcIcb3x
	 as9I5rGZVCdwuOLR+SSK9oD3LdmvwZ1CQW1T20PG4/JGuRf4OOT/KndG6KcKzq5yepw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199302;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=JfkAKtDLZA02C625AVtfSikmlGXBJW5xNQqTbegTjFk=;
	b=s/mdSasdgUccPWjfuwPHtYBPrwV0PzAoyCaNGDrLyctmjnPLTURHAPnftHRL11XTofux
	 aY+lHLenEs1hCwEnLOWamnmf9JCSlto3r/4FtTfyPdIvvHlvlkbrwxmAy7mjnZzBTZzVH
	 iiqZR0pkZ3HNxlKn7p/72oX8kUqWxDEuq9Bj2CAT0V2PK9uQhbZSgjpgAxZiUz8lCNcvr
	 PSfLeRYP8ThwvDj3wseXGda15bl56qoTH1TgTm1sHd6bfQADoqjauPTa9//K9yS2e70OR
	 j2Qq2pvdxnuA5ldSbDiU7rfWZtVbFTFhd8iMYh2VzAFw39EBHR8iQoj/uFzO7K+ucxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U0/NmgcU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24736606A691
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0/NmgcU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D354C1F00896;
	Wed,  2 Dec 2026 08:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199301;
	bh=JfkAKtDLZA02C625AVtfSikmlGXBJW5xNQqTbegTjFk=;
	h=Date:From:To:Cc:Subject:References;
	b=U0/NmgcUMskW+s5F8va5f6lSeYkZ3B6AAQCHdpE85Tc+pwvQyo2tzUETU6xW/vG0+
	 Jb4NF57Q1EB0HwXIITgToxQb/OhqqJgoPH2yBWpdYSmV7l/Wg+ulObEb2nuHG+HxcZ
	 92bzSM5o1Rpq6VQ6vu9aJ+SV6/3+4rUwnFf4Rio7s67yfjEXYbFlBaXFJ4ZwgMKksM
	 GY74lywvRowttznzslTvRHYrTKqOX6jiAAi+UaMLS22JW4joGYAseBPPXfpijN7baX
	 +cSrxV9mz+5+gDP8N0a8hHyMY3NO3V1DyaESKQJnFZ5ximtnDxamnjys47+26O4pVX
	 vlUHuUTo9vAig==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xYfUT-0000000AFE9-0hDW;
	Wed, 02 Dec 2026 03:15:01 -0500
Message-ID: <20261202081501.001575740@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 02 Dec 2026 03:14:43 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Karl Mehltretter <kmehltretter@gmail.com>
Subject: [for-next][PATCH 7/8] tracing: Dont use TRACE_BRANCH_BIT as a mask
References: <20261202081436.100375310@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Karl Mehltretter <kmehltretter@gmail.com>

TRACE_BRANCH_BIT is a bit number, but the branch tracer uses it as a
mask on current->trace_recursion. Instead of its own bit, the branch
tracer tests, sets and clears bits that function tracing uses for its
own recursion protection.

While a function tracing callback holds one of these bits, the current
task's branch events are lost. This includes events in an interrupt that
arrives during the callback.

Use the trace_recursion_*() helpers, which take a bit number.

Link: https://patch.msgid.link/20261129000609.45955-1-kmehltretter@gmail.com
Fixes: 6224beb12e19 ("tracing: Have branch tracer use recursive field of task struct")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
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
 
-- 
2.53.0
