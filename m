Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327345;
	b=mrfXkPccbCio32Byq1yOfYvdoz9M6QAM6X+dzvp3bWYzZsnRvfvbikd1sexCmSZaUysm
	 6v5p0YRs4YBX53kjXtz/4KjoMonnnGU3UirlxgfcmA7KgPutsyWs0rst2F3H87x78MHHo
	 QnnbF7JLBGIT8vJRSnPO/MZWK4mbgytA9b5Hg1pllmx7rO2VjHzVx62LYM1+XMJJdRl41
	 PxQY9N1YbUhauWY4RtD4mqKap8lfaVc/k6FENqtumCsw+lVFHLiLxSzUm+2IW3LKQDUAA
	 YELzm9gy8DbGRMhFLYUEjz7+V2iOuqEMenXBgIJzY/U3Bhwwe5TZN5OgW8+Yr+GQI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327345;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=br7i+GrypZtu/1jciJClPaaBMijD1FbCKQI8ZacM1o0=;
	b=5rdphuVy88/IS0dN9E91+TIMCgZrPpLgS0us5vJAzJCbkC4nzdx8UOrCrOe6QZQAsFmY
	 RyvdaOZ4uIfesHksufH4CwzAOTQfW2oT6nU/gJVMlZtOOz5aE9PzFmCXJhfRsyVIr/4vM
	 ag4I/FqFxkuDmDbLvoYeKRygIwVxmPGvDpCCkUgh3B5pDqezVrCzvHzTLl+EQOWWZBZ2O
	 5ZmU+9GgSiGotaHdkJVo47YzuirTs5Umx3mnm7e5ed1US1LD0Su3cgdxClL5zw2/eefl2
	 z/YW7r8N+iaIhgVLUZZipxpl9YEhWHVUDJ4xsrNnHuZXRa0mQNkXfaU+t0X22Tvt+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=qOJ0pmfd;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=WTOXsOsE;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EA6606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EA6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=qOJ0pmfd;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=WTOXsOsE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796327341;
	bh=o7l2E17rPOPqoblQ2EV23YwChd/M3U27XHBQBeWUN44=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=qOJ0pmfdYKDLAVhRPl7il+ZvjpRARwxeBOLWTdsWDpnk8Uuo90ceUyUVpTcNPXgYb
	 hHVU3ZoEDKYflRBoZcL4T1EIn8lVr3S+SVw37jjagHH40PBqCAD5XlTuIS3IF5XtZz
	 2zYhyqFNBDJi2jhsx+ml70Ags7fP/6W/NOVnqPmMsN0V3s2Fdd6nz7op2nXWO3jnHP
	 ST2nMF4wh9qtQPCMSRTKYcA0rhEqBTlmzSz1OyMrb8LX69pTVpSUzg2LW7KaEQWWO9
	 jMY488r5k4MC4MENQjxps6+UlZ1ms1ryPoO6+PcyIc6yCVaec7d6ZjqxMjH2tHRDVT
	 F08NS4l+l8lzg==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id wYVlalvCRt+7h3re3iz7XA
  for <linux-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 19:49:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796327341; bh=o7l2E17rPOPqoblQ2EV23YwChd/M3U27XHBQBeWUN44=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=WTOXsOsEtQVdsJolmLmUTpzRKTMn5+6gOpaxRr4rVbGGSiImbwbvQHkKKhznQFbWQ
	 cKE3lqp/vCtrIq+HpTP/44kWhZjF/cUjgR205R9mY3+Vc0PlqaQLb/cmIU1C+EErds
	 YkcXTuu3c+H2V1ZR1LGXwRQ5wIBZhzNOia4lEsBiq6CP1bYEc9+hoZqu4MghB184WS
	 Wf40J/rForu7qztswb/sECjK0pcaMGyi3/1gnvEtzjxIQmdJdLYIOQwtYFv5GC6crp
	 Pz7J4kpcBuIViLCE2VdWBStucG6BXjuSLm5kXrmP6PSN0CPsBz3FJtH4LvHyduUwpc
	 ct6oinzqtnBvw==
X-Session-ID: c3SuPf5OT0WV8nZgjPaqSA
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: VqblKoMlFqJZ+HmmFAvd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id c3SuPf5OT0WV8nZgjPaqSA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 19:49:00 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2] tracing: unwind trigger state when event enable fails
Date: Fri,  4 Dec 2026 04:49:00 +0900
Message-ID: <179632407670.3855722.18244996359414774386@skku.edu>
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

trace_event_trigger_enable_disable() increments the trigger and soft-mode
references before enabling the event. If event registration fails, it
returns the error while leaving those references and the corresponding
flags set.

Trigger registration callers remove the failed trigger from their lists,
so later cleanup cannot balance the leaked state. A callback can remain
registered after its trace instance and event file are freed.

Undo the soft enable, clear the recorded and trigger-mode flags, and drop
the trigger reference before returning an enable error. Have histogram
and event-probe registration remove failed triggers without disabling the
already unwound state.

Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---

Changes in v2:
- Remove failed histogram triggers without disabling state already unwound by
  trace_event_trigger_enable_disable().
- Propagate eprobe target-enable errors and remove the failed trigger instead
  of leaving it registered.
- Both changes address issues identified by Sashiko.

v1: https://lore.kernel.org/all/179620737571.2194197.8563884881260690416@skku.edu/

A reproducer is available on request.

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

 kernel/trace/trace_eprobe.c         | 36 +++++++++++++++++++----------
 kernel/trace/trace_events_hist.c    | 25 ++++++++++----------
 kernel/trace/trace_events_trigger.c |  7 ++++++
 3 files changed, 44 insertions(+), 24 deletions(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index f65393fb1c10..6f1b5bef0427 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -575,12 +575,27 @@ new_eprobe_trigger(struct trace_eprobe *ep, struct trace_event_file *file)
 	return ERR_PTR(ret);
 }
 
+static void free_eprobe_trigger(struct event_trigger_data *trigger)
+{
+	struct event_filter *filter;
+
+	/* Make sure nothing is using the trigger or its private data. */
+	tracepoint_synchronize_unregister();
+
+	filter = rcu_access_pointer(trigger->filter);
+	if (filter)
+		free_event_filter(filter);
+	kfree(trigger->private_data);
+	kfree(trigger);
+}
+
 static int enable_eprobe(struct trace_eprobe *ep,
 			 struct trace_event_file *eprobe_file)
 {
 	struct event_trigger_data *trigger;
 	struct trace_event_file *file;
 	struct trace_array *tr = eprobe_file->tr;
+	int ret;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
 	if (!file)
@@ -591,9 +606,15 @@ static int enable_eprobe(struct trace_eprobe *ep,
 
 	list_add_tail_rcu(&trigger->list, &file->triggers);
 
-	trace_event_trigger_enable_disable(file, 1);
-	update_cond_flag(file);
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret) {
+		list_del_rcu(&trigger->list);
+		update_cond_flag(file);
+		free_eprobe_trigger(trigger);
+		return ret;
+	}
 
+	update_cond_flag(file);
 	return 0;
 }
 
@@ -606,7 +627,6 @@ static int disable_eprobe(struct trace_eprobe *ep,
 {
 	struct event_trigger_data *trigger = NULL, *iter;
 	struct trace_event_file *file;
-	struct event_filter *filter;
 	struct eprobe_data *edata;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
@@ -630,15 +650,7 @@ static int disable_eprobe(struct trace_eprobe *ep,
 	trace_event_trigger_enable_disable(file, 0);
 	update_cond_flag(file);
 
-	/* Make sure nothing is using the edata or trigger */
-	tracepoint_synchronize_unregister();
-
-	filter = rcu_access_pointer(trigger->filter);
-
-	if (filter)
-		free_event_filter(filter);
-	kfree(edata);
-	kfree(trigger);
+	free_eprobe_trigger(trigger);
 
 	return 0;
 }
diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..0fe78eda3f45 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6701,18 +6701,23 @@ static int hist_register_trigger(char *glob,
 static int hist_trigger_enable(struct event_trigger_data *data,
 			       struct trace_event_file *file)
 {
-	int ret = 0;
+	struct hist_trigger_data *hist_data = data->private_data;
+	int ret;
 
 	list_add_tail_rcu(&data->list, &file->triggers);
 
 	update_cond_flag(file);
 
-	/*
-	 * On failure the caller undoes the registration, and
-	 * hist_unregister_trigger() can only find the trigger here.
-	 */
-	if (trace_event_trigger_enable_disable(file, 1) < 0)
-		ret--;
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret >= 0)
+		return ret;
+
+	list_del_rcu(&data->list);
+	update_cond_flag(file);
+	if (hist_data->enable_timestamps)
+		tracing_set_filter_buffering(file->tr, false);
+	if (data->cmd_ops->free)
+		data->cmd_ops->free(data);
 
 	return ret;
 }
@@ -6990,7 +6995,7 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 
 	ret = hist_trigger_enable(trigger_data, file);
 	if (ret)
-		goto out_unreg;
+		goto out;
 
 	se = find_synth_event_call(file->event_call);
 	if (se)
@@ -7000,10 +7005,6 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 		hist_err_clear();
 
 	return ret;
- out_unreg:
-	event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
-	/* The unregister frees trigger_data, skip out_free */
-	goto out;
  out_free:
 	remove_hist_vars(hist_data);
 
diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index a2487ad7fef8..f6ad7e5caf30 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -610,6 +610,13 @@ int trace_event_trigger_enable_disable(struct trace_event_file *file,
 			return ret;
 		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
 		ret = trace_event_enable_disable(file, 1, 1);
+		if (ret) {
+			trace_event_enable_disable(file, 0, 1);
+			clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT, &file->flags);
+			clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT, &file->flags);
+			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
+			atomic_dec(&file->tm_ref);
+		}
 	} else {
 		if (atomic_dec_return(&file->tm_ref) > 0)
 			return ret;
-- 
2.43.0

