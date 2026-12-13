Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198910;
	b=I/z6BiXQ7t/mv4JMKTEKdBBkHyuH14kRpGY48RSis0+En1ODUAqysPsHsx/V+c9m0248
	 uEfF+xVYgZ7EPu2bepepMlsJ66RH5RZ6T7kBDp9++Od+HWoaymA4Vv6cQCJROEJ9nsnlq
	 0qeV+ZyYAB1qmS1Mg+3q57cDvcdTgfke/aXDIxIuaxDoFDLUIi3FjCGUlUuOSr+n+J3Jh
	 j2+MZES1ctiUJMadZMtphdKlgvmzdvjmUxJ5km+JCPqQwahoS1jk7jkS6LKi4rUZtgWeq
	 A84T/YwI5baEgSN7X8LeZrExqWKVnnJSxAqMsuvs1Rqab9mexZlsREL0voWMVdXUuQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UpQj3etI6BosVFftbCezKSSju1QpPpyDLyRXu3nBRyY=;
	b=eK80cy4Ew/pBDcgejcRvxZbwbR3TpwNqGI7yW6KgtfErACXvbw11HIux+9ZbtPbnvMuc
	 XMxmNI8orQiHgLiCE7ndHx1idfeXCKiIfdYeaNOuB7Aat5bpxZhQ1RnK8CIxQ5NAA8Qky
	 0AYLo0YiJtQPbatHSEJJYlYRMYbJRdPgvBZlez1hY/OD6i0XSS6LdCvNeJ0eN555eHDOe
	 IWkxkq8SqFVVvYS6jqtR2qPlBpeGCOdi7X0juVnEWkiG3kO7a2o0d6LRzK/MzcmvJNOVU
	 LCGY1pgDUQ2nSDMYRnzlZX4rYz0qAiZpqUCwL4ubSfE1z1wyE+kuIYKDSJipdqEQMPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYJnG+Nj;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD41D606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD41D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYJnG+Nj
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso23548305e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198908; x=1797803708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UpQj3etI6BosVFftbCezKSSju1QpPpyDLyRXu3nBRyY=;
        b=FYJnG+NjO4TeigwcCTz3JDYmQigGy2sam7ek0hocuEdJ/mkyctZlgQbPQCcYUQ+yeO
         0WImRSw5LukKgLALsJkCDwVJoq7C79VE8cc4KtLUK2DFA42ZeXn9WvFqO7SHV+4CAuGp
         wEez/fPxS542lKT4WwPK3+aF5sN6mlp2DES5WygIeu1XrNSgiHBIl4yxHETeU9Oa4Jt1
         ljZJXRVD75dOJ9uKJgK/L/n4fXEPTKhApDYNjdH0ATyorH2Av+rp3KNAV7B+TRO1e2iU
         Y3Pbdblx1IiRQulpdi8RQS7a+OJRvCc1fubwMueQ+JxDbk4pUFSkL6wPCmiKo/KICfIz
         KIYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198908; x=1797803708;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpQj3etI6BosVFftbCezKSSju1QpPpyDLyRXu3nBRyY=;
        b=OoeMg3k/WJbojvKjnhDqZGHXVH4VlOKqD1KZazYUPRf0n7963FCvD/jMT6/ADRzM3J
         QqPcVVVlE+0ynm/L97a8gOwtyliqCjzIF5rjskMYfaFgy2ZOCL4/x/sAK02Oa6/l27U9
         GLRllSlqm1NhYDh4+ChOfEQvwc68KgJfZvIGLbcam1iuCVTF1aBh+hucv0r0jwkIemMx
         ZaU55TLhWdL7SWYEXm/7VYieLMnBU3++k9WOhyEMxNdy5E1V4GBK/dYOJNK7Fiap8K8C
         IURo8f6gmjxwflqokup0lJcTUCiauKH1GXA/INtbx1FjlY/IyZXevf1ZzlZ8FQ3CzE/S
         MuSw==
X-Forwarded-Encrypted: i=1; AL+hErF5hAOdpHZnFXpfOEGHjjIkjqZ1jaG1u+Ls1lAh7B1x0FfAS54eO2uJZZqp0Xs0bBfeX7KZIP09a3yX324=@vger.kernel.org
X-Gm-Message-State: APuU4Z996nmQYEK78CN+dl77mgnIHMBVasca/KOpWf8G+4o8ipIFIiwA
	4dXYApmqr3binvP6DAXEU/OxjdB66JE2cMcRfK7hoDPA1C7b2Om7XbOVcCjvvQ==
X-Gm-Gg: AZFdTZcHDamU+asgza5+sZ+QYsBJgSVfuqBeehZSGJyggV14NqwV7ZREnRbec0AQKsa
	017rZRm4HgA41nVAcEQDjXXe7tB8mix+X7yfBue4UesiG/dp7YdlUB5j6WnBjdfNWubERQKuu/l
	WcifqskY8OmsdnTO6D9yMncETl6hrSfwWel7nWd9nyrlEIE3gQq39xlt9l7rADlvNWKevOQQqLP
	4YO0nHdia/hvwcnBebIGFjASWnFS6vb55WNke5nEja7+PZ8fxrr1uMlVSF40XjvsaU6VLj06HI3
	i1cshFo9uAfca91tcXF9hR/QKYMnMIuDEeFVVeCZ4TMMliwESf/dL8or4iNuSKqebqlYfu6YuhW
	4z9XcrbY9I7qSG43xHBTCxj/FywVrMWi2Es8W5w/LKQqrkLXRN0b/Qjn9JRsuxUwuOTkw1CRmhV
	NwG8+MJQiXw6/jz/arpFqLaiH31cAa9I49eA1Z3f4RjUe8WftK5nb9udqONhGsp6xm7ZyP9C+U7
	09YPcJ8yw/dIAvXistDS6lss3taq8+K67W+YTDf2TDgpu1V4WJO/lGqR3YsIQ116S4b+i6/TXp9
	jV5Xj2REwjN3Px1CM8Gd7TNScg/DQ8DmPS3CMb3HS+zMS7juMlw49dt6OetZ0LWF+SsZqF9qN/9
	MV0UITsYoz5ssRg==
X-Received: by 2002:a05:600c:468a:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc34d92bbcmr91710075e9.32.1797198907849;
        Sun, 13 Dec 2026 13:55:07 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9166sm6143022f8f.24.2026.12.13.13.55.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:55:07 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH] tracing: Close the tracer iterator after ftrace_dump() and kdb ftdump
Date: Sun, 13 Dec 2026 21:55:05 +0000
Message-ID: <20261213215505.166179-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

trace_init_iter() calls the tracer's open() callback, but neither
ftrace_dump_one() nor kdb_ftdump() calls close(). With function_graph as
the current tracer (or irqsoff/wakeup with display-graph), each sysrq-z
or kdb ftdump leaks the fgraph_data and its per-cpu area allocated by
graph_trace_open().

Fixes: b2f974d6af9a ("tracing: Open tracer when ftrace_dump_on_oops is used")
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace.c     | 8 ++++++++
 kernel/trace/trace.h     | 2 ++
 kernel/trace/trace_kdb.c | 2 ++
 3 files changed, 12 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 8014ac23a404..b2846fc34976 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -9459,6 +9459,12 @@ void trace_init_global_iter(struct trace_iterator *iter)
 	trace_init_iter(iter, &global_trace);
 }
 
+void trace_close_iter(struct trace_iterator *iter)
+{
+	if (iter->trace && iter->trace->close)
+		iter->trace->close(iter);
+}
+
 static void ftrace_dump_one(struct trace_array *tr, enum ftrace_dump_mode dump_mode)
 {
 	/* use static because iter can be a bit big for the stack */
@@ -9540,6 +9546,8 @@ static void ftrace_dump_one(struct trace_array *tr, enum ftrace_dump_mode dump_m
 	else
 		printk(KERN_TRACE "---------------------------------\n");
 
+	trace_close_iter(&iter);
+
 	tr->trace_flags |= old_userobj;
 
 	tracer_tracing_enable(tr);
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index ff08474d6e79..7fb3ad859277 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -799,6 +799,8 @@ void *trace_find_next_entry_inc(struct trace_iterator *iter);
 
 void trace_init_global_iter(struct trace_iterator *iter);
 
+void trace_close_iter(struct trace_iterator *iter);
+
 void tracing_iter_reset(struct trace_iterator *iter, int cpu);
 
 unsigned long trace_total_entries_cpu(struct trace_array *tr, int cpu);
diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
index b30795f34079..e135a9eaca1d 100644
--- a/kernel/trace/trace_kdb.c
+++ b/kernel/trace/trace_kdb.c
@@ -130,6 +130,8 @@ static int kdb_ftdump(int argc, const char **argv)
 
 	ftrace_dump_buf(skip_entries, cpu_file);
 
+	trace_close_iter(&iter);
+
 	tracer_tracing_enable(iter.tr);
 
 	kdb_trap_printk--;
-- 
2.55.0

