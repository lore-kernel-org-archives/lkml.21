Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847625;
	b=yQ+//YG1z0ykm4znihcLeoSlIlrHKFjnTAj2yXmY1MQgQ0ZKKFemNHSadqUsPoMUXWvz
	 zrTJ70FMg18cEbmNKL1mbqxvi4CpoS0ozZzRoVvU9DHBwVtsSnAxXXcOrUZqGH5bnO1sK
	 na2rrHvU3LHUK+2Lb2s3QBLHZwjj13IdndEflsyXvj5PiHJay7uYrqTJjZfPcSmdNmSIs
	 jVza93erTaBvF1vARPlbOT+mrZ5FPf/BOwd0CE1aoiQ+z73ucC4oMczRfsqnnhA7QXKi8
	 IZH++7bQcEWtp2qkfOPwxyvPnXqHCj9ukXyxVKz3Ly3guQJDiX00pOD9bP5cq1+BdUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=9LfF6UlkedNjAxpAf1njV/NMs5IJkVlB3hOBTq/MlfQ=;
	b=EPTcucZ11gmPavIJu3SgDG1R8aieFgQ90Fj3WMTMdRCSg3Z1IS5fCTziTP1kQkXHcNvT
	 KIf4+7FByJjv6NfS3iJOEyFpQBHzuwFI341zXxcv3hjWXhoB7o9V6qidqQcUFXlbFSB+Z
	 lEwBF42wPSM3fHuRgcx60r7MpfFNz79RyYJhRUaewZJylTDV22+Lyo9II4K5lhyr/92JW
	 ItZGSJViTqYpORetO1Xx4M23nDwi+U2u3f9MMVzY2mPMBTRYHkVhIiRkUpFACJCO1abR7
	 dgE+bN7WUhNI/VlZwl32lBxO/uy3RL39O9niCh/cfHujcF4eOVSOmOiRakXnhjXU+Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GseokJeB;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655E1606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655E1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GseokJeB
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4f8281066c4so5888377b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797847624; x=1798452424; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9LfF6UlkedNjAxpAf1njV/NMs5IJkVlB3hOBTq/MlfQ=;
        b=GseokJeB7vW4KlfY2sejSSbfuaH2XJwLZli6JsfXL8es+p6DfUXIoknDP/0XICbXG3
         xtmJ1Wes29YWNffzIugDOH3CwyxW/E3B3O5/vDab8LO99/dPDWYtRlRTR6uXQ54yIc2C
         wOFUnWFvyYcT00hKWRPSnAluv3FVzri8rM8MV0AO07oCJtnvAhYcxA+qn1icFt8GOZ4k
         w+EABzcNxI91qPMn4g8PdGgZOEJJw2ZlS1++R3bXjIzpG/9WhFbdhXBGLIFQz2e9c0/I
         xVyR92VakQCKelkxs7N7NaTO9N3TYsFkvj5yYSyzMSl14SrrIb1HUTs15scQdxAsoX3c
         Cx2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847624; x=1798452424;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LfF6UlkedNjAxpAf1njV/NMs5IJkVlB3hOBTq/MlfQ=;
        b=jkoWgOeOKdx3TMXZSNMwp6b5rEsNmrsfyrC0AMaZ+7feYee0COdBU6EQrdTS/8KjEr
         V5sa7LH8OkznOX6CP38lyF893dobXDoTX42tCGg8+A4/YVKuqdJ6HAZ1MwGLl9yCv6j2
         t3QSG5he/WF899Wa32UkdaCzqE1AtM/LHy8qN9rxRy61MX97m3ekrm7bHH32mPXoeUFS
         Dd/jajmYLcbA1oJO7waCVhiXHLgNOlNIuOIc+fKsfYpb9pdqPFy/CEjSLGycZYvJTsP4
         EW5gtVM62l4a3J+Frd2aeV+6aD5qDKG/Qj7iBfCalIo4bqIJP/8c065z4ulGiXY5HR7Z
         kKWA==
X-Gm-Message-State: AB4q+uGD0+Grh8Wr8E0ZVcq6wWfeBvvyrv+67scUEA9kH5FG5FMZ0wkE
	lsr8yBkP7kgDrenDcxy/wOEGWxL9mR8+6YQEDBqJL2DitEGanLyLfyOGMJssEEqjy/UdXVinE1I
	L/GZIAIfjMI58zsU7Ewf07H6LJ/D3RMzkR8ffd5iQ4SaZIZCEJa0Zpntp6WOe7iqxPnEKlWr852
	x929GC+KWGxjMXf58Mt0RFjYI9Y+cAZ+Lw/CbbedRbljidBUq+l7/NacmeHd/wFl5Ussk0EaBLm
	0JN
X-Received: from ila17-n2.prod.google.com ([2002:a05:6e02:5211:20b0:54f:e619:7008])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2381:b0:571:4730:b379 with SMTP id 5614622812f47-5856d846f62mr4873545b6e.44.1797847623902;
 Mon, 21 Dec 2026 02:07:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:07:02 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221100703.2134264-1-zhenwenliang@google.com>
Subject: [PATCH] ftrace: Do not free the instance ops when fgraph ops
 allocation fails
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset="UTF-8"

If allocate_fgraph_ops() fails, ftrace_create_function_files() frees
tr->ops but leaves the pointer set. The caller only warns and keeps the
instance, so removing it later uses and frees tr->ops again in
ftrace_destroy_function_files().

Keep tr->ops on this error path; it is freed when the instance is
removed.

Reproduced with failslab on the allocation in allocate_fgraph_ops()
during mkdir of a tracing instance: rmdir of the instance then hits a
KASAN slab-use-after-free in ftrace_destroy_filter_files(). With this
patch the same injected failure is harmless.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 26dda5631d1b ("ftrace: Allow function_graph tracer to be enabled in instances")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 kernel/trace/trace_functions.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/kernel/trace/trace_functions.c b/kernel/trace/trace_functions.c
--- a/kernel/trace/trace_functions.c
+++ b/kernel/trace/trace_functions.c
@@ -96,10 +96,8 @@
 		return -EINVAL;
 
 	ret = allocate_fgraph_ops(tr, tr->ops);
-	if (ret) {
-		kfree(tr->ops);
+	if (ret)
 		return ret;
-	}
 
 	ftrace_create_filter_files(tr, parent);
 
