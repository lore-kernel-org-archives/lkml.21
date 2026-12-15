Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353072;
	b=kAnUmFcx0B13ORQFN5N1qXt4Aqsa93M343rR5nZkDQhOMnxm5W+qgZHjEuLgYwB4YoGh
	 LT9sVO2OhS7XRKLxc8XF1GhUsXak10b3uZRpjwegenB1g9s626gfWgJ3FGDR1UgrLWfBU
	 VS2BSh+aPaeJrG5Nwvdkj6eeYxxZ7U0Br8AuJMN39d0/f3qnGFA1OkPoSmUoE9M8xc5aK
	 +KxF448rxlW3jP2OAAsHEm4VPI69NfZIU5eOMp/XmfMznHSexy7m5T3AYbBwkLQbheRZw
	 VQN2EnC+g8GDDRRDJgKvBCXv+QhQryX7wlipARLv+A8yrvO0lT02irxYv35xGaFesWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EUvXQTkCub/6o8OwCHVY32AAPi2Keh2TKGLGgOX/ehM=;
	b=qwjF+ncQKGsbeMxA59QslFehkbM896bkpf9F7q9OrMKFHCiSJgjLoN7axNeP2OBVLO92
	 bfQjOy0n2J5xDc8QxWFGIa1Q46n7J0nkoCvqjY7BjW3lzSGpLvBxXPt/qbtNFxIMEf5Iq
	 DO9osmWUs1mH87aX8P1nM7dNfrTkRLZk/pAfi7aMQSDRVaPUE41xWE2ZWdZMxuKfOHu7y
	 uyetAyrppAfyLtEyD9mZW/STA0aBmGPVqRdHS3sIGcPtCGbm2u9ciX1SEAzMg2Y0hfidV
	 v2aeamfivK0Y8Die8SWnKEXvG4G/7voRwsa3+dNTdWA5H5r55LP6lzCHhs3RtBmdtyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnLEORFs;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65525606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65525606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnLEORFs
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1504660eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353070; x=1797957870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EUvXQTkCub/6o8OwCHVY32AAPi2Keh2TKGLGgOX/ehM=;
        b=BnLEORFsoyNIA4B3EFw9xog4nTk0IBsIkC7BcvgDmoPTATBn0rLnsbTDLMnt7twUIw
         xp9pNLlqgCSjwpzmdT84TZ7jn58Fcx1W9pbpBay8hOUp0/TFVX0ibOR0LwAqkFJCrqnc
         Za+nzfHR15u3EGN7+e+62AxXguk/8VbczDlYciftaiU9cztJjzugyMQsZmQAn7mxNohR
         BqU2Zhxo0HjBHDOcZ76kYDRZIwECQFPpxGMT2j4GRfuf2vO+rj99nG6E8Q0pT22YUJnt
         BjYYLj7RmUac8FiUUqAEPUYhXNF6wulUs7435wIbbSbQERtlz4AxTAuNxUIs0LGdaS72
         nHkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353070; x=1797957870;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUvXQTkCub/6o8OwCHVY32AAPi2Keh2TKGLGgOX/ehM=;
        b=LjwwcpUG9TVWyRjMP5jeW1ZALoiaRrnnIDI5MRISX0hudAMmQ6goOdWJNXQG2t/qvw
         i6DfbiROdklMZhVFMn4XPacMMdYzaYvzBCrVQBXpcO3/ubjgEZJwLZ8bnt6mu/aOc0oi
         2n4WXKqY8m2xD4vbdjUy1mCHnKSgU7pfnO/gtqOTj+Wew4VUxYd0i/CMLYOmwno0y0eR
         X1mmn/de5iBnu8fYciiM1sjuFzLDkHNO4QPFPYX1q+3mOpAkakhCPAN3FmQSa4JxU8hi
         /NqDQxt+co73JncVWtdKHqrfKCZuNQr5qQ95FULqTlsFUHSOzV+HCZbXMPSsISQZCZFP
         E29g==
X-Gm-Message-State: AB4q+uGlaTTvL5xAkTr399whgtL/s7mAZXQN6Ew/8nkc0mxS8YOHlAgr
	DqdNthUVn/TNvTmI5VW6uqX+okiFiW3KAxAbMU9jz+H6flTtJ4a5PCRyH7/2AI63nJA=
X-Gm-Gg: AZFdTZeCPURQ2Lp4HfCzOpyYvuXZtxO/tn2kJv5fzs56b28Kxk3n/doX+qDOlUVHmLv
	3dzkiLmmkV4OKbE5jW1syUmg1ZGR2P/XdyLxmBE0yXZ7BPgPZlZ5jNoVNQKKqkAj9KwggnTXfmU
	Y4kQe2+9qxnKsLTSlIR8HzStEckVi625VBFLuOriZDX+s/nX4+kr7QzYVOXg4HSyAvPD9XPRTeg
	eogNbMTwl7XJWg3yyuek4z4VCWEZJW5RRjb2/hM6MuIK0JFyBtMfx1BzTOZQABoCB0IMkbdgD7x
	fWaE0oR4TFOhqK3oyt0N/bxKLJpRr30tiLdJeDm/psMSx1VCahGuO91um4z7FkC5lcTaC+1707E
	X+Gen//hfw0ATRgVoLeuJXNCevRqW01aIw+sY0Smff0r/JrdmHPU1LN7ljY9u+zRHC9wkNkJ66s
	7/Sqghyy8sAELl4IA/FuxCoM5PbXi0SJOb6wu19DQfYT328xds/qFScWlkq1/LGP2rNsDgSLyZA
	ErIoKXqeP8N2WtvldAHtyAFHuShxtEv5cp4gvlc21vRd+BWrgALa860XdqZ14kuufJQQZAX6Gga
	Eca9E4EXoi0WrzTD1RCywJae9CXbozSvgrJK/I4E+pYoAVC95dGzUGhtgViz6yks5GgbpKF0Ns5
	vJrLWOcBHdtiVTUL1VIXXsnp1Vew+ec6JXwVr7mLv2yeZ
X-Received: by 2002:a05:7300:80ca:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389fc92e35dmr12254126eec.13.1797353070206;
        Tue, 15 Dec 2026 08:44:30 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm5446952eec.3.2026.12.15.08.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:44:29 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	co+bba0c6b49150bef3@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH v6] ftrace: Finish removing subops after a hash update failure
Date: Tue, 15 Dec 2026 08:43:50 -0800
Message-ID: <20261215164349.2472870-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

An allocation failure during graph unregistration can leave a removed
subop marked FTRACE_OPS_FL_ENABLED. For fprobe, this blocks filter
cleanup and can crash a later registration.

When another graph user remains, unregister_ftrace_graph() removes the
subop from fgraph_array[] and calls ftrace_shutdown_subops() to rebuild
the manager hashes. If rebuild_hashes() fails, the subop stays off the
manager list. If ftrace_update_ops() fails, it is added back. Either way,
FTRACE_OPS_FL_ENABLED, FTRACE_OPS_FL_SUBOP, and the managed pointer stay
set.

ftrace_free_filter() then warns and keeps the filter allocated. After the
last graph user is removed, enabling the fprobe again follows the stale
FTRACE_OPS_FL_SUBOP state and rebuilds the manager hashes for an empty
list. rebuild_hashes() leaves both output pointers uninitialized for an
empty list, so ops_equal() dereferences one of them and crashes.

Using failslab to fail an allocation in ftrace_shutdown_subops():

  cd /sys/kernel/tracing
  echo tcp_v4_connect > set_ftrace_filter
  echo function_graph > current_tracer
  echo 'f:poc udp_sendmsg%return' >> dynamic_events
  echo 1 > events/fprobes/poc/enable

  echo 0 > events/fprobes/poc/enable   # failslab injects -ENOMEM

  echo udp_sendmsg > set_ftrace_filter
  echo 1 > events/fprobes/poc/enable   # fails with -EBUSY
  echo nop > current_tracer
  echo 1 > events/fprobes/poc/enable   # crashes in ops_equal()

Oops: general protection fault, probably for non-canonical address 0xdffffc0000000802: 0000 [#1] SMP KASAN NOPTI
KASAN: probably user-memory-access in range [0x0000000000004010-0x0000000000004017]
RIP: 0010:ops_equal (kernel/trace/trace.h:1011 kernel/trace/ftrace.c:3416)
Call Trace:
 ftrace_update_ops (kernel/trace/ftrace.c:3464)
 ftrace_hash_move_and_update_subops.isra.0 (kernel/trace/ftrace.c:3795)
 ftrace_hash_move_and_update_ops (kernel/trace/ftrace.c:5096)
 ftrace_set_hash (kernel/trace/ftrace.c:6007)
 ftrace_set_filter_ips (kernel/trace/ftrace.c:6021 kernel/trace/ftrace.c:6770)
 register_fprobe_ips (kernel/trace/fprobe.c:290 kernel/trace/fprobe.c:1020)
 register_fprobe (kernel/trace/fprobe.c:979)
 ...
Kernel panic - not syncing: Fatal exception

ftrace_shutdown_subops() now detaches the subop on both failures and
clears FTRACE_OPS_FL_ENABLED, FTRACE_OPS_FL_SUBOP, and the managed
pointer. rebuild_hashes() initializes both output pointers to EMPTY_HASH,
so an empty list is safe. A failed manager update may leave old or
partially updated hashes, but they still cover the remaining subops.
Direct graph calls stay disabled until a removal succeeds and leaves one
user or a new first user registers.

Clearing FTRACE_OPS_FL_ENABLED lets callers free the filter. Graph
callbacks access the operation and filter with preemption disabled, so
callers must wait with synchronize_rcu() before clearing saved_func or
freeing the filter.

unregister_ftrace_graph() is split into start and finish helpers and
still calls both synchronously. unregister_fprobe_async() cannot wait for
the grace period, so fprobe detaches under fprobe_mutex and queues the
finish step and filter cleanup on system_dfl_wq. Graph-backed
registration flushes that work outside fprobe_mutex before reusing the
shared operation.

Fixes: 0ae6b8ce200d ("ftrace: Fix accounting of subop hashes")
Reported-by: <co+bba0c6b49150bef3@bugs.sh>
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
Changes in v6:
- Keep guard(mutex)(&fprobe_mutex) in register_fprobe_ips() and add
  comments noting that fprobe_graph_wait_cleanup() may release
  fprobe_mutex.
- Drop the extra ftrace_shutdown_subops() comment and simplify its
  non-final hash update.
- Rebase onto 09a36f3815fa.
- v5: https://lore.kernel.org/r/20261206113738.2307040-5-bestswngs@gmail.com

Changes in v5:
- Flush fprobe_graph_cleanup_work outside fprobe_mutex in
  register_fprobe_ips() and queue it on system_dfl_wq instead of
  system_percpu_wq.
- v4: https://lore.kernel.org/r/20261203103722.3018885-3-bestswngs@gmail.com

Changes in v4:
- Rewrite the commit message for clarity and show the reproducer
  commands directly.
- Rebase onto 0df89587a56e.
- v3: https://lore.kernel.org/r/20261201042523.444837-2-bestswngs@gmail.com

Changes in v3:
- Replace the Tasks RCU waits and "RCU not watching" comment in
  unregister_ftrace_graph_finish() with synchronize_rcu().
- Drop the fprobe_graph_registered check in fprobe_return() and the
  WRITE_ONCE()/READ_ONCE() wrappers on fprobe_graph_registered.
- State in the changelog that the hash update failure only occurs on
  -ENOMEM (triggered with failslab) and drop Cc: stable.
- Rebase onto 4dce97c6c265 and refresh the decoded trace.
- v2: https://lore.kernel.org/r/20261122155620.319722-1-bestswngs@gmail.com
- v2 reproducer: https://lore.kernel.org/r/20261122155620.319722-2-bestswngs@gmail.com

Changes in v2:
- Merge the dependent teardown and graph-reader fixes.
- Defer the fprobe callback wait and filter release to a worker.
- v1: https://lore.kernel.org/r/20261103175832.3374540-2-bestswngs@gmail.com

 kernel/trace/fgraph.c          | 33 ++++++++++++++++++++++++++-------
 kernel/trace/fprobe.c          | 30 ++++++++++++++++++++++++++++--
 kernel/trace/ftrace.c          | 15 ++++++---------
 kernel/trace/ftrace_internal.h |  2 ++
 4 files changed, 62 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
index d1f79a85ed2e..843dd4023354 100644
--- a/kernel/trace/fgraph.c
+++ b/kernel/trace/fgraph.c
@@ -1407,8 +1407,11 @@ int register_ftrace_graph(struct fgraph_ops *gops)
 	gops->ops.flags |= FTRACE_OPS_FL_GRAPH;
 
 	ret = ftrace_startup_subops(&graph_ops, &gops->ops, command);
-	if (!ret)
+	if (!ret) {
 		fgraph_array[i] = gops;
+		if (ftrace_graph_active == 1)
+			ftrace_graph_enable_direct(true, gops);
+	}
 
 error:
 	if (ret) {
@@ -1421,13 +1424,16 @@ int register_ftrace_graph(struct fgraph_ops *gops)
 	return ret;
 }
 
-void unregister_ftrace_graph(struct fgraph_ops *gops)
+/* Caller must call unregister_ftrace_graph_finish() if this returns true. */
+bool unregister_ftrace_graph_start(struct fgraph_ops *gops)
 {
 	int command = 0;
+	int ret = -EINVAL;
+	bool removed = false;
 
 	if (WARN_ONCE(!(gops->ops.flags & FTRACE_OPS_FL_GRAPH),
 		      "function graph ops unregistered without registering"))
-		return;
+		return false;
 
 	guard(mutex)(&ftrace_lock);
 
@@ -1441,16 +1447,17 @@ void unregister_ftrace_graph(struct fgraph_ops *gops)
 	if (fgraph_lru_release_index(gops->idx) < 0)
 		goto out;
 
-	fgraph_array[gops->idx] = &fgraph_stub;
+	WRITE_ONCE(fgraph_array[gops->idx], &fgraph_stub);
+	removed = true;
 
 	ftrace_graph_active--;
 
 	if (!ftrace_graph_active)
 		command = FTRACE_STOP_FUNC_RET;
 
-	ftrace_shutdown_subops(&graph_ops, &gops->ops, command);
+	ret = ftrace_shutdown_subops(&graph_ops, &gops->ops, command);
 
-	if (ftrace_graph_active == 1)
+	if (ftrace_graph_active == 1 && !ret)
 		ftrace_graph_enable_direct(true, NULL);
 	else if (!ftrace_graph_active)
 		ftrace_graph_disable_direct(false);
@@ -1461,7 +1468,19 @@ void unregister_ftrace_graph(struct fgraph_ops *gops)
 		unregister_pm_notifier(&ftrace_suspend_notifier);
 		unregister_trace_sched_switch(ftrace_graph_probe_sched_switch, NULL);
 	}
-	gops->saved_func = NULL;
  out:
 	gops->ops.flags &= ~FTRACE_OPS_FL_GRAPH;
+	return removed;
+}
+
+void unregister_ftrace_graph_finish(struct fgraph_ops *gops)
+{
+	synchronize_rcu();
+	gops->saved_func = NULL;
+}
+
+void unregister_ftrace_graph(struct fgraph_ops *gops)
+{
+	if (unregister_ftrace_graph_start(gops))
+		unregister_ftrace_graph_finish(gops);
 }
diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 47d565a1e2c5..4db21e740265 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -14,9 +14,11 @@
 #include <linux/rhashtable.h>
 #include <linux/slab.h>
 #include <linux/sort.h>
+#include <linux/workqueue.h>
 
 #include <asm/fprobe.h>
 
+#include "ftrace_internal.h"
 #include "trace.h"
 
 #define FPROBE_IP_HASH_BITS 8
@@ -279,6 +281,25 @@ static struct fgraph_ops fprobe_graph_ops = {
 static int nr_fgraph_fprobes;
 /* Is fprobe_graph_ops registered? */
 static bool fprobe_graph_registered;
+static void fprobe_graph_cleanup_workfn(struct work_struct *work)
+{
+	unregister_ftrace_graph_finish(&fprobe_graph_ops);
+	ftrace_free_filter(&fprobe_graph_ops.ops);
+}
+
+static DECLARE_WORK(fprobe_graph_cleanup_work, fprobe_graph_cleanup_workfn);
+
+/* May release and retake fprobe_mutex. */
+static void fprobe_graph_wait_cleanup(void)
+{
+	lockdep_assert_held(&fprobe_mutex);
+
+	while (work_busy(&fprobe_graph_cleanup_work)) {
+		mutex_unlock(&fprobe_mutex);
+		flush_work(&fprobe_graph_cleanup_work);
+		mutex_lock(&fprobe_mutex);
+	}
+}
 
 /* Add @addrs to the ftrace filter and register fgraph if needed. */
 static int fprobe_graph_add_ips(unsigned long *addrs, int num)
@@ -305,8 +326,8 @@ static int fprobe_graph_add_ips(unsigned long *addrs, int num)
 static void __fprobe_graph_unregister(void)
 {
 	if (fprobe_graph_registered) {
-		unregister_ftrace_graph(&fprobe_graph_ops);
-		ftrace_free_filter(&fprobe_graph_ops.ops);
+		if (unregister_ftrace_graph_start(&fprobe_graph_ops))
+			queue_work(system_dfl_wq, &fprobe_graph_cleanup_work);
 		fprobe_graph_registered = false;
 	}
 }
@@ -1007,6 +1028,11 @@ int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
 	int ret, i;
 
 	guard(mutex)(&fprobe_mutex);
+
+	/* fprobe_graph_wait_cleanup() may release fprobe_mutex. */
+	if (fp && !fprobe_is_ftrace(fp) && !fprobe_registered(fp))
+		fprobe_graph_wait_cleanup();
+
 	if (fprobe_registered(fp))
 		return -EEXIST;
 
diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 5b161959e701..d9cb11981954 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -3672,6 +3672,8 @@ static int rebuild_hashes(struct ftrace_hash **filter_hash, struct ftrace_hash *
 	bool first = true;
 	int ret;
 
+	*filter_hash = EMPTY_HASH;
+	*notrace_hash = EMPTY_HASH;
 	temp_hash.filter_hash = EMPTY_HASH;
 	temp_hash.notrace_hash = EMPTY_HASH;
 
@@ -3752,16 +3754,11 @@ int ftrace_shutdown_subops(struct ftrace_ops *ops, struct ftrace_ops *subops, in
 
 	/* Rebuild the hashes without subops */
 	ret = rebuild_hashes(&filter_hash, &notrace_hash, ops);
-	if (ret < 0)
-		return ret;
+	if (!ret)
+		ret = ftrace_update_ops(ops, filter_hash, notrace_hash);
 
-	ret = ftrace_update_ops(ops, filter_hash, notrace_hash);
-	if (ret < 0) {
-		list_add(&subops->list, &ops->subop_list);
-	} else {
-		subops->flags &= ~(FTRACE_OPS_FL_ENABLED | FTRACE_OPS_FL_SUBOP);
-		subops->managed = NULL;
-	}
+	subops->flags &= ~(FTRACE_OPS_FL_ENABLED | FTRACE_OPS_FL_SUBOP);
+	subops->managed = NULL;
 	free_ftrace_hash(filter_hash);
 	free_ftrace_hash(notrace_hash);
 	return ret;
diff --git a/kernel/trace/ftrace_internal.h b/kernel/trace/ftrace_internal.h
index 3235470e61b3..abb7776a247f 100644
--- a/kernel/trace/ftrace_internal.h
+++ b/kernel/trace/ftrace_internal.h
@@ -52,6 +52,8 @@ static inline int ftrace_shutdown_subops(struct ftrace_ops *ops, struct ftrace_o
 
 #ifdef CONFIG_FUNCTION_GRAPH_TRACER
 extern int ftrace_graph_active;
+bool unregister_ftrace_graph_start(struct fgraph_ops *gops);
+void unregister_ftrace_graph_finish(struct fgraph_ops *gops);
 # ifdef CONFIG_DYNAMIC_FTRACE
 extern void fgraph_update_pid_func(void);
 # else
-- 
2.56.1

