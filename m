Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806420;
	b=reKbzYyPeNJoHHXq2T4DBEy2v7NC+3aZOiSRmdG2/Hoq4kdrh7TzL2E7gm4XbNL8Ecni
	 rMCOQV6GHGE+ICjBxzmqv8yWztLo798WAYkYcCAY12g3z9LGremwlDtBJx649Gz+ttQ5H
	 o5hK8kDpstr7Jjhavu5KdfNijUQOiOeOkzHQJ3TxojTyJVT7fxpJsjL6OhTGfVsc9xcNF
	 l/GrAu/mTmzwtjgFumBz+LaR46w8ff1LqtWsG+fsIPzMZEZYcORLw4jPHiehKXq868gSF
	 z/lo71LMxc+NfKw88s3eHth80CGlFiY714h2Rw+tfbVOImSf6H8RvvKXMYU5ex3Evaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806420;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer;
	bh=YlGfT90Gki0Wk4N0f9oTKBI7LChHG+5AKMc5xX11Dn8=;
	b=2DU8Q0f0Iv+IintqoKaDAiGOPpThl5j8WZhtUQ3jVuSr+C0QwTN2dUUSxrTGlLCHwYpD
	 jfkMa7kicLn+Kg6EZdlLGImYGFCAeTsmFSoQGJ0WtSZ1FQaaPEmrzxt2hPY+C6MGOJqid
	 yKXxFuHixqGH76h4caFrR40UnewKzUD4wmTjGm1elAdV5DLyieRasa9JA0yjhbLsleYFG
	 Pl9DLoF/ssusBY1jBZM7QYWndS064vawgMHXSyaPMkyhP2IryclY0e0VywlMsqdpA+iai
	 yuD41ENrD3kuPcpw2lMVSCOTAeYtodNbvb7sd+rSv19yji9ffWRe0IXs4LRU5lygB3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="BY9KfV/i";
	arc=none smtp.remote-ip=91.218.175.132
Received: from mta0.migadu.com (out-132.mta0.migadu.com [91.218.175.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93405606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93405606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BY9KfV/i
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RFwna+2Ql1QQboB+wNm/MamT7fG37by3gBddLLzmV3g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796806416; v=1; x=1797411216;
 b=BY9KfV/iPxDtV/NZgifXZn/mKMNCSIduhK/XJSQbiok3KiqYusyDoGIpfX6SXSKGwwkYM+vJ
 IvvIleiBS6OHoCx+KAeR36m0x2P3oszczS7p8EjxlGxYA75pSTxB4+A2/c4zs+TBtAf53JSmGM8
 dBw+AvT0wmk6EaR6HC0XvRyk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3ed2578200dcb4d6;
	Wed, 09 Dec 2026 08:53:36 +0000
X-Mizu-Trace-ID: 3ed2578200dcb4d6
X-Migadu-Flow: FLOW_OUT
From: Zqiang <qiang.zhang@linux.dev>
To: paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	urezki@gmail.com,
	boqun@kernel.org
Cc: qiang.zhang@linux.dev,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rcutorture: Add stop_machine flavor testing to rcutorture
Date: Wed,  9 Dec 2026 16:53:31 +0800
Message-Id: <20261209085331.28472-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

This commita add a "stop_machine" flavor that mirrors the existing
"tasks-rude" flavor, same preempt_disable()/preempt_enable() read-side
critical sections, difference is the grace-period, where the tasks-rude's
synchronize_rcu_tasks_rude() schedules a no-op work item on each online
CPU's workqueue, this flavor use stop_machine to queue a empty function
executes on each online CPU's stopper kthread, the memory ordering is
provided by scheduler's context-switch, and per-CPU stopper's raw_spinlock.

Select with "torture_type=stop_machine", currently only limited to testing
purposes.

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcu.h        |  1 +
 kernel/rcu/rcutorture.c | 33 ++++++++++++++++++++++++++++++++-
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/kernel/rcu/rcu.h b/kernel/rcu/rcu.h
index 7766c827dad5..a39e07effba3 100644
--- a/kernel/rcu/rcu.h
+++ b/kernel/rcu/rcu.h
@@ -587,6 +587,7 @@ enum rcutorture_type {
 	RCU_TASKS_TRACING_FLAVOR,
 	RCU_TRIVIAL_FLAVOR,
 	SRCU_FLAVOR,
+	STOP_MACHINE_FLAVOR,
 	INVALID_RCU_FLAVOR
 };
 
diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 68565d2ba6a0..d56f168e7faa 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -48,6 +48,7 @@
 #include <linux/rcupdate_trace.h>
 #include <linux/nmi.h>
 #include <linux/perf_event.h>
+#include <linux/stop_machine.h>
 
 #include "rcu.h"
 
@@ -1240,6 +1241,36 @@ static struct rcu_torture_ops trivial_ops = {
 	.name		= "trivial"
 };
 
+
+/*
+ * Definitions for stop_machine rcu flavor torture testing.
+ */
+
+static int rcu_stop_machine(void *unused)
+{
+	return 0;
+}
+
+static void synchronize_rcu_stopmachine(void)
+{
+	stop_machine(rcu_stop_machine, NULL, cpu_online_mask);
+}
+
+static struct rcu_torture_ops stop_machine_ops = {
+	.ttype		= STOP_MACHINE_FLAVOR,
+	.init		= rcu_sync_torture_init,
+	.readlock	= rcu_torture_read_lock_trivial,
+	.read_delay	= rcu_read_delay,
+	.readunlock	= rcu_torture_read_unlock_trivial,
+	.readlock_held	= torture_readlock_not_held,
+	.get_gp_seq	= rcu_no_completed,
+	.sync		= synchronize_rcu_stopmachine,
+	.exp_sync	= synchronize_rcu_stopmachine,
+	.irq_capable	= 1,
+	.name		= "stop_machine"
+};
+
+
 #ifdef CONFIG_TRIVIAL_PREEMPT_RCU
 
 /*
@@ -5153,7 +5184,7 @@ rcu_torture_init(void)
 	static struct rcu_torture_ops *torture_ops[] = {
 		&rcu_ops, &rcu_busted_ops, &srcu_ops, &srcud_ops, &busted_srcud_ops,
 		TASKS_OPS TASKS_RUDE_OPS TASKS_TRACING_OPS
-		&trivial_ops, TRIVIAL_PREEMPT_OPS
+		&trivial_ops, &stop_machine_ops, TRIVIAL_PREEMPT_OPS
 	};
 
 	if (!torture_init_begin(torture_type, verbose))
-- 
2.17.1

