Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873088;
	b=viWBN/07qqSSlcjJNbf7AvQy9WAIQmWouCWtdyQAR6jB8jI9U+z+bdzxjuEWxhM/RDbn
	 b2A7ZGImiH+1qoD8W53qsn2jlRB8xcpXW+8LA6IRI9UuDb0zyNI0+JunLOYVVr1/USiFz
	 fXmxcplBidbXfOHWsKym6ShTQAYR4RoIvO+Opdz+HjVj+8ixo6/wxqF9DzHmuAH1VvJxs
	 +iE54PypL3xRum+RE7SMov5GL22mWhUV3qeV8ws2+DEC8sIe5ivqq5RW79Y/tp1mbhJw3
	 jW0YWf6msdM1SxOpOIRGtIxTEy269zFaAH5hwqNzd/Thg7VsM3GxaqCveNWilwrTMnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PexpeQB2V8g9OV6YHfqiLjJ4+n5B6Ud9NzFCwRWWZXA=;
	b=3RMO2HX9rDPAgiOqo9L5nF+qaFGgImXaZ4/7j4QlzZrVEbz78WAW6laQzJuF5VNpr1yT
	 Quiu+5Jd/y08N42ufFFK+kolU3qz1AxcCYu+52OBFkaInTpeyDxLmYhV1tjU+/JPxqJ4y
	 uXZkYfIFnn35Fgj5Lpr++tp6AFQiRsJbiA7fT3KlcEUoiJ3HOSBttehlSbB3YMtO0AkQj
	 SzIFxQSLMNjRPnthH0vd2v7IFgh0z/OqIcvSiEpjj+QJrYnFjtXBuTrc0lk7ZpoHnU9hQ
	 T8skWRySul01gY6jwzraG+a0hCya0EWI4nGiir92nViJHRxkI/t8ei9L91sia6mAz7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JWXzxegb;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A97C606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A97C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JWXzxegb
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f3fd180b58so20438135ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873088; x=1797477888; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PexpeQB2V8g9OV6YHfqiLjJ4+n5B6Ud9NzFCwRWWZXA=;
        b=JWXzxegbGi8zXuqu/RcYvXkpnJY90UEqozHje51TpR0V3ks5qgg123uPzP7aBFofPf
         cWg6e0O6d2bjU+IYAvJoUSaHvh1de/PaUBGAnWbiJnB/z2q+orXBmC8Ha7271zU++245
         szDgurwiBpdPvkhrqiRAOzn9bwYgfILcrH+E6uTKRomkhHVT0bj5MKonKmHZ3xWMBAgy
         0V/XDJXWDjWuXhVimoGamLuCLoPSw+gVBwUR2Tu/LH3SDboh/7B8libbtaSb0vGrljDA
         EVf2mYkW/V/YqXx0NdSrdHn4JOzIs6BXr8VRL4iJpOy3/vTCa0Z1uUDkfjXF2Z4PJAlP
         M0oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873088; x=1797477888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PexpeQB2V8g9OV6YHfqiLjJ4+n5B6Ud9NzFCwRWWZXA=;
        b=HXGsOCfRoGeYkMljaao0r2PuaxEQGDok+BH0SOZf8g8sXPBAe8CCEFKMHHLCpcVdAq
         beRTq/uil/Tz7pdKZ2KasBTnSnm8yAQ9AG60zRmmPn4C2CjUrl8Cxk8mjoqPA4hJPE7o
         nBPhz26Ly5xDm48DVAqyW0UGvHIxY0Ndjt8YRM39tpTd3a/5aJQnpE/2bbZ0qGLFe+dO
         zJhifu2mD9Rc/i4SuLS/yt2tyd3FhcyTvpWNba9UsMvLPmPH56KTt7evSiHc1B0KI918
         URW1Rrfge5tOBw04w+dOGpqHz7T7z96sOH1XE7D1tmC2IfUcdcyrzVnu8tVr+xLCMf/o
         KjkQ==
X-Forwarded-Encrypted: i=1; AL+hErFah3sqLNdbkPAxbZZNQ2IcVHhPtwKcEeKDvkXEmAuXjIASpyLbW/nlGSSwNxe1bK9SB00m63xAMkrb7u8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhwcEDoHrvUdLmGjEm7z3y011bwcdImS9VzgSRebf215Tvmhke
	ZyYmYRM0djqp6m1Ndwlqj1+TUaJvzQNt3l0BAQdl549jUIPGzx8y8fTdNOFRhP/5bCju2HL28NJ
	2GZrlp94Bui+zlf8D7ae1KA==
X-Received: from plev16.prod.google.com ([2002:a17:903:31d0:b0:2ea:7f9c:2ce])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr51321685ad.19.1796873087562;
 Wed, 09 Dec 2026 19:24:47 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:15 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-8-jthoughton@google.com>
Subject: [PATCH v5 07/18] hugetlb_vmemmap: Allow architectures to make HVO
 enablement boot-time only
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

Architectures may need to configure the system at boot depending on
whether HVO is enabled. For example, arm64 needs all CPUs to support
hardware updates of the access flag to safely update the vmemmap in
place, and may want to refuse to online CPUs that lack it, but only if
HVO may be used.

Such configuration is only valid if HVO cannot be enabled later at
runtime through the vm.hugetlb_optimize_vmemmap sysctl.

Add CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO for architectures
to select. When selected, the vm.hugetlb_optimize_vmemmap sysctl is
read-only, so HVO can only be enabled or disabled with the
hugetlb_free_vmemmap= kernel command line parameter.

Signed-off-by: James Houghton <jthoughton@google.com>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 Documentation/admin-guide/sysctl/vm.rst | 3 +++
 fs/Kconfig                              | 3 ++-
 mm/Kconfig                              | 7 +++++++
 mm/hugetlb_vmemmap.c                    | 3 ++-
 4 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c..f29da7a35289 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -699,6 +699,9 @@ pages.  So, those surplus pages are still optimized until they are no longer
 in use.  You would need to wait for those surplus pages to be released before
 there are no optimized pages in the system.
 
+On some architectures, this knob is read-only, and HVO can only be enabled or
+disabled with the hugetlb_free_vmemmap= kernel command line parameter.
+
 
 nr_hugepages_mempolicy
 ======================
diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..0c1a436280f8 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -267,7 +267,8 @@ config HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON
 	help
 	  The HugeTLB Vmemmap Optimization (HVO) defaults to off. Say Y here to
 	  enable HVO by default. It can be disabled via hugetlb_free_vmemmap=off
-	  (boot command line) or hugetlb_optimize_vmemmap (sysctl).
+	  (boot command line) or hugetlb_optimize_vmemmap (sysctl, if the
+	  architecture allows changing it at runtime).
 endif # HUGETLBFS
 
 config HUGETLB_PAGE
diff --git a/mm/Kconfig b/mm/Kconfig
index 18925ccb4adc..eeab97e84ed9 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -466,6 +466,13 @@ config ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 config ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
 	bool
 
+#
+# Select this from the architecture Kconfig if the hugetlb_optimize_vmemmap
+# sysctl must be read-only.
+#
+config ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO
+	bool
+
 config HAVE_MEMBLOCK_PHYS_MAP
 	bool
 
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 0119c530dcf9..7c43af7d1ec5 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -673,7 +673,8 @@ static const struct ctl_table hugetlb_vmemmap_sysctls[] = {
 		.procname	= "hugetlb_optimize_vmemmap",
 		.data		= &vmemmap_optimize_enabled,
 		.maxlen		= sizeof(vmemmap_optimize_enabled),
-		.mode		= 0644,
+		.mode		= IS_ENABLED(CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO) ?
+				  0444 : 0644,
 		.proc_handler	= proc_dobool,
 	},
 };
-- 
2.56.1.987.g2ec0ab4260-goog

