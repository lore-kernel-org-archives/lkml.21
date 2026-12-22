Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956711;
	b=oEdWimrZDmtgwJaV5AQoBbJ+inyQBIjhx3yHe4vW7WpGKKWg1EqZmXWhYbCP6X8S+Q3V
	 Slgkb8HRbfWW8Jn0xyKx4c5ehFI7X6YNBLiSX9XoRKtWX4zTYnw7LrtowtSDdGp0DyF9x
	 wOnIKqXdqRYPqn56j6NC+d5Iu2kNBsa/bdXEDpQQiki380ZnpIH7EFf2mDjkMfXXH+xb3
	 mIFhxza6mj8e50aWN/MIb3To/U3kgh+PKZitSKNM9g/YvLl7dgQSKVw9HYsmqMCQyUgon
	 rAWJINgLrCe6ZEctX8AUfglKX1eVUdbS+NFMnTsOCVs5edfmNwc9ugBrFAA84Zml7cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HKLVpWy2t49/epIHk4Bag7iM4E7j32m43sLgVcC8W4A=;
	b=DuVQrrhpGvSU4m61DcHU3Q3izfVqERRCtsYBBTtOBzC71mOOZlLTOZXTKk5+1B2qagNh
	 maYfB1xUMsjydx/oYPs4+PGlObcAoUSYt3a3952lxsfcnQqLgHFzaRYj28JcJkTBdS4mz
	 5MUve3dYgG2MjQr5prRN52hV5s4M1ikStIGRdIz31+ZHNEd6ZPe7hvzyhFwh9QQaktFKP
	 A0Qqv2Gqqw+m5+uqXm5HvFnQ8m0DwfYzl8BgBOwtxkDNKivPTdK/jRL/vD66Y+PQXyIky
	 0CwjvDSF+GcT+dxYYMGzl+zFaHKwDhMoB6OmHDWN+ShMefNE6rUwOPz+OGJnxuI63qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YKPeGjdL;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6922F606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6922F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YKPeGjdL
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efdb556955so495960f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956709; x=1798561509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKLVpWy2t49/epIHk4Bag7iM4E7j32m43sLgVcC8W4A=;
        b=YKPeGjdLiEWRTmOFDleDm9vDE0MpmdvQ76NTqXfp09K6Eg6e8NQQH7ADXxxycRC7Se
         WXVVkyXUTx3o4EDgKC//jtZJELQk2o4HK0zoi7ShPfQBrbox6d/d+dLcQzCRwoFXQxHc
         +xqwt2t3L3HdziBZMatbOJ6l5X5kbu0hsBuTrA+PLXj6bLvLd5Rj1sfmaPU1y1f7Yg8B
         KoCm0bxirLtB+9ImWVwF8Wgkv2x4CH6sIEgGcOu1wxIpw+ijBbu7P5yGbDsUEgDqwHWD
         v6ml2R53fCUWQM5f6Jn8Blv1zK2z36MC7seT5rZC2FYLKTbq/NP2y3nRI/8K+Q/TlZGn
         13sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956709; x=1798561509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKLVpWy2t49/epIHk4Bag7iM4E7j32m43sLgVcC8W4A=;
        b=JnC2COY7DPKL8qvy17HBRlLAjXt77o2TGsmX97YoXCCD8PHRQANEQR5gi/PrnpCPM2
         T+v2co2vTNa8WxHd6sfCo8dSbVcolvBO68XqoodS07SeJEeZ9USJ4yxPqgDQNplT+aWN
         QLXx8EwYEdaIxR95QyVeSlQooA76ioB29Yh4/7ot2xP9qyKPPskSvw7n8RM4E2Iv0jro
         qupxP2uQ7CDu0Sn4dRjLpaDuKVIwRv3LhvWXgWOBlg6UB4d3MXhvgt8mzsDTKhbPMLC6
         r7JhYE9VUohRNMtpxSKe4i8t0l2N7FUEwsb8Uodx+RJmOj1epyl6QfE5n1vq4O6lpkA6
         j4kQ==
X-Forwarded-Encrypted: i=1; AL+hErF+Un6hwUSPF6yIWGYGwyHdD0MFpw9RI20+D97dWRi3B5zoXHBHMveD7yVsmvPm6EnkL+9z0vyBRDojAic=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMVDQ/8w+S08FlCBsJ1Xd780DzN6/cbYph8IQa2yvj44eVbtNS
	hUe5Um9RNSeu88fIT/gO/uoAVM6fC8TUT85IX7YbIbu5StciWqQSpO3WQ7bEHodcAL0=
X-Gm-Gg: AZFdTZcm5BiqNhS+LHy/83FTWx45cztbx8nKuQFZp4+agQXeeAc0IdcuQ3Cu/85u63z
	YdChmD6imqkVoWzpKqPdSEcBGvIHPrKENijjwd8rdxmJgoCWdAOqkted3abGCXNJLNgmVgwS5pD
	AAAkHY7l8N5xOULRozf0Y1fAjNV6+pnpsyBvHcDDosenfQUb4qdaRk3V8iKmxKmWkBkdDqKUPnI
	rmP0sNSzLXA8AkywcPXIszBQksOkVTkLhqYR5sgfoD94m469BZs1PDXWuZT2blE7ElmdSq9MBmH
	mIkXSNqq+r700+GyPkngU+VxjhDMub7YeoZXjeh4HRwTMXrIxNjaWtZ/GcjjDw1K1uJR+4dr0o/
	UunkSCAuMb54MaOBYSgThz9k1zLMaEkNCcWglc8S3ExtHvm8w7Po8tE2iaMN4hTsQrVv76KVmWu
	8XwsznED+IyrypR/wasa6kO5VUnsFP9hdFavn0XsyUkOgTFQCO83wsKBWM75HBTKlcCKRuXlLeM
	dnuUxxE8SubZGf12HN6HTEYizv3udJ6rh0RkGQuHC894yTBUYcryno5KSElNYRsoBt0DKWNIWpX
	ZyIWuuc7/oWItVDREgTD5IOFu7A0wdLynZQj6BJRohKXI+y8eUz7ad4cqEobVOo7MtyWQrxcIAw
	686iqIM/h/QE7npST8a8XW34=
X-Received: by 2002:a05:6000:22c4:b0:4d5:a2ed:6764 with SMTP id ffacd0b85a97d-4f00e1d8fb2mr5245127f8f.46.1797956708803;
        Tue, 22 Dec 2026 08:25:08 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:08 -0800 (PST)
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
Subject: [PATCH v6 09/10] stackdepot: Store compressed frames in stack records
Date: Tue, 22 Dec 2026 16:24:50 +0000
Message-ID: <20261222162451.986282-10-matt@readmodwrite.com>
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

On KASAN machines stack depot can exhaust stack_depot_max_pools. On
64-bit kernels, kernel and module text addresses can be losslessly
stored as signed 32-bit offsets from _stext, thereby reducing the
number of pools and saving memory.

When every frame of a persistent record is within +/-2 GiB of _stext,
store the 32-bit offsets in a new 'compressed_entries' union member and
mark the record STACK_RECORD_COMPRESSED. Narrow 'size' to u16 and add a
u16 'flags' field so the 32-byte header size is unchanged
(CONFIG_STACKDEPOT_MAX_FRAMES is at most 256). A record with any frame
that cannot be compressed keeps all its frames uncompressed.

Evictable records (saved with STACK_DEPOT_FLAG_GET) are not compressed
because those records always allocate the maximum size anyway and
compressing frames doesn't shrink the allocation.

The hash is still computed over the uncompressed frames, so identical
traces deduplicate regardless of representation.

Record sizes for common frame counts:

  frames   uncompressed   compressed   reduction
  ------   ------------   ----------   ---------
       8           96 B         64 B       33.3%
      16          160 B         96 B       40.0%
      28          256 B        144 B       43.8%
      32          288 B        160 B       44.4%
      64          544 B        288 B       47.1%

On production KASAN hosts this reduced the number of stack depot pools
per 1000 stacks:

  arch     uncompressed   compressed   saving
  ------   ------------   ----------   ------
  x86-64          15.80         9.25    41.5%
  arm64           15.97        11.64    27.1%

arm64 saves less because we run a lot of BPF programs whose code
addresses can't be compressed.

Suggested-by: Marco Elver <elver@google.com>
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 include/linux/stackdepot.h   |   8 ++-
 lib/stackdepot.c             | 116 +++++++++++++++++++++++++++++++----
 lib/tests/stackdepot_kunit.c | 116 +++++++++++++++++++++++++++++++++++
 3 files changed, 228 insertions(+), 12 deletions(-)

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index e6a53d0b84bf9..c8da7cd2a3f03 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -20,6 +20,7 @@
 #ifndef _LINUX_STACKDEPOT_H
 #define _LINUX_STACKDEPOT_H
 
+#include <linux/bits.h>
 #include <linux/gfp.h>
 
 typedef u32 depot_stack_handle_t;
@@ -50,14 +51,19 @@ union handle_parts {
 	};
 };
 
+/* Set when the record's frames are stored in @compressed_entries. */
+#define STACK_RECORD_COMPRESSED	BIT(0)
+
 struct stack_record {
 	struct list_head hash_list;	/* Links in the hash table */
 	u32 hash;			/* Hash in hash table */
-	u32 size;			/* Number of stored frames */
+	u16 size;			/* Number of stored frames */
+	u16 flags;			/* STACK_RECORD_* */
 	union handle_parts handle;	/* Constant after initialization */
 	refcount_t count;
 	union {
 		unsigned long entries[CONFIG_STACKDEPOT_MAX_FRAMES];	/* Frames */
+		u32 compressed_entries[CONFIG_STACKDEPOT_MAX_FRAMES];
 		struct {
 			/*
 			 * An important invariant of the implementation is to
diff --git a/lib/stackdepot.c b/lib/stackdepot.c
index 9100b2388f44b..1624f561f7bf6 100644
--- a/lib/stackdepot.c
+++ b/lib/stackdepot.c
@@ -36,6 +36,8 @@
 #include <linux/memblock.h>
 #include <linux/kasan-enabled.h>
 
+#include <asm/sections.h>
+
 /*
  * The pool_index is offset by 1 so the first record does not have a 0 handle.
  */
@@ -94,6 +96,7 @@ static const char *const counter_names[] = {
 	[DEPOT_COUNTER_PERSIST_BYTES]	= "persistent_bytes",
 };
 static_assert(ARRAY_SIZE(counter_names) == DEPOT_COUNTER_COUNT);
+static_assert(CONFIG_STACKDEPOT_MAX_FRAMES <= U16_MAX);
 
 static int __init disable_stack_depot(char *str)
 {
@@ -419,9 +422,52 @@ static struct stack_record *depot_pop_free(void)
 	return stack;
 }
 
-static inline size_t depot_stack_record_size(struct stack_record *s, unsigned int nr_entries)
+/*
+ * On 64-bit kernels, a frame within +/-2 GiB of _stext is stored as a signed
+ * 32-bit offset from _stext. Kernel and module text is in that range on
+ * x86-64 and arm64; frames outside it, such as arm64 BPF JIT code, stay
+ * uncompressed.
+ */
+static inline unsigned long depot_frame_decompress(u32 payload)
+{
+	return (unsigned long)_stext + (long)(s32)payload;
+}
+
+static inline u32 depot_frame_compress(unsigned long frame)
+{
+	return (u32)(frame - (unsigned long)_stext);
+}
+
+/* Check whether every frame of a stack can be stored in 32 bits. */
+static bool depot_entries_compressible(const unsigned long *entries,
+				       unsigned int nr_entries)
 {
-	const size_t used = flex_array_size(s, entries, nr_entries);
+	if (!IS_ENABLED(CONFIG_64BIT))
+		return false;
+
+	for (unsigned int i = 0; i < nr_entries; i++) {
+		if (depot_frame_decompress(depot_frame_compress(entries[i])) !=
+		    entries[i])
+			return false;
+	}
+	return true;
+}
+
+static inline unsigned long depot_stack_entry(const struct stack_record *stack,
+					      unsigned int i)
+{
+	if (!(stack->flags & STACK_RECORD_COMPRESSED))
+		return stack->entries[i];
+	return depot_frame_decompress(stack->compressed_entries[i]);
+}
+
+static inline size_t depot_stack_record_size(struct stack_record *s,
+					     unsigned int nr_entries,
+					     bool compressed)
+{
+	const size_t used = compressed ?
+		flex_array_size(s, compressed_entries, nr_entries) :
+		flex_array_size(s, entries, nr_entries);
 	const size_t unused = sizeof(s->entries) - used;
 
 	WARN_ON_ONCE(sizeof(s->entries) < used);
@@ -436,6 +482,7 @@ depot_alloc_stack(unsigned long *entries, unsigned int nr_entries, u32 hash, dep
 {
 	struct stack_record *stack = NULL;
 	size_t record_size;
+	bool compressed = false;
 
 	lockdep_assert_held(&pool_lock);
 
@@ -452,10 +499,13 @@ depot_alloc_stack(unsigned long *entries, unsigned int nr_entries, u32 hash, dep
 		 * Evictable entries have to allocate the max. size so they may
 		 * safely be re-used by differently sized allocations.
 		 */
-		record_size = depot_stack_record_size(stack, CONFIG_STACKDEPOT_MAX_FRAMES);
+		record_size = depot_stack_record_size(stack,
+						      CONFIG_STACKDEPOT_MAX_FRAMES,
+						      false);
 		stack = depot_pop_free();
 	} else {
-		record_size = depot_stack_record_size(stack, nr_entries);
+		compressed = depot_entries_compressible(entries, nr_entries);
+		record_size = depot_stack_record_size(stack, nr_entries, compressed);
 	}
 
 	if (!stack) {
@@ -468,7 +518,16 @@ depot_alloc_stack(unsigned long *entries, unsigned int nr_entries, u32 hash, dep
 	stack->hash = hash;
 	stack->size = nr_entries;
 	/* stack->handle is already filled in by depot_pop_free_pool(). */
-	memcpy(stack->entries, entries, flex_array_size(stack, entries, nr_entries));
+	if (compressed) {
+		stack->flags = STACK_RECORD_COMPRESSED;
+		for (unsigned int i = 0; i < nr_entries; i++)
+			stack->compressed_entries[i] =
+				depot_frame_compress(entries[i]);
+	} else {
+		stack->flags = 0;
+		memcpy(stack->entries, entries,
+		       flex_array_size(stack, entries, nr_entries));
+	}
 
 	if (flags & STACK_DEPOT_FLAG_GET) {
 		refcount_set(&stack->count, 1);
@@ -588,6 +647,20 @@ int stackdepot_memcmp(const unsigned long *u1, const unsigned long *u2,
 	return 0;
 }
 
+static inline bool depot_stack_equal(const struct stack_record *stack,
+				     const unsigned long *entries,
+				     unsigned int size)
+{
+	if (!(stack->flags & STACK_RECORD_COMPRESSED))
+		return !stackdepot_memcmp(entries, stack->entries, size);
+
+	for (unsigned int i = 0; i < size; i++) {
+		if (depot_stack_entry(stack, i) != entries[i])
+			return false;
+	}
+	return true;
+}
+
 /* Finds a stack in a bucket of the hash table. */
 static inline struct stack_record *find_stack(struct list_head *bucket,
 					      unsigned long *entries, int size,
@@ -615,7 +688,7 @@ static inline struct stack_record *find_stack(struct list_head *bucket,
 		 * management state unioned with @entries. The refcount is zero
 		 * in that case and the below refcount_inc_not_zero() will fail.
 		 */
-		if (data_race(stackdepot_memcmp(entries, stack->entries, size)))
+		if (!data_race(depot_stack_equal(stack, entries, size)))
 			continue;
 
 		/*
@@ -761,7 +834,8 @@ struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle)
 static void depot_copy_entries(const struct stack_record *stack,
 			       unsigned long *entries, unsigned int nr_entries)
 {
-	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
+	for (unsigned int i = 0; i < nr_entries; i++)
+		entries[i] = depot_stack_entry(stack, i);
 	/* stackdepot.c is not instrumented; tell KMSAN the copy is initialized. */
 	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
 }
@@ -833,9 +907,15 @@ EXPORT_SYMBOL_GPL(stack_depot_put);
 void stack_depot_print(depot_stack_handle_t handle)
 {
 	struct stack_record *stack = depot_print_fetch(handle);
+	unsigned long frame = 0;
 
-	if (stack)
-		stack_trace_print(stack->entries, stack->size, 0);
+	if (!stack)
+		return;
+	kmsan_unpoison_memory(&frame, sizeof(frame));
+	for (unsigned int i = 0; i < stack->size; i++) {
+		frame = depot_stack_entry(stack, i);
+		stack_trace_print(&frame, 1, 0);
+	}
 }
 EXPORT_SYMBOL_GPL(stack_depot_print);
 
@@ -843,9 +923,23 @@ int stack_depot_snprint(depot_stack_handle_t handle, char *buf, size_t size,
 		       int spaces)
 {
 	struct stack_record *stack = depot_print_fetch(handle);
+	unsigned int generated, total = 0;
+	unsigned long frame = 0;
 
-	return stack ? stack_trace_snprint(buf, size, stack->entries,
-					   stack->size, spaces) : 0;
+	if (!stack)
+		return 0;
+	kmsan_unpoison_memory(&frame, sizeof(frame));
+	for (unsigned int i = 0; i < stack->size && size; i++) {
+		frame = depot_stack_entry(stack, i);
+		generated = stack_trace_snprint(buf, size, &frame, 1, spaces);
+		total += generated;
+		/* Stop once @buf is full, as stack_trace_snprint() does. */
+		if (generated >= size)
+			break;
+		buf += generated;
+		size -= generated;
+	}
+	return total;
 }
 EXPORT_SYMBOL_GPL(stack_depot_snprint);
 
diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
index 572c4de2de7e8..6c7ddb2959683 100644
--- a/lib/tests/stackdepot_kunit.c
+++ b/lib/tests/stackdepot_kunit.c
@@ -3,6 +3,7 @@
 #include <kunit/test.h>
 #include <linux/array_size.h>
 #include <linux/gfp.h>
+#include <linux/limits.h>
 #include <linux/minmax.h>
 #include <linux/stacktrace.h>
 #include <linux/stackdepot.h>
@@ -67,6 +68,116 @@ static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
 }
 
+#ifdef CONFIG_64BIT
+/* Return a frame that cannot be compressed but has the same 32-bit payload. */
+static unsigned long stackdepot_raw_frame(unsigned int i)
+{
+	return stackdepot_test_frame(i) + BIT_ULL(32);
+}
+
+/* Report whether a stack with a frame at _stext + @offset is compressed. */
+static bool stackdepot_offset_compressed(struct kunit *test, long offset)
+{
+	unsigned long entries[2] = {
+		(unsigned long)_stext + offset,
+		stackdepot_test_frame(0x400),
+	};
+	unsigned long fetched[2];
+	depot_stack_handle_t handle;
+	struct stack_record *record;
+
+	handle = stack_depot_save(entries, ARRAY_SIZE(entries), GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
+	KUNIT_EXPECT_EQ(test, stack_depot_fetch_into(handle, fetched,
+						     ARRAY_SIZE(fetched)),
+			(unsigned int)ARRAY_SIZE(entries));
+	KUNIT_EXPECT_MEMEQ(test, fetched, entries, sizeof(entries));
+	record = __stack_depot_get_stack_record(handle);
+	KUNIT_ASSERT_NOT_NULL(test, record);
+	return record->flags & STACK_RECORD_COMPRESSED;
+}
+
+/* Frames within +/-2 GiB of _stext are compressed; others are not. */
+static void stackdepot_compression_range(struct kunit *test)
+{
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+
+	KUNIT_EXPECT_TRUE(test, stackdepot_offset_compressed(test, -0x123456));
+	KUNIT_EXPECT_TRUE(test, stackdepot_offset_compressed(test, S32_MIN));
+	KUNIT_EXPECT_TRUE(test, stackdepot_offset_compressed(test, S32_MAX));
+	KUNIT_EXPECT_FALSE(test, stackdepot_offset_compressed(test, (long)S32_MIN - 1));
+	KUNIT_EXPECT_FALSE(test, stackdepot_offset_compressed(test, (long)S32_MAX + 1));
+}
+
+static void stackdepot_compressed_frames(struct kunit *test)
+{
+	unsigned long compressible[3], mixed[3], fetched[3];
+	depot_stack_handle_t compressed_handle, mixed_handle;
+	struct stack_record *record;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(compressible); i++)
+		compressible[i] = stackdepot_test_frame(0x100 + i);
+	memcpy(mixed, compressible, sizeof(mixed));
+	mixed[1] = stackdepot_raw_frame(0x101);
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+
+	compressed_handle = stack_depot_save(compressible,
+					     ARRAY_SIZE(compressible), GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, compressed_handle, (depot_stack_handle_t)0);
+	mixed_handle = stack_depot_save(mixed, ARRAY_SIZE(mixed), GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, mixed_handle, (depot_stack_handle_t)0);
+	/* Equal payloads must not make different stacks compare equal. */
+	KUNIT_EXPECT_NE(test, compressed_handle, mixed_handle);
+	KUNIT_EXPECT_EQ(test, stack_depot_save(compressible, ARRAY_SIZE(compressible),
+					       GFP_KERNEL), compressed_handle);
+
+	record = __stack_depot_get_stack_record(compressed_handle);
+	KUNIT_ASSERT_NOT_NULL(test, record);
+	KUNIT_EXPECT_TRUE(test, record->flags & STACK_RECORD_COMPRESSED);
+	record = __stack_depot_get_stack_record(mixed_handle);
+	KUNIT_ASSERT_NOT_NULL(test, record);
+	KUNIT_EXPECT_FALSE(test, record->flags & STACK_RECORD_COMPRESSED);
+
+	KUNIT_EXPECT_EQ(test, stack_depot_fetch_into(compressed_handle, fetched,
+						     ARRAY_SIZE(fetched)),
+			(unsigned int)ARRAY_SIZE(compressible));
+	KUNIT_EXPECT_MEMEQ(test, fetched, compressible, sizeof(compressible));
+	KUNIT_EXPECT_EQ(test, stack_depot_fetch_into(mixed_handle, fetched,
+						     ARRAY_SIZE(fetched)),
+			(unsigned int)ARRAY_SIZE(mixed));
+	KUNIT_EXPECT_MEMEQ(test, fetched, mixed, sizeof(mixed));
+}
+
+/* Evictable records are max-size, so their frames are not compressed. */
+static void stackdepot_get_record_not_compressed(struct kunit *test)
+{
+	unsigned long entries[3], fetched[3];
+	depot_stack_handle_t handle;
+	struct stack_record *record;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(entries); i++)
+		entries[i] = stackdepot_test_frame(0x200 + i);
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+
+	handle = stack_depot_save_flags(entries, ARRAY_SIZE(entries), GFP_KERNEL,
+					STACK_DEPOT_FLAG_CAN_ALLOC |
+					STACK_DEPOT_FLAG_GET);
+	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
+	record = __stack_depot_get_stack_record(handle);
+	KUNIT_ASSERT_NOT_NULL(test, record);
+	KUNIT_EXPECT_FALSE(test, record->flags & STACK_RECORD_COMPRESSED);
+	KUNIT_EXPECT_EQ(test, stack_depot_fetch_into(handle, fetched,
+						     ARRAY_SIZE(fetched)),
+			(unsigned int)ARRAY_SIZE(entries));
+	KUNIT_EXPECT_MEMEQ(test, fetched, entries, sizeof(entries));
+	stack_depot_put(handle);
+}
+#endif
+
 /* stack_depot_snprint() must match stack_trace_snprint(), with truncation. */
 static void stackdepot_snprint_matches_stack_trace(struct kunit *test)
 {
@@ -117,6 +228,11 @@ static struct kunit_case stackdepot_test_cases[] = {
 	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
 	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
 	KUNIT_CASE(stackdepot_snprint_matches_stack_trace),
+#ifdef CONFIG_64BIT
+	KUNIT_CASE(stackdepot_compression_range),
+	KUNIT_CASE(stackdepot_compressed_frames),
+	KUNIT_CASE(stackdepot_get_record_not_compressed),
+#endif
 	{}
 };
 
-- 
2.43.0

