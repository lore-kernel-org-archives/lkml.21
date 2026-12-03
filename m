Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324435;
	b=lxAja2h5ta3CDncsz1Zn0u8kd4lfcwJj9z/sWngmiLtz1BXFKAgrbNJRNFECQIqihYy/
	 V9BrPxMmaMGtEtX2Ym4rlDRV/rmmUVnSm3zWw7AXm2ie49TPZb3aQojF8u1ZVks+heHAg
	 +uZwLXRsCsd42A5YRwo5ZGkZTmDV1q1U0O+0KGsqHa3eqwvZGS9kjKNy3eV502lgRmBbV
	 KvMcNAfgn3UyS4D1Q8cWhJlrKhj/xBA8IEnUiruljvVPU1H5lrXnGe6AU6wfvaCMnpGbp
	 fO5N1D/oXgsaq7joZQIMkZSYe9DFojGWIFcmVlEnoq/GhpAtsPUd37iG3ml0et4Cdcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BW2HY2wvKkggvyHiWJIS42shvsk3JH1/xmN+7+EXFxs=;
	b=H1fabWCNA2EVgZoASYSC9KUC5HeiArOhyQ5GeLE14/A3qj4ICk2aaAUDGz0CikItnm0c
	 mRthyKuqvhm/isBctw16NI+dBRljn1QWsh82Z1339S+1fC28tgRmhiJxsdYeT0JyPjYmM
	 CHbS0fp549VEPTUveHMrBWlIpRfxA/E3I0Ng4WOLfSqUUpjULotaPJrvI6f4ZQwdCVMJR
	 kMTBII3/3tTzjznmFWPeQhydWrji29FCmjbYJOSTwVYy10+MsvrTEbk05+IJmnZF79z39
	 IUH40ahskuSq5nWoVn4OYNQ/igr4kzkIMI/sztYyphd4tGnxrIU2/RgbwmrP58FQ5fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oH0aVcUR;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDD560A2636
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CDD560A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oH0aVcUR
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so921265e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324433; x=1796929233; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BW2HY2wvKkggvyHiWJIS42shvsk3JH1/xmN+7+EXFxs=;
        b=oH0aVcURqUrMIgir6b6UfKqsFwzDR1c0dQI4e3y9pS1wC3fOFE9ue3K09LMYdCb6Iz
         6P0j4J2emnvH8Gs+oqj9Keb+AdA4w+PDIYZiOTwil7Ybg+MntBIAZ75NvCxr+M2kOlku
         2ko0XPhARSMuaOJCthRtRkwvYpZKR5oOpOSpupIDQn5Nr3aD7CjRudlCh0C0hW0NY6u+
         VRCYwit5DAL33IafmAfmZ+ohms6OqYSpWYZjrcVj66rrvU5aguqw9+bz9eufYCAZpqP4
         Qs0zqDcGeQ5eTTa8DTDn8Hmgseiphv83EmNJmIAyPkHJHyxs1NTqqB08IveN9HDpAbro
         8OLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324433; x=1796929233;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BW2HY2wvKkggvyHiWJIS42shvsk3JH1/xmN+7+EXFxs=;
        b=phycByItm8pZaVNkYv17f3kdpVS78R77HT92oF7IamC/1CdBleDJx8uo0u4yVsU8eI
         TxR02fkrCAsisHfn9pBcUfuItcKklqBzfhc/i7cIsrdUbyOSmdYPVu+zUm3uHMWOeOZG
         gMjdRxTtJu4i3v87PlAO+i7s/uFkfpGIuum1+gd/U+j89BhwNr2wAFV71cO/ga4dLnjv
         /EuQj31bvsEf6QAxJE/xd9J8c+uFKrQPrwMuhLJHPCdTtnM7EcgVkJFOekAZZt8FmwBD
         bWETnEcgjCVHVgCUU3VcZplkvNlT8tHQCOK1nkh2l3bdiNAQTR0rmP2LksDX0TIrK+Yg
         1JcA==
X-Forwarded-Encrypted: i=1; AL+hErHXFlBzAOGIN16H+nhfRU/EyNdX0kj/bS5fWit3qXHmeaTD/VSVBFFfwGXhJQ1yrViYhF7eU21JB3Uhl7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rRv1tlyYix6YzuisikmiW9CLqOE0azfLXvSjZsNO9Yuzt//YB
	wJwz7Zl7tA1oHlBFbrjv136kAeqox869OTVxEXoIIDDL+hpDapKUH6KCIn3dIGpxP5QTuNwUO6g
	FtbdV5v0xRCrI5EeYurIOUQ==
X-Received: from wmpe33.prod.google.com ([2002:a05:600c:4ba1:b0:4b6:b851:c655])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:a:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bbaa4fc151mr483968275e9.1.1796324433212;
 Thu, 03 Dec 2026 11:00:33 -0800 (PST)
Date: Thu,  3 Dec 2026 19:00:05 +0000
In-Reply-To: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203190007.2431041-18-vdonnefort@google.com>
Subject: [PATCH v10 17/19] tracing/remotes: Add trace_remote cmdline options
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Following the same format as trace_instance, add a cmdline to configure
a trace remote on registration:

  trace_remote=<remote>^<opt1>^<opt2>,<evt1>,<evt2>

Enabling events automatically turns on tracing.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/trace_remote.c | 145 ++++++++++++++++++++++++++++++++++++
 1 file changed, 145 insertions(+)

diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
index 7a79e43dcd46..70415ecf45b7 100644
--- a/kernel/trace/trace_remote.c
+++ b/kernel/trace/trace_remote.c
@@ -14,6 +14,8 @@
 #include <linux/trace_seq.h>
 #include <linux/types.h>
 
+#include <asm/setup.h>
+
 #include "trace.h"
 
 #define TRACEFS_DIR		"remotes"
@@ -1177,6 +1179,136 @@ static int poll_ms_show(struct seq_file *s, void *unused)
 }
 DEFINE_TRACE_REMOTE_ATTRIBUTE(poll_ms);
 
+static char trace_remote_cmdline[COMMAND_LINE_SIZE];
+
+static int __init set_trace_remote_cmdline(char *str)
+{
+	trace_append_boot_param(trace_remote_cmdline, str, '\t', COMMAND_LINE_SIZE);
+	return 1;
+}
+__setup("trace_remote=", set_trace_remote_cmdline);
+
+static bool trace_remote_apply_cmdline_opts(struct trace_remote *remote, char *cmdline)
+{
+	bool dmesg_on = false;
+	char *opt;
+
+	while ((opt = strsep(&cmdline, "^"))) {
+		if (!*opt)
+			continue;
+
+		if (!strcmp(opt, "dump_on_panic")) {
+			WRITE_ONCE(remote->panic_on, true);
+		} else if (!strcmp(opt, "dmesg")) {
+			dmesg_on = true;
+		} else if (!strncmp(opt, "buf_size=", 9)) {
+			unsigned long long size;
+			char *end;
+
+			size = memparse(opt + 9, &end);
+			if (!*end && size && size < ULONG_MAX)
+				WRITE_ONCE(remote->trace_buffer_size, size);
+			else
+				pr_warn("Invalid trace remote buffer size '%s'\n", opt);
+		} else if (!strncmp(opt, "poll=", 5)) {
+			unsigned int poll_ms;
+
+			if (!kstrtouint(opt + 5, 10, &poll_ms) && poll_ms)
+				WRITE_ONCE(remote->poll_ms, poll_ms);
+			else
+				pr_warn("Invalid trace remote poll '%s'\n", opt);
+		} else {
+			pr_warn("Unknown trace remote option '%s'\n", opt);
+		}
+	}
+
+	return dmesg_on;
+}
+
+static struct remote_event *
+trace_remote_find_event_by_name(struct trace_remote *remote, const char *name);
+
+static int
+trace_remote_enable_event(struct trace_remote *remote, struct remote_event *evt, bool enable);
+
+static bool trace_remote_apply_cmdline_events(struct trace_remote *remote, char *cmdline)
+{
+	bool tracing_on = false;
+	char *token;
+
+	while ((token = strsep(&cmdline, ","))) {
+		struct remote_event *evt;
+		int ret;
+
+		if (!*token)
+			continue;
+
+		evt = trace_remote_find_event_by_name(remote, token);
+		if (!evt) {
+			pr_warn("trace remote event '%s' not found\n", token);
+			continue;
+		}
+
+		ret = trace_remote_enable_event(remote, evt, true);
+		if (ret)
+			pr_warn("Failed to enable trace remote event '%s' (%d)\n", token, ret);
+		else
+			tracing_on = true;
+	}
+
+	return tracing_on;
+}
+
+static void trace_remote_apply_cmdline(const char *name, struct trace_remote *remote)
+{
+	char *cmdline, *curr, *next;
+	char *events_cmdline = NULL;
+	char *opts_cmdline = NULL;
+	bool tracing_on = false;
+	bool dmesg_on = false;
+	int ret;
+
+	if (!trace_remote_cmdline[0])
+		return;
+
+	cmdline = kstrdup(trace_remote_cmdline, GFP_KERNEL);
+	if (!cmdline)
+		return;
+
+	guard(mutex)(&remote->lock);
+
+	next = cmdline;
+	while ((curr = strsep(&next, "\t"))) {
+		char *token = strsep(&curr, ",");
+		char *rname = strsep(&token, "^");
+
+		if (strcmp(rname, name))
+			continue;
+
+		opts_cmdline = token;
+		events_cmdline = curr;
+
+		if (opts_cmdline)
+			dmesg_on |= trace_remote_apply_cmdline_opts(remote, opts_cmdline);
+		if (events_cmdline)
+			tracing_on |= trace_remote_apply_cmdline_events(remote, events_cmdline);
+	}
+
+	if (dmesg_on) {
+		ret = trace_remote_enable_dmesg(remote, true);
+		if (ret)
+			pr_warn("Failed to enable trace remote dmesg (%d)\n", ret);
+	}
+
+	if (tracing_on) {
+		ret = trace_remote_enable_tracing(remote);
+		if (ret)
+			pr_warn("Failed to enable trace remote tracing (%d)\n", ret);
+	}
+
+	kfree(cmdline);
+}
+
 static int trace_remote_init_tracefs(const char *name, struct trace_remote *remote)
 {
 	struct dentry *remote_d, *percpu_d, *d;
@@ -1353,6 +1485,7 @@ int trace_remote_register(const char *name, struct trace_remote_callbacks *cbs,
 	}
 
 	list_add(&remote->node, &trace_remotes);
+	trace_remote_apply_cmdline(name, remote);
 	retain_and_null_ptr(remote);
 
 	return 0;
@@ -1840,3 +1973,15 @@ static struct remote_event *trace_remote_find_event(struct trace_remote *remote,
 	return bsearch((const void *)(unsigned long)id, remote->events, remote->nr_events,
 		       sizeof(*remote->events), __cmp_events);
 }
+
+static struct remote_event *
+trace_remote_find_event_by_name(struct trace_remote *remote, const char *name)
+{
+	int i;
+
+	for (i = 0; i < remote->nr_events; i++) {
+		if (!strcmp(remote->events[i].name, name))
+			return &remote->events[i];
+	}
+	return NULL;
+}
-- 
2.56.1.915.g69d5ec7298-goog

