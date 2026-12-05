Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458817;
	b=SK16XC9PP5eioXF+8OZ24LZlKHPk3Klr5/HeWKnTxmYyPB4VcOTVizVgD+D3sPSN6cQy
	 kTWFbJoEZgWP43V9kHDQtT+AZs1cWPszxdRcrRNXqxBuGU3K0T+6PToTOzd2Kn6M1aixa
	 s3QSe981xz4UgNsc2/6MVEqcDQX1C1tjoGqhSJjda81A5LN5fyROvigoy2xnr6Z05aonh
	 9RiWIW9yc1V4yOOcdmn/xf7bRvplv97sRTDmfoDYBlxYC9ag81NAercCnhl4Xagp5PXvv
	 MO5fpF1VB/mh/MVIrv+sorUVDYGnUdPwj0x1cf9W4Io9e7c6ZoJxHiE/SDRN/TmroPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458817;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3BquiLrxTeCEZvxSti0zLkUMb+9CRSZN2aLNbUZdj+Q=;
	b=GPEhwUpoZ8IAxaCTrcWpix2bj/WoQISVKCcOvtAVYpCAQBe+tTZ84MBoVHhQGeppVccB
	 I2J3XVIpSum/0RJWMJlC6VwDhH0f+xajpO08hpTr4Q51nS6o++cx5+WsnzRdn8F3P1zIE
	 eNi9r+6ZtFVgH7+bE2/P0x2GVQaqOQvoj36DolJVy3Lg52/OEP46D7+84GNqe2NaYHX9w
	 C4VZupL62GGQ8rwn7vhI7A/LiwId6TuBnf8qGy9k3AHxMnVrkOdMvYT/kmb2ukIoiy2sR
	 3oftSA2RUoDqkky2htaub5hgN/xlkqH26AnAUHlVBupoyGnqJ4VcI/3LDrW3P1NQk/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=dwGMW4l9;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=GGEx769I;
	arc=none smtp.remote-ip=125.209.209.76
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B97B606A332
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B97B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=dwGMW4l9;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=GGEx769I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796458809;
	bh=LhceG3vA2bmMoer7O0+OEzhLZ6wXKP9ZUtifLYfrHBQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dwGMW4l9Uf8J1ki/2us8n5eFLpjzmCgm20crz/XV2RAytrS1aqiAVfBGLKCMYplZ5
	 DXQ4ye0G5vIDg/LcPBYv4brCnLuktL/YAWg7oG/kj78f2WyphPORc2K6C+KV8ld6GP
	 GRKCvPus1BRsXxvPAoTjK1O7Ys7sU5bQHE7QsacXVBcdjcihZEQ795cMoLjhhodGmG
	 QWewU/jniv+cocMlS1Pn0Y1epxTi2OPNsxxHjF+9dxkRm/cVLHE2x9fvVzEPwlHTVb
	 Vqi3u6cfXjikMK9BAzHP8M80IXpdTg+mWD8z2Hze8u5toe+STNGSFExIbOD6m8Tm4b
	 jzdSfQQW7CphA==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id f+JkQ2+tTzCmwfFRBtZGKw
  for <linux-kernel@vger.kernel.org>;
  Sat, 05 Dec 2026 08:20:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796458809; bh=LhceG3vA2bmMoer7O0+OEzhLZ6wXKP9ZUtifLYfrHBQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=GGEx769ImBBsJknaXEWd8x8SFBl6JB9VFOXDVrpQbD2sdqtpl34wcGFdADfuVh/JV
	 AH2pz3W/HWSVlmEl2AqTWClk7xlI/eLSFcCyvtIh+dWB5EKMUNKu3+nRrOuy59YNRk
	 giHo6w2H7pHFFjGhZO96Gw6ExDQEWQD2qcek/231wdP1O+zUWQbne7bCWLfhla7v2v
	 Xk49Q0Q99stXsxvzej7hYIXYWMESMQUyWI3ioywGomH0rJfLKFkKZWQ/8/H4ssbnXb
	 dFQrnepreEWZy6EEx1ilkDQ6noxGX22axTbXfCfaNk7O/iMtPskogaXGXHKozf4zGD
	 LWq2IyO47ehOA==
X-Session-ID: HL6JeqKLQQWTAm4V3gnA9g
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqnZFAMlFqJZ+Hm/KAtr+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id HL6JeqKLQQWTAm4V3gnA9g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 08:20:08 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Daniel Bristot de Oliveira <bristot@redhat.com>,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v4] tracing/osnoise: validate and safely print sample runtime
Date: Sat,  5 Dec 2026 17:20:08 +0900
Message-ID: <179637501340.1425433.1290377557373648463@skku.edu>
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

osnoise accepts a zero sample runtime.  run_osnoise() then records a
zero-duration sample, and trace_osnoise_print() divides by that runtime
while formatting the trace.

Reject a zero runtime and cap the period so its microsecond-to-nanosecond
conversion fits in ktime_t.  Use ktime_add_safe() when forming the
absolute sleep deadline because adding ktime_get() can still overflow at
the conversion limit.

Also drop any zero-duration sample that races with configuration and use
mul_u64_u64_div_u64() to scale the availability ratio without overflowing
its multiplication.  Only perform the subtraction and division when the
recorded runtime exceeds its noise, so a malformed or inconsistent sample
cannot underflow the numerator and trap in the division helper.

Fixes: bce29ac9ce0b ("trace: Add osnoise tracer")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v4:
- Compute availability only when runtime exceeds noise, so an underflowed
  numerator never reaches mul_u64_u64_div_u64(). This addresses the Sashiko
  AI review:
  https://lore.kernel.org/all/sashiko-outbox-249139@kernel.org/

v3: https://lore.kernel.org/all/179633331752.64245.15271121236897350387@skku.edu/
v2: https://lore.kernel.org/all/179632406628.3855633.16468487680690267787@skku.edu/
v1: https://lore.kernel.org/all/179620722295.2187910.14090340832228644346@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 kernel/trace/trace_osnoise.c | 13 ++++++++++---
 kernel/trace/trace_output.c  | 13 +++++++++----
 2 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace_osnoise.c b/kernel/trace/trace_osnoise.c
index fbba42286747..6eef4dc431e7 100644
--- a/kernel/trace/trace_osnoise.c
+++ b/kernel/trace/trace_osnoise.c
@@ -17,6 +17,7 @@
  */
 
 #include <linux/kthread.h>
+#include <linux/limits.h>
 #include <linux/tracefs.h>
 #include <linux/uaccess.h>
 #include <linux/cpumask.h>
@@ -1608,6 +1609,8 @@ static int run_osnoise(void)
 	s.runtime = time_to_us(total);
 	s.max_sample = time_to_us(max_noise);
 	s.hw_count = hw_count;
+	if (!s.runtime)
+		return 0;
 
 	/* Save interference stats info */
 	diff_osn_sample_stats(osn_var, &s);
@@ -1654,7 +1657,8 @@ static void osnoise_sleep(bool skip_period)
 		return;
 	}
 
-	wake_time = ktime_add_us(ktime_get(), interval);
+	wake_time = ktime_add_safe(ktime_get(),
+				   ns_to_ktime(interval * NSEC_PER_USEC));
 	__set_current_state(TASK_INTERRUPTIBLE);
 
 	while (schedule_hrtimeout(&wake_time, HRTIMER_MODE_ABS)) {
@@ -2648,11 +2652,14 @@ static int timerlat_fd_release(struct inode *inode, struct file *file)
 /*
  * osnoise/runtime_us: cannot be greater than the period.
  */
+static u64 osnoise_min_runtime = 1;
+static u64 osnoise_max_period = S64_MAX / NSEC_PER_USEC;
+
 static struct trace_min_max_param osnoise_runtime = {
 	.lock	= &interface_lock,
 	.val	= &osnoise_data.sample_runtime,
 	.max	= &osnoise_data.sample_period,
-	.min	= NULL,
+	.min	= &osnoise_min_runtime,
 };
 
 /*
@@ -2661,7 +2668,7 @@ static struct trace_min_max_param osnoise_runtime = {
 static struct trace_min_max_param osnoise_period = {
 	.lock	= &interface_lock,
 	.val	= &osnoise_data.sample_period,
-	.max	= NULL,
+	.max	= &osnoise_max_period,
 	.min	= &osnoise_data.sample_runtime,
 };
 
diff --git a/kernel/trace/trace_output.c b/kernel/trace/trace_output.c
index 0850b3ad5707..b337e038f8a6 100644
--- a/kernel/trace/trace_output.c
+++ b/kernel/trace/trace_output.c
@@ -10,6 +10,7 @@
 #include <linux/mutex.h>
 #include <linux/ftrace.h>
 #include <linux/kprobes.h>
+#include <linux/math64.h>
 #include <linux/sched/clock.h>
 #include <linux/sched/mm.h>
 #include <linux/idr.h>
@@ -1642,10 +1643,14 @@ trace_osnoise_print(struct trace_iterator *iter, int flags,
 	/*
 	 * compute the available % of cpu time.
 	 */
-	net_runtime = field->runtime - field->noise;
-	ratio = net_runtime * 10000000;
-	do_div(ratio, field->runtime);
-	ratio_dec = do_div(ratio, 100000);
+	ratio = 0;
+	ratio_dec = 0;
+	if (field->runtime > field->noise) {
+		net_runtime = field->runtime - field->noise;
+		ratio = mul_u64_u64_div_u64(net_runtime, 10000000,
+					    field->runtime);
+		ratio_dec = do_div(ratio, 100000);
+	}
 
 	trace_seq_printf(s, "%llu %10llu %3llu.%05llu %7llu",
 			 field->runtime,
