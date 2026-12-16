Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434947;
	b=t+pg8pY4Lwl5oU9w/hER5p1TndRdQnjLQPizdHNatWUQXUvDmzvvpZNKTv9oz5tQ82Ds
	 Mhl7gL0QOY7ttwMRkkkecCyapfRbI2kYDOVhDKl3AQw09ql3vCwHNUTnfP16xWSneRcQm
	 1AKb37br+Qw2kkU+L8Qgt95O2kT4EctUQidbUX1+nt7XacTimFc6eFEfiFavKaveXu1bR
	 n5dGHchCPlmVFbG0fpHhk+thSFDw9reIBbK/JM0JQdu5g+O7eVOOD1BhvVp44AwDwpGFC
	 CDMaMStDM+p3CgO76FD1bv05XeqLP5KPzRM5Cve7Obm21cVS8x7WDPUQcZVoH6bWCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434947;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=cWHKaoklMi4iDoR1bfDO5VCkzwykmh7MsQ7gch7ZeHk=;
	b=yIGY/hDwLISb5Tm93QbVRB+Jl94Tq2HQlwrsxkEGpcIJz1vAS0jZPmEevCyrt3isSsos
	 mhSnNEA11kXJ/T8Q2LqEWkegXpTmOvb8EY8T1Vwx/FBL0p19kBV8JBLdc8qZF3PTjs8c9
	 QrUHQ8rW4j/pBoaURpD1T411JC/bphGXulOkE50sD9fuQXsKZuk/67QSbIJ4L1emn42po
	 dxOZuBLVEU067Ceo0PrmbFK00oT5mEnYnWKghCmkDNSiqfwbjWfGX5EGrJeQoqcxNQjIG
	 KLCsUz8xuL4fVxoPia7SmtEtwURUJBmIQcYdphgWOfvoBuys/b2VFY73meul7um/ABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnjRlhid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4561606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnjRlhid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 913DA1F01568;
	Wed, 16 Dec 2026 15:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434947;
	bh=cWHKaoklMi4iDoR1bfDO5VCkzwykmh7MsQ7gch7ZeHk=;
	h=Date:From:To:Cc:Subject:References;
	b=lnjRlhidbKYcLizSXO6kFpGyBHAPsjHl6hhHRH45R85EHU/ME8lidXF07UN5xes+U
	 JFSVD45fdgcnl68AkKm2VW1HtbyHyoT9VXDZ6yF700XpMiIlB+z1WOjKIoKPbqh5S3
	 R1nupKdeFKc5EjuLLB+Gjc7PqYykG319egMG2q4gGVq6EEQo6tUCHmZDRBr1zu43DV
	 gHo0ee0SPVamONipe3IOsbDXQQ1vvkEiX0q0YJ8Di6XnTOo93Y1u9as8SSMUuEYn36
	 dkHZty5uSbL0rlAY/f+bITSDoMd0zYaUsrkYIqCJrC7K64LLs2I9o2aH7vZRPZnpqd
	 VXdQz6inEhGEw==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xdqwE-00000004fcj-3lS6;
	Wed, 16 Dec 2026 10:29:06 -0500
Message-ID: <20261216152906.710018125@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 16 Dec 2026 10:28:37 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kyuwon Cho <kyuwon.cho@skku.edu>
Subject: [for-linus][PATCH 1/2] tracing: Fix double free of event probe data on registration failure
References: <20261216152836.355165230@kernel.org>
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

From: Kyuwon Cho <kyuwon.cho@skku.edu>

event_enable_func() hands a newly allocated event_probe_data to
register_ftrace_function_probe(), and event_enable_init() takes a
reference on it for each function it maps. If the update of the probe's
filter hash then fails, register_ftrace_function_probe() calls the free
callback for those functions. Dropping the last reference in
free_probe_data() removes the soft mode, puts the event reference and
frees the data, and the error path of event_enable_func() then does all
three a second time.

Let event_enable_func() hold its own reference on the data while the
probe is registered and drop it once the registration succeeds. A failed
registration can then no longer release the data, and the error path
releases it once.

Link: https://patch.msgid.link/179703903735.1977124.4627732198425535429@skku.edu
Fixes: 8d70725e452c ("ftrace: If the hash for a probe fails to update then free what was initialized")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a1..de74a9da718d 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4558,6 +4558,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	data->enable = enable;
 	data->count = count;
 	data->file = file;
+	data->ref = 1;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
 	/*
@@ -4567,8 +4568,10 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	 */
 
 	/* Just return zero, not the number of enabled functions */
-	if (ret > 0)
+	if (ret > 0) {
+		data->ref--;
 		return 0;
+	}
 
 	kfree(data);
 
-- 
2.53.0
