Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956709;
	b=ZEXzQkAL5B5D3NIvO2w0vpbsQWk7g+95r/k5coZwS6nw6e2hL8DqJYiw1rErbSZmNa0K
	 6b/7RFwQFbO4In3RWHIKTY+RI0IDmNHTpyeoTzAhDeCeRvgpzEHMN0TBg3EJS2DxZP3r6
	 DzxweE+pMSK99Fg0ggbUaAoNcaCtAyyuoXzbRkZdBlCvnEhgTH3xYmMPUVMNzwvYXa9tD
	 wVb7KwSFSWSQs4JrqW+QEFdVdBD/iypWABqv/uPFFZjiU03rBbpF0hvXYYaHMTcXhq8Tn
	 BjQPyuBXcCHdQcvbe7kBMDJX6mMvkPw0FvX7I6s5//+BG+rYwlj00Gf+V7CRr1p5mCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=isN958bYS5ie4AyMOgzqk8P/pOoBrP/ZYRMhj6tB2lg=;
	b=XGmahupcTkr5wmhTcPpaxiumQdB/Yy1tP74KyLLDoE4z93EFNin36S0Px4E/KTUGsShT
	 YkzjeGbw7I+1DVafkey9Foa3j2fN5hCZgru2KCeqnIjg1a/YBh9+m6n8Q/Jw/YuT+omEx
	 bHWV5XFxZ53A8ThDdZq08xKzLLJT9PnEPe4O/Q0WSdnAb9/oq3BdEFHehHzUmQqtnGMaF
	 tQ1WDKb/oFujtRgebgSJFZkhZzW1pSOdvxRDNtUXrg3ol2uaazirK8Yx/ojyXJ2qq5abA
	 ofn3F5Y/uVJ6EHrIFcpgwcvTBviOFPR4Of5B8Hy2ppQ+Gu89C8NTb4Da0VQ0X+Ta27w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gDzgmR8X;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E385F606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E385F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gDzgmR8X
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso602301f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956707; x=1798561507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=isN958bYS5ie4AyMOgzqk8P/pOoBrP/ZYRMhj6tB2lg=;
        b=gDzgmR8XEKRlGLDwf8zvwypBRLjUZXVAAULfLSiohooy7ZgKHgsD+WfF+3Tr0XBBZm
         7ovUOS0Y2bOc4Uot7MWw6EJtdhFDjIYGsYvOAQOzc0Gv0pqOi9fnpydH0JDIsuVkVjx8
         Mlh+dzLabdqUvUMm+qhr4uYdp641FOiAG4EnDRVWp8PV/XSfmB2HOlkDmEtERySX9viu
         gY9ADTt5y0oYbQqtvM1/k+qvQ1LvVUvtWhMcMEugLYvH4pyfIW+/TKkxCrsROmQyG4O1
         wH7/EYm1vLvOk6WBeZnDBZVwd8vJzSKp2HBKAWuhd9A4d4oKeqADdRycrXAUuX6Shq59
         dVnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956707; x=1798561507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=isN958bYS5ie4AyMOgzqk8P/pOoBrP/ZYRMhj6tB2lg=;
        b=ZXFR9kinH5MPzfwUe6O3KxOBuoIva8N/qI06QRzH0JBeADHjjz7+tBN45qWNTTQIks
         kmI8/111OHlUEY6IAJEvo/SGvCrTk4H1SJwwSfykLDE0KE3yYc0eEtwQtpjRP/Dpa4ce
         HLafHymJKmjehuzugwh+0KQQKIlIHfygrFt2RGUqbL5nd07iqCi/GAKEl79EXUDj5yRd
         6lsUeXOdM/1RMTwLxZRlNhzPKHgKBZxg8m57aqW/3Qz9tDNlGxHvTvCGejPu82DSrPqv
         F+kBo2cXw3k9meQVpoTLrR5Iz3nJap/Vwvb2+zenTC6l0XCpfTMi8CIyFXpQAx5GVzX2
         Gd+g==
X-Forwarded-Encrypted: i=1; AL+hErG1e/vce9JHPs78eBwQj4LwdKyc77kNXV6vj9jvAYGNPBSaaDKpQu6sC/cEdTT6dOnv36pbv4RIYJimo2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4eKdTQbPbdpflRkkaw81AYCwZYHYy9q9eZVlBOurUqmaZs8K4
	zNiJ67j4a2E0IVAzY24eH59a7+FjRpaCOHZ8bG+5WQWDN5bp2d9TdZnBOPydukEvLew=
X-Gm-Gg: AZFdTZfG0lBYVMlj/u0noiMZ+q/dualNDRCQt7xYXf44vZtgekVevNIOvPHqmyPhWiw
	065SyQIiS5rU91X32Kc3FtCZBAeDRJyaepW4Tvp1i37jPly9VIDCoVlk/+cKhHmvkBO4+G+RyBK
	+RU3phY3JVffunEq27BD7qejRx60oXtvtuNcO1lNZB5HHohBzZujNsrM+N+iv9rHTZr7P04aN71
	A48G5WCYEAHrOqQKyPb74NzOwvOyiwF7UTkkyP0pGmB+RVBF195R7tl8CE3WbntcQkOVWSD37Ug
	m+OVSN7bYzqTft4syq62dCK3dHaVJIzJDKnmUbyQ9bnTAO7CRBEJx5fX6veYlTM9MnumaPXpz/h
	Lyi7ezUEAc+39M+U1vQeWWn/w1gACYjcCrSTh6aCS9YcFPG09T7L8Ej1aL4OgM0MpEIY3XpdLsi
	18gRpiup/FMvmcXxU91+/zwLcA3P14bw39cG/Lm9tvvT8kGF33aXx91dMFPFcKuEgCUo27SOVTt
	bOZe9RzRWmyn/9XKlkH8WpuL3TSbKbfWc6m4Cxf+mvTgYog+RcUwZbhHqx30OWYc5aZ9u+WwK1l
	BG35hAWun6y8XHHNKuGa1Fk7Bq+HSnOAqrCEFu52uLbGyQw2k+sM7C5jyYKfoJHrSnEamlwlmoU
	brg==
X-Received: by 2002:a05:6000:240b:b0:4ef:c756:a421 with SMTP id ffacd0b85a97d-4f005ffb974mr5444462f8f.18.1797956707049;
        Tue, 22 Dec 2026 08:25:07 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:06 -0800 (PST)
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
Subject: [PATCH v6 08/10] stackdepot: Remove stack_depot_fetch()
Date: Tue, 22 Dec 2026 16:24:49 +0000
Message-ID: <20261222162451.986282-9-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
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

From: Matt Fleming <mfleming@cloudflare.com>

All callers now use stack_depot_fetch_into(), stack_depot_print() or
stack_depot_snprint(). stack_depot_fetch() hands out a pointer into
depot storage, which leaks how frames are stored internally by
stackdepot. This will be undesirable when compressed frame support
lands in a later patch.

Add a KUnit test that stack_depot_snprint() output and return value
match stack_trace_snprint(), including truncation.

Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 include/linux/stackdepot.h   | 11 ------
 lib/stackdepot.c             | 68 ++++++++++++++++--------------------
 lib/tests/stackdepot_kunit.c | 48 +++++++++++++++++++++++++
 3 files changed, 78 insertions(+), 49 deletions(-)

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 223d8fb7570a7..e6a53d0b84bf9 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -191,17 +191,6 @@ depot_stack_handle_t stack_depot_save(unsigned long *entries,
  */
 struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle);
 
-/**
- * stack_depot_fetch - Fetch a stack trace from stack depot
- *
- * @handle:	Stack depot handle returned from stack_depot_save()
- * @entries:	Pointer to store the address of the stack trace
- *
- * Return: Number of frames for the fetched stack
- */
-unsigned int stack_depot_fetch(depot_stack_handle_t handle,
-			       unsigned long **entries);
-
 /**
  * stack_depot_fetch_into - Fetch a stack trace into caller-owned storage
  *
diff --git a/lib/stackdepot.c b/lib/stackdepot.c
index b026494d9b097..9100b2388f44b 100644
--- a/lib/stackdepot.c
+++ b/lib/stackdepot.c
@@ -757,33 +757,14 @@ struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle)
 	return depot_fetch_stack(handle);
 }
 
-unsigned int stack_depot_fetch(depot_stack_handle_t handle,
-			       unsigned long **entries)
+/* Copy the first @nr_entries frames of @stack into @entries. */
+static void depot_copy_entries(const struct stack_record *stack,
+			       unsigned long *entries, unsigned int nr_entries)
 {
-	struct stack_record *stack;
-
-	*entries = NULL;
-	/*
-	 * Let KMSAN know *entries is initialized. This shall prevent false
-	 * positive reports if instrumented code accesses it.
-	 */
-	kmsan_unpoison_memory(entries, sizeof(*entries));
-
-	if (!handle || stack_depot_disabled)
-		return 0;
-
-	stack = depot_fetch_stack(handle);
-	/*
-	 * Should never be NULL, otherwise this is a use-after-put (or just a
-	 * corrupt handle).
-	 */
-	if (WARN(!stack, "corrupt handle or use after stack_depot_put()"))
-		return 0;
-
-	*entries = stack->entries;
-	return stack->size;
+	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
+	/* stackdepot.c is not instrumented; tell KMSAN the copy is initialized. */
+	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
 }
-EXPORT_SYMBOL_GPL(stack_depot_fetch);
 
 unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
 				    unsigned long *entries,
@@ -808,12 +789,27 @@ unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
 	if (WARN_ON_ONCE(nr_entries > max_entries))
 		return 0;
 
-	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
-	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
+	depot_copy_entries(stack, entries, nr_entries);
 	return nr_entries;
 }
 EXPORT_SYMBOL_GPL(stack_depot_fetch_into);
 
+static struct stack_record *depot_print_fetch(depot_stack_handle_t handle)
+{
+	struct stack_record *stack;
+
+	if (!handle || stack_depot_disabled)
+		return NULL;
+
+	stack = depot_fetch_stack(handle);
+	/*
+	 * Should never be NULL, otherwise this is a use-after-put (or just a
+	 * corrupt handle).
+	 */
+	WARN(!stack, "corrupt handle or use after stack_depot_put()");
+	return stack;
+}
+
 void stack_depot_put(depot_stack_handle_t handle)
 {
 	struct stack_record *stack;
@@ -834,26 +830,22 @@ void stack_depot_put(depot_stack_handle_t handle)
 }
 EXPORT_SYMBOL_GPL(stack_depot_put);
 
-void stack_depot_print(depot_stack_handle_t stack)
+void stack_depot_print(depot_stack_handle_t handle)
 {
-	unsigned long *entries;
-	unsigned int nr_entries;
+	struct stack_record *stack = depot_print_fetch(handle);
 
-	nr_entries = stack_depot_fetch(stack, &entries);
-	if (nr_entries > 0)
-		stack_trace_print(entries, nr_entries, 0);
+	if (stack)
+		stack_trace_print(stack->entries, stack->size, 0);
 }
 EXPORT_SYMBOL_GPL(stack_depot_print);
 
 int stack_depot_snprint(depot_stack_handle_t handle, char *buf, size_t size,
 		       int spaces)
 {
-	unsigned long *entries;
-	unsigned int nr_entries;
+	struct stack_record *stack = depot_print_fetch(handle);
 
-	nr_entries = stack_depot_fetch(handle, &entries);
-	return nr_entries ? stack_trace_snprint(buf, size, entries, nr_entries,
-						spaces) : 0;
+	return stack ? stack_trace_snprint(buf, size, stack->entries,
+					   stack->size, spaces) : 0;
 }
 EXPORT_SYMBOL_GPL(stack_depot_snprint);
 
diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
index 686d95b8626b0..572c4de2de7e8 100644
--- a/lib/tests/stackdepot_kunit.c
+++ b/lib/tests/stackdepot_kunit.c
@@ -3,9 +3,19 @@
 #include <kunit/test.h>
 #include <linux/array_size.h>
 #include <linux/gfp.h>
+#include <linux/minmax.h>
+#include <linux/stacktrace.h>
 #include <linux/stackdepot.h>
 #include <linux/string.h>
 
+#include <asm/sections.h>
+
+/* Stay below _stext to avoid filter_irq_stacks() truncating the trace. */
+static unsigned long stackdepot_test_frame(unsigned int i)
+{
+	return (unsigned long)_stext - (i + 1);
+}
+
 static void stackdepot_fetch_into_roundtrip(struct kunit *test)
 {
 	unsigned long entries[] = {
@@ -57,6 +67,43 @@ static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
 }
 
+/* stack_depot_snprint() must match stack_trace_snprint(), with truncation. */
+static void stackdepot_snprint_matches_stack_trace(struct kunit *test)
+{
+	const unsigned int nr = min(40, CONFIG_STACKDEPOT_MAX_FRAMES);
+	const size_t size = 4096;
+	unsigned long entries[40];
+	depot_stack_handle_t handle;
+	char *got, *want;
+	unsigned int i;
+	size_t trunc;
+	int len;
+
+	for (i = 0; i < nr; i++)
+		entries[i] = stackdepot_test_frame(0x300 + i);
+	got = kunit_kzalloc(test, size, GFP_KERNEL);
+	want = kunit_kzalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, got);
+	KUNIT_ASSERT_NOT_NULL(test, want);
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+	handle = stack_depot_save(entries, nr, GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
+
+	KUNIT_EXPECT_EQ(test, stack_depot_snprint(handle, got, size, 2),
+			stack_trace_snprint(want, size, entries, nr, 2));
+	KUNIT_EXPECT_STREQ(test, got, want);
+
+	/* Truncate half-way through the trace. */
+	trunc = stack_trace_snprint(want, size, entries, nr, 0) / 2;
+	memset(got, 0, size);
+	memset(want, 0, size);
+	len = stack_depot_snprint(handle, got, trunc, 0);
+	KUNIT_EXPECT_EQ(test, len, stack_trace_snprint(want, trunc, entries, nr, 0));
+	KUNIT_EXPECT_GE(test, (size_t)len, trunc);
+	KUNIT_EXPECT_STREQ(test, got, want);
+}
+
 /* Skip the tests if stack depot is disabled, e.g. stack_depot_disable=on. */
 static int stackdepot_test_init(struct kunit *test)
 {
@@ -69,6 +116,7 @@ static int stackdepot_test_init(struct kunit *test)
 static struct kunit_case stackdepot_test_cases[] = {
 	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
 	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
+	KUNIT_CASE(stackdepot_snprint_matches_stack_trace),
 	{}
 };
 
-- 
2.43.0

