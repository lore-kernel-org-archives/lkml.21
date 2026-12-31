Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714687;
	b=NUMasLoPXPqBdDY4qjT9CQmbcnVQeAwMzjcpnnTPOdbttMHiDv3Hps8oqQFqw1odtG3h
	 /ZO9AJ/xpMThgpNLUeB4RRa14AgRIwh/59k2CoWhkCwEBCZZWUN97MYQaO4xL1a39AG/+
	 YJbG6/8pf9iyYJaYDSVa3fjoYwC3qxAlMbXiCKVJ23khsVvjkZULxyIz3oSjyA63G5zLp
	 cds8+MCSvf8clbN5JtA3bUy7CCiyHTJd9dcn41Hpkr0/nB7HjmJue6okI4QQvkLcgLcR1
	 5oJfzQV9PISGdVvL1QIbC8pmvqta1C4ARSM5nQLC9nxMgmQr+ovvqgeoXJ3oplypTgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hT2BK0u+H1svmwzjcIyjQrJWzNeQOksxHsLMYe3TmA8=;
	b=WvAIJPGHaPjwQc3FXMyF1hPGTE6pkNlDA/qLb7hDij8EVFsRsI+2xEsylSvMp2Gab9Bg
	 yJP7A0lZ65yFNqos8v5M7Z1YpVd6dBCHXe7AbCDNvhc6JEXnFZ249L5dc8/eSDXVGsRn+
	 SSJymrHk0zpXCUVOtxQszsasEWLQany+zj+NeKmHapYPywa3MjVT4+fZMghL53S7Uxh+x
	 AIICLmpwN5iipwa1c5jdQBhNyaX0UMf95+/IK9WYewmqoRXS9bB4K3ABo6IWcwYjj/PUl
	 L9GkChs9qd47Kd10JyxW4kMVDmu/LDtlymp/zELEw9q2oQHTcEBh2lgtCdmzvCaFesQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=RGxnT+4P;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D8E606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D8E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=RGxnT+4P
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr8-00FZ7s-Fq; Thu, 31 Dec 2026 11:58:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From;
	bh=hT2BK0u+H1svmwzjcIyjQrJWzNeQOksxHsLMYe3TmA8=; b=RGxnT+4P1jDn2xkWiAXYwshz/O
	I6kFoLpZy5bjPxgvU5UCUROF0GWkGzPdSAKz0U/qBY3BfZRpAiyNq5dY42a7ZZrrVb9Olmaf/IhKB
	QlZiAG/hcyn3V4IbQ9TTGG17siQHpHR6P/V4p1+UOUbwZY4+I7kqdk4eIjzaLSQgxdtDHvaW2Ni2p
	AvCmiVaUnv/TpzdfA4rNs9iCZ7hL1fi6xNfM0sMsF1Kp0hGPkjAjsOY3+RaJSzhV5u1xE0V4JqMsP
	GScTj1OvuDuX4wTwDnC7pKf2C8h0Uzf6vEWudWknAnlisBDloRaqfa/MX2Zy1UraLv3ZvCAdgrMes
	TujcWJ3Q==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqy-0007Ft-2O; Thu, 31 Dec 2026 11:57:52 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDqr-00AKxS-I3;
	Thu, 31 Dec 2026 11:57:45 +0100
From: David Laight <david.laight.linux@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Chuck Lever <chuck.lever@oracle.com>,
	Daniel Thompson <danielt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jason Wessel <jason.wessel@windriver.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Puranjay Mohan <puranjay@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Yury Norov <ynorov@nvidia.com>
Cc: David Laight <david.laight.linux@gmail.com>
Subject: [PATCH next 10/11] trace: Explicitly include trace_print.h in the benchmarks
Date: Thu, 31 Dec 2026 10:57:24 +0000
Message-Id: <20261231105725.293069-11-david.laight.linux@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261231105725.293069-1-david.laight.linux@gmail.com>
References: <20261231105725.293069-1-david.laight.linux@gmail.com>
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

Currently they rely on it being included by kernel.h

Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 kernel/trace/ring_buffer_benchmark.c | 1 +
 kernel/trace/trace_benchmark.c       | 1 +
 2 files changed, 2 insertions(+)

diff --git a/kernel/trace/ring_buffer_benchmark.c b/kernel/trace/ring_buffer_benchmark.c
index c3d34c0e64e2..a72edb998213 100644
--- a/kernel/trace/ring_buffer_benchmark.c
+++ b/kernel/trace/ring_buffer_benchmark.c
@@ -7,6 +7,7 @@
 #include <linux/ring_buffer.h>
 #include <linux/completion.h>
 #include <linux/kthread.h>
+#include <linux/trace_printk.h>
 #include <uapi/linux/sched/types.h>
 #include <linux/module.h>
 #include <linux/ktime.h>
diff --git a/kernel/trace/trace_benchmark.c b/kernel/trace/trace_benchmark.c
index e19c32f2a938..740b49c493db 100644
--- a/kernel/trace/trace_benchmark.c
+++ b/kernel/trace/trace_benchmark.c
@@ -3,6 +3,7 @@
 #include <linux/module.h>
 #include <linux/kthread.h>
 #include <linux/trace_clock.h>
+#include <linux/trace_printk.h>
 
 #define CREATE_TRACE_POINTS
 #include "trace_benchmark.h"
-- 
2.39.5

