Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612971;
	b=DJv7RCouzvE/BqDbavZ7ceAupbAuVuS/uI+txeADDTDJijl7Kdkm6x4sk1r3id0QmB4n
	 RQyA4pNilYAadF1RdO1mSyIU5tEgi6la8noMT3h4CVxciSfL8yn2dQ0nHwujzgGzCHks7
	 ZSXRCsWu2Kr/H9elucmLhuOobbm2j9uuJiVcHI7vcA14Z93imjl1zT/cMK7Z3s3s9xsj4
	 Yyvjr65/3otxRS3w5LglqlUCbt2AlxTtNAY+3pGfy3coWk+pk7cYDox3pqHAJQkSWQgEg
	 WP+bHRnXUA0tSIZITy2zhwN1dEpqXi2YRr2oeqZO1+gRV/iBqJO5UdZRwkLBSNNl+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
	b=pSXyoe99PEe1KFfPOiBByZ/48a4WiklA85TSWWie4BeaXraXNT7wMLu6mkuNKKAewmZZ
	 izuofUGayI5OyMCPQkwMn4X7pN6B7veACkvSAtnz1B/b5Kh/fKSjhbOPjQ4FJwWp9GODD
	 2S46si4RgDix7dv0D1relZ0j7xSF7cO+TA65ja0ym20vOml/dEJmjdAyw644SNEgDqKgg
	 W//0U90IF4LH8VXGy0azO/ixVOtoptHAmt3TAgnVUZf3JTergkBsjBYByaMQg16uO/vBz
	 SHXJYeYUp2ggThFCdrXfwHQn5VyEyyi77n5U+ZiM2gYefJ7ogvAHEQZ+5hs0Me+tjgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RQXInv0E;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F86606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RQXInv0E
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d86f5328so18635147b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612970; x=1797217770; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
        b=RQXInv0EmyAe+CHRKoxPYE61ivWRfSLHrwjVK344Hykc5zqcciesvNdhbn5WMUqJ+H
         shTgrP9X9eE1CKnfBh3hNGUjz74m+xf64W1UN9w6SbnLa+4W/b3m7KgS4/bZotfIu38P
         9qt8noDJLZpp+gP6kxkvJPe3xVroVQevXRwpA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612970; x=1797217770;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
        b=Oc53iEcASzDnOYg3tVq4YS8jHbHFcVw28LoTWaTykmcJEkH34HgIrXsAoPg432k8g6
         wt64+cTUMn/7ml8WSfGAy6/4PU82gUziGWRVwiDuoHgN8O5l9clW3M73DGatiusG3zAY
         V5V5xC5nLCYatRpHMT+D7sSsuCG6U/52/+jKhoQ2MUtrpejKzgzZIytsa/ctPDfAKGwV
         WXBXSwnuMUXamt2MsXNkMsjTFDkYbPvaqkqiFkvgl9dc+t+SvhdZLa1XAaOxhJm2EnPn
         hL0CzASv57KonsY00l1jSgF3HB9RsRRmxbmv3/8Yzzh3/HX6wNefgIycNI82xPA3NcBE
         wiBA==
X-Forwarded-Encrypted: i=1; AL+hErFh/ZabGB8/ZPar8C9S30GIX/K5vk0cpaM4GOyO4i4HBgGBedbcIj9gTPCmm5I5C/U4Pv/Ub3O9MVullrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG69uHCBUQbtQMq+pCAPwYTOQYr8gJOcaSTVZ3NzSuDShNKNMXt
	BScNwAd8v1wT3Z2WwOSV8qcBCrLBG4idbgY1GGqc6D4tif5uhwFVSbMFH0ujuiqDC5Y=
X-Gm-Gg: AZFdTZdK4Elggttcyk634clt53Ds2WroSv5P/TqRbVDbSAJ6SYG7fGSUA7rTvUZqDqW
	Bd2yZi4oIrjONNv6OC6FFy7XgzO4IqXI1ulgCL0t/35ilFxsgDs/01e+dAcJ9mgVarFuMWoXHnx
	9EVqOHNHdsxMQ1BNMgiYnF1lM3bb+XUYXQfAEHs7BDiLsNXK55tmOaSi1/ly5R3FxWyc7gMGvNT
	1DR/IfR6YvD7Ri+r+LfjEDiEEhoog2H0jv/Kz4mkBgamQc70SrGDxEkJH02yp64XMYm4/FmmtOU
	MIEj9PalPD+paptA1QmXY/e0z2DXuhPFFcjbNjRYjc7b1Q+gXCs0oGjqB349CbxtZErhDtlpSuI
	xlWuwam8Lyo456TFHSkI0Qcd7mnEjGOBP5+vm7NTWFpczA5ckp6oavKuvGDD3nLloYPwNf8sdFq
	3lM79TUrjhDakC/QyySHSUz6oBv4TtEaNNJNiwPgBlksDarrG1p4YutHKNqEwXV3hvDUhwQwWq8
	6vxqYUp8+EvQnq57kMuDzYtDzVB34XOVXK+zrWLDiL2OYSDCFJUy7uXm51SoaqjRE3AFdQDEYb0
	SxCKrjhxcQCPenVxpoYZxlxcYhlFo1sRVQBr3I3RelzQG3TEpAnndo1MR2wlAThDYdtgDZcU5nJ
	aszGoINjrCifdwqCSQ4qzDHs6Q4RXE0Sb6yAn8LFmkA2omg/oqMz/+cT11qjG3Idgrgh3yhD80I
	xMdiM4Yxruho8qkmwSrEK3MpYkHUbZlDT9ytgYtacmxMPrR+PYf0BSHDo7lfEnzdRmIhHHw1zDW
	DXCPdMk0rmBrBfIbX30HHLfAkXEm6APfZmzcBeP3a9s
X-Received: by 2002:a05:690c:6207:b0:8b3:5121:3d57 with SMTP id 00721157ae682-8b660e13573mr37497777b3.63.1796612969958;
        Sun, 06 Dec 2026 19:09:29 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d59e7esm40363837b3.19.2026.12.06.19.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:29 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:26 -0800
Message-ID: <fc642c2ac7003ef4da583c859f4f43d182a3877d.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 6/6] slub_kunit: Add a test for disabling
 KMALLOC_PARTITION_CACHES at boot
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

Check that the kmalloc partitions are separate caches by default, and
alias the normal kmalloc caches when they're turned off with
slab_hardening=nopartition. The test is skipped on kernels built without
CONFIG_KMALLOC_PARTITION_CACHES.

Make kmalloc_partition_enabled global and export it to KUnit so that
the test can see it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 lib/tests/slub_kunit.c | 45 ++++++++++++++++++++++++++++++++++++++++++
 mm/slab.h              |  1 +
 mm/slab_common.c       |  3 ++-
 3 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 30820e041d34..4409e727659a 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -359,6 +359,50 @@ static void test_slab_buckets(struct kunit *test)
 	kfree(p);
 }
 
+/*
+ * Each partition copy is a separate cache, unless the copies were disabled
+ * with slab_hardening=nopartition: then they alias the KMALLOC_NORMAL caches.
+ */
+static void test_kmalloc_partition(struct kunit *test)
+{
+	enum kmalloc_cache_type type;
+	struct kmem_cache *s;
+	unsigned int idx;
+	bool found;
+	void *p;
+
+	if (!IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES))
+		kunit_skip(test, "requires CONFIG_KMALLOC_PARTITION_CACHES");
+
+	for (type = KMALLOC_PARTITION_START + 1; type <= KMALLOC_PARTITION_END; type++) {
+		for (idx = 0; idx < ARRAY_SIZE(kmalloc_caches[type]); idx++) {
+			struct kmem_cache *normal = kmalloc_caches[KMALLOC_NORMAL][idx];
+			struct kmem_cache *part = kmalloc_caches[type][idx];
+
+			if (!kmalloc_partition_enabled) {
+				KUNIT_EXPECT_PTR_EQ(test, part, normal);
+			} else if (normal) {
+				KUNIT_EXPECT_NOT_NULL(test, part);
+				KUNIT_EXPECT_PTR_NE(test, part, normal);
+			}
+		}
+	}
+
+	p = kmalloc(64, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	s = virt_to_slab(p)->slab_cache;
+	idx = kmalloc_index(64);
+	if (!kmalloc_partition_enabled) {
+		KUNIT_EXPECT_PTR_EQ(test, s, kmalloc_caches[KMALLOC_NORMAL][idx]);
+	} else {
+		found = false;
+		for (type = KMALLOC_PARTITION_START; type <= KMALLOC_PARTITION_END; type++)
+			found |= s == kmalloc_caches[type][idx];
+		KUNIT_EXPECT_TRUE_MSG(test, found, "allocated from %s", s->name);
+	}
+	kfree(p);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -553,6 +597,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
 	KUNIT_CASE(test_slab_buckets),
+	KUNIT_CASE(test_kmalloc_partition),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
diff --git a/mm/slab.h b/mm/slab.h
index 9fbbd6ea5755..179a82d52f8c 100644
--- a/mm/slab.h
+++ b/mm/slab.h
@@ -401,6 +401,7 @@ extern struct list_head slab_caches;
 extern struct kmem_cache *kmem_cache;
 
 extern bool slab_buckets_enabled;
+extern bool kmalloc_partition_enabled;
 
 /* A table of kmalloc cache names and sizes */
 extern const struct kmalloc_info_struct {
diff --git a/mm/slab_common.c b/mm/slab_common.c
index ddae8721ba4c..bd966d8afcc6 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -422,8 +422,9 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
 EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
-static bool kmalloc_partition_enabled __ro_after_init =
+bool kmalloc_partition_enabled __ro_after_init =
 	IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+EXPORT_SYMBOL_IF_KUNIT(kmalloc_partition_enabled);
 
 static void __init slab_hardening_set_all(bool on)
 {
-- 
2.56.1

