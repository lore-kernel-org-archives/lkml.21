Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358619;
	b=at5gE0LFFRl5n3LsbGvUKAnr84hhDPlukujLvCK+2Onsn4wOH0sd2MkI9PBScmgL0hGl
	 qjyE6d4S+iEILIcHzySV8YBS/VgcGaVdk338R14CqTSsXKzpiXcrZ5F3Nbh32xxZ7couG
	 sTzPMnSEy7t7yYpue8HuZIpvGFJF/FO4Dg1GhpRUi9z4wDT/fBa/18OkG6fUyQmlnuXsa
	 GIst7dst3M0kW2a3PC7gGW0AcyREN7oHAQSuWins9LZ9EDyaAzT2cUbjqzwbykYi1258X
	 mCKySsHA1DCoC55p1yoqdClWLuu3gjI6GoyW+U+AoJx6R7d0bmtIeU33QOYuJ7K8Jzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358619;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=43MTO39MaMduPPcsTLqq8jlQswSwL4tXl0AMZ+p9H/4=;
	b=MZyW/Lk1GeM9bBjg2xJkl+UxCBqflOLozU4m8j5+YoSMU7hzUko6wLxF/uawwdh7jPzn
	 /Y7qH6FwS+Pno+SlxiXg13AQ/cEfGyz3KTYaqFoRStrjI/Ss8D1y4fkXGNzEwZ/+Ykqiq
	 J3WlIXGwuolbx0tgxa4lo/jWZt/JM/wk45GTc9e6fzkAhd1UPe5cjWPIxxItIE6LNlOaJ
	 y54HYb/yAawkSy53/R6lh+x4UmMKwTrDin6ja1SaOYd/uKqre6ai53Huv1LZvJ8WEGxCS
	 yxOq35LooiCUXbfHUOWBwL9ikbtJDCdhoY785bjeKRSiPbIB7FXtlVdL0W/CYIhrTkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AIEK2jiX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C0E606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AIEK2jiX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797358618;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=43MTO39MaMduPPcsTLqq8jlQswSwL4tXl0AMZ+p9H/4=;
	b=AIEK2jiX3eBsC48HTpioPHKMyg7usQubtNozugSXF2/j1Ngb/nP6EM7lcflgM8hlGpcIv4
	S7E6vpa6R2Mr4zkyeOw9+jTx6k3e0CGEwGPWz1/WHW6lppgIBaATSYnpjcvDBGW+8aFVZQ
	9cx5IDF8uGomFIDhqSuvvmxrjGOo+QU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-601--TPfGz_kMBOy5XIejMSpSQ-1; Tue,
 15 Dec 2026 18:16:55 +0000
X-MC-Unique: -TPfGz_kMBOy5XIejMSpSQ-1
X-Mimecast-MFC-AGG-ID: -TPfGz_kMBOy5XIejMSpSQ_1797358614
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1903B1956080;
	Tue, 15 Dec 2026 18:16:54 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DBE931800286;
	Tue, 15 Dec 2026 18:16:51 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2] tracing: Remove __ASSEMBLY__ check from the trace_printk.h header
Date: Tue, 15 Dec 2026 19:16:49 +0100
Message-ID: <20261215181650.753615-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

There are currently some efforts going on to standardize on the
__ASSEMBLER__ macro instead of __ASSEMBLY__, thus the __ASSEMBLY__
in trace_printk.h needs to change. Considering that there no
compelling reason for assembler code to include this header anymore
now that it has been separated from kernel.h, let's simply drop
the check for this macro here.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 Link to previous discussion:
 https://lore.kernel.org/lkml/20261215093725.529da460@gandalf.local.home/

 include/linux/trace_printk.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/trace_printk.h b/include/linux/trace_printk.h
index 74ce4f8995c49..5eaee9c77803a 100644
--- a/include/linux/trace_printk.h
+++ b/include/linux/trace_printk.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 #ifndef _LINUX_TRACE_PRINTK_H
 #define _LINUX_TRACE_PRINTK_H
-#if !defined(__ASSEMBLY__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO)
+#if !defined(__GENKSYMS__) && !defined(BUILD_VDSO)
 
 #include <linux/instruction_pointer.h>
 #include <linux/stddef.h>
@@ -148,5 +148,5 @@ ftrace_vprintk(const char *fmt, va_list ap)
 	return 0;
 }
 #endif /* CONFIG_TRACING */
-#endif /* !defined(__ASSEMBLY__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO) */
+#endif /* !defined(__GENKSYMS__) && !defined(BUILD_VDSO) */
 #endif
-- 
2.56.1

