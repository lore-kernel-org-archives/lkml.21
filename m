Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134803;
	b=lDJyxs8pWWSWtcbBdjYXnmi0aTV133gPzIF0wz+WZ8cbnzGzDDnAoo0dfaCDnGRvTraK
	 OBegW62XAB0G3FHlViLwY2oFsbr5U8VE00mSgHyC+jkfGUJr2t9xe86YzBH/J4fR0kmO+
	 bwdfqQGM1JPfrqGXT4vKJnS79YJrBQDzEmpwOqrkHp4GubRhe4f90oqz3kYWvm7JmcbuJ
	 jqrdzODBA3e+OpCLBhK9zG5rfShow7ON+oncCjp1m77SwnGZqqwJTETdvDSj3FFpNojHx
	 m31Mr9enWtnYGNTIF6UDaooJ5fYrTAqE9mxXAsjub1beKWKZ8YBXXxr9XBtZ5sf5plw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
	b=NF6AjwZZ7uPYxNSJi2gjwZp+dLpHAEBq1s/T6O8ovhi1UphKcgfV/DqUxWCZBC02j4Jj
	 F1NSjzKFSypB0pyKr7vOJOpew0A3Rd28JMWtpdu2c0v1PWdeMc/guRxtw3mVznr3KQv7i
	 06ErGGwrG0ggN3WlHmzTfcOD3C672cHBrcKraAvVSPu3D7Mi/wgqunY1lqukGqSSDBqL2
	 /pQikJJuTTqFKdAufJCPp21nxhaCI9ASvAE9x0ESEFctJOUMzyxt0emSHAhq7rDZ4NIAQ
	 u9IRvSHovYOW6aYtIEhmR1HYeLDXWIY+R1NislizrGzXhGGPFMc64x5Qqtu8x+IuiCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=J0E2E3Cw;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98952606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98952606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=J0E2E3Cw
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0414c1062so12405375ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134802; x=1797739602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
        b=J0E2E3CwMUZEaxg4wE8UmvkGmvw+i20djLqSGbsXnqfK+jpFwCejMGCWHPJ3SVePNH
         oaXKm7WMnPipx4OVK0GskhBsH62RBd7VD74VXwJ2e3FicFrELGJwUhFIuMVvG8rZGQ3T
         WfIh3xKWrsbggobhdhpCttcWHOOUjb3THiLmRwhpb5vmXt02bbAutGh3Hg8qGLl/C9E3
         A6QSWq0/aVsCQyN5vjFNfalciM4i8Rrp6JlV0gvMOLT9v+TqczeF2amSGUG7kJPaoReL
         O+RdtGs/vShRNroIvdavfkO+pUt6IC7s7rhP3RTY9QwG+gqV+kNu/Q6M7v5zJ2A+cS1t
         et6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134802; x=1797739602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
        b=F8YfVgQv8R3c04HzWGNQjpVfH2VCJb75Fxiz1hbGdhJ0qD5d4IMC5qGBvsghjgSD4g
         YgKaJ/CltPyG2ScgICRlydXmCug9oLwP74KQ9NF4QPggcu6TJCt15T4DSxZR6uR2Oox5
         ZjaMJAYZ1CeGL6epEeZSWP7PpMjd2yOmaRWkrm66g+UbvBX20efSrG1lrJZ24o4UkJPi
         CjU/ydJ/uQAmkEmFeMHXkiSzHhXv9+s49WnSNUrvH2FVE7WHbXmNe2PKWx/itmdEqb91
         pgk/lAUl9+QsJvbdYXN+iCExZtRaJ6AxfYkHksq3mPRd+I8gRpdXDDw77tulUFOidrNJ
         W8Aw==
X-Forwarded-Encrypted: i=1; AL+hErG7bycZB5OmfsIZZM2/k+pVTaKjJe3L0cAfO7gk5dw2FtVOZp+ZW2S0wlk80bO/lSxW03YrTMz434bUK5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVR5bLRrkAFFYJbedlvyEVdCzg5euFPAU7o0EkWaJMCO+VwsAp
	uOyWSiK3lX3na1qkGwJsvMYuuUFaqTtYBqMXLErX+gl+5lp7F9I+jid2ar6UZ8/nKPI=
X-Gm-Gg: AZFdTZexlWtxNhOjGprgT2nWmGcjdG6LG12JPY6I5F1EI2jM+Qs+h5LERubF4oW39Bs
	1re5VtNTaM7eK2qOU0kMW6Olh9q2h1tEcC2oUNF4cAEQrhQc9DqtRCf26SzUck8dBDKeByEuP7y
	4E69mOxmEURmFrZBEQqIW+LqJc/1KrUhNLc/C4QYT1tcHjlM8NzpcwbkzIYh1iJ1XY7IGF/d7cm
	pwu8dTHj8CvCZINETWMMxYN0PIJDbTSj3W+dnXu+7EO6eWBBtTIY3rZihzSce+7q1Y3ebEKakTo
	ef+3jr+HBvLhlfwbPqsdsHKFqPaKE/kCRNKRTS61X69isCqb9aSksFFln05C/NHWwKjmP395teA
	8+T6mmU8aUb2+2sU6BFN3gmmKWvpmKnNfAhboZjXdy2xUqpmNynS/eRq60KezXtMDwsKHnfgL7h
	eSegvn6uP/gbB5eltnKQE+dW4Dv3Gz0Nnukr+cG910GCa40ejz0LsC777ikdPf3Dq9M/iH8v4eW
	fcVjrtVhBSd8Bf9c8YooYQWqTgix9r+DNO+U4YmlAOgxaEfu4UHF9Thd7sLrZqWgVWf/zcKRWu6
	+uIVcFxaT8iAwuEyOb82troPp0FzakUl6IyX2P3J3buV0KZbsD0LNcOOToJTBuy7SYaH4yUIzUS
	CyjLhkqk=
X-Received: by 2002:a17:903:2308:b0:2f3:9109:fbd9 with SMTP id d9443c01a7336-2f49f53cab8mr24023155ad.33.1797134801634;
        Sat, 12 Dec 2026 20:06:41 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:41 -0800 (PST)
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
Subject: [PATCH 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
Date: Sun, 13 Dec 2026 12:05:56 +0800
Message-ID: <20261213040601.93822-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213040601.93822-1-songmuchun@bytedance.com>
References: <20261213040601.93822-1-songmuchun@bytedance.com>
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

