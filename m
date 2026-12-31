Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714687;
	b=PDgYouS3qZCBRJXZFqviY6Z48FaOUnhD52zakDuDx6BUQLy4DvOlcWKy3OCq75Nxz/Cv
	 x35Kqo3vAICNU8rZJLGQaRBKV0+NGU4g6fq/YNXzb5n+jU9sPRnGD/pKlgAwxxFYftKaM
	 WFApQCk+e0BJGwZ8ARpmMq6QuY62cUNZ2LjicO8jCRbhpVt+OAZoekxggZyfjaoT3XjZ2
	 Mrtf7Fz/X+svU5PaVPXnyl2Oi3fmV0qP3WXaECuOPDHP/+M78yyCW0Eq6arqCIMEo/hbp
	 kjqpewjwttM/TvyIx52p3WbmOGvgEsD+CjlOEDFmvryrGTcRc8AyCfz1A0877fijqvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R7g4YGo8CSHq2kdtd0F1N7ql7yNVcDa73x6SnC+REsU=;
	b=gH2Phgx6wc6DmR4IHdVvuDv9T2Ce4VsINvN8jbBv2bs18Ka1XBcZk2wVvvxQ5PLqFvQO
	 M4GVIoEPWE3gUYPIT4zA9FUpxwjNg/6z3iZiQAbQHmTIHZxNkPCLLZzvB6jG4gi9yWn9y
	 JiP4pmnKtSuAEAYuUMeUPZXcvh0Z5FuxZ8qfipa5SP4/3t1yc6vckAw0UPMcar2dAFbrI
	 b1F2m2g+m8o97blzoqEvElhaY0O48zTPugdxSUsH9zGSE8zK3oPe9yzbuTWcQPmx+F1U9
	 vYU3w76G4PqRPerudkgV21w5vVa1H4MRPI0LxchQ+ByrxsHu/WwmJvtqxFCq5KFI9VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=EnpI27KT;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942B2606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942B2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=EnpI27KT
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr8-00FZ80-RN; Thu, 31 Dec 2026 11:58:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From;
	bh=R7g4YGo8CSHq2kdtd0F1N7ql7yNVcDa73x6SnC+REsU=; b=EnpI27KTa17MiKQ1kiE06XfjDr
	oBo3nzGwnmU5EK6I7uOUKn4Ld3eEmJRsmYygrJZm74TSED0JkNmrzfmmAGJ3g08tU6RDZwcARBug+
	rT+E90OI9r6s/u3/CbFWLWmQmfYAd74r+GxEtTvCS3n71giue7036EZOzq6pofEN6rIQ6YwG93i/C
	cLQOFID8Cow3oJ6QJ3xQI2Fz0Ac0L7LOeLSMbG8PSY9ytpwkUxIUZb+q7g0LXcKWLcs65BY6mCGu8
	asoYkDk8mVLvUQjDEePQutXn3I89+G9c+feLTOts1UJEL2t8lX0+fwgDIKa3N5Dc9/VRKVpFbXoGw
	oB3lGS9A==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqw-0007Fh-T2; Thu, 31 Dec 2026 11:57:51 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDqn-00AKxS-Io;
	Thu, 31 Dec 2026 11:57:41 +0100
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
Subject: [PATCH next 04/11] kgbd: Explicitly include linux/trace_printk.h
Date: Thu, 31 Dec 2026 10:57:18 +0000
Message-Id: <20261231105725.293069-5-david.laight.linux@gmail.com>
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

Currently the code relies on it being included by kernel.h

Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 kernel/debug/debug_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/debug/debug_core.c b/kernel/debug/debug_core.c
index 1c9bc705c32c..0fb7f740ca2e 100644
--- a/kernel/debug/debug_core.c
+++ b/kernel/debug/debug_core.c
@@ -53,6 +53,7 @@
 #include <linux/rcupdate.h>
 #include <linux/irq.h>
 #include <linux/security.h>
+#include <linux/trace_printk.h>
 
 #include <asm/cacheflush.h>
 #include <asm/byteorder.h>
-- 
2.39.5

