Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872787;
	b=rT7iNlZ6TrEFD4PQX8nznNsg6L3QyIby7oBADpmuwfND9g3Cm4f1yUuDcPX0rrQFXpIg
	 z+OgkFMdwj66YCnokqRpgUsB+2v42DLsvKvHPxrq1cLYwaJAu6XDuWEa6UJXFFJOs6z3R
	 yuo5hDviWKMVPDVb/5SntOjm2+PWQ1c9kZMM+qElEIQdLATWBeeSbHd9KX/oBu/ef1UYj
	 9c7927RjV1W2xBiZaC756a4Ov0r84h0n9A4gXVngXtqTdiLI6X+MeeLkn05GCy5CLkCvS
	 26rNDEw4zDLY6rNunlQkd1J3X8EtkBpO1rC2cBuFfyzX2pzNnl3XFRXTSj2tTdK1JOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872787;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=DwmcFgPU/xNdf1xXukt/TG88lu9fIcUJAzBc7p5YKc4=;
	b=5Bhu+3ZklhDmgHEtTvKRyjPdLdvEoZ6EapdGyb0eGCZEhZexMQMoXMnemjYPpeTw2QCm
	 OHxELpcA1HjuV8ldMjzOog8n/DNAA4B+CSMz16fffE/1XsH0YzSA6aYZa5Lzi1wTIE6M2
	 zqn6u+h3dFQODC8hOGDzm/iz6fRknmIgjKnqaE6xgMeFnYyzA2M2p0FxgIl0uq6Ohy2vI
	 GmDOZwiYxXVofEsdgkNNNZLpVcOTerFgF7Csmsp9jHO65QU/I3kL3axJXSbemyGYLVB4m
	 rHHnQrZy54FPcxvg0exAPMq8NuhsnItK/0G7p5xCCA3gTEArJZZyJ+igZKuu+Zcgsbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=kYOB2l0o;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8630606A681
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8630606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=kYOB2l0o
Received: from omf07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6254BC0903;
	Mon, 21 Dec 2026 17:06:19 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf07.hostedemail.com (Postfix) with ESMTPA id 4CC8A2002D;
	Mon, 21 Dec 2026 17:06:17 +0000 (UTC)
Date: Mon, 21 Dec 2026 12:06:15 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Wenwu Hou <hwenwur@gmail.com>, Frederic Weisbecker <fweisbec@gmail.com>
Subject: [GIT PULL] trace latency: Updates for v7.5
Message-ID: <20261221120615.6afad7bd@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 4CC8A2002D
X-Stat-Signature: ap7zwfaqg3y39qhe4943bcqqd7bm7b7h
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18Gw/yyh9BRVCGQ6qfNVvnl2LPEP116l18=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=DwmcFgPU/xNdf1xXukt/TG88lu9fIcUJAzBc7p5YKc4=; b=kYOB2l0o0UuujVFtcPy7aomtWd9BYfome9g+2JZbx4f7CduqdqU/ytmSPqDM/e80oBcMg9JC6GgyIGTeKvhxmBNmNB3utsJJsTEJluWIUDna42gGJh4w22SVCmHpjzaE23CIxp2TlrJjBTOv0d9y9s7mm00tDeapYTUnE/s/yrA=
X-HE-Tag: 1797872777-50406
X-HE-Meta: U2FsdGVkX19bia/ukwFHuhAZzj4YN7M1mH+ZAv2bZrlDBRrcpLgt3ei5PENqlgQXPPK6W1rLPhRABmY3eUdHX9E4FSMpXFBM5OzdZXQI12j8DN6s4uLGJ9L8hSeHAp7GneGvMoa3jJT5w5PBU5F3inZDerO3odNGyfM3wI39wqXhJjcYT0NiXIi9lxRoAmtCr2gZCuPBEviiCJuXF6rATw7Pu3jhVMZgTtQZJEfqZNAJFXI8J98Jo50XChDvobh2bxYlMP/+eUU26srCIEpMCkpawCPONT/M3RcF64Hqw2iNUvE0JdGAGcMpOB0Vjtk4tFviUZLmp5w8EJdyI23wMhFKPn2fjjnc


Linus,

trace latency update for v7.5:

- Bind the hwlat sampler thread and prevent updates to affinity

  The hwlat latency tracer has a sampler thread that migrates around CPUS
  looking for hardware latency. A change to make a kthread affined to its
  preferred NUMA node caused the first wakeup to override the give mask
  and the hwlat detector detects this as a user change and switched the
  sampler thread to mode "none". This causes the hwlat thread to ignore
  the tracing_cpumask.

  Compute and validate the mask before kthread_create() and also prevent
  user space from modifying the sampler affinity. User space should be
  using the tracing_cpumask to control what CPUs it runs on.


Please pull the latest trace-latency-v7.5 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace-latency-v7.5

Tag SHA1: bd60991139d419112d76ff7d9cc57eb625050364
Head SHA1: e6a66bfe739c91900a6bed249a88e02441bcc914


Wenwu Hou (1):
      tracing/hwlat: Bind the sampler kthread instead of setting its affinity

----
 kernel/trace/trace_hwlat.c | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)
---------------------------
diff --git a/kernel/trace/trace_hwlat.c b/kernel/trace/trace_hwlat.c
index 5be9031f1ffe..fbd35f7bfec1 100644
--- a/kernel/trace/trace_hwlat.c
+++ b/kernel/trace/trace_hwlat.c
@@ -314,20 +314,12 @@ static void move_to_next_cpu(void)
 	struct trace_array *tr = hwlat_trace;
 	int next_cpu;
 
-	/*
-	 * If for some reason the user modifies the CPU affinity
-	 * of this thread, then stop migrating for the duration
-	 * of the current test.
-	 */
-	if (!cpumask_equal(current_mask, current->cpus_ptr))
-		goto change_mode;
-
 	cpus_read_lock();
 	cpumask_and(current_mask, cpu_online_mask, tr->tracing_cpumask);
 	next_cpu = cpumask_next_wrap(raw_smp_processor_id(), current_mask);
 	cpus_read_unlock();
 
-	if (next_cpu >= nr_cpu_ids) /* Shouldn't happen! */
+	if (cpumask_empty(current_mask)) /* No online CPU in tracing_cpumask */
 		goto change_mode;
 
 	cpumask_clear(current_mask);
@@ -338,7 +330,7 @@ static void move_to_next_cpu(void)
 
  change_mode:
 	hwlat_data.thread_mode = MODE_NONE;
-	pr_info(BANNER "cpumask changed while in round-robin mode, switching to mode none\n");
+	pr_info(BANNER "No online CPU in tracing_cpumask, switching to mode none\n");
 }
 
 /*
@@ -423,15 +415,12 @@ static int start_single_kthread(struct trace_array *tr)
 	if (kdata->kthread)
 		goto out_put_cpus;
 
-	kthread = kthread_create(kthread_fn, NULL, "hwlatd");
-	if (IS_ERR(kthread)) {
-		pr_err(BANNER "could not start sampling thread\n");
-		cpus_read_unlock();
-		return -ENOMEM;
-	}
-
 	/* Just pick the first CPU on first iteration */
 	cpumask_and(current_mask, cpu_online_mask, tr->tracing_cpumask);
+	if (cpumask_empty(current_mask)) {
+		cpus_read_unlock();
+		return -EINVAL;
+	}
 
 	if (hwlat_data.thread_mode == MODE_ROUND_ROBIN) {
 		next_cpu = cpumask_first(current_mask);
@@ -440,7 +429,14 @@ static int start_single_kthread(struct trace_array *tr)
 
 	}
 
-	set_cpus_allowed_ptr(kthread, current_mask);
+	kthread = kthread_create(kthread_fn, NULL, "hwlatd");
+	if (IS_ERR(kthread)) {
+		pr_err(BANNER "could not start sampling thread\n");
+		cpus_read_unlock();
+		return -ENOMEM;
+	}
+
+	kthread_bind_mask(kthread, current_mask);
 
 	kdata->kthread = kthread;
 	wake_up_process(kthread);
