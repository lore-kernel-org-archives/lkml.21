Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291579;
	b=ZzAKHhAmhqk/pFypwMoz3TuuQMq/6JGI9uO3yBXvxUywwvq3KCS+mCdTkE3MS4SI+WK+
	 asq2I5A6I8HAS6LPkdj/h1IxKf+gUOOZDbwkpcelaF8MqyGpf7KTKz3q4EqJdjE7zh0a9
	 Ri13D+WIqYENZStGVGJiScKfDBD7NnTf1EUztZJech00lvBgFrXtBcQShW1BbaCPSWt7S
	 cuK1mCEi+EPyCxj/0onyxRUqXkKocbg/Lh/Tm2hadm8VQo438P6hi58UoPMYQS01g1Sdv
	 sHPKalYn8ut8M6b1MWFtyIUN5VvhPOASitW7YZNhgCzfkaaaNXBGWm+rtvHoIu4i/CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
	b=s9mEdyH5+o3DF75n0XgHGYAh4vXWEAC0jOfiOnh0f4q6RKKiLLROfx2zJ27fwBt2y27I
	 LCokeI9kaUehL/sVESUBRKhQH+sKzbjaL4QNwHWMaSLn8QiMqbblhOkGV5Bvafyvf81pr
	 8qJvbUTbJVbM/utXrW7THv0OUNGsdw9xyAvcj4aJbSjKwIkkt7FuL5omMm5OGXU4o47bc
	 LKf+TfKicQdbvYdlwK89q09bUfvFK+4KrrUZI+S9zDp12+zbKpHfKpK9Z2JL6h9Ho6Li4
	 NWb2LKuwBZBlb5CkMF4fjuYOq5U0ozgFPlHrJQNSn2SL1kdj7F/5Xtaw6P0DmD0R6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H2HYVMsZ;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297BF606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H2HYVMsZ
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8615cc92488so67456a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291578; x=1797896378; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=H2HYVMsZayM+OIcm0X93KDB24lVDi8lK99t2e4+U3czZBHBSYcPJuow/88SJvrMtXj
         z1BCKQzU3CrIvSjbkbzYFH6WKXGfokMsJm3mPDlnOx4hnzWoPAHotU1DL1nnajA74a6i
         ujmgjba7TVcEpnqJhQOa/AX39ZvfQl94dT1ilAxvowF5oLTvEhF/bdVt5te0XhP3G2hW
         ODiRqG4/5GGJ050v10K/RP4fl6Y0d5fXfiJLIfr02JJq6zAy942bjh+wSeBPLPd8qVCY
         xfOg3BtdA7SlUqtWsktBlH8YB0RoPNUuoCxW4B5mlC3o00yhXqNTYAs+vtbe3dEC3yCg
         WBYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291578; x=1797896378;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=vDKV1lOh9jLemKRcHF2Hiw6YNKFAOk4Wn8F1dtdjwGfJm2C4rvOgA0+8mcveH4mhWq
         pyruug2975NDdkG4dYj5r1fmtbaJ3lCrMe6AfXEdVlH8o1fUdlxf3RGum8KxwTCFe8n0
         WzFUxHKC/N0OI0aO+ZRC55G5wsGy89v8jYEQ6irmHJehPhIgmhUsSIPiEv+S5bmvVvFz
         7MahiCWo3bnfemuJnQBWTIl0Bz7DkTMMD27ZaJ4M3gyrBFu2izIVhQHZRXATAcKgvBYb
         BSyskaPwUbasrBbksps4JhEd9Nv2/TifeXT7doaQ/eeqRoCIX5PHbiHi/39EsUOxIKai
         Tysw==
X-Gm-Message-State: APuU4Z+cCOx020tJrNEJhBZyoJ0y213Gw3MYbu0KdBaxLS+8DgGxxtbw
	phu/3REd33WjBkMN8fCBGx1ZCZIqbOFHOhjep+WTmNIaQngdRIvCU6Je4apDRJvlekOFAdNjrXJ
	YPuk/ung+//IzLh6GOo4dgSuPj1a8unV1XYiACV6cuGBMEZbjmIUchtBzx7C9gJDUButVad8yD7
	8oBsUudpcK7v2pIc2SAAcXmXe9qt+vHTvyN5VYBsSqX0cUxc+gxw==
X-Received: from otbu10.prod.google.com ([2002:a05:6830:6dca:b0:864:8d6c:3c6c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2309:b0:862:acfe:9281
 with SMTP id 46e09a7af769-8657990d0d8mr459427a34.15.1797291577838; Mon, 14
 Dec 2026 15:39:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:19 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-2-irogers@google.com>
Subject: [RFC PATCH v2 01/11] tools headers: Add linux/kmsan-checks.h copy
 from the kernel sources
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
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

