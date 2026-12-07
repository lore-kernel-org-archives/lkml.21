Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650700;
	b=khc/I5eYecFHbJ1w3iSQPxd61Sfo+18SnffzM7jeOqDaDppgOV6IJYcSYgfhu7w1lMwH
	 is1TZgrZP+kPghRd2LnHrAsWDUadoUwH8cosVzv70KMKgTE6Cmy1Z/39Nbg4MsoE15jJW
	 4mB3fBMIj8OB0fbS0/6e9+KuStiTp0WMljear1Uzlx/my/F1iHAt8n3xDs0zYJmKvsUeL
	 YmAF5+xXSH1NAg5BLCdT8F9md7Wv5gNggXEOtLJqGgFSa+Y1URhpzYikXUutocfVeZYPd
	 WehgJ9BylWbRT873c/VH1SWQtgyCp1yOAn+iiVvMG5O6qEbwFblvRv7SHFFXk7sUH7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eMKilXOc8iF9aDdrmQW0L2QZLW9z0erSCAgXdVbBET0=;
	b=fCUHb8SToDzU52PK5fEhxDNyihTrqxeu/nS00E8NBiK7dggz9TpzvgM8QzDJPcUt1sGs
	 UjiNYQTmnSsMVw22p+LG4WTirOiyEQvaOLrv6E4ra0e1yi7Khw15pFTl91yfEkjgAax6j
	 LJoNCegX9LPIMIZt3MCl9UyxrZHkX/vMnxemer9wRH6LYY64O+Ob2cIxiExPCh6ONDjWF
	 aP7sLM6K+lGRvF9uPBX8kb7pSVO0FL57n/Ri2cl+BDPj7pFBZyC9wg+gxWcEoZZbMeNpt
	 qITYSiQ1PthvxXeMdDrBk25qKnOgQBn/y8nA06HKvA1V9jc9IIRY2N+tphbOaEz7fxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Byi5t3JO;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18417606A685
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18417606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Byi5t3JO
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so2731878f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650698; x=1797255498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eMKilXOc8iF9aDdrmQW0L2QZLW9z0erSCAgXdVbBET0=;
        b=Byi5t3JOKy/VMOjwKbkss1ntddpXEP38fmzegBO7ymoFxk/85slO/ChfsSATAw+Hhg
         u2DRPj9ZbfAI9plbvo33TAYq7ecWTPrySLXY0EL2GLyFePZSQppI+0zgsVQkREckglya
         +HbXtdTDwSqR3zJvnfqrv//9kv4Q66ZTvLskJFYQujDIEgL37F4N8Mo82IZGCX2g1Oe7
         LwsNgVTakDvKDVQnCMrGYpJY3cMa8vXJ2mRunKAdFp2Rfh03O43CT1XDvY0KtaYwE/nc
         p9iEI2qDXS/zFwA9boIgKB1vi/C/+j7GyVg9/to7TVoa4GRrCm3OmpRo3X8Y3KVfKgss
         8XiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650698; x=1797255498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eMKilXOc8iF9aDdrmQW0L2QZLW9z0erSCAgXdVbBET0=;
        b=fLhiw2bXIuEuwmBqOrHLakpn6TBxP10xpdz2dOJEz/HcbbDUWmCvHPmGgtoQ6Yf8/D
         +8nmjEowvTy71lU1jgKuF+wmM5wkAGTJGGL+oSQqpnBoEeoX3oTBbqWyuNru/35ZsTX3
         rUA7yruIbvZlbvnNjKZ0JUkICY/fbNl2zMz80UQB1h0crWw6yse+xpUNvHS86bKjQeIk
         CDfw3qMv8FzWX5V6C5jRRcLIrv+wh9MAZmQ9hLLDUvKxXyue/Adn2EgTY9sPt6htD91N
         xX0ZiIqlDF0D6l+RAAlRsAUJYLdvsBwhPl4mOE7MiSA7mqIu7wKZ8UxuWo8a1diueqEI
         +Wxg==
X-Forwarded-Encrypted: i=1; AL+hErEKhGEoxNKQ/7t3cx9qRq/jWSWVVyyZdxub0Tvj/OSm6GAGUq7EWTAu636/Y6CsoMAiNFcJoDwEifCSlMg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cwC5iPWaLrKspMQTH6JaNCtCXG9eHC3yFWWfOlXXHXlRqdzL9
	ok0bFK6eVN3P+wBO78U7YnKuVbhG2/j/lt5GVhlG4buSHMLqIsihTbqkn9jFeZqZNEk=
X-Gm-Gg: AZFdTZdFp3+MpiAzKYRt4o1N7Ldk74f0YrCxUeX9i2KdXg5O1f11JSlDC9fndHVkKmU
	iO/8ZkTb54Ozkwykgo3VAE/5NFQYnQPqhQgnRQvRD7a9UXwF+b1NNACkCPmuObqUDRF7Jafc4LO
	EKZjLfeRCvHv205nBNwdR1lN5Y9/irOJhSOyk8imxuSZc2MVJ4cvXvhkh8RO99/NpYTnUINuMfB
	BBHppXo0KrJEs7SGE9eOWAv7Mnl4UoCoK/scj0m0kglA1BDBtfSYnIG9q1EGNv0AOfn497IRMq4
	dinO+jZZfUDJ19S2/BxKgI1C7pBS7QaEWLxeemtyBt24upVC80WX2QYYNusCKkj4yMFP6JFQeFm
	jzsW9u4MrcA3a07dnuDxtVeYdMNNUk9S+ZLnOSnBZEuWzdk6Lb8HU2dTdcG781NwDjq65y4X+h4
	jWruzWL2LTLumsYVzs+bzJJ0uCQBgr2s5M8hfFTyJX1mo17SyexhMPwoBgxFqOedlb1B4xtFVow
	HTo7biBuYvD9ZuJkBzfMwE0WhHaCqhlC+wg3wqdDz2ymCkKASmjWbJbUxi5NTI2ElOdXgZyGFNq
	5O1mayB81IoXzvq27jFnrSP5V5SzddSRIwxsm3Xq6PsG4ksD0qqy
X-Received: by 2002:a05:600c:628b:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bbeb8d43f9mr206640005e9.20.1796650698414;
        Mon, 07 Dec 2026 05:38:18 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:17 -0800 (PST)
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
Subject: [PATCH v5 04/10] kmsan: use stack_depot_fetch_into() for origin reports
Date: Mon,  7 Dec 2026 13:38:01 +0000
Message-ID: <20261207133807.3175503-5-matt@readmodwrite.com>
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

KMSAN stores ordinary origin stacks and synthetic alloca and chain origins
in stack depot and retains the resulting persistent handles. Once a later
patch stores compressed frames, these handles can refer to records whose
frames must be decompressed before use, while kmsan_print_origin() still
relies on the pointer-returning stack_depot_fetch() API.

Use one KMSAN_STACK_DEPTH array to materialize each origin and chained
stack in turn. Preserve the chain's head and next-origin handles before
reusing the array for the chained stack. The array covers both the regular
save limit and the smaller synthetic records.

Pass the scratch array into a common origin-printing helper. Keep local
storage for standalone kmsan_print_origin() calls, but let kmsan_report()
reuse its existing stack_entries array after printing the report stack.
With x86-64 Clang 19, the regular nested report path uses 752 bytes, below
its 768-byte size before this conversion.

lib/stackdepot.c is uninstrumented, so stack_depot_fetch_into() unpoisons
the successfully copied range before returning it to KMSAN. Remove the
now-redundant explicit unpoisoning of chained entries. Origin depth and
use-after-free metadata remain in the handle's extra bits and are
unchanged.

Update test_stackdepot_roundtrip() to use caller-owned storage while
retaining its frame-count and kmsan_check_memory() checks. This verifies
that the copy-out API returns initialized entries to instrumented callers.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/kmsan/kmsan_test.c |  4 ++--
 mm/kmsan/report.c     | 28 ++++++++++++++++------------
 2 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/mm/kmsan/kmsan_test.c b/mm/kmsan/kmsan_test.c
index 31f47cc4dab4..7c04e4b21873 100644
--- a/mm/kmsan/kmsan_test.c
+++ b/mm/kmsan/kmsan_test.c
@@ -669,7 +669,7 @@ static void test_long_origin_chain(struct kunit *test)
  */
 static void test_stackdepot_roundtrip(struct kunit *test)
 {
-	unsigned long src_entries[16], *dst_entries;
+	unsigned long src_entries[16], dst_entries[16];
 	unsigned int src_nentries, dst_nentries;
 	EXPECTATION_NO_REPORT(expect);
 	depot_stack_handle_t handle;
@@ -680,7 +680,7 @@ static void test_stackdepot_roundtrip(struct kunit *test)
 		stack_trace_save(src_entries, ARRAY_SIZE(src_entries), 1);
 	handle = stack_depot_save(src_entries, src_nentries, GFP_KERNEL);
 	stack_depot_print(handle);
-	dst_nentries = stack_depot_fetch(handle, &dst_entries);
+	dst_nentries = stack_depot_fetch_into(handle, dst_entries, ARRAY_SIZE(dst_entries));
 	KUNIT_EXPECT_TRUE(test, src_nentries == dst_nentries);
 
 	kmsan_check_memory((void *)dst_entries,
diff --git a/mm/kmsan/report.c b/mm/kmsan/report.c
index d6853ce08954..0770658ba932 100644
--- a/mm/kmsan/report.c
+++ b/mm/kmsan/report.c
@@ -83,9 +83,9 @@ static char *pretty_descr(char *descr)
 	return report_local_descr;
 }
 
-void kmsan_print_origin(depot_stack_handle_t origin)
+static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
+					unsigned long *entries)
 {
-	unsigned long *entries = NULL, *chained_entries = NULL;
 	unsigned int nr_entries, chained_nr_entries, skipnr;
 	void *pc1 = NULL, *pc2 = NULL;
 	depot_stack_handle_t head;
@@ -97,7 +97,8 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 		return;
 
 	while (true) {
-		nr_entries = stack_depot_fetch(origin, &entries);
+		nr_entries =
+			stack_depot_fetch_into(origin, entries, KMSAN_STACK_DEPTH);
 		depth = kmsan_depth_from_eb(stack_depot_get_extra_bits(origin));
 		magic = nr_entries ? entries[0] : 0;
 		if ((nr_entries == 4) && (magic == KMSAN_ALLOCA_MAGIC_ORIGIN)) {
@@ -123,14 +124,10 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 			origin = entries[2];
 			pr_err("Uninit was stored to memory at:\n");
 			chained_nr_entries =
-				stack_depot_fetch(head, &chained_entries);
-			kmsan_internal_unpoison_memory(
-				chained_entries,
-				chained_nr_entries * sizeof(*chained_entries),
-				/*checked*/ false);
-			skipnr = get_stack_skipnr(chained_entries,
-						  chained_nr_entries);
-			stack_trace_print(chained_entries + skipnr,
+				stack_depot_fetch_into(head, entries,
+						       KMSAN_STACK_DEPTH);
+			skipnr = get_stack_skipnr(entries, chained_nr_entries);
+			stack_trace_print(entries + skipnr,
 					  chained_nr_entries - skipnr, 0);
 			pr_err("\n");
 			continue;
@@ -147,6 +144,13 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 	}
 }
 
+void kmsan_print_origin(depot_stack_handle_t origin)
+{
+	unsigned long entries[KMSAN_STACK_DEPTH];
+
+	kmsan_print_origin_with_buf(origin, entries);
+}
+
 void kmsan_report(depot_stack_handle_t origin, void *address, int size,
 		  int off_first, int off_last, const void __user *user_addr,
 		  enum kmsan_bug_reason reason)
@@ -193,7 +197,7 @@ void kmsan_report(depot_stack_handle_t origin, void *address, int size,
 			  0);
 	pr_err("\n");
 
-	kmsan_print_origin(origin);
+	kmsan_print_origin_with_buf(origin, stack_entries);
 
 	if (size) {
 		pr_err("\n");
-- 
2.43.0

