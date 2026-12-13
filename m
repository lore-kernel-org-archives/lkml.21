Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152074;
	b=zYdecfWt9Qwbt4gWrjOzKMy5WB8gX3vHJq2ZrmIVq+xpOo6NyaRAmbZTujJZ3lyCXWqK
	 buddZwQv3oTXiS5ZfXtfp0yaD65rp8Iy4jvABzWfK/oULSBwskEbwBTQfkcf8B5b7Q9Uk
	 L8YbRet4mq7seIAHMP3tvZd3hbadH9Fkp0u2gZSvdmPitAt4ucDGRL+UFVJJZNNjmyNLP
	 Q7E6q2aZCUOVCxNGnaPzVzuxAje6XDEFy/vYOT7umz+FkhwJtF7SIn6t8SEt2NODaO7BN
	 kyTNZF/LH6PsoaU7KRCvOp4PH1pBao7tglwCiwdcUHUIuZP8kGiTRTFzEVMXBfVMxZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
	b=SK5riqgYCOD2wMlu83oP+buJJx7zb9l61p0AABJp5kTES/CgjbIGfA1A86UiGNwgq4wG
	 Ma9+ZYt1q9Se1ASwtY1k5hOKmqnSy5skW1tLBX8CbJ726rnLupoTpbJBQMOGybC9mvwxS
	 AcdIlG2OImcOrSkeWI3dbmyIYG/tAZeSqY0dGWQjMshSTAjz/7cx0zn8efDCDPTKgQFJt
	 Rfo7Pp54KQfqTOibLVdE1IbTHnig26Pz9i3EPCs1iVhekAr9Lw1MXmrdZqidGHYMUuAzP
	 nZJsbUKC+BJMHKdgfjP1pGnafOGxm7eGB/LzD7lyreJWEdIPLvcmab0J/9MsUn2jF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MsVxOKjj;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E88D606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E88D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MsVxOKjj
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc758830601so1756954a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152073; x=1797756873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
        b=MsVxOKjj3oGj5GQvUuHTB616Y4E2o6+EQbGMOHC86s0tmzr/YPrQpiJzpdX4r3peCX
         mYIaD60IUa3ZTkL9tei4HO6KK6si0JyCe61EfGS8SpDsv2G7zrvbNQ8IGjm3NfOtaWXH
         pFtzs+SB8Ztf7fKbRgT09XcsQKzg+JlAexhutJ81jPMNL4wkhWv5VvrsWqR/X/jEmplN
         j0jOWqbVLk9JBP7pUQfZn9/Bz/8r1RiuKZ2hvWXBbSOv+rOA/QW6oSrhZpUMzu+9MCvw
         8dZ0sSFxxCOZnuFr3m/XozGEfUyz0QD3QfQY135rIFekjOuFS4k0Javn0I2Nenh5aYGo
         3X/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152073; x=1797756873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
        b=LP8+K/0Kijs9LKYbMvWl+24ocyB9B4PkcHv0/Xf74iqR5UM6OPa9hA8OjnBV2ulUQb
         V0vMiUzLUKh3DLWFiNNCHXp6LJt62bG5MIhVzkE//mgMEEPKwXCUBXvnoQjpApVNfOXJ
         6goe2ssgaJyA0uLzW8P1196NGEdrzeMgFkukjA+dH1QrYq2wGIcp7oLOGSvTIVWzqDmq
         KADcoPBNPz5anqX8Z+9X5XhELJnui+JENoVkPksUcuA1Eic5AyhpoqblPFjSDnHFQhTX
         1rxx2ohy+LWbPcREVFs09huNyj4yPVTZ/9BvG22JmP1OnPByRyCEQk1gJ8gat9c8bTia
         Iu5w==
X-Forwarded-Encrypted: i=1; AL+hErGBZkeedNtoHuIGjBQvdyuqrynECG6rKHfFz55JztDJUkXNUQRXLRmR0EPkUPwp/wQ3ij8D/L/7yc5BYhQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z81Xzdh12wIPkldrZgHLSjyRJmARiHHFibsnVamFOag6bV+mRMa
	2v8BkcQloLXDz0FvnAA7bHPDoOOxU+2vLHdwvaP8A/KRbezwaxMn4wF4npo3lKhCdOI=
X-Gm-Gg: AZFdTZeBChSxlsEYkaMifM5DjwgsKAhJ29F6zrThVoyAv9E3UwWskHbZrqlfwSMAzs7
	td4SVZTe4M1sxPpjuIM196qikDSS6XacEHWJGol3EnJmbr38xCzUcXrEWg6tVdtTSlJs7/e1dah
	wTkOIPqwNBU0gx2vyU1e8IS9hnBQo0QcAE4HsNYc3bUZI0e2luZBkZEaugK+ZaqQwJlfgxbvef6
	OWbHtzIUwbOH14qSw4swxaI+gZq6N9OGfMulCCKyWATnbcTptRwHFkPwM2YlBMG1B55+/FvazAO
	UUA9u4tyt8Trwy9dUufho226rV9YtrtAwQGBUS1PXDdjqFBq4df7eyvZLDB4kHHXV8QtjtHfrRR
	BFM/aOYj3Qxx5H6GAuU1Q6qPTf6S97fy7ELhmxIC2Ot1+TcuJF5gUSze2xmoTkkNB0qmDfhwXqg
	JbxKWBeY840H/zdjHsADKrRz3e4QzOercvTsxvx9jb3JEHGOIRrMgHz0OjZlFJF86RrAJu7GWyB
	8P4ePDPR162fEUgvtcUSckUU3UZBNDhdXCVdKrfYFTvEN/QtPMgtFB1LTe8KwZz+wjjiukJC+sK
	55dvx2EFyia15jv34IddrphHbzUyZgCRbBs+s9r8tRGkueNlT3UpideZOOrb
X-Received: by 2002:a05:6a21:328a:b0:424:ab04:7c64 with SMTP id adf61e73a8af0-424ab047d3bmr322559637.5.1797152073157;
        Sun, 13 Dec 2026 00:54:33 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:32 -0800 (PST)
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
Subject: [PATCH v2 2/3] Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
Date: Sun, 13 Dec 2026 16:54:00 +0800
Message-ID: <20261213085404.18807-3-songmuchun@bytedance.com>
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

PowerPC now uses the generic vmemmap optimization interface, so its
architecture-specific document is redundant. Remove it.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v2:
- Drop the stale powerpc/vmemmap_dedup entry from
  Documentation/.renames.txt (suggested by Sashiko)
---
 Documentation/.renames.txt                   |  1 -
 Documentation/arch/powerpc/index.rst         |  1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
 Documentation/mm/vmemmap_dedup.rst           |  1 -
 4 files changed, 50 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst

diff --git a/Documentation/.renames.txt b/Documentation/.renames.txt
index aa7e5aa4a81b..d729cea34a70 100644
--- a/Documentation/.renames.txt
+++ b/Documentation/.renames.txt
@@ -901,7 +901,6 @@ powerpc/transactional_memory arch/powerpc/transactional_memory
 powerpc/ultravisor arch/powerpc/ultravisor
 powerpc/vas-api arch/powerpc/vas-api
 powerpc/vcpudispatch_stats arch/powerpc/vcpudispatch_stats
-powerpc/vmemmap_dedup arch/powerpc/vmemmap_dedup
 process/clang-format dev-tools/clang-format
 process/magic-number staging/magic-number
 process/unaligned-memory-access core-api/unaligned-memory-access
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

