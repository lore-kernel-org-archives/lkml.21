Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410203;
	b=hEqeRl4aERAW0K7Yr0cXZr50DXz/0xV5mVQsrBWmsK+1P/iNKqt2ofWz3VBc3hspQ/ar
	 THicTRsH9Iqrb1NRYyv6KaNyck8ZriQTTPAersnbRAq0SkRGipXWjDP4Ez2fyPgB4XHua
	 /+ggPVDYREdRLNKuzBw9CNLmpPb40YOJL4J29TnhoYIT/PaoGtflHDKF08hsAhFCHqYPw
	 ovcuLH5GzdHg2nvmnY18vSRvJ+ATmRoKzfO+fz8TpVO+tnCzZOb9xsYVWaGJkyCRX2nY5
	 xIyfbhI8+n+5b1WwY3oseW1/rN+TL/+cQNdAB1AwFkAasFQrQyvdQrENy0sHT38RtKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZXNB91nBToHflRV0P5lKg+EB8dFaExCIcRvsumZCoUE=;
	b=uh1pqrmZ9bpE8aIBacRaJFY0Hy1DycQC25ofQgixH3PwxP0g7iq7vKUmEfwQ/DqB9dNm
	 FiImMQyHPira2/hLvjUwBOYAY3wOq3TLDdM9JCuQua47hj9HjnBchCPIoHkZegyz6KbFE
	 sfsKjZlxkTY++r93bUupIGWiSnla8qI5rCJgaBSP21cX0l+7Mt+FdKflq2V46mE3CIcyi
	 s05i+a5GMY54Ip+Lcv65SMQdhsvsCtDp3r0zmdaGV8cfvZ2JyDSA4GljTKX7gRpYougAL
	 CbD1aOHWDJQaJ0ZTWode4vjaul+lqJzc8js0jpzy6lrm6SqJ2Ozb+akSZ9s0QnLZVTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM1103Ac;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A63606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A63606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM1103Ac
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1393118c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410202; x=1797015002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZXNB91nBToHflRV0P5lKg+EB8dFaExCIcRvsumZCoUE=;
        b=wM1103AcTs4WOnnIymrdYQGdiF3VKvvWExWD+1zd7C2TFZI/dgrBmp2NYt/I26d1zu
         9ClihOl5SwrP/4Cfa5xcgZR0pgbqiMvT3f2njrYKmRb+WR6skWD65+jp4gcPSZ15SxjY
         SBk1cyVow45A4d6t1/BInckUGLA3dHVbVJN+hx4XweGmPigE0SIYdJRNlUDyWC9cCxpN
         GgrftZZzF7nKpNuxJkFR49X51YiHAGBvLG3RC/qgE4AskyFceo/9wKM2z0vhEI6eaNkT
         Pe4c4wbhPjSCuILqY0WOYAk5VTRP2048SDyJt8G11eyJMF22LPdOTg8Q90bh2G+oCV8V
         ZUqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410202; x=1797015002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZXNB91nBToHflRV0P5lKg+EB8dFaExCIcRvsumZCoUE=;
        b=J/+QL/BfB2fI78vJB+WTUCjSzCJ6IQCRk9t13iFU6RFVxFXZBTnueznYiIUvOc8PvJ
         MbtPkyllEjzAWHNROu3fetdlcF39xCHy5c+eSb7RrtTEtHMLtOvIyJj1q1aza8M69vSZ
         7Boal3w55+qzRdf14zZhqcHewDqb7RGv1rCsQobt2p7VsNM5/wtC2ZyBmWi3tzCGBOOk
         0fhwGchp0xclOZMbaKufVR61+n2S1DTN0D6S3wd75TTf1NHDN1k9x0pYB0MXLhlci4td
         yNsuTKlCG6aXmVlr0CpmzuVmH91kXUwIjVUlsvytDNyarrR5WV7CgD/Py/ZLWYbFQ4ud
         vujg==
X-Forwarded-Encrypted: i=1; AL+hErGYUEYpZsFCVDKvMK6HKwHZ2F2LaBVEcK/igsla1ts9voYti098Ihp5mx6G4fnNCXS2L/Cc6QXtnnne7nM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JArJFIPS3gsQOthioFqtNgi7ikLsAgIMBH29SiYk3aAWnUToF
	bZWj5SvhBCcF9MXtIY5zjgaQwfRVM+Pfv+xQX1SxnCn8V74le2elVpPb
X-Gm-Gg: AZFdTZe5AU6zeu3B3oHd4t+4xtCizd7d3kIr+4E0qMoXIHwWhTfkf/eK1c6EVfdUcxk
	OybPLXJ8iW55RX4bpHyyS+G/pRFnX4M6zeDPZrqlJmtfIlMthGeBLtAxFeq+e7oHCtmbSPqYgvC
	CQIf66OvbziNbvdRgPvVVXxXueP2AVR7Mplp8FILOmlEcKFzGXds7KEEf0utj5itm+yhaJq7EIs
	TeysjQgEzYLTZXv+8VawvJBxUgOgWcRRn9QZOoKtCp/v0ontiUh1HpPonnUbBUW/4DxP2zP+lir
	GI33B91/I3cTfDpbfXNXBekYs2e8T+qNzd4b5ahvU0e32lYqKtLHYy+7yqGEPvcV7dsGFw2cd+T
	Q2Cvoi21WxYScq/WcwyxoT7zBh+P//lDi3XxVzfm+ePYdyOqNEEZ/ZGZVB96A5saxR9labKzV+D
	gcY5JuqEOqgIfCXPJ+N8Cpiy/uBbSqwatqAFqRZjV6aWycv00Wb4O8XsQcqfS6C5eubsL7thZdx
	xmqHWlFZDKjIvlsh1gdcKHYl3w2n7ykPBhQgwAgU4TEDYWP2UF/eCTuZejcKi1X8JwiiGCqVgl0
	xIOGnd8Y/GZiPLm2Rji0vOyQJx7aWq2mSQKE41PWxYvqrRUWCL7B6dKErI3aG5xpidU=
X-Received: by 2002:a05:701a:cc95:20b0:1b5:8672:bf99 with SMTP id a92af1059eb24-1b5d7115deemr2478678c88.19.1796410202095;
        Fri, 04 Dec 2026 10:50:02 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm8412279c88.3.2026.12.04.10.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:50:01 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] tracing: Hold trace_event_read_lock() in ftrace_dump() when possible
Date: Fri,  4 Dec 2026 10:49:58 -0800
Message-Id: <20261204184958.1687218-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204184958.1687218-1-praneethb2002@gmail.com>
References: <20261204184958.1687218-1-praneethb2002@gmail.com>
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

ftrace_dump_one() formats each entry with print_trace_line(), which
looks up the entry's event with ftrace_find_event(). The comment above
ftrace_find_event() says that it must be called with
trace_event_read_lock() held, and the trace and trace_pipe readers take
it, but the dump does not. If a dynamic event is removed during a dump,
for example by writing "-:group/event" to kprobe_events, the event is
unregistered under trace_event_sem and then freed while the dump may
still be using it.

ftrace_dump() runs from the oops, panic and SysRq paths and must not
sleep; SysRq handlers even run under rcu_read_lock(). So add
trace_event_read_trylock(), take the lock with it in task context only,
and dump without it, as before, when it is not available, for example
in NMI context or when the crashing task holds trace_event_sem.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 4f5359685af6 ("tracing: add trace_event_read_lock()")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested, and I have not observed the race
    myself.

 kernel/trace/trace.c        | 13 +++++++++++++
 kernel/trace/trace_output.c |  6 ++++++
 kernel/trace/trace_output.h |  1 +
 3 files changed, 20 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index faa17589df70..754bbe55666f 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -9495,6 +9495,7 @@ static void ftrace_dump_one(struct trace_array *tr, enum ftrace_dump_mode dump_m
 	static struct trace_iterator iter;
 	unsigned int old_userobj;
 	unsigned long flags;
+	bool event_locked;
 	int cnt = 0;
 
 	/*
@@ -9507,6 +9508,15 @@ static void ftrace_dump_one(struct trace_array *tr, enum ftrace_dump_mode dump_m
 	 */
 	tracer_tracing_off(tr);
 
+	/*
+	 * print_trace_line() looks up the event of each entry, which needs
+	 * trace_event_read_lock() so that the event is not unregistered and
+	 * freed meanwhile. A dump must not sleep and can run in any context,
+	 * so only try the lock, and only in task context. If it is not
+	 * available, dump without it as before.
+	 */
+	event_locked = in_task() && trace_event_read_trylock();
+
 	local_irq_save(flags);
 
 	/* Simulate the iterator */
@@ -9574,6 +9584,9 @@ static void ftrace_dump_one(struct trace_array *tr, enum ftrace_dump_mode dump_m
 
 	tracer_tracing_enable(tr);
 	local_irq_restore(flags);
+
+	if (event_locked)
+		trace_event_read_unlock();
 }
 
 /*
diff --git a/kernel/trace/trace_output.c b/kernel/trace/trace_output.c
index a5ad76175d10..c9118f6d7be0 100644
--- a/kernel/trace/trace_output.c
+++ b/kernel/trace/trace_output.c
@@ -864,6 +864,12 @@ void trace_event_read_unlock(void)
 	up_read(&trace_event_sem);
 }
 
+/* Returns true if the lock was taken; release it with trace_event_read_unlock() */
+bool trace_event_read_trylock(void)
+{
+	return down_read_trylock(&trace_event_sem);
+}
+
 /**
  * register_trace_event - register output for an event type
  * @event: the event type to register
diff --git a/kernel/trace/trace_output.h b/kernel/trace/trace_output.h
index 99b676733d46..620c6d8f5015 100644
--- a/kernel/trace/trace_output.h
+++ b/kernel/trace/trace_output.h
@@ -35,6 +35,7 @@ extern enum print_line_t print_event_fields(struct trace_iterator *iter,
 
 extern void trace_event_read_lock(void);
 extern void trace_event_read_unlock(void);
+extern bool trace_event_read_trylock(void);
 extern struct trace_event *ftrace_find_event(int type);
 
 extern enum print_line_t trace_nop_print(struct trace_iterator *iter,
-- 
2.25.1

