Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294318;
	b=L3C65UHp0cABM4H6B0DZCk1tN1/A1YKN0RgI4uZpmSZQbjn45z5qJW/GGUOI3a/bHmP1
	 kTBqwyeBE2Mve9yisD5fKeTE2WHp6BA1GusSSo+iSitwiFv9Z3o5V0Ww5rdls+5chJvq4
	 EXCTBaVrc0rxmYGhykehCKRpdonPdMFnVgupbhzHhW9lRC6P3Hdtt8IEPMSbR9xwdEK+q
	 YTWwo+0+Phwro2+fxQUtnaeM6pNWwbsk7CfAIeMvd4HSefj1YolwE9RfNAibyu1lFxZHC
	 zsZjL+lLaBdtJ2hmd3pFjlSSfXJjgVm+tULn/RolYOAhM2XKDslqMmDjFGKeEA8/ofA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gzVpBTTQrSRx3mbi+Y5nA9Va2sV7lHkSnkSsncxIjrA=;
	b=G0/YculiAbOkGqx2HyfgZnfvp8JkFF7ryy8Tq4mpqcOjHmWOkKGq3QJMoFmUycut0oId
	 dAlPk1HDC6pbr91CO2tL6GNp8EEltQa3c/mr+ed1MA1nEpSdIkiVeQOPrfPAtj7JzNK22
	 d20S0TU4eDCC1eVP/8snjwYETTIYvTY7S6Z5DtFDq3ZYLIEbCry+05ljpuLZ6XbM0bbSF
	 A3P+PCni3XCvtaSJhWNVuuDvLlwZVvsJoR+hRnEcwTWraPJtRFJ5b88sc79psQt+X2J0x
	 bf/+FkM1Ym1KkBQ5yU07peV1v0iKZ41YCB3FA6gx3FIVDc2GSzZNeMZkFhbHZkzMRZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wft61bQ7;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE556606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE556606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wft61bQ7
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso9779425a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294317; x=1796899117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gzVpBTTQrSRx3mbi+Y5nA9Va2sV7lHkSnkSsncxIjrA=;
        b=wft61bQ741JsGjE/hidCG8EA6c8I1eB2ECQRdpfAdCSDjCJAAAXv2jJnyfD9OM/9HY
         YNnxuyz1lm6sMvvsZhFbZfBwMvxZOJT0enp8sPhOqVH5qHm9enrCMze6Q/ZWwX5KF/gm
         s23kq7gKy0xY0NP1DQJOq9wggDAjM85+p1GNPVesSWabzw/4DMmolQg79uQTy7bFD6Tz
         lbSB3I2/ui/BCKsxIZsTz9i2pBw7jjMkQPm3teag6NNqlBfZfk6XDakdCmwnr/r2zgOw
         vyGVl9qiWPGy2ulcd9COMeWzHMmupmNWOWmEqrI63Hx0vOci6HC/St0ScZ7V+jqT86Ud
         3sxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294317; x=1796899117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gzVpBTTQrSRx3mbi+Y5nA9Va2sV7lHkSnkSsncxIjrA=;
        b=cJ0XLx6ir+zXfU3XyHLI//fLBrLl391vz+GWozpH02SJDfNcQzmhXNYM+GvxOROXud
         CamdLms5FhWJo2dmExfdPBj0o1kIbfNyhYVia3+RbngXbt67FXC7YxSWKk+iehDaq3nu
         BX9fZn40GERu6zs7oTZWxHlEZ36+BIns8O8AFB57C20EWW237JBTwqdB4SoAnU+mRpIW
         bmmTZNrWcSNnS2FK6uTT9IGVY+Lt9aWG6W/6em0/VHPeTE6XbWi02ojbAYH+k75PgXmZ
         rbk2lY2S7CM5n6QJLnRbfbe/qmjTPhsVx52je1B+QSXJg7f031gaCCHd44vTkXzd859O
         vPjg==
X-Gm-Message-State: APuU4Z+W3T+FTN7s+RRRJu5TaipIHYPXa/0R7HWLW7Ux4x8TognmoYzh
	h7vvFH7B07KDp5W13JF0FN0VrUGFjlmmVgdyoc8IcryeJTJ2+iMrDt6K
X-Gm-Gg: AZFdTZc8Li57FNQTCUVxEUIX1lynNdu/CbyBd88euSejQF4y0Ayb9Dvt5hphqIdTVid
	Bwp23U3D6/D4rMNjfgyuEnjTYS1qB9+NE/RW2biWZCqIG+S5zHvpU8agE4ABJvVwk2mu7NRNcv8
	b++iOkrQyQecMI6DMzATKIaAOQuP4vKhmqpDeU1O8dFz0TnfQko95NP0iauvWyY+E3VRM2idmsg
	/gsW55JnL2qtjoNn9g58FTbl1/tKFzdWmD8hJ7NUYUkhaURYr9lHqRl9jR9aZijEhFbTD21ErgE
	br4aK22L+VHoI/Nf4B8Xz++c9cgXbCUEAoKk0DM68xystvKSVRrqCQFqc2FW0DoG08lJlXDsbhL
	9tuekewioPBJcJL51/AQ5iRNKOnbJgzQCGVUTuldzqFq7WyySuso/+9ijNEIYQ7mnPN6Zpkh+sl
	3kWKSm6L+zNW8jHtHPkTRyJaQTm4at+IfLbY5yE5mDX9lBv8Gu/hRw4Qc6+hrsypCJYUCefpk2O
	sLnDgsK2d+nAkOi/382lW/oGIM3h1fjPAq5wkrxPnx9i+LigSdqH2lDJrvYzxlCK3H1dnxlBotx
	g/xzx4CCFhNBCfuVLe0klL8+kfCimYTzVzB9vbREiRyxfP9LkVKuN9tnkEbPzWei1l3/OOpMj7t
	zoQ==
X-Received: by 2002:a17:90b:268a:b0:3ac:7c52:fae5 with SMTP id 98e67ed59e1d1-3b41c9778e9mr43691754a91.50.1796294316961;
        Thu, 03 Dec 2026 02:38:36 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b792474sm32891008a91.3.2026.12.03.02.38.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:38:36 -0800 (PST)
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
Subject: [PATCH v4] ftrace: Finish removing subops after a hash update failure
Date: Thu,  3 Dec 2026 02:37:24 -0800
Message-ID: <20261203103722.3018885-3-bestswngs@gmail.com>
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
the grace period, so fprobe detaches under fprobe_mutex and defers the
finish step and filter cleanup to a work item. Graph-backed
registration flushes that work before reusing the shared operation.

Fixes: 0ae6b8ce200d ("ftrace: Fix accounting of subop hashes")
Reported-by: <co+bba0c6b49150bef3@bugs.sh>
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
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

 kernel/trace/fgraph.c          | 51 +++++++++++++++++++++++++++++-----
 kernel/trace/fprobe.c          | 15 ++++++++--
 kernel/trace/ftrace.c          | 22 +++++++++------
 kernel/trace/ftrace_internal.h |  2 ++
 4 files changed, 73 insertions(+), 17 deletions(-)

diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
index d1f79a85ed2e..8dea86a62ff4 100644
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
@@ -1421,13 +1424,27 @@ int register_ftrace_graph(struct fgraph_ops *gops)
 	return ret;
 }
 
-void unregister_ftrace_graph(struct fgraph_ops *gops)
+/**
+ * unregister_ftrace_graph_start - remove a function graph operation
+ * @gops: graph operation to remove
+ *
+ * Remove @gops from graph dispatch, release its array slot, and update the
+ * graph and subop state. Existing graph callbacks may still be using @gops
+ * after this returns.
+ *
+ * Return: true if @gops was removed. The caller must then invoke
+ * unregister_ftrace_graph_finish() exactly once before releasing @gops or its
+ * filter, even if the subop hash update failed.
+ */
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
 
@@ -1441,16 +1458,17 @@ void unregister_ftrace_graph(struct fgraph_ops *gops)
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
@@ -1461,7 +1479,26 @@ void unregister_ftrace_graph(struct fgraph_ops *gops)
 		unregister_pm_notifier(&ftrace_suspend_notifier);
 		unregister_trace_sched_switch(ftrace_graph_probe_sched_switch, NULL);
 	}
-	gops->saved_func = NULL;
  out:
 	gops->ops.flags &= ~FTRACE_OPS_FL_GRAPH;
+	return removed;
+}
+
+/**
+ * unregister_ftrace_graph_finish - wait for callbacks using a removed operation
+ * @gops: graph operation previously removed by unregister_ftrace_graph_start()
+ *
+ * Wait for existing graph readers, then clear the saved callback. This may
+ * sleep. The caller may release @gops and its filter after this returns.
+ */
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
index 47d565a1e2c5..5bd14c2e738f 100644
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
@@ -279,6 +281,14 @@ static struct fgraph_ops fprobe_graph_ops = {
 static int nr_fgraph_fprobes;
 /* Is fprobe_graph_ops registered? */
 static bool fprobe_graph_registered;
+static void fprobe_graph_cleanup_workfn(struct work_struct *work);
+static DECLARE_WORK(fprobe_graph_cleanup_work, fprobe_graph_cleanup_workfn);
+
+static void fprobe_graph_cleanup_workfn(struct work_struct *work)
+{
+	unregister_ftrace_graph_finish(&fprobe_graph_ops);
+	ftrace_free_filter(&fprobe_graph_ops.ops);
+}
 
 /* Add @addrs to the ftrace filter and register fgraph if needed. */
 static int fprobe_graph_add_ips(unsigned long *addrs, int num)
@@ -286,6 +296,7 @@ static int fprobe_graph_add_ips(unsigned long *addrs, int num)
 	int ret;
 
 	lockdep_assert_held(&fprobe_mutex);
+	flush_work(&fprobe_graph_cleanup_work);
 
 	ret = ftrace_set_filter_ips(&fprobe_graph_ops.ops, addrs, num, 0, 0);
 	if (ret)
@@ -305,8 +316,8 @@ static int fprobe_graph_add_ips(unsigned long *addrs, int num)
 static void __fprobe_graph_unregister(void)
 {
 	if (fprobe_graph_registered) {
-		unregister_ftrace_graph(&fprobe_graph_ops);
-		ftrace_free_filter(&fprobe_graph_ops.ops);
+		if (unregister_ftrace_graph_start(&fprobe_graph_ops))
+			schedule_work(&fprobe_graph_cleanup_work);
 		fprobe_graph_registered = false;
 	}
 }
diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 5b161959e701..0fda24844d01 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -3672,6 +3672,8 @@ static int rebuild_hashes(struct ftrace_hash **filter_hash, struct ftrace_hash *
 	bool first = true;
 	int ret;
 
+	*filter_hash = EMPTY_HASH;
+	*notrace_hash = EMPTY_HASH;
 	temp_hash.filter_hash = EMPTY_HASH;
 	temp_hash.notrace_hash = EMPTY_HASH;
 
@@ -3713,7 +3715,13 @@ static int rebuild_hashes(struct ftrace_hash **filter_hash, struct ftrace_hash *
  * will not affect functions that are being traced by other subops that
  * still exist in @ops.
  *
- * If the last subops is removed from @ops, then @ops is shutdown normally.
+ * If @subops is the last subop, @ops is shut down normally. Otherwise,
+ * @subops is detached even if the manager hash update fails. The manager
+ * hashes may be partially updated, but still cover all functions required by
+ * the remaining subops.
+ *
+ * Return: 0 on success, or a negative error code on shutdown or hash update
+ * failure.
  */
 int ftrace_shutdown_subops(struct ftrace_ops *ops, struct ftrace_ops *subops, int command)
 {
@@ -3753,15 +3761,13 @@ int ftrace_shutdown_subops(struct ftrace_ops *ops, struct ftrace_ops *subops, in
 	/* Rebuild the hashes without subops */
 	ret = rebuild_hashes(&filter_hash, &notrace_hash, ops);
 	if (ret < 0)
-		return ret;
+		goto out;
 
 	ret = ftrace_update_ops(ops, filter_hash, notrace_hash);
-	if (ret < 0) {
-		list_add(&subops->list, &ops->subop_list);
-	} else {
-		subops->flags &= ~(FTRACE_OPS_FL_ENABLED | FTRACE_OPS_FL_SUBOP);
-		subops->managed = NULL;
-	}
+
+out:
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

