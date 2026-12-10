Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929742;
	b=UgHgINHx3pqOqb055FYdxn8MUlha89GXjrMz6e8SHjG13kIb5KY65zO4lKeFkTDN8CQt
	 RPoKxyw5D8zj+4wa/FaixVdidFuLovorz3FLxSGipjLDpjWJw+gjYb7dWzBGAKPMzZE+4
	 TgqsKVzSKLhsQ6S1md9oxdAbNq7Pds4gwxP9cDwg8WaNXZ428INUqGusmEtlUL1GJdTKx
	 aWzLzXVPBe24NQI0wlTmKR2mYUERTP1Y2XyWjc46C1vwD6GxaX3kHaUfCR3CwOsVx8Oz8
	 9dLRwiZVeY49uFuPYy84bVd9QvXOT9lmf9a1ze6ny3oeGUwriB1vvJorYmgMNWlpI+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929742;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=mKDbLQhS+h7/Nl9wBKt92DC+Q4hd5cIMxLRLXCKTtsI=;
	b=H4weu+GL29PwFFQZnU5NkjTWBPBZSHs22lN/Fx+aK6qt2iM3zlDP4mdZQQtFPpjfiqPk
	 AOxig4o4tpVXiciPjVh8JBB2w3ebZrD+2q8kPEMs4jqZU3A3irLn3muA6C6D7W8qal6Xq
	 I9ujnRRj8C+CDDtE+lsKnHnZNH1LrvhaJ96IyfvEDX5tXCWO8AFRKe++z9pDJumu5ydb3
	 z8fi5YSob09bWqMOUQynTKsw9qT/cUoQbQMlChPpNvi/vxMniFbhNVF49KMLExAB7jwRT
	 iemC8XxnRnSqRd/N3kpp2E+O30RliYU7MqUFCOPq1CmH/3ofDf45+Tf1oXcpwfT2nsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ky0RICVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844C4606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ky0RICVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1841F00936;
	Thu, 10 Dec 2026 19:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929742;
	bh=mKDbLQhS+h7/Nl9wBKt92DC+Q4hd5cIMxLRLXCKTtsI=;
	h=Date:From:To:Cc:Subject:References;
	b=ky0RICVcnohf+Jc6Q3tQa205JyCEwjHVJP3FXMDaHa3eqKen7jV3iZlZNsFDdiQx0
	 GUw0t47w5IvkZTbnuPJB22gpqCCBp1a5Rf/v5TEo3uPtFZ70vPvXQbixSsMbkeCrFG
	 u7g2xVb7cbzSWjzr5n6capx3kWFok7pb2Jz87pPm+9eXVL/2RVtgAE+oQoCmgdvZ8Y
	 uLaPdNlSohpkTqDs9KlmF4nouSSFGUfknsDoZF1Rv6FE7rSlwoyAWrdm/wXbXvn/D1
	 aO/lJuR9AZFJfZbcQ0d4GJF32LJjupEikJQ7XRBx6T3HK0yobfKKaqlmGukeKkDIjT
	 AGOmzoRC1OqCw==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xbjVl-00000004BEs-2qP0;
	Thu, 10 Dec 2026 14:09:01 -0500
Message-ID: <20261210190901.496970063@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 10 Dec 2026 14:08:16 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Uladzislau Rezki (Sony)" <urezki@gmail.com>,
 Antoine Tenart <atenart@kernel.org>
Subject: [for-linus][PATCH 5/6] tracing/probes: Fix race between probe execution and event file
 removal
References: <20261210190811.689824017@kernel.org>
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

From: Antoine Tenart <atenart@kernel.org>

A probe being executed can race with its unregistration happening on a
different CPU and lead to a UaF, which can trigger KASAN or crash the
kernel.

  BUG: KASAN: slab-use-after-free in kretprobe_trace_func+0x68d/0x7e0
  Read of size 8 at addr ffff888173328390 by task hammer/1619
  CPU: 32 UID: 0 PID: 1619 Comm: hammer Tainted: G S   7.4.0-rc1+ #1 PREEMPT(lazy)
  Call Trace:
   kretprobe_trace_func+0x68d/0x7e0
   kretprobe_dispatcher+0x128/0x220
   kretprobe_rethook_handler+0x10f/0x1d0
   rethook_trampoline_handler+0x181/0x510
   arch_rethook_trampoline_callback+0xcd/0x160
   arch_rethook_trampoline+0x2c/0x60
   entry_SYSCALL_64_after_hwframe+0x76/0x7e

The race is the following:

          CPU 0                             CPU 1

  kretprobe_dispatcher
    kretprobe_trace_func
      file = link->file
                              disable_trace_kprobe
                               trace_probe_remove_file
                                 // Frees link after an RCU grace period.
                                 kvfree_rcu_mightsleep(link)
                              unregister_trace_kprobe
                                unregister_kprobe_event
                                  probe_remove_event_call
                                    event_remove
                                      remove_event_from_tracers
                                        // Frees link->file.
                                        event_file_put
      // UaF.
      file->...

Looking back at history, disable_trace_kprobe used to have the following
snippet:

  /* Synchronize with kprobe_trace_func/kretprobe_trace_func
   * to ensure disabled (all running handlers are finished).
   * This is not only for kfree(), but also the caller,
   * trace_remove_event_call() supposes it for releasing
   * event_call related objects, which will be accessed in
   * the kprobe_trace_func/kretprobe_trace_func.
   */
   synchronize_rcu();
   kfree(link);

It made clear synchronize_rcu was not only there for link users, but
also related objects. The comment was lost during refactoring in
b5f935ee1339 ("tracing/probe: Add trace_event_file access APIs for
trace_probe") but synchronize_rcu stayed, in trace_probe_remove_file.

Later, a6ed2aee5464 ("tracing: Switch to kvfree_rcu() API") removed the
synchronize_rcu/kfree pair into a single kvfree_rcu call. This works for
freeing the link but the side effect of protecting related objects was
lost, leading to the UaF described here.

We do not want to put back the synchronize_rcu call as it has a
noticeable impact when removing probes. Instead, defer the freeing of
the link after an RCU grace period.

The other snippet of the commit mentioned in the Fixes tag was fixed in commit
fe58f457ad8d ("tracing/osnoise: Call synchronize_rcu() when unregistering").

Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>
Fixes: a6ed2aee5464 ("tracing: Switch to kvfree_rcu() API")
Link: https://patch.msgid.link/20261202162333.168965-1-atenart@kernel.org
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Antoine Tenart <atenart@kernel.org>
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_probe.c | 11 ++++++++++-
 kernel/trace/trace_probe.h |  1 +
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index cff55dcae36f..c249256dea80 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -2812,6 +2812,7 @@ int trace_probe_add_file(struct trace_probe *tp, struct trace_event_file *file)
 		return -ENOMEM;
 
 	link->file = file;
+	event_file_get(file);
 	INIT_LIST_HEAD(&link->list);
 	list_add_tail_rcu(&link->list, &tp->event->files);
 	trace_probe_set_flag(tp, TP_FLAG_TRACE);
@@ -2831,6 +2832,14 @@ struct event_file_link *trace_probe_get_file_link(struct trace_probe *tp,
 	return NULL;
 }
 
+static void free_link_rcu(struct rcu_head *rcu)
+{
+	struct event_file_link *link = container_of(rcu, struct event_file_link, rcu);
+
+	event_file_put(link->file);
+	kvfree(link);
+}
+
 int trace_probe_remove_file(struct trace_probe *tp,
 			    struct trace_event_file *file)
 {
@@ -2841,7 +2850,7 @@ int trace_probe_remove_file(struct trace_probe *tp,
 		return -ENOENT;
 
 	list_del_rcu(&link->list);
-	kvfree_rcu_mightsleep(link);
+	call_rcu(&link->rcu, free_link_rcu);
 
 	if (list_empty(&tp->event->files))
 		trace_probe_clear_flag(tp, TP_FLAG_TRACE);
diff --git a/kernel/trace/trace_probe.h b/kernel/trace/trace_probe.h
index d1fb3520700f..aecc9f24951d 100644
--- a/kernel/trace/trace_probe.h
+++ b/kernel/trace/trace_probe.h
@@ -281,6 +281,7 @@ struct trace_probe {
 struct event_file_link {
 	struct trace_event_file		*file;
 	struct list_head		list;
+	struct rcu_head			rcu;
 };
 
 static inline unsigned int trace_probe_load_flag(struct trace_probe *tp)
-- 
2.53.0
