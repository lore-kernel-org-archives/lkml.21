Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650708;
	b=djgCCeQ/wwFswOIC/EzAzd5XUE617/SiRp/cwTSyx3gdt46sS1VnpUXjpoVleT5A73l/
	 nnGOZvvN9OFX8QWSk0Yz7rY7raso933g73x2D6RK4fQh/uZW4FdnXuPqcI0jir6PCpj1S
	 gDJIwXflWTcij5R8JuOu7+bIcrNhkGlTkoMOuJJGFiJSuKDEbrUk3iM2eCLMHlcliPrYW
	 NKUX7KN8MKsEbt5ck9+mdSQjo34O9AVAEWoSTI5UBalbwbxdficBGbYovz/I4l4vhkfUw
	 HZZsH+C63hxK+97Wj252ISJgCowV4AxUc8c3FEztztflm9NeY8lhX1dazthJ+XaWWHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MLaPVfmkKOUXWY0tT0/OTsQFU+zm40iV//pPBc5YcWI=;
	b=I0HGKQSS5MKJm3RHSyKyhkayyaqht3NOXpseT6aliSYXam409hPZJLz9wuSr/Pw+S5b1
	 t+A0Fw9CutABxXVBeUJF4PyypBHoruc+pP4ldTUGs6lTvTMBIrhPktiZC+MpGGKhz6pBE
	 guKIGtxfGchm+ePra2txX9Ze2oTGJCx1LlOuzG/FxoSb+FyqlWKTLJrfVwDJgnBmt5VJZ
	 dTvvpBBhr9CciNTG8DGdKhwIgNiCae9u0zIY8eCzZWOZ6XgL1SKWpnp4NbxO3gqtiMfwz
	 Ty40QZ3TvN1yb9yEo6BdCo23GSvrPNxZ30SxDNv8qPJT7NODkrnsnEi5FYfGyQo6aoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=by9zfLl7;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BA9606A687
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BA9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=by9zfLl7
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so4102435a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650705; x=1797255505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MLaPVfmkKOUXWY0tT0/OTsQFU+zm40iV//pPBc5YcWI=;
        b=by9zfLl7UHDUS3F8wqlxxE0ViJfHj6oXr4FGAvFHHX+mczQMYeCyjeRHdSsLFlXVIP
         MC5YKRMjDQavKWDySZeephE9ZjgSc+/3RmMUwvitcVFIX3QDvunej4BEPMwSaig03BrJ
         q5SteOnV7CBcLaNHGTL+uFLOhObPOpdzRgJhSp0Q6qSzkRYeLLUHO4B7/11nak3FSLhe
         duWeuG0q7guASL9EvAPcR03+Wy9mLVq5yBavUC7b8QArbWc5qg+NqRzHbS3bHDGUh+6C
         yixNm9DorBSuUeR0efl80AuxIDAD3tTTOuOvfzBtv72p/zf6tfgIOAmfmO4sSvf/vgvl
         DdpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650705; x=1797255505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MLaPVfmkKOUXWY0tT0/OTsQFU+zm40iV//pPBc5YcWI=;
        b=zrBre0Dzu5Gr3ffNPs6jKFbX32NE6uomQdKA67yb9twAblH7PyifItP7847KohPHdn
         2q/aPLqzPxRIzu5E82y1VOzF0nz/yVYMSJu2Y+m6CgwLX+Qqy5/j99Qk1qER836eJIxs
         i1QAJCPGd4Rp3nwuY+4OcTeIwypcf8m87j7EO/rL/s45FbiE4bZ0E6a+j/NcjHcfHs51
         NkbaQpx+lU939P3GlWgvD1XWtlyQ4J1G5daSS1uGpuNXixiWkHuWC7dVMf4pJ6xLmLe3
         BjLFtLEel+tX+4gqye5diSesikDlyG8x0rdiGdKycVOpGEQoriofO1u+hyguRTA0a9em
         36Wg==
X-Forwarded-Encrypted: i=1; AL+hErFYnySyAg/NSHtAE/vA2eoJlJzHF/hr9LzUmrDqHQSvzHQTEF/Q+PHrfcHurpJINRitCg+P6DTs57ZSQ2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZbGFPdNIvyG5jgqrZ/ZeFL5Le1gGC17ZcMqurESDhfLoKoVLP
	nM9zUUvq3lOsFyGu6pTt3DbuumT6+LCwD5mSooZaS4bd4FNUbJhmO8oLvF7kNMl63x0=
X-Gm-Gg: AZFdTZeg8/gna7pFjh3vvsDaf+Fwa0OE9eXqJsIs6vPodMq1MOUZzu8TWUwIA4NZuob
	RGpB1mn5fJfMSNTEC/SWBwsoPSh1XtUBTgjVLGvpuHq+/OvsdXRqhbzQiebR7M0triaUsT3rkgQ
	+nhBRaiUDhnUP0jVfL46opDMHa4k3/ZcZCkAAx3ubbUnHR64peM5xN0zT8ee5hdL85DH9LfcjMP
	uQPASCzIKdhaA02x3Q0TNkrLtxGjSMGU3x51F4g0RGXNFdGANPcZv5/BHIGpXNw41Lz60ZLoqgU
	wVAcFoeajMbiTLBmsXQioZrcPwAsnmyxF0RV2KTZH3fh3Gno22ML/6BnT3k5pOKVUiufUWHqb7r
	Lwv0rH9axyPDaD6c5jNbHtVYieDmI+zFWD+SdndUcNguOuHyDUxBl+z6QkUcj2fDZPGvVgbpELe
	HwAu0NSBRKB9Yfm/WuNWBcpX7fVgkjfxS+fJanlOxlpZm4rDZ1dyUyp9tKKVya/8jEqd3aiejQM
	uKCQD7LSUrbbSrxChkMjdlGtRXfLScceb3ZNcit6A3dHOtYK3J5NXsuxeAfqElXGIW9yBe19mJ4
	nd7HHBK7YlQhwz8000tnwDpVc86ojm8=
X-Received: by 2002:a17:907:d78b:b0:c46:ca2b:84bd with SMTP id a640c23a62f3a-c5262540823mr646497966b.30.1796650705359;
        Mon, 07 Dec 2026 05:38:25 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:24 -0800 (PST)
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
Subject: [PATCH v5 08/10] stackdepot: Remove stack_depot_fetch()
Date: Mon,  7 Dec 2026 13:38:05 +0000
Message-ID: <20261207133807.3175503-9-matt@readmodwrite.com>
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

From: Matt Fleming <mfleming@cloudflare.com>

All callers now use stack_depot_fetch_into(), stack_depot_print() or
stack_depot_snprint(). stack_depot_fetch() hands out a pointer into
depot storage, which leaks how frames are stored internally by
stackdepot. This will be undesirable when compressed frame support
lands in a later patch.

Add a KUnit test that stack_depot_snprint() output and return value
match stack_trace_snprint(), including truncation.

Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 include/linux/stackdepot.h   | 11 ------
 lib/stackdepot.c             | 68 ++++++++++++++++--------------------
 lib/tests/stackdepot_kunit.c | 36 +++++++++++++++++++
 3 files changed, 66 insertions(+), 49 deletions(-)

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 8c7404427057..0f0c329e42b4 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -188,17 +188,6 @@ depot_stack_handle_t stack_depot_save(unsigned long *entries,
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
index f03151cd515f..24030664786d 100644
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
index c82fd5aef9a7..70e787e64b3c 100644
--- a/lib/tests/stackdepot_kunit.c
+++ b/lib/tests/stackdepot_kunit.c
@@ -3,6 +3,8 @@
 #include <kunit/test.h>
 #include <linux/array_size.h>
 #include <linux/gfp.h>
+#include <linux/minmax.h>
+#include <linux/stacktrace.h>
 #include <linux/stackdepot.h>
 #include <linux/string.h>
 
@@ -57,9 +59,43 @@ static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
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
+
+	for (i = 0; i < nr; i++)
+		entries[i] = 0x301000UL + 0x1000UL * i;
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
+	/* Truncate part-way through the trace. */
+	memset(got, 0, size);
+	memset(want, 0, size);
+	KUNIT_EXPECT_EQ(test, stack_depot_snprint(handle, got, 700, 0),
+			stack_trace_snprint(want, 700, entries, nr, 0));
+	KUNIT_EXPECT_STREQ(test, got, want);
+}
+
 static struct kunit_case stackdepot_test_cases[] = {
 	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
 	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
+	KUNIT_CASE(stackdepot_snprint_matches_stack_trace),
 	{}
 };
 
-- 
2.43.0

