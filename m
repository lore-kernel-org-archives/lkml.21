Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686204;
	b=M5gUApXy9TgCfELgR71uaVBM9TLpU0qUQnNtH+Tnz2FPeJncCITaIxS8xlgq36yiBV3s
	 0gL5W2k2nOnRt9KKHatOoAXW0kxSgJHljo+9gLr8v+1cqBP4NyfqLD6zEWZ6/Degqp4yK
	 +gJCPeBt9JZXQkfEvKKg10SXpWBQ8/h9YI43DxOQmklrIqURcLk4CM7GRgCHsm1J3mFWp
	 5S87lJojSFIkMi60HTGt4Qbi3XK9lC/UV1EOFY41GHv3zwdc20vFRmVhTEJabDbhbDs2A
	 PSE2gG1jsJltalZtImCDVnXdPHBmNDX6PgKIQWpTvFKKmTaY2EiLMc30nLehiqg1ybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fAPX0A8UZyu/vJI9jV1z9bJVpBd/DleRPvnOFxR1MEM=;
	b=SdUVYpT48V6NS+kFXbhvIZs3+ssrVc6Fnl9bf4xpLbZUnyKauNMU+U4IAPw7b/ZOvwfn
	 ELWVJ093QmIv2zWeko9ejLvBpc8Psqs1kGBJld1PAqziuI4hNGRNtA2m22oJhY5GG7mKR
	 +wOdkTCZIgFB4I5uvFnjaI/KWq69ZJjiBK1rskWbRabohZxC50I1XTb6SbI6UAou6S3O/
	 dfmaUcWGL7FQ0AMOrNgeatEyH5k3DJ5JXOz8mMpqrrbfqE6HWnv1SOMmsexksV/uwNIK+
	 PKuavfWlh377mtmeH+ocuNtS7TpQPm3Zc83ux+tmjRfqGg3z7lLXnvxTyYQkrg5Zqww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEr9HSQw;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF019606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF019606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEr9HSQw
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso3317556a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686203; x=1799291003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fAPX0A8UZyu/vJI9jV1z9bJVpBd/DleRPvnOFxR1MEM=;
        b=KEr9HSQwG0HJrBZX/i8YoUkEDewzZev4H5F640tnx+37CTkCtC9Eupa82v2UaBKH4e
         sw73v3Bv4QNdj9obEAOOnsN4C0SW3IjobQG7kLZuzERnh25TPIU2F2RQ33l5VE2xlq88
         oi/6cC0w7SiYzdCLfqnbkWOT8JP+e0b5PzGyRgepB9jB2yjZ/Ar87Le3FHZ4bYSxXzHk
         D9BAM+NcngDKubsBHXxTUAdTMAxX1G2zyIYt4iaiZ5W9sIGG106D4lcPtfB3JP0QkVv/
         DQmUNWMTqhyYr0EQW/+N2DkpMBNHvvyjQxRh/58RXh4qWbdRABPfzEAB/O92B3/18D4e
         IgUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686203; x=1799291003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAPX0A8UZyu/vJI9jV1z9bJVpBd/DleRPvnOFxR1MEM=;
        b=znbQUeHRwlUo5NijBVv0CU1TGOrlmVJeeqaamXn7wRzbUaZO1BT2/Uyt9JvZ2daqmv
         FQjWq98RrFFFW9y8OyQAFOuczx6yX/T6tYe4MNkaMdr6EcdaIHircaUTV7CakrDbagOM
         pDs3j4JHcMI6KEjqKuz8Hs+H1mF+uwjeLqVil9wctLtqAgURXvHg1Xtl8GfLrxWL3Y3o
         s7to5hN86KScPo9PhaR9ik3a2GVdbfnaC8XG7W/97Ll8LdbbUeWE4KJdm6JMHWGOkY0e
         Rwoh6Fr8R5/x6mheA46jWXJJ6EhJipBdSZV+QYtCujG2MBWk1gk4Inlx7MDNpK0/1NuN
         jzOg==
X-Forwarded-Encrypted: i=1; AL+hErH22uQuXr5M9Y9iJYkdpP7lE6MSleNPayd+R3sNFTy1SdWBb723ELKwFC1GTcpfwdyPTb3kq/qlT50r3MI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKKev5HH3xdrxDPoEpztmGo3LmmO7A3xu1D/I54+yhSayp+vQh
	wm+CjgPjg0olCP0JpXbn2zPE4yetMFBL/zT1oNyfSwm3XJDxN4Q4Vcz0bEWAKfQF12Y=
X-Gm-Gg: AZFdTZeWC2qH30lf4NuYNOxdrIrnFCNEFk+E1aaRBuJeMbgNaBs1HT4/5z4/2sfByIg
	kXN8TMGVK8uXFTPw7HImv++ilU+GKAqNh/PFDqUSJ/FSHT/SmCCdH++a45uoE0B7uXCTzjyJTPw
	OmGmEM/OoDfnR/C++uCRjT3eBJ9J/+bPfe+MVhXJq6lshoq3wXAtyhDO9Y0NB04sjhqfHUVZ29z
	mnaCp0bHF7RqxauXjXVwsAzQKgtnOm2+ut1f+r9BsReYF4HzYKH6LngRFsH0FfTlkLVWunKzXOS
	kEzlpxce01U6VSZzeucFwIlPDYoacYrELj0AWIg6sk9BMrI40quJVSCtf2bt+Hvw2jQ2DoXQJkS
	fF481yTsizWMqBRzQMpK9PrM7DmbzcFGXQ0scxTbPgsFD8RKMp5ZBMViC2XZ3sEWdkQdD3VvTYO
	MpafbLHVgjYv7PefmjSRvuNSuthCvmZy13P6P272wN/TWFtbx4wa7htlJF4G5l3gdNpFkrnTvll
	AWv+O6qHnX7gypc2Deud/z5qSBBiK60EVzjBh55vBAGc9Qk7OSqy33XAa4GBlUUi4xnACoiEhYX
	wzu68zeyvzy7jfPY1IiR9eEjsZb2RjqLMG7byEr6ZCZj0Jc0YPrS5FbCrio+Oj28hXjycIrGwYJ
	RqtNam9teiw==
X-Received: by 2002:a05:6a21:8a87:b0:428:329a:5bd0 with SMTP id adf61e73a8af0-430dabefd61mr24921887637.1.1798686202809;
        Wed, 30 Dec 2026 19:03:22 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a091b852sm4847823a12.1.2026.12.30.19.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:03:22 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/boot: Allow disabling events in the bootconfig events list
Date: Thu, 31 Dec 2026 03:03:16 +0000
Message-ID: <20261231030316.481940-1-xqjun0315@gmail.com>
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

Tracing a subsystem except for one noisy event currently requires
listing the events to enable individually. For example, writing
"sched:*" followed by "!sched:sched_switch" to set_event works, but
using the same entries in ftrace.events leaves sched_switch enabled.

This also makes boot-time tracing behave differently from replaying
the same bootconfig with bconf2ftrace.sh, which appends each entry
to set_event.

Handle a leading ! as set_event does and pass the remaining selector
and the requested state to ftrace_set_clr_event(). Process entries in
order so a later entry can re-enable a previously disabled event.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with lockdep enabled, using:

  ftrace.instance.demo.events = "initcall:*", "!initcall:initcall_start"

The demo instance recorded no initcall_start events and retained all
231 initcall_finish events. A control instance tracing initcall:*
recorded 230 starts and 231 finishes. Also verified re-enabling an
event later in the list and cancelling a pending :mod: entry before
loading trace-events-sample.ko.

 Documentation/trace/boottime-trace.rst | 6 +++++-
 kernel/trace/trace_boot.c              | 7 +++++--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/Documentation/trace/boottime-trace.rst b/Documentation/trace/boottime-trace.rst
index b366559bb1..939263b424 100644
--- a/Documentation/trace/boottime-trace.rst
+++ b/Documentation/trace/boottime-trace.rst
@@ -79,7 +79,11 @@ ftrace.[instance.INSTANCE.]cpumask = CPUMASK
    Set CPUMASK as trace cpu-mask.
 
 ftrace.[instance.INSTANCE.]events = EVENT[, EVENT2[...]]
-   Enable given events on boot. You can use a wild card in EVENT.
+   Process events in order, using the same syntax as ``set_event``.
+   Prefix an event with ``!`` to disable it. For example, to enable all
+   scheduler events except ``sched_switch``::
+
+      ftrace.events = "sched:*", "!sched:sched_switch"
 
 ftrace.[instance.INSTANCE.]tracer = TRACER
    Set TRACER to current tracer on boot. (e.g. function)
diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..7578e22da8 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -89,13 +89,16 @@ trace_boot_enable_events(struct trace_array *tr, struct xbc_node *node)
 	const char *p;
 
 	xbc_node_for_each_array_value(node, "events", anode, p) {
+		bool enable = *p != '!';
+
 		if (strscpy(buf, p, ARRAY_SIZE(buf)) < 0) {
 			pr_err("String is too long: %s\n", p);
 			continue;
 		}
 
-		if (ftrace_set_clr_event(tr, buf, 1, false) < 0)
-			pr_err("Failed to enable event: %s\n", p);
+		if (ftrace_set_clr_event(tr, buf + !enable, enable, false) < 0)
+			pr_err("Failed to %s event: %s\n",
+			       enable ? "enable" : "disable", p);
 	}
 }
 
