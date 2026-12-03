Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311524;
	b=04CKp7+DZxF8DQHeOr8aiheAvR87qAwM65s2ke2iB20w3Tng4iY+e9cotIAN0d3k0PLO
	 acHuFQWQft8BsV/ZEbdGVRiFHh1tQOZVC6GpdHFcmuoqvG8ae15PK/BYEoGGOHGIsKA3x
	 coTaUTmup/r3x5jbsaMEenAN4e7GW1QV+TwA2uqsR0tCzkMx3VSdN12oGg0kEfJMAnEQ5
	 Qnq7guPBtvV3+R1IazM+HhRjd4mrLi3/PlSQITKAvk2lWTqbjoYs4v7CSc3rTbDSVFgO+
	 b57AmU5vD3nCrebQCjEdch/URNA4gv/5oaad99dmAuVKsQB8UsAK2YTk+verhdseWMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311524;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZHKtmx4NNpDiRDG0xqbYZT/rahqhwZPdKoPyUU0pw7g=;
	b=hpFaaq4Rt3bVVhR4z3rXPHifGBxetK46N5mjI2foRI8i79plnYi5ogiGUHMqnwZQj5KN
	 wXsfomPbr7BWUP7a4321kV9T5FR9oe6cjKO5Z9d5O/ZbyzMOYPYlxBJDFAveYYRsieL6l
	 GALGCvq82/iEsajFs9m7oFV1efcWL5nQ4+ZNsIixxjIWY5SABsw5PHwCslfieFWgeUzIT
	 8vMK1GDFFeDlxBo1GOKbdOmKgQGfuIW9jLyvPyegnmu5gOsaN336e+rabbpuK0CINL8te
	 9sZhKzUlnAGqAt+kUfbEgKrCwOotax4x5iO077x+NYH97nH713ltQ0WHnNeaDO3eDIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="GsbsAKF/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C656606A686
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C656606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GsbsAKF/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D72CA1570;
	Thu,  3 Dec 2026 07:25:20 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 88E013F7D8;
	Thu,  3 Dec 2026 07:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796311523; bh=oDxU1EAB/KDJgy2myOs7E2OhIaNzhgXUDSwvJeVejuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GsbsAKF/0uipgnKF5S+m+v2b9pnovS0y0MuvUcwLiiYff5neWk0eS1WFGtYYQ7ojf
	 o8+cIChWZXHtMkn/h7oSBXh2JTgkSBpucloK3c/9B7ayloShmoS5XT58bYXkI4pN2A
	 xgDYBx9AajL7iaKkT+s7Nj8/YIpnScu59oZvMl2o=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] mm: kmemleak: annotate the lockless accesses to the enable flags
Date: Thu,  3 Dec 2026 15:25:14 +0000
Message-ID: <20261203152515.2270778-4-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203152515.2270778-1-catalin.marinas@arm.com>
References: <20261203152515.2270778-1-catalin.marinas@arm.com>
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

kmemleak_enabled and kmemleak_free_enabled are read without a lock in
the kmemleak callbacks while kmemleak_disable() and
kmemleak_do_cleanup() clear them. Use READ_ONCE() and WRITE_ONCE() for
these accesses. No functional change.

Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 46 +++++++++++++++++++++++-----------------------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 0fd3ea174367..9af4fbf704a1 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -315,7 +315,7 @@ static void hex_dump_object(struct seq_file *seq,
 	 * Frees are no longer tracked, so the object may have been freed or
 	 * unmapped. The callers hold scan_mutex, under which the flag is cleared.
 	 */
-	if (!kmemleak_free_enabled)
+	if (!READ_ONCE(kmemleak_free_enabled))
 		return;
 
 	if (object->flags & OBJECT_PERCPU)
@@ -1121,7 +1121,7 @@ void __ref kmemleak_alloc(const void *ptr, size_t size, int min_count,
 {
 	pr_debug("%s(0x%px, %zu, %d)\n", __func__, ptr, size, min_count);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		create_object((unsigned long)ptr, size, min_count, gfp);
 }
 EXPORT_SYMBOL_GPL(kmemleak_alloc);
@@ -1140,7 +1140,7 @@ void __ref kmemleak_alloc_percpu(const void __percpu *ptr, size_t size,
 {
 	pr_debug("%s(0x%px, %zu)\n", __func__, ptr, size);
 
-	if (kmemleak_enabled && ptr && !IS_ERR_PCPU(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR_PCPU(ptr))
 		create_object_percpu((__force unsigned long)ptr, size, 1, gfp);
 }
 EXPORT_SYMBOL_GPL(kmemleak_alloc_percpu);
@@ -1162,7 +1162,7 @@ void __ref kmemleak_vmalloc(const struct vm_struct *area, size_t size, gfp_t gfp
 	 * A min_count = 2 is needed because vm_struct contains a reference to
 	 * the virtual address of the vmalloc'ed block.
 	 */
-	if (kmemleak_enabled) {
+	if (READ_ONCE(kmemleak_enabled)) {
 		create_object((unsigned long)area->addr, size, 2, gfp);
 		object_set_excess_ref((unsigned long)area,
 				      (unsigned long)area->addr);
@@ -1181,7 +1181,7 @@ void __ref kmemleak_free(const void *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_free_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_free_enabled) && ptr && !IS_ERR(ptr))
 		delete_object_full((unsigned long)ptr, 0);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free);
@@ -1199,7 +1199,7 @@ void __ref kmemleak_free_part(const void *ptr, size_t size)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		delete_object_part((unsigned long)ptr, size, 0);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free_part);
@@ -1215,7 +1215,7 @@ void __ref kmemleak_free_percpu(const void __percpu *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_free_enabled && ptr && !IS_ERR_PCPU(ptr))
+	if (READ_ONCE(kmemleak_free_enabled) && ptr && !IS_ERR_PCPU(ptr))
 		delete_object_full((__force unsigned long)ptr, OBJECT_PERCPU);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free_percpu);
@@ -1235,7 +1235,7 @@ void __ref kmemleak_update_trace(const void *ptr)
 
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (!kmemleak_enabled || IS_ERR_OR_NULL(ptr))
+	if (!READ_ONCE(kmemleak_enabled) || IS_ERR_OR_NULL(ptr))
 		return;
 
 	object = find_and_get_object((unsigned long)ptr, 1);
@@ -1267,7 +1267,7 @@ void __ref kmemleak_not_leak(const void *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		make_gray_object((unsigned long)ptr);
 }
 EXPORT_SYMBOL(kmemleak_not_leak);
@@ -1284,7 +1284,7 @@ void __ref kmemleak_transient_leak(const void *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		reset_checksum((unsigned long)ptr);
 }
 EXPORT_SYMBOL(kmemleak_transient_leak);
@@ -1298,7 +1298,7 @@ void __ref kmemleak_ignore_percpu(const void __percpu *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR_PCPU(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR_PCPU(ptr))
 		make_black_object((unsigned long)ptr, OBJECT_PERCPU);
 }
 EXPORT_SYMBOL_GPL(kmemleak_ignore_percpu);
@@ -1316,7 +1316,7 @@ void __ref kmemleak_ignore(const void *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		make_black_object((unsigned long)ptr, 0);
 }
 EXPORT_SYMBOL(kmemleak_ignore);
@@ -1336,7 +1336,7 @@ void __ref kmemleak_scan_area(const void *ptr, size_t size, gfp_t gfp)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && size && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && size && !IS_ERR(ptr))
 		add_scan_area((unsigned long)ptr, size, gfp);
 }
 EXPORT_SYMBOL(kmemleak_scan_area);
@@ -1354,7 +1354,7 @@ void __ref kmemleak_no_scan(const void *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		object_no_scan((unsigned long)ptr);
 }
 EXPORT_SYMBOL(kmemleak_no_scan);
@@ -1370,7 +1370,7 @@ void __ref kmemleak_alloc_phys(phys_addr_t phys, size_t size, gfp_t gfp)
 {
 	pr_debug("%s(0x%px, %zu)\n", __func__, &phys, size);
 
-	if (kmemleak_enabled)
+	if (READ_ONCE(kmemleak_enabled))
 		/*
 		 * Create object with OBJECT_PHYS flag and
 		 * assume min_count 0.
@@ -1390,7 +1390,7 @@ void __ref kmemleak_free_part_phys(phys_addr_t phys, size_t size)
 {
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
-	if (kmemleak_enabled)
+	if (READ_ONCE(kmemleak_enabled))
 		delete_object_part((unsigned long)phys, size, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_free_part_phys);
@@ -1404,7 +1404,7 @@ void __ref kmemleak_ignore_phys(phys_addr_t phys)
 {
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
-	if (kmemleak_enabled)
+	if (READ_ONCE(kmemleak_enabled))
 		make_black_object((unsigned long)phys, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_ignore_phys);
@@ -1533,7 +1533,7 @@ static void pointer_update_refs(struct kmemleak_object *scanned,
  */
 static int scan_should_stop(void)
 {
-	if (!kmemleak_enabled)
+	if (!READ_ONCE(kmemleak_enabled))
 		return 1;
 
 	/*
@@ -2413,14 +2413,14 @@ static ssize_t kmemleak_write(struct file *file, const char __user *user_buf,
 		return ret;
 
 	if (strncmp(buf, "clear", 5) == 0) {
-		if (kmemleak_enabled)
+		if (READ_ONCE(kmemleak_enabled))
 			kmemleak_clear();
 		else
 			__kmemleak_do_cleanup();
 		goto out;
 	}
 
-	if (!kmemleak_enabled) {
+	if (!READ_ONCE(kmemleak_enabled)) {
 		ret = -EPERM;
 		goto out;
 	}
@@ -2523,7 +2523,7 @@ static void kmemleak_do_cleanup(struct work_struct *work)
 	 * the memory accesses below is guaranteed by the kthread_stop()
 	 * function.
 	 */
-	kmemleak_free_enabled = 0;
+	WRITE_ONCE(kmemleak_free_enabled, 0);
 	mutex_unlock(&scan_mutex);
 
 	if (!kmemleak_found_leaks)
@@ -2545,13 +2545,13 @@ static void kmemleak_disable(void)
 		return;
 
 	/* stop any memory operation tracing */
-	kmemleak_enabled = 0;
+	WRITE_ONCE(kmemleak_enabled, 0);
 
 	/* check whether it is too early for a kernel thread */
 	if (kmemleak_late_initialized)
 		schedule_work(&cleanup_work);
 	else
-		kmemleak_free_enabled = 0;
+		WRITE_ONCE(kmemleak_free_enabled, 0);
 
 	pr_info("Kernel memory leak detector disabled\n");
 }
