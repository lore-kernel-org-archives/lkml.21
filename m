Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152067;
	b=Q9UI8VQsF8R169W2jltR/fSJEZQI1YRijOIq/BVOXmIFruj8hrWZmW3XUUHNXX8VxeYm
	 m5AApH81SsSNe5bni9Ja+Mrp2tVtj6d94ks4csvjm7cT3gXwlcDyqFeDZfmkcAmmikCw+
	 EfVKb1H7DucMIkLpehyRi+VnAYVkKdYPttzav1vIvezmoytxzMUMGlX7KGLl3eikd45nw
	 53b1NtILaLkXFe8EF3QGxmacKHVFm8vthWVHfs3Peili8m1oyOcJO/3Cuzj8pQl4LBhed
	 YiJid0bLJlzFapqEEFRJgCkOvb9iSl01ebdBol1X0E2l6TsZmd/tVDwDGv8mfPqKhlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
	b=icw2PxC9WWTKM1IRnf4rm+bdHG4Ak64PFTGqWbvaw32oA69R8S7f/FhwPZ/Wh/e0Q1D/
	 19IeI05ApmtaOnCnPa7vH9EDqs/Sp5aAnx6xApXxOSSWcwaAmZLERafWSFg98x3rO1zOD
	 8/m3hvgFUR6uYmjOLVF8GYyF7BzN9OGoDEe7s2RkgRV3wvHR0WABGuHZZnhT7O+EnQpCB
	 T6QM/yAg4IjzoqhO0lRJ25jhseTb/2ENo60TCjCIwlmUp26eNkwD6u7xm0ZK8jM0X/z0m
	 rXnkTEKky3WQwLn0kO5XIkeLcra9cXAYRxM+py9zClBgVbEuevM5AdpxYUNEkL660fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VWkw+rnf;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA335606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA335606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VWkw+rnf
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so535252a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152066; x=1797756866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
        b=VWkw+rnfxp9zPePI0pGKYPLOOPIvyYtomVZpg3WtVEZPSaF9v5rPZk26gLHq/2wLtl
         DyjtAYFXbAaUXUaU+ckii/XpyG+NKHIrTwIpVYInubowb9s7FDa2SZ6iI1J0M+lAw3kz
         ZVtT5DEqD6z4qWVUt1Q8G6BZr+YVHbaxYB+AigoJdBmNdjSEkw45uGePeZYJEv7lQPbU
         7G5HG0HzFNwpIFr4gF34OPZFIcLIl9762L4Tgg4wfyA+1mh5ARpcyQZZ00MsQX+4aN/y
         tkHeCOrZ+gZF2q7KaJzuKlojUwov9NRkqSaL7F4+1fG8r5Q4ENyUDDfr/UR29/2W52Vp
         2yYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152066; x=1797756866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
        b=HzMXz10UftPXN80M1dKTPwRzi92Vc9Im6rt6CQIrp8q0nPXn36x6wS/QZrWbCvntQ8
         civAa/e5ysTrpY95tRmfeYVJrczeVOsz6igl7bKM2oZwYJPp4YgGrgY1R4xg81Eeab31
         uWrc630wknyiWIu8NNvu1/5c7ZJA1AxsbwcKKsKzSxNlLWxCPI5KjFDJSUvRma95ncb4
         OUqHj/c31/bdXEZYRUcU19i1NAz9hGI06hbeuu7hliYm7hva/FiKz6YTAdaUz1fyZHR2
         2iaO+w8SAtIjOTKfY5b7qyvQMuiLG3CmdbAj9W+4eh+pPXLgC7vn2c4Grkdf+HmzEG8X
         dWjg==
X-Forwarded-Encrypted: i=1; AL+hErFHFnaKfzm3LRB/o9gt7IMxbFhFHNZ5C4cxkO6m9LORWBe8/1zwxSHTT+mlz07wgm6IPwx7118Dafhfhho=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eqJc1V6jPHapxnb4u9P77+44miuGVYWDG6xeuLFYFuyAK/Iqj
	DECh2gT3leu9kvx0oI0cZT9tudNK+dQXb2QYMSXOyVIKhJQ9Gndm1lrVVuf/mkbu+MA=
X-Gm-Gg: AZFdTZfzIQIvH+QKtlDZ7xxmvRRe3YFI9QI4OrSyaFe3zrjMZFIW26FQvJSXd3Jw4ND
	eomfr9VEXMKTZiWmiqnTVy9dQzhPQOn45yLr023JTEGrUYbJPDn7+JWu5XPsd27n+umL292V2o7
	RPse8IHd5pjySmzn8KBOYoBHKtW6LbX27sYwjG81/zFTmxkAEpb82iyWXFTPZIbrAeDy0H9AgTI
	orPURzHT/Mvk6CO/n9eQGqqlhilTjIkqow+kDRwaqkCxcRd1jhZOFK/5dJC2w7tRPWCqzjD99aT
	ExcUu7pjd8pTgFLQ6zx5zmEwhQfc+XKwl9jqrvjSpNj9wauIlxObDmwRfbEud13pJdD4VrBAfYW
	RtRN0p7NM/33FBKnm6yqX/BJagjeLhL0C1G40nyDPGYZBQe6aci0CGl+5apa13h9uzkMtdDifwT
	eQepkZ3qZCqJTZV+A4r/5MqiFnfF7qJJu5/VIuhOuZg6n1hGJrFI/WaKqZFizdsHkTKzUF0U88Y
	7qbZoqXHmpFbl1DQ48735mUe6VO5Li7XEPx2RRZ4ic4ma6N6HHRpt/8lxlRZ7b0svJEiR2nv8qw
	Xs42CXCFyLN4KziejfEMsHOY9wLvjUrxRwOae7tVhZ88Bu2TmTWcyHuICVat
X-Received: by 2002:a05:6a20:3d19:b0:423:8c6f:1ddf with SMTP id adf61e73a8af0-4238c6f212amr2022529637.21.1797152066160;
        Sun, 13 Dec 2026 00:54:26 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:25 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	David Hildenbrand <david@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
Date: Sun, 13 Dec 2026 16:53:59 +0800
Message-ID: <20261213085404.18807-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213085404.18807-1-songmuchun@bytedance.com>
References: <20261213085404.18807-1-songmuchun@bytedance.com>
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

HVO no longer refers only to HugeTLB vmemmap optimization. The same
optimization is now used more broadly for large compound-page mappings,
so the old expansion is too narrow.

Redefine HVO as Hugepage Vmemmap Optimization and update the generic
documentation, Kconfig text, and comments accordingly.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
---
v2:
- Collect Reviewed-by from Qi Zheng
---
 Documentation/admin-guide/kernel-parameters.txt | 2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst    | 4 ++--
 Documentation/admin-guide/mm/memory-hotplug.rst | 2 +-
 Documentation/admin-guide/sysctl/vm.rst         | 3 ++-
 Documentation/mm/vmemmap_dedup.rst              | 3 ++-
 fs/Kconfig                                      | 9 +++++----
 mm/Kconfig                                      | 2 +-
 mm/hugetlb_vmemmap.c                            | 2 +-
 mm/hugetlb_vmemmap.h                            | 2 +-
 9 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..4a5450f01d40 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -2097,7 +2097,7 @@ Kernel parameters
 	hugetlb_free_vmemmap=
 			[KNL] Requires CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 			enabled.
-			Control if HugeTLB Vmemmap Optimization (HVO) is enabled.
+			Control if Hugepage Vmemmap Optimization (HVO) for HugeTLB is enabled.
 			Allows heavy hugetlb users to free up some more
 			memory (7 * PAGE_SIZE for each 2MB hugetlb page).
 			Format: { on | off (default) }
diff --git a/Documentation/admin-guide/mm/hugetlbpage.rst b/Documentation/admin-guide/mm/hugetlbpage.rst
index 282bc420d97b..146923502d04 100644
--- a/Documentation/admin-guide/mm/hugetlbpage.rst
+++ b/Documentation/admin-guide/mm/hugetlbpage.rst
@@ -175,8 +175,8 @@ default_hugepagesz
 	will all result in 256 2M huge pages being allocated.  Valid default
 	huge page size is architecture dependent.
 hugetlb_free_vmemmap
-	When CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is set, this enables HugeTLB
-	Vmemmap Optimization (HVO).
+	When CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is set, this enables Hugepage
+	Vmemmap Optimization (HVO) for HugeTLB.
 
 When multiple huge page sizes are supported, ``/proc/sys/vm/nr_hugepages``
 indicates the current number of pre-allocated huge pages of the default size.
diff --git a/Documentation/admin-guide/mm/memory-hotplug.rst b/Documentation/admin-guide/mm/memory-hotplug.rst
index 0207f8725142..d5e350607baa 100644
--- a/Documentation/admin-guide/mm/memory-hotplug.rst
+++ b/Documentation/admin-guide/mm/memory-hotplug.rst
@@ -682,7 +682,7 @@ block might fail:
   ZONE_MOVABLE for increasing the reliability of gigantic page allocation
   against the potential loss of hot-unplug reliability.
 
-- Out of memory when dissolving huge pages, especially when HugeTLB Vmemmap
+- Out of memory when dissolving huge pages, especially when Hugepage Vmemmap
   Optimization (HVO) is enabled.
 
   Offlining code may be able to migrate huge page contents, but may not be able
diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c..321b574a3a03 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -670,7 +670,8 @@ This knob is not available when the size of 'struct page' (a structure defined
 in include/linux/mm_types.h) is not power of two (an unusual system config could
 result in this).
 
-Enable (set to 1) or disable (set to 0) HugeTLB Vmemmap Optimization (HVO).
+Enable (set to 1) or disable (set to 0) Hugepage Vmemmap Optimization (HVO) for
+HugeTLB.
 
 Once enabled, the vmemmap pages of subsequent allocation of HugeTLB pages from
 buddy allocator will be optimized (7 pages per 2MB HugeTLB page and 4095 pages
diff --git a/Documentation/mm/vmemmap_dedup.rst b/Documentation/mm/vmemmap_dedup.rst
index 9a7b4b9ac6d9..2e0e12b2f442 100644
--- a/Documentation/mm/vmemmap_dedup.rst
+++ b/Documentation/mm/vmemmap_dedup.rst
@@ -7,7 +7,8 @@ A vmemmap diet for HugeTLB and Device DAX
 HugeTLB
 =======
 
-This section is to explain how HugeTLB Vmemmap Optimization (HVO) works.
+This section is to explain how Hugepage Vmemmap Optimization (HVO) for HugeTLB
+works.
 
 The ``struct page`` structures are used to describe a physical page frame. By
 default, there is a one-to-one mapping from a page frame to its corresponding
diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..a3c87ca7d830 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -261,13 +261,14 @@ menuconfig HUGETLBFS
 
 if HUGETLBFS
 config HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON
-	bool "HugeTLB Vmemmap Optimization (HVO) defaults to on"
+	bool "Hugepage Vmemmap Optimization (HVO) for HugeTLB defaults to on"
 	default n
 	depends on HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 	help
-	  The HugeTLB Vmemmap Optimization (HVO) defaults to off. Say Y here to
-	  enable HVO by default. It can be disabled via hugetlb_free_vmemmap=off
-	  (boot command line) or hugetlb_optimize_vmemmap (sysctl).
+	  The Hugepage Vmemmap Optimization (HVO) for HugeTLB defaults to off.
+	  Say Y here to enable HVO by default. It can be disabled via
+	  hugetlb_free_vmemmap=off (boot command line) or
+	  hugetlb_optimize_vmemmap (sysctl).
 endif # HUGETLBFS
 
 config HUGETLB_PAGE
diff --git a/mm/Kconfig b/mm/Kconfig
index 18925ccb4adc..b0b8bbf8d9b6 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -458,7 +458,7 @@ config VMEMMAP_OPTIMIZATION
 
 #
 # Select this config option from the architecture Kconfig, if it is preferred
-# to enable the feature of HugeTLB/dev_dax vmemmap optimization.
+# to enable the feature of HVO.
 #
 config ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 	bool
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 92dd407a60a7..5cf9c1ed970e 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * HugeTLB Vmemmap Optimization (HVO)
+ * Hugepage Vmemmap Optimization (HVO) for HugeTLB
  *
  * Copyright (c) 2020, ByteDance. All rights reserved.
  *
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index 376790a1564c..9a794cdb0433 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * HugeTLB Vmemmap Optimization (HVO)
+ * Hugepage Vmemmap Optimization (HVO) for HugeTLB
  *
  * Copyright (c) 2020, ByteDance. All rights reserved.
  *
-- 
2.54.0

