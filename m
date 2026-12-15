Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322617;
	b=SwbmUGrRpQPxp1jYaJbjTQ3qJYzflbRX/mkpBo/MaRVS2MKa32sWryLmPIhGvGKYeOnV
	 mQR7TzuMuRctLDvR6C5ubOsmoGrIKqn0pjOoCZwf1aYw/9AbpTQAktLM3KkXBkincOSre
	 Rb6X2acmwOxg2UojlwN25JR+AF9HWvyfx+SX93+2ddwlcMJDm7a37i1pNHV78VnfJyvmy
	 ZfKVqeNaj9oGlZcoH7x4L9s7lePTmyvgF6o7d2ADhzMt+ASssNCILDWigdMip1V0f0Ya2
	 wR+u+Uks1ut+xvZxeXYGcH4zAyyAF6HnfkhhqwJYMGxnL9DC9HBeg7d+gmje2Jnoh0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322617;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=7ivXbpmmT04mvBqB9Ove5x+J6nd6y4xo+1JE2bSV6Ik=;
	b=PBE/YD7D8+6V28uK12jHZmrSi0LdUls2VwvmbEKjNXKFP60oF+B0kr+dSO+gv71ebU9j
	 nrhbHIKgR6ABhu83OrRdYaSxVwjP7YhbTlvrFEspGiCHC9KoonyvX5H7Xlnac4LPoBYG+
	 yVvvip/Aj1+M0ISDfBtDoh+QmbFGBFzOEv4nweA5Nb0bPz3JsZfXyeWPUkrByySZyO2LP
	 s+gSw7MwzChngXrZ8LQX5Gov1LaMEWI0FNvgj/m7xCsbLZSRib/esE04iFjBe4KUWwc6Z
	 EbXHzrOGHrkJi+6sHoRuVPxjAfZJxYjqC28wAcxZBBe7lzQTlYu3N00quJLW7icAKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H+Zk8L9Q;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A02F606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A02F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H+Zk8L9Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797322615;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7ivXbpmmT04mvBqB9Ove5x+J6nd6y4xo+1JE2bSV6Ik=;
	b=H+Zk8L9QkmaAPrZITKwxu3XKCV4iVzE86ITu+kXr73zv6qWfeVS9cmNZPhog1zqO+SCyc8
	8Qo9X+nGw9Gs7Bn+eD17z+7Asq+hmt+aMWOMoqzxquXfyObHv0Nsx3HN7GEPgmZFJlA1eN
	m9/RJky1oWKQr22JlDoZWc3Tgszh1m8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-134-QM7WiH_7NC2FenfmV54fuw-1; Tue,
 15 Dec 2026 08:16:51 +0000
X-MC-Unique: QM7WiH_7NC2FenfmV54fuw-1
X-Mimecast-MFC-AGG-ID: QM7WiH_7NC2FenfmV54fuw_1797322610
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 77C2D180047F;
	Tue, 15 Dec 2026 08:16:49 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 336C41956086;
	Tue, 15 Dec 2026 08:16:46 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Yury Norov <yury.norov@gmail.com>
Subject: [PATCH] tracing: Replace __ASSEMBLY__ with __ASSEMBLER__ in the trace_printk.h header
Date: Tue, 15 Dec 2026 09:16:45 +0100
Message-ID: <20261215081645.84511-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

While the GCC and Clang compilers already define __ASSEMBLER__
automatically when compiling assembly code, __ASSEMBLY__ is a
macro that only gets defined by the Makefiles in the kernel.
This can be very confusing when switching between userspace
and kernelspace coding, or when dealing with uapi headers that
rather should use __ASSEMBLER__ instead. There are currently
some efforts going on to standardize on the __ASSEMBLER__ macro
that is provided by the compilers, thus let's use this macro
in the trace_printk.h header, too.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 This fixes the "tracing: Remove trace_printk.h from kernel.h" patch
 that is currently in linux-next. Feel free to squash it there if
 that's more convenient.
 Alternatively, I wonder whether the "!defined(__ASSEMBLY__)" could
 simply be completely dropped here ... there does not seem to be
 any compelling reason for assembly code to include this header now
 that it has been separated from kernel.h?

 include/linux/trace_printk.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/trace_printk.h b/include/linux/trace_printk.h
index 74ce4f8995c49..33b5a1ce1b510 100644
--- a/include/linux/trace_printk.h
+++ b/include/linux/trace_printk.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 #ifndef _LINUX_TRACE_PRINTK_H
 #define _LINUX_TRACE_PRINTK_H
-#if !defined(__ASSEMBLY__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO)
+#if !defined(__ASSEMBLER__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO)
 
 #include <linux/instruction_pointer.h>
 #include <linux/stddef.h>
@@ -148,5 +148,5 @@ ftrace_vprintk(const char *fmt, va_list ap)
 	return 0;
 }
 #endif /* CONFIG_TRACING */
-#endif /* !defined(__ASSEMBLY__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO) */
+#endif /* !defined(__ASSEMBLER__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO) */
 #endif
-- 
2.56.1

