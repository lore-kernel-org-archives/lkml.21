Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714687;
	b=DuyyECYrPFGZDqqxFK6/4FhK5BoU8y/dvIejIiKxpTpU5X2FU/Z+lBuwqFSeJdHsbZbi
	 xeFFH+dipWJrrNM1chnZWdY14/QbOF/tLy7bzi2p4SnBF5BxklpXCGOUEwJc04NJuMfFD
	 MZRM3Zk2MnEr2ueqoSpDbJsTe1fC6zn2G/pAIfhenp9M+4+dwEornRkFsUJp5kv2WDtPC
	 QoPve03fiUt+4u1qc1W1T9TWlFYrATnzbBMRnZnJPgqLJ2YWXNwmEAXHZERkw/N5/SqLD
	 qUknwyGWmQyuQn6KygZzlIAzF/Cij5MrVtE5n+0EiqeXwX5fb3Wrh7RcsdPrZi5leAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eieudZhYDLXlmr8OeYwONBBhAWEM/QMsN1bG+mXSiKk=;
	b=CxFWtzDl+mqbFgJiBzmo+JsIaUzpxX9aG9F1fCeaJ+OyPKMEAJ3fozCwDGQbc29ISpQK
	 mBzKU3u7UfNL/MnbdPvAl3XCT0KCqaiCcyAqqgpD3ZmWK81Zn4qm3VvMotZjL+/Jri1WX
	 H2olMMeRtX60mssB78QqYcMYHKNsWvWFWsShfYJnfydAeniZL1OQkHF70RguUg5n2iMup
	 Urv6gXyiLaTyubDGEvt4W6+ZZfwC9HyfKvsJQ4WSVIc1a0vaMUJYSCA1lTEIOIHe1uiZJ
	 Ws1qBtRkQidkTrlxKgwQo6hGWJBwP3RnZs/of4H9cXPtDkyMXw8VmjMXrlIQXZuIz5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=UKtJ8xSU;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C43606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=UKtJ8xSU
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr8-00FZ7y-PX; Thu, 31 Dec 2026 11:58:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From;
	bh=eieudZhYDLXlmr8OeYwONBBhAWEM/QMsN1bG+mXSiKk=; b=UKtJ8xSU9+luP9D9g4TS6tz7sS
	pAnrUDY/NepFrg+EPAdt0NRHsYULfSe7qWNEoNzcq5AAD1/u/ygHJIQc6NGzeQLaCWqQUSvrj/5R6
	lZDdkXz6YDAOoPOAsOTpyDcLrg2HcrEO+dRBuiRZ97UIJKqUKzXIc+MDhVwhJWmnyGttLvKGt2chu
	otFhMGktus2MVxPGmNHnzlhiMr1YMIh7cNEFlqBPBWvQI39TDWJvjnZ+MAZFuhLfImZJhWFQCM9U0
	UiWgvwA0If9luL9BYoao0v421MBBRlNlJAQDgW27ALyp1n1rO5zFexFBgRhaY7cOVuBTQ9yBQTETv
	vaAqjbvg==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqw-0007Fd-MB; Thu, 31 Dec 2026 11:57:50 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDqs-00AKxS-6J;
	Thu, 31 Dec 2026 11:57:46 +0100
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
Subject: [PATCH next 11/11] tracing: Remove trace_printk.h from kernel.h
Date: Thu, 31 Dec 2026 10:57:25 +0000
Message-Id: <20261231105725.293069-12-david.laight.linux@gmail.com>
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

Commit bec261fec6d4 moved the trace_printf and trace_on/off definitions
out of kernel.h into a separate header.
All the places that use these functions now explicitly include the
correct header - so remove it from kernel.h.
Only a relatively small number of files actually depend on the contents.

Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 include/linux/kernel.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/linux/kernel.h b/include/linux/kernel.h
index 4b11d1dc0a67..be890c00802a 100644
--- a/include/linux/kernel.h
+++ b/include/linux/kernel.h
@@ -31,7 +31,6 @@
 #include <linux/build_bug.h>
 #include <linux/sprintf.h>
 #include <linux/static_call_types.h>
-#include <linux/trace_printk.h>
 #include <linux/util_macros.h>
 #include <linux/wordpart.h>
 
-- 
2.39.5

