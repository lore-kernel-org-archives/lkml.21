Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956699;
	b=T5fx52lZcr5uX61JD9VUUx4ziTE3G87smkpicO99n2aJO6nH4MsUOPp0KrSOuvYvLuv6
	 GuQJo4EgYeMRpObjX0et1O6Qe2HMBujv1WjzWSo4n+g9SqXZ/VkyQCUugl7Wv6M0vT7as
	 8LkR5IE2BSWhqb2a0bTSMbIYEEY/L8cvUnoyNd0itGlFNeTdIS+j0Ou5SuVbSBVWSHbPK
	 VPpZgogZu0apZ/b+Pv2J/ahmhRHevKBgyFbfX5irf2AIdkVLVxaIOMBa40iBAYKuUA26h
	 1b2zosqScvACZ1TcaUWxCwTq3BLuxfMZgiEnr5n47oEr2Ys/idBJ59r2wa9rUKT7fiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NwjhEEFN9PbwPkEZlk9hIeCuMY0q7gAjs7pPS2/4gr0=;
	b=LaaMj5W1S0OaWlXfrvWWxOxM7pNvLlvIZHh9TgX3m8bYtjKww9SmaWg/LLcSIrQwWNCX
	 ckNV53zge+uKU7hrglL2rTo0T12Rwpi8g6p+SswNfWN85YXURrp/efRyFVTkxIlEaX0QU
	 o7xyTojlHmexxFh1cjXSFzNGgXxbL/SNGEby+pj+Zfvcwo4F6GX8o5tHFGR/y2V6qB2YI
	 THc+PRyoCPSaDDJ82bpUME9xxxB+mbpeG2hbPRLDThGcZ7dyFXlK8JUHz6Axlhpuiqbji
	 s0CZy+jJ4xl7GO+Ot2yiwfAmufAGZUF8bBA9y6nt8LsBwwP4m6CUNLuOLpg8GAQtPag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Jb5/rqIv";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47F5606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47F5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Jb5/rqIv
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so8078145e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956697; x=1798561497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwjhEEFN9PbwPkEZlk9hIeCuMY0q7gAjs7pPS2/4gr0=;
        b=Jb5/rqIv6sqF5gOfjWVzY3Sp3AGvg8sGV88kEB2Ty6XC1Md3ZRcnH2TUk5LFE0eyLG
         ccJzRMj/0OHcUKXPB9MykWU8OKAFxQ3WouzC9fi3aJcRUfz8A7Rt0ogmg9IvRg2Csca9
         eq8zq6G8sGbrCcGv44Rv9AxHnkiKKeWhOgU/yISgAl1l+Ce6GG2miDeyCyk4pVqolrtm
         WaGkL8bunnkcvAZRQtFAW5IPzTuQolJ+xFkYFqU39LYUN9LGwJga6wT4/sQVfx4UY28P
         JE1F7JWJpwAvd3ZbYED9KLU00zo4JDNYGSn6U5rra9WpfVswT7sFftw0A9Nr2eHRwi5f
         VyjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956697; x=1798561497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NwjhEEFN9PbwPkEZlk9hIeCuMY0q7gAjs7pPS2/4gr0=;
        b=UYVWfuOHDxPwReblRm0Rmm+bDW3hDCxyglfFQ2WeLCFeBJzZhRk5F3bGhf9E+D8Yvy
         m8tw7HUvIH00usRxAXP2SXSKRYX363Qitn3rna/NiW5Ho1Kj0oR+nfSt00tCJbZ+/coM
         Vs0czt9VTuqz8WcTENb8Fpa12bCbJdQLuIuePsasEa/B+F+aIi8VdBplEBY5v5TYmyZP
         U+5jW9POmbvD3lHwc05whJWS2os/KdJTDCJA7T8dOmArqYvHTH5xJeTdG8G3Nv8AkCr4
         NXpsfIq47fc02YpQhkf+FJmFj44Lam94LCRjd5V3AB/Yezu3cP4wxXXJ2XQvtPIShZoB
         28UQ==
X-Forwarded-Encrypted: i=1; AL+hErGMhO3Tt/Zgdf4QdYo0BUD39gLqpulb2hrmVF63yfZc4WKRXKbi0zy2m2MS/TvfjKJ4iPE8f+ti9WPaTs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWsT+qPO+fbO80Q0l1fR+6EbjaleDyZazCa5UHvV4oWGU4eDOI
	37f23clK5jzzh6gt1PwT9T2N0+M7EV8rmOVzlPWSMElCco31JZhIvOWFtUJalNkMGwU=
X-Gm-Gg: AZFdTZevr2+n7+TKtdn9OWwE5xmIgmjVSxZRxN1kMaSf77mj1U2R9KcPcopkSy+hk4Q
	TPWf/BV/0WL6/EMx+Bs9po3DmPeXJ2F7irv2JBSDnVtvu5IgL+JRQhlLhYfznWMdksNjCLCdjzK
	Z79f8z9PK5E/251cJT9fzxSKVqlyhEJEQuBHU6wVq6XI8E6fesqUCdzk3IX0wYyR+H0Jr0hkVp8
	/+8wlcatIZdSEXAoNSbYlfjVmUtltXeryked8twV3/lAptAx43cWHPrKwZC1AVFxxJkdGQcvSdX
	XctsKnd1VQNkQCT8ODsGrlc3tQ8LGjAKTOYUBgampgxKT6pi7HcsDL8H1I4B1ac3/aveOdLkyPM
	0ylR+sY8OO0Krmo6wZfeZadR2w1MJPia/+XGC18hcIY2NxrWrXeo0Fdn7vp0y6tUSoc0Rtb0M4Z
	GxZUIXuSr2cZwuqfUTsi/ecAmx/hcgk5KyXpLuTgsbZielbVGFsAEgShXp4EKM03AbYWoq8vMdZ
	zh3Gu+PDcn8bAVRbkSXwHXuaRdBCfe/rSKjG0td80HoER4qeA2QjOsV4UAV51rqZ8qEOIOgbshw
	QjAYX5XrBkfn1FvEdG3csme5M17gmOV51fy5IEkf1hvzot1gWJ+/oZTJ5zb1uIeyis8Rla9eX3u
	ZdA==
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr52517935e9.0.1797956697018;
        Tue, 22 Dec 2026 08:24:57 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:56 -0800 (PST)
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
Subject: [PATCH v6 02/10] stackdepot: add caller-owned stack trace fetching
Date: Tue, 22 Dec 2026 16:24:43 +0000
Message-ID: <20261222162451.986282-3-matt@readmodwrite.com>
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
[mfleming: reworded for compressed frames, WARN on undersized buffers,
 expose stack_depot_disabled for the tests]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 include/linux/stackdepot.h   | 38 ++++++++++++++++
 lib/Kconfig.debug            | 16 +++++++
 lib/stackdepot.c             | 31 ++++++++++++-
 lib/tests/Makefile           |  1 +
 lib/tests/stackdepot_kunit.c | 85 ++++++++++++++++++++++++++++++++++++
 5 files changed, 170 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/stackdepot_kunit.c

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 2cc21ffcdaf9e..223d8fb7570a7 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -110,6 +110,9 @@ typedef u32 depot_flags_t;
  * initializes stack depot via one of the ways listed above.
  */
 #ifdef CONFIG_STACKDEPOT
+/* Set by stack_depot_disable=on, or if stack depot failed to initialize. */
+extern bool stack_depot_disabled;
+
 int stack_depot_init(void);
 
 void __init stack_depot_request_early_init(void);
@@ -199,6 +202,41 @@ struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle)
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
index 2d22638ec13a6..861d0caf93913 100644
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
index 90c52f2e0d3f4..b026494d9b097 100644
--- a/lib/stackdepot.c
+++ b/lib/stackdepot.c
@@ -42,7 +42,7 @@
 static unsigned int stack_max_pools __read_mostly =
 	MIN((1LL << DEPOT_POOL_INDEX_BITS) - 1, 8192);
 
-static bool stack_depot_disabled;
+bool stack_depot_disabled;
 static bool __stack_depot_early_init_requested __initdata = IS_ENABLED(CONFIG_STACKDEPOT_ALWAYS_INIT);
 static bool __stack_depot_early_init_passed __initdata;
 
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
index df0537e1b91fa..bc6532d881505 100644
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
index 0000000000000..686d95b8626b0
--- /dev/null
+++ b/lib/tests/stackdepot_kunit.c
@@ -0,0 +1,85 @@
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
+/* Skip the tests if stack depot is disabled, e.g. stack_depot_disable=on. */
+static int stackdepot_test_init(struct kunit *test)
+{
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+	if (stack_depot_disabled)
+		kunit_skip(test, "stack depot is disabled");
+	return 0;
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
+	.init = stackdepot_test_init,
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

