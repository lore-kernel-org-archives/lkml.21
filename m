Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678906;
	b=nq5R2N3EmwJOWjHqXlxNH3EQQM4uqHtbDPYpKGIUPjGVIab1xbemPao6VSq3VYBW0wwe
	 /KcAxARM08Av0CwCJTQEfpEJSZlxRmNRsP700xJ5oxSpvQOSZWDvoalEdHzkSca3FfP+e
	 y+oRkk669TC87A0ksQwCFXMeF2L09V78iDRbsEDcJCHtTNDFBMVOvMV049TH4ZUaeV09p
	 L8iDCuPIsEaZD1X0AyArEWcm59MbYGmDZeFY5TI8CzLsPx9qWBYMNHQiXaAM76F9bTD6I
	 2LvCdkBijxz6fi4uhMJ2v+tR30O/Vs/mow9sF/kWdsxCE52c1Am/c8U1wCiRZetYBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
	b=GytlT2htECjWHTy7Do2E0m352Dg7RWM1vdojHYmmpV4k/gYBLctC8RCpsAYUFLVUpk9w
	 lCyjGqx/1wZlIMLmJC6kpl4g3SJrcssLw+v4aDRLZu+O6L6Oo7G00ksHe2cPScqYpHXY4
	 ctjWqmTRPdl8CfA3sAGWOEC7epMSFUJYGlMiX10DULSHqi1LiWttv1FKnj8KctzW6uD6M
	 III+vPUvAI3wCGZdyCujRwkkde5oRnRu9V/mgQNT/py3DJft+Dwe8qjPO7OmlT5NW1O9U
	 46S+RD0SpuqtsW9XkxtFHIOJyvYXkOjHzUfO1OEL+P2y/irSDgpPBS9AKw1hlWWrmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="c768/6ZG";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8C5606A698
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D8C5606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c768/6ZG
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387568f8f14so3885390eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678905; x=1797283705; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=c768/6ZGtZirGhuqp5pw6YcfUxorMpkTnYiLbMw5XMsj+3IxNps+zKPzNxv+JdRky6
         7aJDQAVsA44O16/UIoFoIbB9UOD4PGZLWu3WTR/9MHU7+HfgQg3BSKaTBUAvJaA8S8j0
         fN0LDImUlx8fIHbopUdqiDMnFI3qxmUOjJoLRt9sq/ydy54XttbMI4PaVr49gLOHkkhf
         dMFP8HdQt/S1KlrB80V+kRRtqQx183JPe8THj1aDQRDq7arZzAvJswa937t0Zhh8Hv4e
         7vSsskq7b+a+P/iqh5NSD4/RvWt9/DFpoKXvbP0HRugwZEGt7NbVET2USep2Dzvw9zbS
         4H5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678905; x=1797283705;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=NPqu3XJa7GvhcMU+GrxnbWCNCfyq/PUPUdhJ0dHDhZunXGCmjwcBkjX+1mgJEsZpEw
         aIczY3ZQvkrcbt/AByCqvNTn7niRE1OpB3ydc0hvNg12egOmj86m4+1duEYzMVHM3qxJ
         OkxDGFJyB9ZNzXCtiTgYTiDkaZoug5UPhzESEFbZCjHPiPHXAw65KsSz6O9Ppc3fYNKs
         uFUVddohCuYrpsMXPHuHwrbwJVco9kB30cPM47H65RPWqYp/Jayhy8lVnC3/pRB6JDRz
         D6eoKTpzzse7+jaSevaenEvKpWtwNIp+FHISVlh17B4j/4rYX5t/8vl+e6quhZEalpMu
         5Pvg==
X-Gm-Message-State: AB4q+uHyN5PdL9wRgcwQZ4/V1HRBrqBw1tvqoiX5ZQ81SLWmG9Kdi9oV
	UO+sFViStWFTmysQwY1VR9J+qdT0ouTlnRNKWOZAmTXdvv0Rffp64Ykb9v5mm6WLg3LRaLO7Qrv
	JuvYhVGVeTQUEeSmRM2/SqFCaDD9rtuZs2iFUMI2Lc2tR/3ztweVXmxv6vwtghRXe0W/X4JVD71
	QR0eNphJzlzmLm3jANa9SU1P8L8FtTwv1lvqGQk0rDxDWfxEkhSg==
X-Received: from dyeq6.prod.google.com ([2002:a05:7300:42c6:b0:387:c8d:1ab6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:63ce:b0:386:1920:ea0c
 with SMTP id 5a478bee46e88-387521b3e38mr9923482eec.37.1796678904921; Mon, 07
 Dec 2026 13:28:24 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:08 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-2-irogers@google.com>
Subject: [RFC PATCH 1/9] tools headers: Add linux/kmsan-checks.h copy from the
 kernel sources
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Copy include/linux/kmsan-checks.h to tools/include/linux/kmsan-checks.h
so host tools in tools/ can compile kernel sources using
kmsan_unpoison_memory() without referencing ../../include/linux
directly, and register it in tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/kmsan-checks.h | 98 ++++++++++++++++++++++++++++++
 tools/perf/check-headers.sh        |  1 +
 2 files changed, 99 insertions(+)
 create mode 100644 tools/include/linux/kmsan-checks.h

diff --git a/tools/include/linux/kmsan-checks.h b/tools/include/linux/kmsan-checks.h
new file mode 100644
index 000000000000..e1082dc40abc
--- /dev/null
+++ b/tools/include/linux/kmsan-checks.h
@@ -0,0 +1,98 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * KMSAN checks to be used for one-off annotations in subsystems.
+ *
+ * Copyright (C) 2017-2022 Google LLC
+ * Author: Alexander Potapenko <glider@google.com>
+ *
+ */
+
+#ifndef _LINUX_KMSAN_CHECKS_H
+#define _LINUX_KMSAN_CHECKS_H
+
+#include <linux/types.h>
+
+#ifdef CONFIG_KMSAN
+
+/**
+ * kmsan_poison_memory() - Mark the memory range as uninitialized.
+ * @address: address to start with.
+ * @size:    size of buffer to poison.
+ * @flags:   GFP flags for allocations done by this function.
+ *
+ * Until other data is written to this range, KMSAN will treat it as
+ * uninitialized. Error reports for this memory will reference the call site of
+ * kmsan_poison_memory() as origin.
+ */
+void kmsan_poison_memory(const void *address, size_t size, gfp_t flags);
+
+/**
+ * kmsan_unpoison_memory() -  Mark the memory range as initialized.
+ * @address: address to start with.
+ * @size:    size of buffer to unpoison.
+ *
+ * Until other data is written to this range, KMSAN will treat it as
+ * initialized.
+ */
+void kmsan_unpoison_memory(const void *address, size_t size);
+
+/**
+ * kmsan_check_memory() - Check the memory range for being initialized.
+ * @address: address to start with.
+ * @size:    size of buffer to check.
+ *
+ * If any piece of the given range is marked as uninitialized, KMSAN will report
+ * an error.
+ */
+void kmsan_check_memory(const void *address, size_t size);
+
+/**
+ * kmsan_copy_to_user() - Notify KMSAN about a data transfer to userspace.
+ * @to:      destination address in the userspace.
+ * @from:    source address in the kernel.
+ * @to_copy: number of bytes to copy.
+ * @left:    number of bytes not copied.
+ *
+ * If this is a real userspace data transfer, KMSAN checks the bytes that were
+ * actually copied to ensure there was no information leak. If @to belongs to
+ * the kernel space (which is possible for compat syscalls), KMSAN just copies
+ * the metadata.
+ */
+void kmsan_copy_to_user(void __user *to, const void *from, size_t to_copy,
+			size_t left);
+
+/**
+ * kmsan_memmove() - Notify KMSAN about a data copy within kernel.
+ * @to:   destination address in the kernel.
+ * @from: source address in the kernel.
+ * @size: number of bytes to copy.
+ *
+ * Invoked after non-instrumented version (e.g. implemented using assembly
+ * code) of memmove()/memcpy() is called, in order to copy KMSAN's metadata.
+ */
+void kmsan_memmove(void *to, const void *from, size_t to_copy);
+
+#else
+
+static inline void kmsan_poison_memory(const void *address, size_t size,
+				       gfp_t flags)
+{
+}
+static inline void kmsan_unpoison_memory(const void *address, size_t size)
+{
+}
+static inline void kmsan_check_memory(const void *address, size_t size)
+{
+}
+static inline void kmsan_copy_to_user(void __user *to, const void *from,
+				      size_t to_copy, size_t left)
+{
+}
+
+static inline void kmsan_memmove(void *to, const void *from, size_t to_copy)
+{
+}
+
+#endif
+
+#endif /* _LINUX_KMSAN_CHECKS_H */
diff --git a/tools/perf/check-headers.sh b/tools/perf/check-headers.sh
index 531c0e0e84df..76fc6e20096c 100755
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@ -28,6 +28,7 @@ declare -a FILES=(
   "include/vdso/unaligned.h"
   "include/linux/gfp_types.h"
   "include/linux/hash.h"
+  "include/linux/kmsan-checks.h"
   "include/linux/list-sort.h"
   "include/uapi/linux/hw_breakpoint.h"
   "arch/x86/include/asm/cpufeatures.h"
-- 
2.56.1.987.g2ec0ab4260-goog

