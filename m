Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316287;
	b=ZNjeVB3Q4uF64hIoBVQzMWfL3+12EfkVbZFWCk//xab6esVE3WOtpCu6UARLggPyD1X6
	 Z/5UapdZol+H4uYVTY9DeXG3ZxskcTGFpp4lWwkziHzrRwyi2yiPgitZ8cnNkZeWn4ljV
	 +gFtWqoKM1BvnmvxQEWxXZAdJjjKDIkkzKUBbDj71DJ/B6jY1CdrTao6gENXl8g0hcpcM
	 TkFzBgKaaaHp41PLm257qag/9L5sH9agMjw7q54In4Aik6s13gZH4une9BA6RJrLfz+29
	 VIOL2W+wpt6GcfoIkDZPpSJoVnGSZHvezlKkZ7iDPirpGDRCsWgzI2xewMawtd6Lsew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316287;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vmFYmCqr2RbgVXIcSAYo7D2gUoztp4fnhzHJ70w04ak=;
	b=jiCVY/K2Rq9kpV4THns1w448WsyzJ6mOtJzR9VPnAGoZjev2vWfnfBLgQHVjELm3UdPI
	 KeqmxcLhdidJbebpyn2ffXzj4dVCX5jyszoGXaPbSGJINxOmGxahbI99aoGUJ2RarE4C5
	 nHek0P/3DIWW5t7DxYPRl54K0BiE2U7Q14EWuALYX0zwwYjjxgyEgZ9+zAjWLZie0Gser
	 GBOpGMOOGOWlPs+70erT/XxCPY9Ta6OBHAFLN9uCGQIyoA4dzZp+QGrWSnkKzohGq6jjB
	 7oGTk8p5bCH7LCkaDqvj0RkXmQP/e1YU7Q0AbfrjOkvj6cHReFeUBwKjkEMqPOc/X8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=jPZQHYya;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="l3B/Y958";
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBF0606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DBF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=jPZQHYya;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=l3B/Y958
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316278;
	bh=7XNpVo3N8EzKInAi8FlLvITxIBLKSHYxFSUd1OXu2DY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=jPZQHYya2Tr/U0oh1NX/W0U46zlTlO3WZWKO6P9PQqfXfkYB7WIheQxy9IDs9WOvA
	 0QZsrq8A9zUg8qJ7hq3hJbDtL7Ack2ue2cki/mAEwq5eRDBvUP+yshyAzW6rPvjpq9
	 r7qImg7j0b+OvtOZcH1kxqsK/hHPdiBi1GAHPQ5KM5Y+CgWidMHSaswnk3YPf4Ll2p
	 Mk0voa8k/c68k6Ncjd07ySJv08qlxkYPOQ6Ppu2l3cyjy3lrNO5qDLmBVyZyW0X/AQ
	 l43Yndp7xbY6oD536FuH/0zMKDW4klJw4HwHkyWWEPaSsWRDP/3+bokvsJ1OxIbsqh
	 8IQsigksNEGuA==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id zZOQkVibSbaFfHj9NHcfBQ
  for <linux-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:44:38 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316278; bh=7XNpVo3N8EzKInAi8FlLvITxIBLKSHYxFSUd1OXu2DY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=l3B/Y9581WIF4NFuI/b3AYQ/T4R3lDQabQlCfIfBBa7zqG233s7whNuuTWXhjLbAa
	 edkDhSTq7J/U5+oOwaiahYmiTbynOAKj7l9mIBV5GOwvFwDShsVQThrW6bdd3A/thT
	 eC1LOIGkEuDoEPHVq1iDu9fzuyCGgKKOzOd3eJiG4QjZ5l9AcFxR0Eez5gEw6geaPj
	 ldK4rKKsjAklLwGHjaJlS0G2RwqkGkbkCb6XiDZWN7lDpRBM74P2f5/sGnLV4e2WBm
	 QGNZ6i2yFNLkn8zsQSSMXcVnis/5YsIK6IKdjuH1QNojrWJKds75BLpQZxQF6jYk0l
	 cRoAvIic8naEA==
X-Session-ID: nA9rDiOGRF6CTOQ8LhQwog
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: I9n/KoMlFqJZ+Hm/Fq2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id nA9rDiOGRF6CTOQ8LhQwog
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:44:38 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Daniel Bristot de Oliveira <bristot@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing/osnoise: reject a zero sample runtime
Date: Fri,  4 Dec 2026 01:44:37 +0900
Message-ID: <179620722295.2187910.14090340832228644346@skku.edu>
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

The osnoise runtime parameter accepts zero, allowing the tracer to emit a
sample whose runtime is zero. Reading that sample from trace divides the
available CPU time by the zero runtime in trace_osnoise_print().

Set the runtime parameter minimum to one microsecond so every emitted
sample has a valid denominator.

Fixes: bce29ac9ce0b ("trace: Add osnoise tracer")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer mounts tracefs, writes zero to osnoise/runtime_us, enables
the osnoise tracer, and reads its trace. Access to tracefs requires root
in the initial namespace.

The decoded trace is:

  Oops: divide error: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:trace_osnoise_print (kernel/trace/trace_output.c:1601)
  Call Trace:
   print_trace_line (kernel/trace/trace.c:3090 kernel/trace/trace.c:3256)
   seq_read_iter (fs/seq_file.c:273)
   seq_read (fs/seq_file.c:163)
   vfs_read (fs/read_write.c:552)

The patch was tested on v7.4-rc5 and rebased onto tracing commit
175e5f3eddc6 ("tracing: Use test_bit() in event_enable_count_probe()").

 kernel/trace/trace_osnoise.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_osnoise.c b/kernel/trace/trace_osnoise.c
index fbba42286747..f0af4133a506 100644
--- a/kernel/trace/trace_osnoise.c
+++ b/kernel/trace/trace_osnoise.c
@@ -2648,11 +2648,13 @@ static int timerlat_fd_release(struct inode *inode, struct file *file)
 /*
  * osnoise/runtime_us: cannot be greater than the period.
  */
+static u64 osnoise_min_runtime = 1;
+
 static struct trace_min_max_param osnoise_runtime = {
 	.lock	= &interface_lock,
 	.val	= &osnoise_data.sample_runtime,
 	.max	= &osnoise_data.sample_period,
-	.min	= NULL,
+	.min	= &osnoise_min_runtime,
 };
 
 /*
-- 
2.43.0

