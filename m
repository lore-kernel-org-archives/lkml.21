Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612967;
	b=kmDNW6GOgObC8p7HubT6dDu5GlWCnNjq6vZCTuFDFa0CKn+xZW53J0jQMmA7G2edqfMO
	 8D4vgu5qahi/xMEihsAazYLdEGS74m8y9FUNk2yw95FLENsEpSSOGYGz3WRnUcDbqIhxd
	 4Vm17tpNRTYgqUbx02zsU+ISvEfA0qZ97/lspXJNzaKfpm3SeQS6gYc6Vcak08b+USouB
	 WxBGeXMxFRggwUVwnguQpzt/Fg+msQ6iYbE05oluLERqtXOCGsj+R45gIOWJjGQQkQVxg
	 QADzwszBQzZ5aOlsJI1xyekFSRdsVLZcEFfWDA8C9GnmlgCj8KxYF182u55D9v0bSmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
	b=DlGvltxEDavvNOdkAtZ99ZGkwTC5AaDTKQNGI0Qh7QeCa+kpdyA1IAPUj/QB9Jr7wjf9
	 q5iEZb1yVTkHnN1aF4NFfWDraj0CWxDUXlbRhK8fN/Kkp4TPq1SS12ykKllxKj/Ta02Kq
	 zrqxaHPAJRVufOVA13DwJh+BTqMdM0RK4SVDTXjHi99c10q5t7Nlu2knCzCHi0X5Evx/o
	 4BLVAhoIjgdKTcElAYjoihPRKommPdoSeDkzHkWjFmNaJWgvsc16PJNvtdrK82zZlK8Ne
	 ymSuRyLWdZDcaQoJ7jMfe0LO/7zkNOu7foNP3n0kVB0CZQ6w7czlDzyd/zUsnN9w9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Tqob9Ppl;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0A9606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Tqob9Ppl
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b5f67966adso24172507b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612967; x=1797217767; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
        b=Tqob9Pplli4TlUWwk/BJ9fFHjnGEW0vtu6y+bcgST7ZmnF/xX4hFrRrDwGq/dr2yBY
         b9slJUSmjmQBik86FD7OvQEtx/Q/5J4B3UFtbeCddzNqeILjzYboMbznUqV2fIym0nA7
         YdsLJbOYLlYNOnefXw25YAC1EcB6ybiIS7GTQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612967; x=1797217767;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
        b=hMjQ4TqodKeyGBaOimqjB/wH6dJ5gIVKUwWhmUGHmEWkoar1Wh8z/pnzC+VmNHceVQ
         u/t5q84JzTvQUFVofFq8V6GBRX7MCIXIcgIdoQ4TFFPgXSfCu/vcozEisa17D5aIr8il
         WvqsVU3gpRjg9h8NWmtcikHciXdS8dECAd1RlsvVV3t8/06whmLh5fS+0Xw6sDnZsLAv
         TWuhXYUu2yL17fBtTvrD3GFEG8PdsEK7TOWpaWXGvx1Fw9ztDfQKJjEoeEoJma3DAx5p
         RrXN/U2Ch8/6Ha7Za8rcsquGN+46yutH+bUPxjw2jwFnpLlNECGxaS6uagqy3lTfK4Bw
         nfHA==
X-Forwarded-Encrypted: i=1; AL+hErFDo6c8Mc6faYyAgTSJk1Y87gSHjb1Xwo54YlhS+o9inl1Of72QKD81CwLoTXpfvS1YfIh47gymCWaRPVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfZZutVqJ3wuL5BLEq4ZpGalSRopItYBtueR+/d67YdByxEpE9
	gHlYzv+kGs990C6Ce0Xq5X/zIr3VLeUeTAGa0woWWIjTDzGcG3YELEN+BVSxP+hd++Ir9CyAt2+
	X0XR+4p8RToAvwus=
X-Gm-Gg: AZFdTZfHFQ8WNls1NkeUFFVK2j2Ji5ifsN7Bx25G0T/AbUmKnSo1Bnto0P68OlWIunO
	oj1En+GDCfKep81yIX1PNIdL84F8QoVofHYdW40JWwILLsUfnIL5mYcMoV97JjQZw0AMRAHV8yL
	NDS2oLZINx6Opn+MlSHV2Lpx0fJ9WPt67ulZLCO2BweP1RjS1IN9QI/vQJzJUSGF/oSP9l4WAOR
	/J6YfrzclB0rror7Q0enEuMDXClOvjDegIHC+FXNsihYJ3c4StsmEhq29BgYaIUfuP7QCJE+l+s
	+RZXUvB0w+5fPqrqLvalk9jrYKOdPUMDliP1HPY/rd/KFgNDLdKnEX+3gbtCOWNvLbDAjGrxBoi
	fatXIJLW3bsiRFF3WVg1H6IOnaCUfEwng6RG4LUFo+sw6WouT79yJCTUUK5rgSIPietEq3wOfDL
	I4cIH56xMGKme/SE9cc6ktD0niYfH/y+1YufZjWnWk5eziy69zrRyN9cR1wmGJRjEGBFZZBCeKW
	qOkcFKAXxRa4JmYR2FaZTNGnItNVmdOCbtNViiPx8OknA7+6t4y6CN6Of+yQm6xGO84PDJTKla0
	E2DzqDt4HZopbHiuYjjSxgvKevLrHZnSxawkom1xYrpd9gj+z5dPCM1y8dKsY8rmg17O5RBKwwJ
	/BbMkLlrJbHamL+dR+ulp7hvk0wPDxjX5q54OcXORG0mkdAhT1qJ7IG3+7gfhi9eYBje5WFVlnV
	JMRfSO1uTYU88VENSll6g08GKWVzQP1Zwg3c2Yg4vTwdan6gxbRsDw+qMkQ92PVtUu3TS4R7Pqr
	eWApudl+lU7edjHLvxNpKM=
X-Received: by 2002:a05:690c:7443:b0:8b4:c545:7cd4 with SMTP id 00721157ae682-8b660df9862mr39279597b3.66.1796612966532;
        Sun, 06 Dec 2026 19:09:26 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6603fedbcsm40285797b3.2.2026.12.06.19.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:25 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:23 -0800
Message-ID: <b888236ca1176e84a5ad3557b0adb4f1833c7e00.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 4/6] slub_kunit: Add a test for selecting SLAB_BUCKETS at
 boot
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Check that memdup_user() allocates from the memdup_user buckets when
they're on, and from the regular kmalloc caches when they're off, as
with slab_hardening=nobuckets.

Make slab_buckets_enabled global and export it to KUnit so that the
test can see it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 lib/tests/slub_kunit.c | 37 +++++++++++++++++++++++++++++++++++++
 mm/slab.h              |  2 ++
 mm/slab_common.c       |  4 +++-
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 40427f7edf4c..30820e041d34 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -9,6 +9,8 @@
 #include <linux/delay.h>
 #include <linux/perf_event.h>
 #include <linux/kprobes.h>
+#include <linux/mman.h>
+#include <linux/string.h>
 #include "../mm/slab.h"
 
 static struct kunit_resource resource;
@@ -324,6 +326,39 @@ static void test_krealloc_redzone_zeroing(struct kunit *test)
 	kmem_cache_destroy(s);
 }
 
+static void test_slab_buckets(struct kunit *test)
+{
+	unsigned long user_addr;
+	const char *name;
+	void *p;
+
+	if (!slab_buckets_enabled)
+		KUNIT_EXPECT_NULL(test, kmem_buckets_create("TestSlub_buckets",
+							    0, 0, INT_MAX, NULL));
+
+	if (!IS_ENABLED(CONFIG_MMU))
+		kunit_skip(test, "userspace allocation needs an MMU");
+
+	user_addr = kunit_vm_mmap(test, NULL, 0, PAGE_SIZE,
+				  PROT_READ | PROT_WRITE,
+				  MAP_ANONYMOUS | MAP_PRIVATE, 0);
+	KUNIT_ASSERT_NE_MSG(test, user_addr, 0, "Could not create userspace mm");
+	KUNIT_ASSERT_LT_MSG(test, user_addr, (unsigned long)TASK_SIZE,
+			    "Failed to allocate user memory");
+
+	p = memdup_user((void __user *)user_addr, 64);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, p);
+
+	name = virt_to_slab(p)->slab_cache->name;
+	if (slab_buckets_enabled)
+		KUNIT_EXPECT_TRUE_MSG(test, strstarts(name, "memdup_user-"),
+				      "allocated from %s", name);
+	else
+		KUNIT_EXPECT_TRUE_MSG(test, strstarts(name, "kmalloc-"),
+				      "allocated from %s", name);
+	kfree(p);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -517,6 +552,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_kfree_rcu_wq_destroy),
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
+	KUNIT_CASE(test_slab_buckets),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
@@ -533,5 +569,6 @@ static struct kunit_suite test_suite = {
 };
 kunit_test_suite(test_suite);
 
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
 MODULE_DESCRIPTION("Kunit tests for slub allocator");
 MODULE_LICENSE("GPL");
diff --git a/mm/slab.h b/mm/slab.h
index 47a6cc8b22ff..9fbbd6ea5755 100644
--- a/mm/slab.h
+++ b/mm/slab.h
@@ -400,6 +400,8 @@ extern struct list_head slab_caches;
 /* The slab cache that manages slab cache information */
 extern struct kmem_cache *kmem_cache;
 
+extern bool slab_buckets_enabled;
+
 /* A table of kmalloc cache names and sizes */
 extern const struct kmalloc_info_struct {
 	const char *name[NR_KMALLOC_TYPES];
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 3659ad7f3f7d..9fadd8e723ac 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -29,6 +29,7 @@
 #include <linux/memcontrol.h>
 #include <linux/stackdepot.h>
 #include <trace/events/rcu.h>
+#include <kunit/visibility.h>
 
 #include "../kernel/rcu/rcu.h"
 #include "internal.h"
@@ -418,7 +419,8 @@ EXPORT_SYMBOL(__kmem_cache_create_args);
 
 static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 
-static bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
 static void __init slab_hardening_set_all(bool on)
 {
-- 
2.56.1

