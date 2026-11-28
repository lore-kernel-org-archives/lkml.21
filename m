Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795896133;
	b=X1NXTfNPhqjsBL9MQbd5nBgpGe4QHho4MyPdz15qNtI9NitDWSP9LMQUcUFROQk9w5Rj
	 q6ijh4GDSyYkMX7bMmS5WAUaqCBP26MWtk8oR2KtJX62vq31liAGIANvj1cMG0ddEU9IO
	 zW9pBAH67AZQwm3Gfrfm4VtKKYNUv9IhZ8a7bwEMCSkJlqu76zE+bqfyzWTuMZ+alsXXv
	 gB3IWm8ILoXYHC3CTjYkagmfGRkov/bDySAagcDEONSiqpMz/FTqbuGp3A1zrnKo2OwCn
	 Z8UJ8WO+mSYtM1TGvla0vs2tUABdF4RtMrn6R5YbZZzu7rtocng5VMfRSk4a4zwVKuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5csytN22Xria0D5E/Z3CiCZztRWdZXqwTIdR9Eu+60E=;
	b=NDd+7htvDfVFR6OywRjldFy0xwi1lOadr66F7FYNVU4UY5k1msjPQ9Jz0WILFGWHIiMM
	 /pT7cY03MM2bpuh2H3qaQ6WxCgXKnYc3YywP03GK+UY/4JycxvJJPdsTp/eARXg5VKsfl
	 o/ZhH7Pi/adEzK7w30dhJfv8zBTsO6+ptpdJrdABV3TlMinff59jx/rxMvWp41DbWAil+
	 V2E+0LHhnpwwy+D9ZFL85uZFRjMlAaRLC7DPFzwQ3LVcH+bZ29X08B8xxc8Nt+Lvpg5oy
	 94eKsRw0/yHY+VrmYHZp7bFMj66Aj4mf/ISy58fBy396lMf/wSEV/mEL8yKJRooP6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjboqvep;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5806606A321
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5806606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjboqvep
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so86591645e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 12:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795896131; x=1796500931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5csytN22Xria0D5E/Z3CiCZztRWdZXqwTIdR9Eu+60E=;
        b=sjboqvepKvOp84v74Rn0+T58ei7BxsJrAL5ekhK9NYkJeef7oHZ/9PCFd81TOpB/3C
         GZwMK+yeynWU6e7Vfo1o3BXFcBufJ47hJ0OPie8LmmGYRPMezFG7m2wBs8E/CqCvS4jX
         NLALo/sVXerFqFf+mSpklnQYyCPdOqmLe0zR4NoITN+ddRR4jz2N+timpa7o/3+WbeiX
         utByJW9bDTOgmGiUb1/Inn2sMM8THwl5D5xDZL8+4F/ec2O/cqaAr5B4098jcZ1etBFg
         WNz8iRmCiLgpO4tW88s6sl0k7PAIqeczdYCu2BfbHrem/PZCWW5CcSEFkl4Nfc/JtnEM
         ncRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795896131; x=1796500931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5csytN22Xria0D5E/Z3CiCZztRWdZXqwTIdR9Eu+60E=;
        b=tiDKEfxZ2UkuTIXgFqqCiRHphFFKHtlGZcR1Bf1JKdNsKZSO6+Opa0/6gM69nWapvT
         CvABSaJRwEwyW3QQs83tIw1kP73B3q2Lb2dmH4u2zFen3XlYdqFEjUOFVghZ/tNSUf2i
         Q9sox1/w6miWrgJAtX9N9BUWSxMZbpfLsm/lvgQHkXlGmj7jUx2T+RssmpI8dY1Lb1AZ
         Ch81/b6L9U11eW/Q/TvdtoeFSI5spZnMhzKFLInRV6Da45tL7SzKJ5mCOFHkMjfGUTaA
         j7S7O9GdF0A/LrOuUNKEJVr7qwCHQr2jfja/mW6ShH93J2Fh0gpU3X6zPU74VR6hwEyK
         MVpA==
X-Forwarded-Encrypted: i=1; AL+hErFOG7Zu70cRFdFJdsqsYpM9HkdEzW1wYfh9Gh07Pe+qU0Ty9BPgZ5Cyk25zXkV4rhz+4GxEIOkInFX6Oeg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+a1MZH8c97x+/cNqpLRcBAbS0VPUU4d9d0SwP3DVD0XB0dOcG5
	JCgdKT7+CO/20Igrhl81t/ksa+taS7cJiioPvuDtZOdWZmPTmZ1bffTX
X-Gm-Gg: AZFdTZc1oOdSz9tgWlOqdQIs1H7KZDxzEEqCgI7xQhurYecZrJB1BaMxJepU/Eni1wh
	sFg5X4nD4TcuBXOfTC5e1eGEUZ5YNcy8BjjaBC8PuXRa0uqQwxgYU2SVNqo+2R1mkqMb4yyHNQ1
	CdjkFa6x5AuawdToywIe+X9EA9IWTqdH3m2/5AGIuPtZXtAv5imCQ4/vPTkh0GwwIVpZ3EXfmvN
	b/nfa9BBxG2nVOtdpnbRaVK3sYGneDrhERhDNvH0X1oKhwPNMKtmw+VieHSwmLY6WpfaaIjxvzc
	S7GHyntCnjW1SrgBNFWt7qopa6CGGtBp+fDKKi4R7lDfWM5ZasbnZujVl6d/xqyMgemT/MujKib
	pDcRP9yZ4di4MmXSxXRU5sGfuRjbQCXCdp26XqNKUEAbIOBNSKaL2Si5ZoIbBX8g79tW9jwEIXm
	bpzRLqDzGjDhll8olEOC1fFrnYSlnr/FrxmJPqwAjs9eVG4g+ddxfXprX2Zx9wLhjZZ1eJPyhmd
	R0Pip+OIIudk2PZqb5egJdBOy3X5u0Cpl9rg87eixaZc4Ma8RHx1BMtbpWfLE9Gbm1Q11El6jcn
	PPnvaudD40RqygtuMifAhrpqS9jgzzaEepGgV7Rlpk2a75ePwTDXAyQra3RW5IoFu757CcpLTuQ
	9kPkfDSBb5D5p03rKV1vLVO9tckhXgbCzbrv+uJGl6hrjkKal2A7Ep2Wu2x/N78aYMk9d1a1yJa
	Q1CpDpl3tfMr0mrLvyw6CtLDtTXoK/lha7
X-Received: by 2002:a05:600c:6290:b0:4bb:741d:eba with SMTP id 5b1f17b1804b1-4bb88824a5bmr564086485e9.13.1795896130922;
        Sat, 28 Nov 2026 12:02:10 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a9a0-e301-d19e-76f1-f69d-bf77.310.pool.telefonica.de. [2a02:3100:a9a0:e301:d19e:76f1:f69d:bf77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm56770333f8f.31.2026.11.28.12.02.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 12:02:10 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rv: sts, nrp: Fix UP build with CONFIG_X86_LOCAL_APIC
Date: Sat, 28 Nov 2026 21:01:57 +0100
Message-Id: <20261128200157.6496-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Building sts.c or nrp.c on x86 with CONFIG_SMP=n and
CONFIG_X86_LOCAL_APIC=y fails:

  include/rv/instrumentation.h:18:17: error: implicit declaration of function 'check_trace_callback_type_reschedule_entry'
  include/rv/instrumentation.h:19:27: error: implicit declaration of function 'register_trace_reschedule_entry'

arch/x86/include/asm/trace/irq_vectors.h only declares reschedule_entry,
call_function_entry, and call_function_single_entry when CONFIG_SMP is
enabled (and irq_work_entry when CONFIG_IRQ_WORK is enabled), so
if (IS_ENABLED(...)) still references undeclared helpers when disabled.

Guard these probes with preprocessor conditionals in attach_vector_irq()
and detach_vector_irq() to match the header.

Fixes: d0096c2f9cfc ("rv: Replace tss and sncid monitors with more complete sts")
Fixes: e8440a88e56b ("rv: Add nrp and sssw per-task monitors")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
 kernel/trace/rv/monitors/nrp/nrp.c | 30 ++++++++++++++++--------------
 kernel/trace/rv/monitors/sts/sts.c | 30 ++++++++++++++++--------------
 2 files changed, 32 insertions(+), 28 deletions(-)

diff --git a/kernel/trace/rv/monitors/nrp/nrp.c b/kernel/trace/rv/monitors/nrp/nrp.c
index 4b5646a..48a268b 100644
--- a/kernel/trace/rv/monitors/nrp/nrp.c
+++ b/kernel/trace/rv/monitors/nrp/nrp.c
@@ -29,25 +29,27 @@ static void handle_vector_irq_entry(void *data, int vector)
 static void attach_vector_irq(void)
 {
 	rv_attach_trace_probe("nrp", local_timer_entry, handle_vector_irq_entry);
-	if (IS_ENABLED(CONFIG_IRQ_WORK))
-		rv_attach_trace_probe("nrp", irq_work_entry, handle_vector_irq_entry);
-	if (IS_ENABLED(CONFIG_SMP)) {
-		rv_attach_trace_probe("nrp", reschedule_entry, handle_vector_irq_entry);
-		rv_attach_trace_probe("nrp", call_function_entry, handle_vector_irq_entry);
-		rv_attach_trace_probe("nrp", call_function_single_entry, handle_vector_irq_entry);
-	}
+#ifdef CONFIG_IRQ_WORK
+	rv_attach_trace_probe("nrp", irq_work_entry, handle_vector_irq_entry);
+#endif
+#ifdef CONFIG_SMP
+	rv_attach_trace_probe("nrp", reschedule_entry, handle_vector_irq_entry);
+	rv_attach_trace_probe("nrp", call_function_entry, handle_vector_irq_entry);
+	rv_attach_trace_probe("nrp", call_function_single_entry, handle_vector_irq_entry);
+#endif
 }
 
 static void detach_vector_irq(void)
 {
 	rv_detach_trace_probe("nrp", local_timer_entry, handle_vector_irq_entry);
-	if (IS_ENABLED(CONFIG_IRQ_WORK))
-		rv_detach_trace_probe("nrp", irq_work_entry, handle_vector_irq_entry);
-	if (IS_ENABLED(CONFIG_SMP)) {
-		rv_detach_trace_probe("nrp", reschedule_entry, handle_vector_irq_entry);
-		rv_detach_trace_probe("nrp", call_function_entry, handle_vector_irq_entry);
-		rv_detach_trace_probe("nrp", call_function_single_entry, handle_vector_irq_entry);
-	}
+#ifdef CONFIG_IRQ_WORK
+	rv_detach_trace_probe("nrp", irq_work_entry, handle_vector_irq_entry);
+#endif
+#ifdef CONFIG_SMP
+	rv_detach_trace_probe("nrp", reschedule_entry, handle_vector_irq_entry);
+	rv_detach_trace_probe("nrp", call_function_entry, handle_vector_irq_entry);
+	rv_detach_trace_probe("nrp", call_function_single_entry, handle_vector_irq_entry);
+#endif
 }
 
 #else
diff --git a/kernel/trace/rv/monitors/sts/sts.c b/kernel/trace/rv/monitors/sts/sts.c
index 2a044cf..b5ff582 100644
--- a/kernel/trace/rv/monitors/sts/sts.c
+++ b/kernel/trace/rv/monitors/sts/sts.c
@@ -30,25 +30,27 @@ static void handle_vector_irq_entry(void *data, int vector)
 static void attach_vector_irq(void)
 {
 	rv_attach_trace_probe("sts", local_timer_entry, handle_vector_irq_entry);
-	if (IS_ENABLED(CONFIG_IRQ_WORK))
-		rv_attach_trace_probe("sts", irq_work_entry, handle_vector_irq_entry);
-	if (IS_ENABLED(CONFIG_SMP)) {
-		rv_attach_trace_probe("sts", reschedule_entry, handle_vector_irq_entry);
-		rv_attach_trace_probe("sts", call_function_entry, handle_vector_irq_entry);
-		rv_attach_trace_probe("sts", call_function_single_entry, handle_vector_irq_entry);
-	}
+#ifdef CONFIG_IRQ_WORK
+	rv_attach_trace_probe("sts", irq_work_entry, handle_vector_irq_entry);
+#endif
+#ifdef CONFIG_SMP
+	rv_attach_trace_probe("sts", reschedule_entry, handle_vector_irq_entry);
+	rv_attach_trace_probe("sts", call_function_entry, handle_vector_irq_entry);
+	rv_attach_trace_probe("sts", call_function_single_entry, handle_vector_irq_entry);
+#endif
 }
 
 static void detach_vector_irq(void)
 {
 	rv_detach_trace_probe("sts", local_timer_entry, handle_vector_irq_entry);
-	if (IS_ENABLED(CONFIG_IRQ_WORK))
-		rv_detach_trace_probe("sts", irq_work_entry, handle_vector_irq_entry);
-	if (IS_ENABLED(CONFIG_SMP)) {
-		rv_detach_trace_probe("sts", reschedule_entry, handle_vector_irq_entry);
-		rv_detach_trace_probe("sts", call_function_entry, handle_vector_irq_entry);
-		rv_detach_trace_probe("sts", call_function_single_entry, handle_vector_irq_entry);
-	}
+#ifdef CONFIG_IRQ_WORK
+	rv_detach_trace_probe("sts", irq_work_entry, handle_vector_irq_entry);
+#endif
+#ifdef CONFIG_SMP
+	rv_detach_trace_probe("sts", reschedule_entry, handle_vector_irq_entry);
+	rv_detach_trace_probe("sts", call_function_entry, handle_vector_irq_entry);
+	rv_detach_trace_probe("sts", call_function_single_entry, handle_vector_irq_entry);
+#endif
 }
 
 #else
-- 
2.39.5 (Apple Git-154)

