Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650697;
	b=ujfOyhXTvr0bykf7VN1b18yNhK7ffk/OUnkdzHiF4wNUs2Lg7+d8aVBveNIsbfMmSEom
	 HJ7Hb0Pobr2maxTL9S4Sr1uYHZbNqsja+7XQ4Vok/Hna6Z6Sv6PZv0YJDfK3b/aWLbAmc
	 mt2JKB76tWlEkg4XmBtmx2dlHGAD4OycinfZE8aDp6zTWxWXsYooJPnrUpHjQiXbY4pL1
	 YuoKjS/YKdmb38/VzONz0waoZRVBtrx9YZ7nbnC5QYyugJRYKFXzlxxn0NN7HkSAEHwXY
	 PvAM2paExzVBbRCAQlEAQTL7BgCjwmZwK33o89tToioEDUXEH4jaqw4GDa0NtBtbI4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hDI/1SGvxVF+1pl+pSrMZLlX/4iV4zdCzwTWTGUSXhQ=;
	b=KB2ShF8fU+1SrZV2Y0EU/MfLx2tamj6/Pg3RVx0FYpH9lOrKXUn3gXdCnoEl4KWSH029
	 jUBHpfZHi81UyyN7fSR0AIXTDUgJnGI0fnH6kVQW3OBoamOnfzMqskoqvGgrbiqn6e2bY
	 psOOuJkQu0//Lc9QhqpuzbEaixH5+ys5KHq9nG8+E5ApUrCWIRNAsOrnRmOhbpw7b3Sv8
	 pE+MoY0o8rScCw83d2sC80n9IHH+0ase0a83BiI+EdUtL+xZ5KnWtJC/+iQMLf0LLEsju
	 c5T4W07kCQG3bu+8Mi5A3Hw3z++NVPmBQDyrGJOqb0nKRayhoHy45qgDVLcKuxHWvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MYhdw6hj;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19638606A692
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19638606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MYhdw6hj
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so2833675f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650694; x=1797255494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hDI/1SGvxVF+1pl+pSrMZLlX/4iV4zdCzwTWTGUSXhQ=;
        b=MYhdw6hjGpQLp8JDIRAqm8PUmVS9+a1GYgnRyKoLLYihY7dyRuqXgxVSuSL1i9wWWW
         /uaYoUY3JGkQMZWboUxNV4LlIfxAaSJawUze0XGTfM0hecSPDg1LThQ+GojY6bOrac/e
         8czcBKzQear6sNWF7SMEir/129kggt3isll3/jMUmJbY8y19wtewOnSinPiUmG3TfgJ2
         deeM+VZ0PTZduVQW+LrpgiUn87JqZ+I9BzYbxx69RFf+uOYRU92yxrVViwoVZNZjdQbd
         v9FXiVKhmWNBVDN5JJQoZarRo6iAqZZDf7Rx8fa4nF8liMchb1r8QeUxUrOtVmhmCiI3
         N4yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650694; x=1797255494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hDI/1SGvxVF+1pl+pSrMZLlX/4iV4zdCzwTWTGUSXhQ=;
        b=1kAcg1HCWCbWcOt6OtQ7PVZ2tQV820akkWRdbCXGIibQyhEiueRgu8RtEo5zaxWvX2
         zbkRXFZ529+EOKc1DpZeNG0t1X4uqTLHLhs0Ks2G+bhqpV3ksGZDbnkbmDqktYTgG5Te
         LYZZEG9uPWVz8aX2JFJCMVsqnrKqhg2Mt8lndMRger5kTnXFD8TIhNjELTQcHLNZPA3c
         jgEKbbs1uSgRMfL45sD5E5SZ+hKwDCvnI077W+UXS7oQC4iiAt8oOb4B9PDAG1nMCbGa
         l9gzjMIC5goKxXOhctF7dPMz28l3DkiJWRd8FIk9jRJGeAEr6mGzDgodtLAub9CROpWb
         4UdA==
X-Forwarded-Encrypted: i=1; AL+hErEyyhQoLAN6H1foJ59ocjPK4vDOWziGuVMYvnWCQ9KAVwwQpRKH6eDY4UWh9sik37j80bqJ8LNmbhbpN0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhUXtfSsEnySP38S3uSL1LwM1kCAZQWhRZx/kqGRzNCwfsvyUd
	BJZNVMMKVd6hroEel9suum6Oj+wUXzU217pN6PSsouIjxccPNepPPzn5Bb5Q+Go95ro=
X-Gm-Gg: AZFdTZf31aIULDYLg/2GUkvMdTH3tjpOEj7jqGTMaWoj+3GLobkWKNkpWkS2NZv7uKZ
	ONiRa8DlH107fqsjeW+6U7RWuP3RCe7+3Zs2k/7YGLqX7Dph4jthMv1YvrfZEVWTWxUva5J7i2k
	32nWMote1BgpuM0UFBUwDMJdHlbnAwf+NjX2ma69jSfShMw94Ks2BBKARTagaoZ8JfvJu+KN2Sg
	FDMowcBjhIfE2Lgtxmn7RqZFyMPfQS4856PMKgqYrLbSOFWTqnnsM+sVXgub96OvDRZu9HrncGE
	hzcM17vdpo9vdLGhUUMwJgEKrfo3tEDgnXtW5IeiuYO9ZgW2nRgCdbAfK8GlNRRWRVT25Nt6Hoh
	wII95AcOnwOOiZthCp9zKBd73f+XhnH1WUo1NTfr/08OzyKP2sumRJ6iVGDadswDvwpDNu6NL20
	EnlDIejYSV2vgN/3r2yFKkR7vdnW45c4P6bRjuhiGRnZTrZSWLBQn+6XAYSvF9QZfeIeeZm76l2
	Ryyko4BD0Px/QbwsHbLOVbyIuE+wqAQe+901h2U844/xa3IzVL85vtAlFY9BQOU1EpwKcZzpev9
	/vzi7UAlllvGKKC/5AvvFVwXLJcXOHd7
X-Received: by 2002:a05:6000:45c7:b0:4b3:e605:163c with SMTP id ffacd0b85a97d-4d1eb030cf4mr12781364f8f.42.1796650694418;
        Mon, 07 Dec 2026 05:38:14 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:13 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v5 02/10] stackdepot: add caller-owned stack trace fetching
Date: Mon,  7 Dec 2026 13:37:59 +0000
Message-ID: <20261207133807.3175503-3-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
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

From: Caleb Kan <ckan@cloudflare.com>

stack_depot_fetch() returns a pointer to contiguous storage owned by stack
depot. That cannot work once a later patch stores compressed frames, so
callers need an interface that copies the trace.

Add stack_depot_fetch_into() to copy a complete trace into caller-owned
storage. Leave the destination unchanged when it is too small, keep a zero
handle as a no-op, and document that callers must keep the handle valid
while copying it. Warn and return 0 if a caller passes a NULL buffer, zero
capacity or a buffer that is too small for a valid handle.

Unpoison the copied entries before returning them because
lib/stackdepot.c is not instrumented by KMSAN. Add built-in KUnit tests for
exact and oversized destinations and zero handles.
Later patches add tests for stack depot internals.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames, WARN on undersized buffers]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 include/linux/stackdepot.h   | 35 +++++++++++++++++
 lib/Kconfig.debug            | 16 ++++++++
 lib/stackdepot.c             | 29 ++++++++++++++
 lib/tests/Makefile           |  1 +
 lib/tests/stackdepot_kunit.c | 75 ++++++++++++++++++++++++++++++++++++
 5 files changed, 156 insertions(+)
 create mode 100644 lib/tests/stackdepot_kunit.c

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 2cc21ffcdaf9..8c7404427057 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -199,6 +199,41 @@ struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle)
 unsigned int stack_depot_fetch(depot_stack_handle_t handle,
 			       unsigned long **entries);
 
+/**
+ * stack_depot_fetch_into - Fetch a stack trace into caller-owned storage
+ *
+ * @handle:	Stack depot handle
+ * @entries:	Caller-owned buffer to copy the stack trace into
+ * @max_entries:	Number of frames that fit in @entries
+ *
+ * Copies the stored frames into caller-owned @entries. If fewer frames are
+ * stored than @max_entries, only the stored frames are written and their count
+ * is returned. If more frames are stored than @max_entries, the copy is skipped
+ * entirely and 0 is returned.
+ *
+ * Passing a NULL @entries buffer, zero @max_entries, or @max_entries smaller
+ * than the number of stored frames for a valid @handle is invalid. Callers must
+ * provide storage for @max_entries frames and size @entries to at least the
+ * save-side stack depth cap (for example, %CONFIG_STACKDEPOT_MAX_FRAMES or the
+ * local stack_trace_save() limit).
+ *
+ * A non-zero invalid @handle, including a post-put handle, may WARN. Its return
+ * value and copied contents are undefined because the record may have been
+ * reused for another stack.
+ *
+ * Callers must ensure @handle remains valid for the duration of this call.
+ * Persistent handles saved without %STACK_DEPOT_FLAG_GET require no extra
+ * reference; handles saved with %STACK_DEPOT_FLAG_GET require a held reference.
+ * Callers must not call stack_depot_put() on persistent handles.
+ * Racing this helper with stack_depot_put() on the same handle is invalid.
+ *
+ * Return: Number of frames copied, 0 if @handle is 0, stack depot is disabled,
+ * or @max_entries is less than the number of stored frames.
+ */
+unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
+				    unsigned long *entries,
+				    unsigned int max_entries);
+
 /**
  * stack_depot_print - Print a stack trace from stack depot
  *
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..861d0caf9391 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2818,6 +2818,22 @@ config RESOURCE_KUNIT_TEST
 
 	  If unsure, say N.
 
+config STACKDEPOT_KUNIT_TEST
+	bool "KUnit test for stack depot" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && STACKDEPOT
+	depends on STACKDEPOT_MAX_FRAMES >= 3
+	default KUNIT_ALL_TESTS
+	help
+	  Enable this option to test stack depot API behavior at boot.
+	  This test is built in, so KUNIT must also be built in.
+
+	  KUnit tests run during boot and output the results to the debug log
+	  in TAP format (https://testanything.org/). Only useful for kernel
+	  developers running the KUnit test harness, and not intended for
+	  inclusion into a production build.
+
+	  If unsure, say N.
+
 config SYSCTL_KUNIT_TEST
 	tristate "KUnit test for sysctl" if !KUNIT_ALL_TESTS
 	depends on KUNIT
diff --git a/lib/stackdepot.c b/lib/stackdepot.c
index 90c52f2e0d3f..f03151cd515f 100644
--- a/lib/stackdepot.c
+++ b/lib/stackdepot.c
@@ -785,6 +785,35 @@ unsigned int stack_depot_fetch(depot_stack_handle_t handle,
 }
 EXPORT_SYMBOL_GPL(stack_depot_fetch);
 
+unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
+				    unsigned long *entries,
+				    unsigned int max_entries)
+{
+	struct stack_record *stack;
+	unsigned int nr_entries;
+
+	if (!handle)
+		return 0;
+	if (stack_depot_disabled)
+		return 0;
+	if (WARN_ON_ONCE(!entries || !max_entries))
+		return 0;
+
+	stack = depot_fetch_stack(handle);
+	if (!stack)
+		return 0;
+	nr_entries = stack->size;
+	if (WARN_ON_ONCE(!nr_entries))
+		return 0;
+	if (WARN_ON_ONCE(nr_entries > max_entries))
+		return 0;
+
+	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
+	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
+	return nr_entries;
+}
+EXPORT_SYMBOL_GPL(stack_depot_fetch_into);
+
 void stack_depot_put(depot_stack_handle_t handle)
 {
 	struct stack_record *stack;
diff --git a/lib/tests/Makefile b/lib/tests/Makefile
index df0537e1b91f..bc6532d88150 100644
--- a/lib/tests/Makefile
+++ b/lib/tests/Makefile
@@ -49,6 +49,7 @@ obj-$(CONFIG_RANDSTRUCT_KUNIT_TEST) += randstruct_kunit.o
 obj-$(CONFIG_SCANF_KUNIT_TEST) += scanf_kunit.o
 obj-$(CONFIG_SEQ_BUF_KUNIT_TEST) += seq_buf_kunit.o
 obj-$(CONFIG_SLUB_KUNIT_TEST) += slub_kunit.o
+obj-$(CONFIG_STACKDEPOT_KUNIT_TEST) += stackdepot_kunit.o
 obj-$(CONFIG_TEST_SORT) += test_sort.o
 CFLAGS_stackinit_kunit.o += $(call cc-disable-warning, switch-unreachable)
 obj-$(CONFIG_STACKINIT_KUNIT_TEST) += stackinit_kunit.o
diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
new file mode 100644
index 000000000000..c82fd5aef9a7
--- /dev/null
+++ b/lib/tests/stackdepot_kunit.c
@@ -0,0 +1,75 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+#include <linux/array_size.h>
+#include <linux/gfp.h>
+#include <linux/stackdepot.h>
+#include <linux/string.h>
+
+static void stackdepot_fetch_into_roundtrip(struct kunit *test)
+{
+	unsigned long entries[] = {
+		0x101000UL,
+		0x102000UL,
+		0x103000UL,
+	};
+	unsigned long exact[ARRAY_SIZE(entries)] = {};
+	unsigned long fetched[ARRAY_SIZE(entries) + 1] = {
+		[ARRAY_SIZE(entries)] = 0xa5a5a5a5UL,
+	};
+	unsigned long expected_tail = fetched[ARRAY_SIZE(entries)];
+	depot_stack_handle_t handle;
+	unsigned int nr_entries;
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+
+	handle = stack_depot_save(entries, ARRAY_SIZE(entries), GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
+
+	nr_entries = stack_depot_fetch_into(handle, exact, ARRAY_SIZE(exact));
+	KUNIT_EXPECT_EQ(test, nr_entries, (unsigned int)ARRAY_SIZE(entries));
+	KUNIT_EXPECT_MEMEQ(test, exact, entries, sizeof(entries));
+
+	nr_entries = stack_depot_fetch_into(handle, fetched, ARRAY_SIZE(fetched));
+	KUNIT_EXPECT_EQ(test, nr_entries, (unsigned int)ARRAY_SIZE(entries));
+	KUNIT_EXPECT_MEMEQ(test, fetched, entries, sizeof(entries));
+	KUNIT_EXPECT_EQ(test, fetched[ARRAY_SIZE(entries)], expected_tail);
+}
+
+static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
+{
+	unsigned long fetched[] = {
+		0xa1a1a1a1UL,
+		0xb2b2b2b2UL,
+		0xc3c3c3c3UL,
+	};
+	unsigned long expected[ARRAY_SIZE(fetched)];
+	unsigned int nr_entries;
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+	memcpy(expected, fetched, sizeof(expected));
+
+	nr_entries = stack_depot_fetch_into(0, fetched, ARRAY_SIZE(fetched));
+	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
+	KUNIT_EXPECT_MEMEQ(test, fetched, expected, sizeof(expected));
+
+	nr_entries = stack_depot_fetch_into(0, NULL, 0);
+	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
+}
+
+static struct kunit_case stackdepot_test_cases[] = {
+	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
+	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
+	{}
+};
+
+static struct kunit_suite stackdepot_test_suite = {
+	.name = "stackdepot",
+	.test_cases = stackdepot_test_cases,
+};
+
+kunit_test_suite(stackdepot_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for stack depot");
+MODULE_AUTHOR("Caleb Kan <ckan@cloudflare.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0

