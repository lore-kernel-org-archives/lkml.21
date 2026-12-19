Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681952;
	b=sh6xaUkUL3Vmce7cB9jAq9hv8OwC790MzHVOByEjr5gdMoho7tYZ7JSAGfz1yYEEewjs
	 mV/kfMQBtLkaSbXqGj5b8xjGdD5cFRALxMAANqSdG5KCZrsg5F/ivdVLFtA+cJaVEWHB6
	 V615Hyo2rWs7ObIQFraD4witgasYmAJTQEuLS5kTahbfM++H1QLnrr+oagQtPllsYnfmm
	 BUQhLHXr1jEtTNTaxDL9v5iNCaDnek4PzMWFsdd5a+XuCmi9V8ndsEh63gpHrmH3ymw87
	 2/xaDp3qiiNsyFhIHKAvwLPuCgMw//0ZuraNReWZkus8/AqkQajnvSBgy5gPzEcdGUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681952;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=oGI9OjPJhq7zSZEKWNSnE/PWA5AT8IRdXXSCygcejOc=;
	b=gcKmPgxv8O3zEZTup5zXW8xMhxz5pl+rCl95rS8+K1JEhomeBVLzYZTALIAngHYAy0PE
	 9ah2UWEzLPl1ZIVg/Dt7e5s8eUj4jbL6gV5iBZmDAsCOrtwGEVQKTP9Vcrmfo0ePK69wS
	 3SuFCo0W43dnSX+xr6YnC8JjTrwzX57QLTE7sITxawecTS51hMSwEhxe+Jh7MaPI0SIJJ
	 hJTQgRpqvrNs/7dw6WrseZ/BpZZS3trW0C+eR87lLY44ZwbdQ/4Ng8nFUfi997+omNEgr
	 KH0GuF5peLTsE2vLEbDpV5U5ZRXOp2vkqcOsmUTU3k/6VGn7bUAtjGd7x3tHLbNVmQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZCoAyDl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5934360A5BE9
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZCoAyDl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ACA11F000DC;
	Sat, 19 Dec 2026 12:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681952;
	bh=oGI9OjPJhq7zSZEKWNSnE/PWA5AT8IRdXXSCygcejOc=;
	h=Date:From:To:Cc:Subject:References;
	b=lZCoAyDllqErnGqoO8pq7bDJdisY3noJGem5Cf7QyceMw/J4nVQbv/Z1PmF0uQZmE
	 YcxovTdydbcYs8VE+kq/JZ5jvYRS78n4AJ3eQ+szIL2LheCuIBjJ8K3FPDjgnovgxS
	 mn098jXS50t9ol5J+rtKfa8oM+jBKommetXBJBiDH6/xwGeaHKcP6MOJt+EFABsxSq
	 noSd99ixNjFiAsLZBQWy1Q4Ngkj92Tq3h6mjIzXZzu6cBvVMcRelC6z/EUQrkxYudi
	 8h/zOyG6jLaDs5RWOwVtdEUHAf248o2lEVK6hyj07L3nzinhJKhAvq96G6lvCj156P
	 ZBAADfCi/pf+g==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetCB-00000006Moc-1uPh;
	Sat, 19 Dec 2026 07:05:51 -0500
Message-ID: <20261219120551.289312855@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:37 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 David Laight <david.laight.linux@gmail.com>
Subject: [for-next][PATCH 13/16] tracing: Fix comment and code about the filter prog_entry protection
References: <20261219120524.122461600@kernel.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

When tracepoints callbacks became preemptable and protected via the
tracepoint_srcu SRCU variable, changes were made to the tracing system to
reflect that change. One of those changes was to change the reading of the
prog_entry for the filter logic from using rcu_dereference_sched() to
rcu_dereference_raw() with an added comment about it being protected by
preempt_disable or the tracepoint SRCU. This is incorrect as all accesses
to the event that it is filtering still requires preempt disabling.

This is confusing, so revert that part of the change that added the
comment and switched to using rcu_dereference_raw().

Link: https://patch.msgid.link/20261217094152.2145c5a3@gandalf.local.home
Fixes: e0a568dcd18bd ("tracing: Fix synchronizing to event changes with tracepoint_synchronize_unregister()")
Reported-by: David Laight <david.laight.linux@gmail.com>
Closes: https://lore.kernel.org/all/20261217105918.08bd82eb@pumpkin/
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_filter.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index a0db7b285831..1b4c6f7e8431 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1236,8 +1236,7 @@ int filter_match_preds(struct event_filter *filter, void *rec)
 	if (!filter)
 		return 1;
 
-	/* Protected by either SRCU(tracepoint_srcu) or preempt_disable */
-	prog = rcu_dereference_raw(filter->prog);
+	prog = rcu_dereference_sched(filter->prog);
 	if (!prog)
 		return 1;
 
-- 
2.53.0
