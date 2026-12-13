Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134807;
	b=XKl7VtRAD8fgtdMYMLyN3VgZQQ7Gzc+lReNOmmhGfRq81tu8XrzQVh558YZh7jNzHXk0
	 NtcYPa06pi3G5u6HCe8yKsoKLKeGquhkmPiZ8a2Ppn4VuIn4SJUk+VwFzqUaCjPjehM31
	 SoMilhV2qMDMlmKe94VUgRjvO+72sJdJ1dU4gbV4+GNw+eCImuG5Aig9a5jBNWzUtVTmm
	 fz3UiqsRo44NZIHYJ3fpatYz21bDXbECXLGoQ5eWRS4OwHiIMqC6x46vmyVVJSyJ+64Y9
	 GttTWC+IVjmulZUlqgNhKrpVOpIpIaGQZMbZI5tCIIAGpp9MzQ4DYw85rHjwSosKM9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
	b=YxQWSZWyEgxL07g1LLlvx/uUpQ63RX9pxZK/9tGLVfBWB8GQxV4CAk9UIJU91NI3o8eS
	 b8z5U8qnI4Jdxtozod+6Qq4mDhRk38OcMDgDu3m2qwXSHqJi0r4zYcZqM4cEl4cLcYo84
	 i68nypyf1wEhFKCd0Q5IoCcq3jAY/qX/hOqkbJwXkcbKp4nqPE9v+Mcc5ePcDImWSyPjR
	 c8hpI/XGxe/QZfiZM0SqpAlODr0oCvMYnPMwvV2NyxzcimUyh99BzBlQz37p55XWwE43N
	 foo9aca86j8lPT/AcZm0lNEfemK7YqfoDy4Pu+t0iRhZDJhZP5HPf2a5+8UpuWKpMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VN2vkeQH;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8632D606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8632D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VN2vkeQH
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso1002510a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134807; x=1797739607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
        b=VN2vkeQHaR2mD9voTzqa1c6ryhdB4DL9Fns8le76geQFE27B6LFQY8ylP8mAXXBuUU
         DoKKVX6Ua1LLkFCOgpp5NlSCkEFNiaNXxNx8Xq5E2epGzfLUWA0CokLSs2TAkw3Scj7e
         4wXb1nfUZh0uIG+f/OYLTm8j+Xe4E1suPJ6j4OQWWaGUgVxOr9S8q1gaiHKXfgRZ0Onz
         cnOcc8He3Os2M7DkSA5xpAtujBoUWuWhbswHoU0yN4Pz0IoiiyJ2CUb74z30e+RPuZx+
         QBgLeKWRwja6Rhg87rtCEIL/g/wemHjJANJXo2OAEKS8q9a1XyQXrg6Gkh01asvJmwK0
         VhpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134807; x=1797739607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
        b=tmxXGsKnk5lNuyszqJJcmTeNzPS1AKnGAqiKzfqesx94Nn+cWteIQIoEmL7MuhoHud
         ipABnMsJ9yN/utYi/SUMUJEZjZ4FEo1qmThkNBbsZJXGyPuj0jXORAie34trC7NaN4nw
         9dg+MKBzkfVSdOrCOXqIwjCgE3MAtM/Q9nLDf5CRXRzA03Evhjw3qpRHYgK4Ncs801/c
         ZVa5VAlcHEQu3Zd+/5s3GlFfnOlWAZ4tGQdcTKYS3LrMK8UsP5kOvBiktzICvfveuN3H
         Nmad9DPYyKf9iTNXajV3w+u4Z9w9wSFUj/6WyK/h1URkqqmcDZkfYRV496Bh1XtQhKBl
         D2qg==
X-Forwarded-Encrypted: i=1; AL+hErGtEyKGtSIMPulD8JBUJjqw/25Y/Bf8cr3g6MBKwXbWxM0B5OsiX32gNuwobFoorX5/XxRnzeoGkXArpoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE171DutfWrGKVThlUrdekm5GU8FHfP33mhFOBhMRqqMx0lajW6
	Bre7IYck3qpJaWOSPM+HV14xnbXolCT3xvkmy4xaAzkTXCSDG6fnX6AyvlvB5heuz3k=
X-Gm-Gg: AZFdTZdNwah0bMkUTRqEBDEnftg42CtY6gRIqMPc2S+a51oVNHRFt1ZZoh9TmAghiLj
	O/0tGCP7tMg5+MXR6mkp1lpRs9Qa5d4xDrPln4LB7LM3XHvFKMkfHbZot5ynCAeHRd6fxR1xV1X
	eFHC7zAyRWvPQ1JODsVlsD36hccj83bQnLQzkDoMZu+lb21VXH3VHIy9z7eCdPqnrNG3kbkPgjg
	+/GEuF4oUeWTCTDnrEQkNcHkTP3py2lquTwoWk1rBMptIyjx0FKFRy5A4eRyiRT+gYu1pGasSA4
	BTKvxspp/lpGyLzDrjJCtQW9Ju+ZH/bFoSyoGYHD4vN3t9u7e/W2A//9ZDrO/O4py0JFrAiOHER
	ctwJw8KF+InOh3AJG5iWzNoZ+urvb1oryzC8Re2qVaA8z3pya3Hnj5+OyvsnQII4D4vFi7CSre8
	XgOjc5ufCIuV4M/ieLfNnYnmzEuRJ21+4umYf17+HiYCzkC9Bj6kNhQx3q1RTX1wKSBMgBmqmbu
	kCCjGoykXI1T9hRXWyDQsnOdlXqCqcgjnwbz60IFRCGKMWJYOJbn+eHfCHanytl091u/CL3SVw3
	50Jl8MCqTurpvPflmpzgGwEDTbyhu27KDR9iiJFG6fwZC5xpJ85j5RsMbbhb
X-Received: by 2002:a17:90b:4f81:b0:3b8:4e7c:ad7c with SMTP id 98e67ed59e1d1-3b8e9fd50c7mr1503833a91.33.1797134806789;
        Sat, 12 Dec 2026 20:06:46 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:46 -0800 (PST)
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
Subject: [PATCH 2/3] Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
Date: Sun, 13 Dec 2026 12:05:57 +0800
Message-ID: <20261213040601.93822-3-songmuchun@bytedance.com>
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

PowerPC now uses the generic vmemmap optimization interface, so its
architecture-specific document is redundant. Remove it.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 Documentation/arch/powerpc/index.rst         |  1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
 Documentation/mm/vmemmap_dedup.rst           |  1 -
 3 files changed, 49 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst

diff --git a/Documentation/arch/powerpc/index.rst b/Documentation/arch/powerpc/index.rst
index 40419bea8e10..4dcf6b0f218c 100644
--- a/Documentation/arch/powerpc/index.rst
+++ b/Documentation/arch/powerpc/index.rst
@@ -36,7 +36,6 @@ powerpc
     ultravisor
     vas-api
     vcpudispatch_stats
-    vmemmap_dedup
     vpa-dtl
 
     features
diff --git a/Documentation/arch/powerpc/vmemmap_dedup.rst b/Documentation/arch/powerpc/vmemmap_dedup.rst
deleted file mode 100644
index 8286acbca9bc..000000000000
--- a/Documentation/arch/powerpc/vmemmap_dedup.rst
+++ /dev/null
@@ -1,47 +0,0 @@
-.. SPDX-License-Identifier: GPL-2.0
-
-==========
-Device DAX
-==========
-
-The device-dax interface uses the tail deduplication technique explained in
-Documentation/mm/vmemmap_dedup.rst
-
-On powerpc, vmemmap deduplication is only used with radix MMU translation. Also
-with a 64K page size, only the devdax namespace with 1G alignment uses vmemmap
-deduplication.
-
-With 2M PMD level mapping, we require 32 struct pages and a single 64K vmemmap
-page can contain 1024 struct pages (64K/sizeof(struct page)). Hence there is no
-vmemmap deduplication possible.
-
-With 1G PUD level mapping, we require 16384 struct pages and a single 64K
-vmemmap page can contain 1024 struct pages (64K/sizeof(struct page)). Hence we
-require 16 64K pages in vmemmap to map the struct page for 1G PUD level mapping.
-
-With 4K page size, 2M PMD level mapping requires 512 struct pages and a single
-4K vmemmap page contains 64 struct pages(4K/sizeof(struct page)). Hence we
-require 8 4K pages in vmemmap to map the struct page for 2M pmd level mapping.
-
-Here's how things look on device-dax after vmemmap-optimized sections are
-populated. ``N`` is the number of vmemmap pages required by the DAX mapping
-above::
-
-  Device DAX                  vmemmap pages (N pages)         backing page frames
- +-----------+ ---virt_to_page---> +-----------+   mapping to   +-------------+
- |           |                     |     0     | -------------> |      0      |
- |           |                     +-----------+                +-------------+
- |           |                     |     1     | ------+
- |           |                     +-----------+       |
- |           |                     |     2     | ------+
- |           |                     +-----------+       |
- |           |                     |     .     | ------+        +-------------+
- |  PMD/PUD  |                     +-----------+       |        | A single,   |
- |   level   |                     |     .     | ------+------> | per-zone    |
- |  mapping  |                     +-----------+       |        | shared tail |
- |           |                     |   N - 1   | ------+        | page        |
- |           |                     +-----------+                +-------------+
- |           |
- |           |
- |           |
- +-----------+
diff --git a/Documentation/mm/vmemmap_dedup.rst b/Documentation/mm/vmemmap_dedup.rst
index 2e0e12b2f442..55af722b3607 100644
--- a/Documentation/mm/vmemmap_dedup.rst
+++ b/Documentation/mm/vmemmap_dedup.rst
@@ -194,7 +194,6 @@ the device (altmap).
 
 The following page sizes are supported in DAX: PAGE_SIZE (4K on x86_64),
 PMD_SIZE (2M on x86_64) and PUD_SIZE (1G on x86_64).
-For powerpc equivalent details see Documentation/arch/powerpc/vmemmap_dedup.rst
 
 The differences with HugeTLB are relatively minor.
 
-- 
2.54.0

