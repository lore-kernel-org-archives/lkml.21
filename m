Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714687;
	b=GxAzHah8pf+WcTTM3uF/kIbS6QCNjfNp9AVxxywvXxJ+AWciTdqBhTvZnPq+qsrggdrM
	 UX81XjkPtA3sfG3qVxXtUF5S9/BnDcVEqCk41Mwe8PpMdzZwQBePbnAuweztXJzgJ7dsY
	 sGj8tQnj8nYzl+Fc5jcADfDvsjDlNUHrBwcusdlQDeuKTX2ThrJyAQuHDpdeKicVD/kYo
	 YCu6vbaz9OSaG/jN0iCu6lR7Zt+aTCdSyaPEzA/vkjXVemT3j96iec9ILQprMAVEfEml+
	 rM8ufqp8HVI6iikdFIJ4JTfj8/puJVbXnnH4fDKHxK6pHCVN+9KEkI/lU5vc0r0WZAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4jygwR1Jv95TPY/bKMlScGsv32+RRvxz6CNw97URcvk=;
	b=kJEOrGy0rRujcISJF0XqamfF/+Vug7ZuSnFPIR6liPu2YuSRdC2VG/hSVru7qSzq+jJM
	 6/4e1iei1sq0wgYGSPeJvOe0GNMCyjtgI4PqBrKepI9IqBD/MiQsoVPWljqN0AAJMeuY0
	 egTOfhFkKEUHkLfE/SAqYkOFCFxCFjrs9wOqwhWVCzBynpVIrFu0qTpIlVoMQTv8EUCnA
	 xuk2y/I2Rq2AIFu/taOnbLPextU9yibOdWEDaKN6OQYrCvdTj2K1kfSR/jgtkeno60n+g
	 fhMVa0I/wBZfNKyE51K7V5pQzHsxGh5LyT9of8UDEOiyTU2hwMQyTszLCju7QUtuXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=MjUI5aq2;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BA7606A686
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BA7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=MjUI5aq2
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr9-00EeKn-EX; Thu, 31 Dec 2026 11:58:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From;
	bh=4jygwR1Jv95TPY/bKMlScGsv32+RRvxz6CNw97URcvk=; b=MjUI5aq2r99Oi6lnN/2wnheiQF
	p/2oDQ/YLpZpFT6gwHgpqIlitaXc464ytWB2atUuEGO6Qk+R4QtZrL4l8WOjJwL85QBmFSua3Jg6b
	6GBYAESenZpqfOqAcj+EIlEKFNXQfyPxSY/USeZ0tgu8LqUy+e1l1X0QsmVXUtUnN5a+nlC+xqrKv
	f206+HngubdVx9qWNalMkzL1N+oZkMis7DevZ9U6OmsSsy/OMORpuYZRxjNjqNx4IkqSLIWoac48W
	WN2ZUd9KrnlXascdivr70AuRDWUleA5cAxHCyD3/I9KZXZ8oq96g9OYPl3IlYmkiIXB4Yo7rzxJjX
	GEFrY54Q==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqx-0000PD-Rz; Thu, 31 Dec 2026 11:57:52 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDqm-00AKxS-9z;
	Thu, 31 Dec 2026 11:57:40 +0100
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
Subject: [PATCH next 02/11] tty: Include correct header for ftrace_dump()
Date: Thu, 31 Dec 2026 10:57:16 +0000
Message-Id: <20261231105725.293069-3-david.laight.linux@gmail.com>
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

ftrace_dump() was moved from ftrace.h to trace_printk.h a long time ago.

Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 drivers/tty/sysrq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
index f4571d05b496..a66da415513e 100644
--- a/drivers/tty/sysrq.c
+++ b/drivers/tty/sysrq.c
@@ -324,7 +324,7 @@ static const struct sysrq_key_op sysrq_showstate_blocked_op = {
 };
 
 #ifdef CONFIG_TRACING
-#include <linux/ftrace.h>
+#include <linux/trace_printk.h>
 
 static void sysrq_ftrace_dump(u8 key)
 {
-- 
2.39.5

