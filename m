Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303697;
	b=amRIfeDoVjx2tV8v7dhv+LPKKf+OvRvC/3mSoXD5inFxkoGy1L+bwHqJPx01JnfmMpQq
	 vlUYoOkMRoFU/9poJnnDMvtJfjpzL+9Id3BE1oVjEVY+fFKRhRCtvHz6EyvFwNKTyrcqp
	 89eyjoz54X5gPBnKqOffykw7I6s0ha88BvH85kxeHciw4X8eNgUxaTq/XkwgDwecOFHyC
	 S10GG8qODhv1QsV/GO7x9YrMKYPGQVQKIsmVwsdgWXHwCwuVD4SQDfpkagJlban4cJ2l2
	 HbO1yX+fDXIXT41wPo8n5ropQlOtOWA/2pNl07a77n4Wq06HoFieuRrZRGeF+AevJJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U5+Rmm35TNWaVIJDEgPqlNLwXPzMo9j2HugaFsI/jGA=;
	b=aQUfaOvOvOPNeMiJLHhrl0cCsuUjGizBT5xbGuz8+Yg//w8s625sNCp/nDo3leEA1qZF
	 s/Znu7G9WtHCv2dCdUAKa70utnMcWwWijlnsGaC6ErWofAvUv49KLMzcw2yOm32WL2x1i
	 IJxKZ3/BsY288KaNhum6NnMubImoZSd+3HEmI3e5hpUNfBXimrICM/IxTyECufhPulTsy
	 iQnb3yDpUlKe9CL0viCyR+tuV93tEQ1vvRKBOKdzP0uRtoDE56BxXhqQl/FwTjd8gjrun
	 dYQkb9gf/9Fo/pXV7R7VbL4bnvVLZUFnwVA9lUAsa9to458kEpg0OUFH0zEvqL138gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=snGsMGK0;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94123606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94123606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=snGsMGK0
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdece95eca4so3132915a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796303697; x=1796908497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5+Rmm35TNWaVIJDEgPqlNLwXPzMo9j2HugaFsI/jGA=;
        b=snGsMGK0W8ClKd0eOmnpXVXFdaFGXCubsLefGWsiGhfDS0A/zQ5ez9jbDX3pKY1Zdt
         OOGSPnO3l4kHGljn3BnomxOkXlAOsurA38BiQisNU0+c1Rphm8ohZ+IeQ3CENu4nYjlK
         HcNPRZC3z0RCcsx2YxBHR/lW8RCBJI/f9lS7YvBCUINBCN7EwfFY1RyK/vJL/FuhnNg+
         xLpgiV41F8/2oWm9EsbKCJUbMwVruMIKSlm0EsPH9RQL3shKH4A7ax3UQMOA1cxGjbM+
         iR9LfXRHIOVQFAol5rEa3QOCuSbL1z2zMtfQq9tRhhiobOT8TJseFhd9fR9c41HhHB3L
         y7DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303697; x=1796908497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U5+Rmm35TNWaVIJDEgPqlNLwXPzMo9j2HugaFsI/jGA=;
        b=oUb8upl3y4YpE7qmhV8i04lidOH6txfUwGs/Q35VHXvf1gJJpfSbwUoIadFkSAKP39
         VXTTJX5hgCFGWnfUPVJB0rpCtn3r0zXzcN3QxvaPT6XAKS1chdwLlxIiXA764LivtBlo
         H/wkRDtaJj4TgzcDEc7EYtSWV7eLdkSoiVY0+Pk+rYeRl3iM11iwN2jfR/c0TkXXh31B
         GmauUxsfBUwRUvBvqeCpaOGZIqkpiYSTuqFkJLVGjTGyYwP4XB/k8W3G6qKRInnXWony
         oXECoprs1qV5JptLqbqwPIVd9AifpyLO3TdLSIMulRjO7haCPQTbwtomo5qx9/g69wiJ
         3xOg==
X-Gm-Message-State: APuU4Z+q8OlENSnK/0CKApFs11Z3ZC1C8oKQNN/hBBENljFn2XhQruls
	opUmdLaiRykDHwtDrqPcMECFx1gAx6QXBoWJ15vQYkV84es4wjSZkwe+SQyGuihJ
X-Gm-Gg: AZFdTZdyoKadsh4JkRPF5RapYVvL89feI4cceU+unUJXd47BypMlWYMIyrNS680kUim
	2vYqz+6lFVZGhSslpXigFArsnHT6lsVJELTZb5PHBfzmos7EdEDghuWG9fEeVRLl5ppwJOum7Wy
	MSGMlta9DeydPwOJpV73VFGE8lnifpOMXWYlN21c9/5/DaS6fNr5FSslZQNP8FxmwmuAoQaie/5
	J7h7l3DPO72K6yqEu9PpsMxdoPA+W59em5eU88jaeOn8rSKTBV65nnPNRuwJRei5z6ZlBK1ngQw
	g8qR6ZL7JPC1i+xfK58SW+yMl0HIknM02dfuT3kLYLxfs6qHYeOHk4pIUjdvNT0F+fhRqpZOsSK
	Rjet22syxqXFBL1j0z1aU3pWO/mqZOP9EJVoCMxjFM2+F+YB4iGjOHnC7uO5hFwLvk+imhpvD0P
	zTSHMggSr/D4tycnKIAiwObvMLVeZVfQ4W7xW2cXnpJYwyM7vDFBhiV50J+NdRxCHZcF3yiei6r
	mjO4QRxHViZweHIdgsvdO7KbE3ioy8sgYOeZeDtqTJZo/DNC4qtXsN7TqXe55kO5d4oxfQYGpMg
	9OutPi64ia+ZYIDRqebOTpG7uEOF6CghqX40ZQYbMGTujoVef5FT8riRXCpLLkiTHNtdKkIMyp7
	zqsF45zOVXM7IBpwSDMAQ
X-Received: by 2002:a17:90b:4a06:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b41caec8a1mr42430748a91.40.1796303696643;
        Thu, 03 Dec 2026 05:14:56 -0800 (PST)
Received: from localhost ([182.216.53.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm4393590a91.6.2026.12.03.05.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:14:56 -0800 (PST)
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Make event_enable_count_probe() count atomic
Date: Thu,  3 Dec 2026 22:14:15 +0900
Message-ID: <20261203131451.2470625-1-jaewon8868@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203025249.2117813-1-jaewon8868@gmail.com>
References: <20261203025249.2117813-1-jaewon8868@gmail.com>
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

event_enable_count_probe() can run concurrently on multiple CPUs.  Its
plain count read and decrement race with each other, which can lose
updates or turn 0 into -1 (unlimited).  KCSAN reports both the read and
the decrement in this callback.

Use atomic_long_t and claim the state transition with test_and_clear_bit()/
test_and_set_bit().  Only the CPU that actually flips the bit proceeds to
decrement count; others skip.  Retry cmpxchg on contention to avoid lost
decrements.

Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
---
 kernel/trace/trace_events.c | 43 +++++++++++++++++++++++++------------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 4722d9a8b222..4e5f715364a2 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4399,17 +4399,19 @@ EXPORT_SYMBOL_GPL(trace_put_event_file);
 #ifdef CONFIG_DYNAMIC_FTRACE
 struct event_probe_data {
 	struct trace_event_file	*file;
-	unsigned long			count;
+	atomic_long_t		count;
 	int				ref;
 	bool				enable;
 };
 
-static void update_event_probe(struct event_probe_data *data)
+static bool update_event_probe(struct event_probe_data *data)
 {
 	if (data->enable)
-		clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &data->file->flags);
+		return test_and_clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+					 &data->file->flags);
 	else
-		set_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &data->file->flags);
+		return !test_and_set_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+					&data->file->flags);
 }
 
 static void notrace
@@ -4437,6 +4439,7 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 	struct ftrace_func_mapper *mapper = data;
 	struct event_probe_data *edata;
 	void **pdata;
+	long count;
 
 	pdata = ftrace_func_mapper_find_ip(mapper, ip);
 	if (!pdata || !*pdata)
@@ -4444,18 +4447,28 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 
 	edata = *pdata;
 
-	if (!edata->count)
+	count = atomic_long_read(&edata->count);
+	if (!count)
 		return;
 
-	/* Skip if the event is in a state we want to switch to */
-	if (edata->enable == !test_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
-				       &edata->file->flags))
+	/* Make sure we see count before claiming the state transition */
+	smp_rmb();
+
+	/* Atomically claim the state transition; skip if already there */
+	if (!update_event_probe(edata))
 		return;
 
-	if (edata->count != -1)
-		(edata->count)--;
+	if (count != -1) {
+		/* Retry on contention so a failed cmpxchg does not lose a decrement */
+		for (;;) {
+			long old = atomic_long_cmpxchg(&edata->count, count,
+						      count - 1);
 
-	update_event_probe(edata);
+			if (old == count || old <= 0)
+				break;
+			count = old;
+		}
+	}
 }
 
 static int
@@ -4480,10 +4493,12 @@ event_enable_print(struct seq_file *m, unsigned long ip,
 		   edata->file->event_call->class->system,
 		   trace_event_name(edata->file->event_call));
 
-	if (edata->count == -1)
+	long count = atomic_long_read(&edata->count);
+
+	if (count == -1)
 		seq_puts(m, ":unlimited\n");
 	else
-		seq_printf(m, ":count=%ld\n", edata->count);
+		seq_printf(m, ":count=%ld\n", count);
 
 	return 0;
 }
@@ -4652,7 +4667,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 		goto out_put;
 
 	data->enable = enable;
-	data->count = count;
+	atomic_long_set(&data->count, count);
 	data->file = file;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
-- 
2.43.0

