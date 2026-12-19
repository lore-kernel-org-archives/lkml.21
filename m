Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681952;
	b=EFXoDqzYXJqElVWvT88mUWsFmNISzs8qQdfWGkOHAP2RwTMdqQly5tvbR2aVd5zS1d0o
	 03vVXxEQ+Re8lw3d9Z9Dy5kRqY41CQAOAvm/8p6hF52278R/Htzv1vf0agid6xvrPYSN1
	 LHaJhatsrO1BxTIHoaw4dkPMcFEX3xtk240RrXU+w8fUNPKfksZY76ZrpwsyGF3MFNHm4
	 CsdrFBWghoBWPiMgh4xO3GdYsvBRwlI8XZzztVGQJ8Rzy4eMsfk8xBL9esUJofk3Qj+Ha
	 zWPRRmeFfwIOpupZ0Q9735JJMT49akfY/FBcseJCORLyQAJmW+aiXvGWr/jVU6Mw3Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681952;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=ytlEbs39Pjp4KeCDRw5iqyCNnldr0X8I/cEDQbwNFt0=;
	b=FgveBpX/EH43R71ylibrBB5kWcaStt6y0HRlPhNc0eDJmYs0BJIiwyHvjypYBrYinoMB
	 aIN1YheUJPihNsacZAgrrf55LenCW5bc+0aftrEIG2vNkDZ+PaF2HnF3/VXAhAmTNbTD6
	 /Bo6n8wzUVXyR4K1kSSLM1/3j7ugh1WG+vPlAOXhWiuhRBndtCZpReBdOKo3SjSo0L7v7
	 Grc7MMUaMEAKJHJn/cwo36xAGhRoOQrq+uM8hje2yuJwXPKphAY4M3Y9UUN+uj+pxF1Qq
	 5/JfQdxxKwemTFytKwdsU5HrHKNmv73dUNkFwXfQkUjO6GmQhZNLEOQaqQkR5dwjvmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFvkE2oQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9D960A6F43
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFvkE2oQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777681F000D9;
	Sat, 19 Dec 2026 12:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681952;
	bh=ytlEbs39Pjp4KeCDRw5iqyCNnldr0X8I/cEDQbwNFt0=;
	h=Date:From:To:Cc:Subject:References;
	b=OFvkE2oQXicDD/TahdMCh1I/O7DPTKbEc3Awcc8zqgtUGeMLxLcvpcICheTKkLLK/
	 LMOJY+gUX6O6ZyFpn7sRM+h3uOkKvxU6Fu9XsGnI63WddLxws6axvWd4tBAwrLg3pp
	 pbgHo/TjITcETPtUEMaHq7fc20uiW0inuG8fYS+sL49cARGW1h4aeBlvOuO6ueWe2M
	 /d2OmdVIXnqALJPNmsSmlT1YZVTTgVJdYwajEVve1b5zI5a+YM2paXLPHfJFNvsTyT
	 tJDVgLP/OMSaA/VRIdWthwLafDsMJp8o+BqyriQ60abKbJVGJcyy7slI68p+vETOSc
	 0sLHC3CvlfqdA==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetCB-00000006Mpk-3QNQ;
	Sat, 19 Dec 2026 07:05:51 -0500
Message-ID: <20261219120551.657741060@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:39 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Paul E. McKenney" <paulmck@kernel.org>,
 Zhouyi Zhou <zhouzhouyi@gmail.com>
Subject: [for-next][PATCH 15/16] tracing: Prevent Tasks RCU stalls during trace event updates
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

From: Zhouyi Zhou <zhouzhouyi@gmail.com>

While running RCU torture.sh (QEMU without -enable-kvm) on PowerPC VM
at Oregon State University's Open Source Lab, I observed a Tasks RCU
stall. The kernel under test had KASAN and full preemption enabled.

  tools/testing/selftests/rcutorture/res/2026.11.25-01.47.53-torture/results-rcutorture-kasan/TREE01/console.log:
  [   33.880621][   T85] INFO: rcu_tasks detected stalls on tasks:
  [   33.884442][   T85] 000000000305f20d: .. nvcsw: 2/2 holdout: 1 idle_cpu: -1/0
  [   33.888292][   T85] task:kworker/u34:1   state:R  running task     stack:26784 pid:91    tgid:91    ppid:2      task_flags:0x4208060 flags:0x00000000
  [   33.898029][   T85] Workqueue: trace_init_wq eval_map_work_func
  [   33.903505][   T85] Call Trace:
  [   33.905300][   T85] [c000000007ca75c0] [c00000000031c7ac] nohz_balance_exit_idle+0x58/0x1e0 (unreliable)
  [   33.908446][   T85] [c000000007ca7610] [c0000000002aea3c] wq_worker_tick+0xac/0x418
  [   33.913225][   T85] [c000000007ca7690] [0000000000000000] 0x0

The eval map worker can spend several minutes walking the event list
in trace_event_update_all(). With CONFIG_PREEMPTION=y, cond_resched()
does not schedule. Preempting the worker does not count as a Tasks
RCU quiescent state, so a grace period can wait for the worker to
finish the entire list.

Use cond_resched_tasks_rcu_qs() after processing each event to report
a Tasks RCU quiescent state even when the worker does not voluntarily
switch out.

Tested on PPC VM of the Open Source Lab
of Oregon State University.

Link: https://patch.msgid.link/20261218021005.3859623-1-zhouzhouyi@gmail.com
Acked-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Zhouyi Zhou <zhouzhouyi@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 9c2f36cf50f0..2cd88614db0d 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3882,7 +3882,7 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
 		/* If not updated yet, update field for sanitizing. */
 		if (!updated)
 			update_event_fields(call, NULL, 0);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 	up_write(&trace_event_sem);
 	mutex_unlock(&event_mutex);
-- 
2.53.0
