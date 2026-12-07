Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612966;
	b=F751nQqOMXk2dWPk6vNEO1SvUdhPABsKKnUaTxf+msnLsoJxMd1eXHuqO7CDR5Nv3Mg4
	 s91T727N4riCUUuCpANaAqopBVoZqd3z0nmP40Rw33dXvsaWxuGRejDF2N5Hi6HkmMzRZ
	 fTnd6PIUJTcn1V4sHBPEh+FRG2xLWHAoFMM+ccJewkCmuNu+hvrRS0MlaD/QUxFgnYO5/
	 GLAFNXXZyCF4eJuXfDrBa0ypdHCz/TW0kztI2wMphN5/kL+0+BXY+2KwnBg8hO40wbm0S
	 CJJajYOiAyCGhyTi5oslS7rBRH5mlY4MoC/IEHD/mHgkb9T4azZrbaVNAAuHhWSVCeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
	b=GkLAtx0dcEzxuerKkVrY98oyNXdxUkHNuHO39eISWbWhqy013xfF3zkmDv6y+DA06jYo
	 nDcr+uHLWJamWejKRips9RlBCad6X8FAEsIeIMzjHqaeT8e8H5XYPl8n425gd37U1aRdr
	 5+wWV1EbLofLZSO1AOFwyOrRWb4lb0nBY0oc25qWA3r6nyTogFiK0DnhkipxzZxdfj9kh
	 d6vDsEZI2kMLE9qjQJKyvAEa6Ys2gBneAVVuzzM0IlE8lHJ4Njyh79E9Dnrb7EvKcR6Ro
	 d8YTk6TIgZiz/fZ5eP+IeH50YwnspsrLhQY93ZCaZ9I7ewnz/Kn+XsSHxfuy3Mi5GCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fNdw8TA3;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5E9606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5E9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fNdw8TA3
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67ea52372f7so3249484d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612964; x=1797217764; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
        b=fNdw8TA3CtN83W1bXAPITMh2cYAYRC4un+/qAecx3q2xJBljbSLOx8bQj7J1VvZnzU
         77VcA2iMvQGgxEqtKsf7dZwMhy34WKtGQwVO5Z4q2NZD6YEq8jLzFpB2ZJtZNpvz4Hs+
         memCj7uOxgeNn3cLqG4XY/pDHJWrHh0FiNYcA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612964; x=1797217764;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
        b=kGhdFMkDUB1z1yD5P2fgMx7opBR/ng4m3SyC5Bt2Ss3qFXY4fS6Ah9jh8uuOlPkK8x
         fAtM27sQJ3cqkjc5C4ALN/CBPoq70fk4pzg4Ru1+p6OdaUISIMGgHUQZVrUt9F6wWSuD
         IpGiASMZtUfgLb3BfPRb3znjW6LLJvea4fL2vvzuei0mXUZ0GL44JelyeLZPp/bHCHNK
         nn1hsb7FOHYcTLP2sflKxehC/GOD0Y5ZggeO5dPMi3K/FKGqRuFR5S5vT2Ui5vQxBGO1
         IPhrzx7qvp4wAdPjVRpMVCTBiVZVzytgTa5ExMlkslg+l9dADSPlYoC4b4NfEZ3PrHTU
         eVEQ==
X-Forwarded-Encrypted: i=1; AL+hErH+rwxSKWdkPX2AKfi3D5+E/TjJoe/R/zRiYjmdeZ5qsmPjG+ftQz3w63c5JNE9nQ9MtFezye596ne7uRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uESpwg89+1rvVCGDuTTXwiYbGXx/e3FaTjE+tHNzODpfTMD5NQ9
	C5scRUaHkrRcRzuplbDlU+HilOGnVAAdF5K9dmFBSE9ITsxWYQUAFWXAwofHfcZhgSg=
X-Gm-Gg: AZFdTZdEwyUBDPIuLOHi69HZ7Orf/qYRXRkH/YUBjjRfE/T6M5ISgRxl9e+wFCxBoaP
	9XM06V6QY81Kf4iIjQCaWdEKcnwcd74AhP+ZVOHYadk3QHkNDB/wArlI7Y8WpNA5/gUuEzFC3Vg
	H3siYLaVXRPVS+CZ7YBj/XY2n1wQI92UaAmRfT3MUVjPSZwb44ZtBZIzfyQbxXSNt8Memhi6e6a
	GZtt6zN+S6m0byusYz+9MBCAfhKqKoONQRtAqDxoKXPAgDm+bL1igKYiCfL2Yw6+XPdKlsbRmfS
	wpJQox5q7X2yw3EtwVDlu/jOYAaeF/y+omYdeQ4x8E/QJaZ9mQthLmQZzlD7mkblajcWUdeJMU8
	RSoyvk2fM1sYPU3SwLJqPHtHZQ4iUjUbpkSs3i5NlffaYwKXhUwwA3+9gq5VPY/YTBz4bkFc/SJ
	PM8/BniNJLLA/kS2CmSX3u7PWIFHyG2l6WaiGDNfYsmoH3Jna7Bpv4TV8wLZBGhKQoKvbjs9vM3
	1O9CsWAOXdNNn4UNBhnLo87h2O5j8OEvakniGF1mkwYD6rier8J1zUkoOWaNBRUidW1qurEZsDT
	OWPt1JS4zLtpu85LsfZ9OsvE/2vrBz/7Bow4DRNNSgjC1oCVf7ibYH9LBkdbv8TbrQ5teEPzt2j
	DeRokMFo5UskDPmRA0hGrjSmYBpYmSqFVci75XX1c/1IhAEXJzKjJrrAOkA+JLWVgt4z+7F5Hoj
	Z5p2KAh2vzoARGviBh9LLbxjeu04oT+AQuNohufnfzf8lKSnx5quaLUsWeOjacvAjJgNrIaUfO9
	NQj1jXKjvelpI+ketsZs1y0iPvrYwzzganyV6ipOVC5
X-Received: by 2002:a05:690e:1689:b0:67d:a102:b8f4 with SMTP id 956f58d0204a3-67ecdd77380mr5922823d50.0.1796612964436;
        Sun, 06 Dec 2026 19:09:24 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd04b79sm4252718d50.10.2026.12.06.19.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:23 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:21 -0800
Message-ID: <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 3/6] mm/slab: Support selecting SLAB_BUCKETS at boot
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

SLAB_BUCKETS gives allocations with user-controlled size and contents,
like memdup_user() and msg_msg, their own set of kmalloc caches, at the
cost of the memory for those caches. It can only be chosen at build
time, so hosts which want it and hosts which would rather not pay for it
need separate kernels.

Add a slab_hardening= early parameter which takes a comma separated list
of options, so that the buckets can be turned on and off at boot with
slab_hardening=buckets and slab_hardening=nobuckets.

kmem_buckets_alloc() and friends now have their own entry points, so
building the buckets code no longer adds a parameter to the
kmalloc_node() family. So, let's always build it and have
CONFIG_SLAB_BUCKETS only set the default. Kernels built with
CONFIG_SLAB_BUCKETS=n still have the buckets off, but can now turn them
on at boot for the hosts which want them.

When the buckets are off, kmem_buckets_create() returns NULL, which
kmalloc_slab() already takes to mean the regular kmalloc caches, so
nothing on the allocation path has to check the setting. It no longer
returns ZERO_SIZE_PTR, which was only for kernels built without the
buckets code. Neither of its callers checks the return value.

slab_hardening= is intended to dictate every slab hardening feature
which can be selected at boot rather than only this one, so it also
takes "on" and "off" to switch all of them at once.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../admin-guide/kernel-parameters.txt         | 15 ++++++
 mm/Kconfig                                    |  7 ++-
 mm/slab_common.c                              | 52 ++++++++++++++-----
 mm/slub.c                                     |  9 ----
 4 files changed, 61 insertions(+), 22 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 34fe7d926ab2..df77d75a1de1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6996,6 +6996,21 @@ Kernel parameters
 			option which can be undone by adding the
 			"hash_pointers=always" option.
 
+	slab_hardening=	[MM,EARLY]
+			Format: <option>[,<option>...]
+			Select which slab hardening features are enabled.
+			Options are applied in the order given.
+
+			on
+				Enable all of the features below.
+			off
+				Disable all of the features below.
+			buckets, nobuckets
+				Enable or disable separate kmalloc buckets.
+				When disabled, allocations use regular
+				kmalloc caches.
+				Default set by CONFIG_SLAB_BUCKETS.
+
 	slab_max_order= [MM]
 			Determines the maximum allowed order for slabs.
 			A high setting may cause OOMs due to memory
diff --git a/mm/Kconfig b/mm/Kconfig
index dee16cb0e238..86b10b5f2d0c 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -217,7 +217,7 @@ config SLAB_FREELIST_HARDENED
 	  freelist exploit methods.
 
 config SLAB_BUCKETS
-	bool "Support allocation from separate kmalloc buckets"
+	bool "Allocate from separate kmalloc buckets by default"
 	default SLAB_FREELIST_HARDENED
 	help
 	  Kernel heap attacks frequently depend on being able to create
@@ -230,6 +230,11 @@ config SLAB_BUCKETS
 	  of extra pages since the bulk of user-controlled allocations
 	  are relatively long-lived.
 
+	  This option only sets the default. The separate buckets can be
+	  enabled or disabled at boot with the "slab_hardening=" kernel
+	  parameter. When they are disabled, these allocations use the
+	  regular kmalloc caches.
+
 	  If unsure, say Y.
 
 config SLUB_STATS
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 193b5a03bc47..3659ad7f3f7d 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -418,6 +418,37 @@ EXPORT_SYMBOL(__kmem_cache_create_args);
 
 static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 
+static bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+
+static void __init slab_hardening_set_all(bool on)
+{
+	slab_buckets_enabled = on;
+}
+
+static int __init setup_slab_hardening(char *str)
+{
+	char *opt;
+
+	if (!str)
+		return -EINVAL;
+
+	while ((opt = strsep(&str, ","))) {
+		if (!strcmp(opt, "on"))
+			slab_hardening_set_all(true);
+		else if (!strcmp(opt, "off"))
+			slab_hardening_set_all(false);
+		else if (!strcmp(opt, "buckets"))
+			slab_buckets_enabled = true;
+		else if (!strcmp(opt, "nobuckets"))
+			slab_buckets_enabled = false;
+		else
+			pr_warn("slab_hardening: ignoring unknown option '%s'\n", opt);
+	}
+
+	return 0;
+}
+early_param("slab_hardening", setup_slab_hardening);
+
 /**
  * kmem_buckets_create - Create a set of caches that handle dynamic sized
  *			 allocations via kmem_buckets_alloc()
@@ -432,10 +463,11 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
  *
  * Context: Cannot be called within an interrupt, but can be interrupted.
  *
- * Return: a pointer to the cache on success, NULL on failure. When
- * CONFIG_SLAB_BUCKETS is not enabled, ZERO_SIZE_PTR is returned, and
- * subsequent calls to kmem_buckets_alloc() will fall back to kmalloc().
- * (i.e. callers only need to check for NULL on failure.)
+ * Return: a pointer to the cache on success, NULL on failure or when the
+ * separate buckets are disabled, see the "slab_hardening=" boot parameter.
+ * In both of these cases subsequent calls to kmem_buckets_alloc() with the
+ * returned value fall back to kmalloc(), so callers that can live without
+ * separate buckets do not need to check the return value.
  */
 kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 				  unsigned int useroffset,
@@ -448,13 +480,9 @@ kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 
 	BUILD_BUG_ON(ARRAY_SIZE(kmalloc_caches[KMALLOC_NORMAL]) > BITS_PER_LONG);
 
-	/*
-	 * When the separate buckets API is not built in, just return
-	 * a non-NULL value for the kmem_buckets pointer, which will be
-	 * unused when performing allocations.
-	 */
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		return ZERO_SIZE_PTR;
+	/* NULL makes kmalloc_slab() use the regular kmalloc caches. */
+	if (!slab_buckets_enabled)
+		return NULL;
 
 	if (WARN_ON(!kmem_buckets_cache))
 		return NULL;
@@ -1064,7 +1092,7 @@ void __init create_kmalloc_caches(void)
 	/* Kmalloc array is now usable */
 	slab_state = UP;
 
-	if (IS_ENABLED(CONFIG_SLAB_BUCKETS))
+	if (slab_buckets_enabled)
 		kmem_buckets_cache = kmem_cache_create("kmalloc_buckets",
 						       sizeof(kmem_buckets),
 						       0, SLAB_NO_MERGE, NULL);
diff --git a/mm/slub.c b/mm/slub.c
index 29bc004f186d..e051d4a3fafd 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5783,9 +5783,6 @@ void *__kmem_buckets_alloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, token
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	return __do_kmalloc_node(b, flags, NUMA_NO_NODE, PASS_TOKEN_PARAM(token), &ac);
 }
 
@@ -5798,9 +5795,6 @@ void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b,
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	return __do_kmalloc_node(b, flags, node, PASS_TOKEN_PARAM(token), &ac);
 }
 
@@ -7264,9 +7258,6 @@ void *__kmem_buckets_valloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, toke
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	/*
 	 * It doesn't really make sense to fallback to vmalloc for sub page
 	 * requests
-- 
2.56.1

