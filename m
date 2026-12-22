Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956702;
	b=VfYMsepepv9JXs+NhcSvIUpZu57px6MZCUeVD/G6Duuboc/WD35AHShZXQNi5DUr1x/x
	 lhV5D73cZ6SmOnB67skyy9oUZcCJrYFSO+7/r+cpttJgETJAC5HavUGqdMfIZ5EnksGkY
	 ilgQsaq0tQq7UROZtSjRj4u8aGFWmhmcCIh/txOO8lu3n4LN23AnmCTMmAZZ0vVURoI4Q
	 gxr8ovKexNv7TWgwObWrG1aYirQJgx5UTRNg6LIFaoWGlVFg1q361HkGbllJRGKmz/yoZ
	 2MeXcQq8cHPcT9HV4v0QORA6wDBUGALIyssUIhVqhvUjWovEsOsiGWJV8t88zgv8+8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QRPb1bdPEJaSuViM8MiNbfK3TSX7/6vAYykVhh9RMZs=;
	b=yE4dgGRKpPOxlrS0HnXnz4ne+MZbsOil4TU0GN3PoxwQGf7r3/E36WCWTq1aGxOYfu4T
	 69D7gSrogpbhpA9ziiqMAo9NUPK8plL+YZeDmaLNxOXtHOfS0cfws06CvkFBmKhAzGKUO
	 RHUTz2kIfOvE5GQBaSp4SQS1ySEJrRTSk+Ho/rH5bHZthI2MLCnI2XK2/hJzCRgV0CIg8
	 oQ1xKXo7OqOwVj72hol5p8C6Kk3F4R9myuDa3/+atabUYJGRkXIEHFJFR4cniSFggwa06
	 V4D9XWSFq+Ra1ISMo/Fe4QAaQViWEwUtiqoZBk5FXCma+sCSE1hv7rxXiZyH1sQTmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F8qEovSL;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32216606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32216606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F8qEovSL
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so5669285e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956700; x=1798561500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QRPb1bdPEJaSuViM8MiNbfK3TSX7/6vAYykVhh9RMZs=;
        b=F8qEovSLID2FZBQ7UvZxPxqq72KljdUUDSxTVpgxbEa2pLkcdhUEQAQgSMf44tVG+P
         YixPiU5R1e48vXLA8xstStBi9oZNljsXoo+M5JJ3EhcPPNfk9NMtKxIaaByjSUk0N+jw
         GjoUPDYg+FZGypuaSwZs+f2nM/xN4gj5DWk8fqaoj7C/g518/gp9ZOqHKASGVCuOPRyA
         Q4BWv62WnFPpQGlFpUOFHs3uH5T4GNVDUyEqgg/gXsBucGFsyo0qvKMn/BsMJN5y+zyu
         q28SA8hgLyvS48Zu6aHAkOFWbg5ahxBRWJA3B3kLMyO7KuOiu3nxLUGv+sjz3ZR7yuvq
         GeRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956700; x=1798561500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRPb1bdPEJaSuViM8MiNbfK3TSX7/6vAYykVhh9RMZs=;
        b=UwXlzuP/CfdSsLkr1MUj0Z2qqlwptqXoYX+xQ6FgsTpeS+Rgx8hDKvtO5PsWQ4HmtZ
         XmYGuQjWVXDvYWHj08LyO7H42UxDSgXL14+82nlgJdzno0xUgCaIK3DwpF7+ll2TCckB
         USkCohYLyoE7ftCU0pEXHq3KlKr2QyF/yMhPlcc6Wop6hNsARlgdn0m4kicEuMqBsA/6
         6tO5zagAxv3DkKO6iGiZJ2VQrquC3b09Xn68bNo90gJ3s0gKzG20/mylM+rrnglMT7u/
         GzZU9vsfFpY+FzOTpx1tNE6Lhq7cDpWL/J2D9oZa63nsnE1hztK+FHh6sRRt1RE62eVB
         oo8g==
X-Forwarded-Encrypted: i=1; AL+hErHlg4huDic0e3hJJS/aWVtRWcVygJxkP7ExdtaLrw/gadLVve8jzd0kfnUk5bxmedMiiC5gkaQTnmNSCGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtOTM3PxbQULvWpZKDaaUgkCm2osPDlrt2UlXf5xCg4LFG02n2
	kBZImtuBrRi5C7uLFVOpoVEI0WyF6dLU+GcnGvRocUsthGXTNr86JABCp2DOZC/LCxg=
X-Gm-Gg: AZFdTZeT3GUfhrimZ7MplM4+JyRGv3VfNiaRC/TGPwWCtNIiIwl0tUar/RcJI0LoBG1
	kJW6kohXx+286R1O73h6hBN6R1gHgkp/QBiYC9apgrtCjV2539YkKr3veGhVcrJXWuf3xj/gVZg
	9zya+tteP4BUWqEoUNan2SgztWqJ8xcddnqgwbyy2bNSXF9J1gzkty573cvXllSfE8LQxUtqm8B
	7ca1LIIcZEyz0r2fQfm37RKviw2G5j97VA1fmuj8lYhWpQtqQYX8AE1TUaVVdm0Q3s/W8dmFR93
	STjngtzAWP/Yzg4GbWTFh/MoF4L0AqibfeLlLC1CWJKGrLKDLGVBRVAuqDKCZbB7tze3RYM7mIM
	Jizbj2fPJY+lfXj/b+80cus6Mbnm30cn5c6ffQEjfY/5Ef/BnuIB4WLFHubb8N2Ul8+nkcjOmkl
	LxM691JX93adx0jt5ty97VRSMm/oI3Z+WfNrTOM0FnFo+nv9yUAducb74kOb59cRkLHcCz84t7X
	OrhozihFLoZYS2sswES3ySQhYJnM6OkYs7redKuRlgnz4mitNzSyan/ksmyH6v/DHQks4Ql4C2e
	+9AosfZto+E/7YMNOv3y87Fv38dt30eQtUAwsmlYCd2awnrdtFB1x2IhWvmD/FUoFrCJ9b4IOAq
	oLA==
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bdcf8b9130mr50537595e9.25.1797956700144;
        Tue, 22 Dec 2026 08:25:00 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:59 -0800 (PST)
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
Subject: [PATCH v6 04/10] kmsan: use stack_depot_fetch_into() for origin reports
Date: Tue, 22 Dec 2026 16:24:45 +0000
Message-ID: <20261222162451.986282-5-matt@readmodwrite.com>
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
[mfleming: reworded for compressed frames, pass the buffer size to
 kmsan_print_origin_with_buf()]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 mm/kmsan/kmsan_test.c |  4 ++--
 mm/kmsan/report.c     | 29 +++++++++++++++++------------
 2 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/mm/kmsan/kmsan_test.c b/mm/kmsan/kmsan_test.c
index 31f47cc4dab40..7c04e4b21873d 100644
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
index d6853ce089541..3cedaa0afddc1 100644
--- a/mm/kmsan/report.c
+++ b/mm/kmsan/report.c
@@ -83,9 +83,10 @@ static char *pretty_descr(char *descr)
 	return report_local_descr;
 }
 
-void kmsan_print_origin(depot_stack_handle_t origin)
+static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
+					unsigned long *entries,
+					unsigned int max_entries)
 {
-	unsigned long *entries = NULL, *chained_entries = NULL;
 	unsigned int nr_entries, chained_nr_entries, skipnr;
 	void *pc1 = NULL, *pc2 = NULL;
 	depot_stack_handle_t head;
@@ -97,7 +98,8 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 		return;
 
 	while (true) {
-		nr_entries = stack_depot_fetch(origin, &entries);
+		nr_entries =
+			stack_depot_fetch_into(origin, entries, max_entries);
 		depth = kmsan_depth_from_eb(stack_depot_get_extra_bits(origin));
 		magic = nr_entries ? entries[0] : 0;
 		if ((nr_entries == 4) && (magic == KMSAN_ALLOCA_MAGIC_ORIGIN)) {
@@ -123,14 +125,10 @@ void kmsan_print_origin(depot_stack_handle_t origin)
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
+						       max_entries);
+			skipnr = get_stack_skipnr(entries, chained_nr_entries);
+			stack_trace_print(entries + skipnr,
 					  chained_nr_entries - skipnr, 0);
 			pr_err("\n");
 			continue;
@@ -147,6 +145,13 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 	}
 }
 
+void kmsan_print_origin(depot_stack_handle_t origin)
+{
+	unsigned long entries[KMSAN_STACK_DEPTH];
+
+	kmsan_print_origin_with_buf(origin, entries, KMSAN_STACK_DEPTH);
+}
+
 void kmsan_report(depot_stack_handle_t origin, void *address, int size,
 		  int off_first, int off_last, const void __user *user_addr,
 		  enum kmsan_bug_reason reason)
@@ -193,7 +198,7 @@ void kmsan_report(depot_stack_handle_t origin, void *address, int size,
 			  0);
 	pr_err("\n");
 
-	kmsan_print_origin(origin);
+	kmsan_print_origin_with_buf(origin, stack_entries, KMSAN_STACK_DEPTH);
 
 	if (size) {
 		pr_err("\n");
-- 
2.43.0

