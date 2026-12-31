Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686668;
	b=Z4/o5dx1lzwYJg+AaLQbNMCS+TFuMfgncTuC/AuQSQTv2QcVvhcVAguiaSdEURF07yNk
	 TVWjtL0ugolEZeZho8oFY45u5rYCYj1FzloflLffLKbFWdVxCRG5KM4oa8EXlHtgKCbpw
	 ZipU4ipVsmadnlbqaZu9XY6KKLxLLI9m6lF2F2LIWIyd7DjNknxP2pUBb1f/Oe7w1CEVD
	 pQs7Lb5tJUM1RyGWD3VQeAjeQctP0F0KBPDIiMA+wQ6FH7mDNkF5a4dvUA2YgsaEGFv61
	 ov7OBHKB2nCoDb8wn7ASg3ciIkQVjyo3LC8e5IlugcQZ3xuvzWPlnbtE/xw+ucxYGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fCZuTDK3OKKk6daW6rrvHf5yONRdjQNqo8lQ1KszzUM=;
	b=ElooIeGAG7bFaBF/BAmscm0riXZnGjX0RrpFNKxsHMx8NqUXx3eJTUm5hiaiAFLzoTXB
	 cwYQsFg23yNVE2QA3Ry1rZTQwv7qJYwdpDWyzHTciusHlzjn0Ya3Ki7wsIRtpr6Y35tZ7
	 orQejYUVMXN6fjzgnZfp6z30rRrOukF3J1qP2ErbGFKe01Rko1UbURaUjti0L1ITmOsZu
	 m4BxnLZp8y/ywZtVwgaeto6oUQF16Erenoy+/eyiRi44jJTWBTpA9PvQWkaMQR/LcWCtU
	 ZLNae7cUy9NAnm9nedTGC23hlUQEhqPdn0Dy+5t4B26m5Q+AEvi19uLlmLcujJbEDPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wm2JDWj0;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2774F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2774F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wm2JDWj0
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f156ce1844so4455506b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686667; x=1799291467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCZuTDK3OKKk6daW6rrvHf5yONRdjQNqo8lQ1KszzUM=;
        b=wm2JDWj0yezkpHxn+fmyZjkkVkR0jSgSmOBDrYVHdzWdBrvERm9CDIZFfPchW+2g5c
         GOuYgiXEjCG7KnN/vMNVQUANAMbAKLrc2wFmHRWB4r/KmTE/DEMf2fhkNT28NcwGQ7dC
         R8tbvwc6UG8MPbrSk6O0J7/LHlWn+KfVkaD21L5DF2jWCTeGsEOEFGBMeMBjzVSLueJZ
         vcsGQY06B+BPfRStAuS1fzjirnlDTNnZUqrOqgKmwC800sU7i4SWYt19h/vk7Jj9Smoq
         Dc3mBWFKWRlcq7FOiRBhylSEw5k5ez2dReOJV6hUaU4OIxt2y/BuFXRP/7gLToF4e8kU
         o4sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686667; x=1799291467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fCZuTDK3OKKk6daW6rrvHf5yONRdjQNqo8lQ1KszzUM=;
        b=y2PQBywu12JwkJ8vn+J/y3eBcfCfME+VhEEIYfWMBlYf8v/MJGPmRFno4pyPpSjNto
         nGkoPM5WIgOLH+MYgJ5Txt32UKtfH820rKyfiUzuBAFq20F8cHV7akiAaNcqlxFm/otQ
         fmNKAH+M4aLG9P5yDBe36kW4klBd2Rv1IytuGpPC0p77ZKyPITZNPJFkO1VwJhLo9Bl+
         afMVN9WmKeR2tLc8z8O3KsPuasvu5WTayXTjByK19+NmwA2kVRkyqk0r3hSAdNjQicSB
         Y7erF2NWJ3RsuERgnh7nNrkBzwOPnlIv/7r9+oStMmeIkHCnpjO7RYpWEaH/0A2cQgpx
         59tQ==
X-Forwarded-Encrypted: i=1; AL+hErGMhK5AksglFNGBwvctCZcZtlGjdYhFXbwHudi0+O+Cba7VemJsB8Fvy3L0dTIjG8gAFV4bpFeuUcxmytc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqHzYuSUEzEp2vfDzzSyUkTGcwiUhJ1Af64/c9nFTuSpXIZ59v
	VGHY01qK2MLch+pAXS3GhKJSODDlZw1iKjKjh7yXXTVSIeiiuXFAi5rc
X-Gm-Gg: AZFdTZfTpQpD+nvJjbLFypDNxjoO3XjBG4oH2APNoXECjGuwinyrQI6W4mEHEATPGXS
	CT4L2ReNZVbU7TIhUl+5JccsdoHER0liZFWmOB/99UzRvz1zf/dD3nBjsiCMpCL9zTqH1oARc0t
	89TnfImYUtu/O8ACtNqk5YftrXUY+xlZDZVY6fw6mCDrqvQ9XexR8AWxCMwlDQO1k306nxWa2HJ
	TwUfaak+iwSCOTgttWZ+MNPrMRZ0+rIntXFBZi3zbXzLJA9veTXSLgmPtiqEVV7QNV6+F3v52aD
	nGWlQ5vjDCQtEc5bWaZPJvHs2duWrcCSCiO9IXCrgSxl3pd8QHgebO9Wg7k8CB2MR8kkHKraLrx
	wxN0/DtSgXEZLOND0imDG7N9CX87ira65JA14lmMldZWPd9XN6xBr/SRGzGvZTfSE/f/5ioSjst
	CP0jwNMymomVZsdk5RyvzgLpjRNE6mrPGnHW5CIPd7lgeT6WIXp4fwdoPooUJsUSx5eYEI/bzbp
	925wyTIDpXA4/Qp4RNyw0Hxnnm+ZHVFi6e4Hi2HA5B8ruMyLp83ZuOUl8RyQbHwgRdzRnbXR9gB
	vDL3/WyPGBIN3ns0VGPwJzVNVz5z0UM2if6mJWZb5CLKs22NfDuVKcu5+GdO4H4l
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr20150643a91.9.1798686667219;
        Wed, 30 Dec 2026 19:11:07 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm57765370a91.17.2026.12.30.19.11.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:11:06 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	zhenwenliang@google.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing: Fix tracer selection for boot-time instances
Date: Thu, 31 Dec 2026 03:11:02 +0000
Message-ID: <20261231031102.515804-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

With the following bootconfig, the graph instance stays on nop:

  ftrace.instance.graph.tracer = function_graph

  trace_boot: Failed to set given tracer: function_graph

Since tracing_set_tracer() switched from walking trace_types to walking
tr->tracers, it cannot find a tracer for a newly created boot instance.
The instance's list is not populated until its tracefs directory is
created, after bootconfig has already tried to select the tracer.

Populate the list when creating an early instance and defer only the
option files. Skip repopulating the list when tracefs becomes available.

An instance created by trace_instance= can also predate registration of
the tracer itself. New instances are added at the head of the list, so
walk it in reverse when registering a tracer to set up the global flags
before any instance tries to inherit them.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 428add559b69 ("tracing: Have tracer option be instance specific")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
This patch depends on Zhenwen Liang's v2:
https://lore.kernel.org/r/20261222102103.2478717-1-zhenwenliang@google.com/
Please apply that first. It allocates the graph ops before tracefs is
ready, which is required to start function_graph at boot.

With v2 alone, both function and function_graph instances stayed on
nop. With this patch on top, both recorded driver_register() before
userspace in x86-64 QEMU with lockdep enabled. This also worked with
the instances created earlier by trace_instance=.

 kernel/trace/trace.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f7c08effc6..3244ea7665 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1511,7 +1511,8 @@ int __init register_tracer(struct tracer *type)
 	if (ret < 0)
 		goto out;
 
-	list_for_each_entry(tr, &ftrace_trace_arrays, list) {
+	/* Register on the global array first so instances can inherit its flags. */
+	list_for_each_entry_reverse(tr, &ftrace_trace_arrays, list) {
 		ret = add_tracer(tr, type);
 		if (ret < 0) {
 			/* The tracer will still exist but without options */
@@ -8095,6 +8096,8 @@ static int add_tracer_options(struct trace_array *tr, struct tracers *t)
 	/* Only add tracer options after update_tracer_options finish */
 	if (!tracer_options_updated)
 		return 0;
+	if (!tr->dir && !(tr->flags & TRACE_ARRAY_FL_GLOBAL))
+		return 0;
 
 	return create_trace_option_files(tr, tracer, flags);
 }
@@ -8105,10 +8108,6 @@ static int add_tracer(struct trace_array *tr, struct tracer *tracer)
 	struct tracers *t;
 	int ret;
 
-	/* Only enable if the directory has been created already. */
-	if (!tr->dir && !(tr->flags & TRACE_ARRAY_FL_GLOBAL))
-		return 0;
-
 	/*
 	 * If this is an instance, only create flags for tracers
 	 * the instance may have.
@@ -8679,6 +8678,10 @@ static int trace_array_create_dir(struct trace_array *tr)
 	}
 
 	init_tracer_tracefs(tr, tr->dir);
+	/* Boot-time instances already have their tracers. */
+	if (!list_empty(&tr->tracers))
+		return 0;
+
 	ret = __update_tracer(tr);
 	if (ret) {
 		event_trace_del_tracer(tr);
@@ -8767,8 +8770,13 @@ trace_array_create_systems(const char *name, const char *systems,
 		ret = trace_array_create_dir(tr);
 		if (ret)
 			goto out_free_tracers;
-	} else
+	} else {
+		/* Bootconfig can select a tracer before tracefs is ready. */
+		ret = __update_tracer(tr);
+		if (ret)
+			goto out_free_tracers;
 		__trace_early_add_events(tr);
+	}
 
 	list_add(&tr->list, &ftrace_trace_arrays);
 

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
prerequisite-patch-id: faa0ce8fa97e79b68e5aaf9a97a8ae0b953b588d
