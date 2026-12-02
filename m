Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199302;
	b=sYI5bapX6m02cxcUcV04vG1VgliVcTXwlmmyo9CQTRuYe8oouaf6dpSqNgSrJ0QchHY0
	 MhaSiKvSSrYZydk4VXj92FGCo1bEAvqPfK0NZcHbqp5cBDmXfqmj7HecTSyaE9hriurtq
	 NoyCYFAczt9C/wY4CF6vHlr6O8PyGWGNQn/O+ak4rNplwGoyVnFc6f+vnkghLSRNYiakj
	 sDl1rcc6zlyuTuWJ/O94UdgifZE+ySTS3p+Uc0w5FXftpb85TPd2vBsRYyx8fIzcwirk0
	 MEkldQ4UeA1UxqlqgAJoHB6Oisxh9/wdB/VkIvnZzyA3vVPNQ97D3kXo3ToPF6/Du/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199302;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=z0m2eHIvhD3+EFyyQYHeSvN1EGXn8ArXgwNcAeMcLEg=;
	b=myIXfTNvV6mcFaZieVVwYiq6e/DMQu6WWs4bhLeTTxp/jUvT8D88DFwm1S1bud4O8tOy
	 DpA4fuGFiLSXU92wt5uyk8aeESeoY7/KauPzGAdhkx/xN19pLPWB4CnrmAxJjI/wIcRV8
	 fq7uqo9UyTc66DlUdj2Puln2qCkm+D1t1W/z+M5/nfp26km85jZ28I745Eg18EoxkHp1w
	 81Q3oQu7wJU3Zxelnge7z+tj9DZIqmZ1ZGNnx2CmppcIQDB/uuIi9M1nRczWEQdTBFLpc
	 1TA2WXF4X6yFINzABUMffMxGd+qmLdsCCpHE412+zRddN4E3D67diksXRltKpceOMlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7eTLbau;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514E1606A69D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7eTLbau
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0777F1F0089A;
	Wed,  2 Dec 2026 08:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199302;
	bh=z0m2eHIvhD3+EFyyQYHeSvN1EGXn8ArXgwNcAeMcLEg=;
	h=Date:From:To:Cc:Subject:References;
	b=E7eTLbauL/AdAMQ5RmHBCj85sXfbEm9CsDm1Y9d4x/YGmJ3RLmxQLNljqnUUYnLW/
	 Eu1Y9/vybSrQArbmP2oCCQNVq0H0V7h0zIsSlKzxAxadMglQyT9rxlvnT6VJfKeAwE
	 oKkFqyTH2JXZpfXVO/4dcPpaj005oloe/Cil+aEqR6GEwaoj988DKguEUMgt8PvtM4
	 LjeIolZ1BuBNWmCLVlW38IVQlhCsvv9YDJ6esJMazJt1XdsR+o1WduEl2UlewmzIrH
	 tTWng5UyRG+zHd4W6TfgByFjDymAdQkxwfctn/9VCsb1k2Nl+dljJbHKZld5JN3wuc
	 /EAR7BuPaYplA==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xYfUT-0000000AFEi-1SiX;
	Wed, 02 Dec 2026 03:15:01 -0500
Message-ID: <20261202081501.186313896@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 02 Dec 2026 03:14:44 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jaewon Jung <jaewon8868@gmail.com>
Subject: [for-next][PATCH 8/8] tracing: Use test_bit() in event_enable_count_probe()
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

From: Jaewon Jung <jaewon8868@gmail.com>

The ftrace callback reads SOFT_DISABLED without event_mutex while
update_event_probe() updates it with set_bit()/clear_bit().  Use test_bit()
for the lockless read.

Link: https://patch.msgid.link/20261130050252.1182166-1-jaewon8868@gmail.com
Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index ebf712d7de35..4722d9a8b222 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4448,7 +4448,8 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 		return;
 
 	/* Skip if the event is in a state we want to switch to */
-	if (edata->enable == !(edata->file->flags & EVENT_FILE_FL_SOFT_DISABLED))
+	if (edata->enable == !test_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+				       &edata->file->flags))
 		return;
 
 	if (edata->count != -1)
-- 
2.53.0
