Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137695;
	b=zFjS1j6l0CnvO9qtrjt1BJ1bzsGwWYvB6VVeu0SZVwRqenmT/3EJpmzNz8RdCyClUwWd
	 ffRlykcbSwGe4ja+ER1Q/EXaan2gLHQl0tdGmK5PZkPJJFm8ffmFlBM51Jc/2crTco/V5
	 bd2xxqesFKIObd6YhBHN+RpUpqtflkxxvapW2daQoBLfnyl94EBssBbxobmDoRBr4m0bc
	 FZArwAHYOt1MbB/60A2QlXK0/H7Ag2MJHeN1WFRlD0TNwZ4LHCEIcuodCTyAW/J9Pox9A
	 88TlEmM2OoZPud66/JDQg2YJ3SnbGpAsX9sC/30kMTmFt1II5vZBZceJJCQVT2mO31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JSQf10NmAxr1VXFZ5dhJHF+SApniiW4KGIF/dy4STcA=;
	b=U1heEQhkNTD1xPiK54Y0+8ylbegUFu0BqKqDqXBwg3/xgYOSL7XLjlxMK0wOVxlvlgAO
	 xtSFiFi7YUhI/2SDrtwY2cQNGa5iMfu6ThXLUwBSK7Mg8vowb8bsnBB7ewjv1IgcPUwjG
	 zzrYbeb1aGeZrph68izFN4cs01eIqw6PpNkRpbZNpGh7o68zQ6UoX2++7jn2cKMM5f8uk
	 T7SKMsMAAUDtwLPr071+JcNBry2aq2+3HuSxZQwQeUeT5r+q2gAghISoNPzczXMIvph2v
	 k4OdI1Ai+fXvU2D48fWuvOqbaJ7dfNhn5penbRcqfiofDIKvqwpKaDk5NErzmFMpZqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DYNO5PAw;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF16B606A683
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF16B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DYNO5PAw
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso92785125ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137694; x=1796742494; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JSQf10NmAxr1VXFZ5dhJHF+SApniiW4KGIF/dy4STcA=;
        b=DYNO5PAwnM12VQDjVVtk2wIghxDSA3KDE3NdOW5bIpx5zMEzEKYK/7wC0BYKgXrx9g
         0Oj00Zo92ztujQZ7wTWshQedAwe3EZ9qj2duCupFXpZEUrSfU15FBYP4WUfp1KsyoND6
         J3GZ/AkPFgCVd7bRDlxHB5spJAWlrsopbpNklcYpEWNixESoAmt41/PpdSO0t0xBibuN
         DoIRv17wqg8ts4ggSjlNhePtCNLCxsjp1JSsSN/j40iQHSKCpSneW3/Rhld2vdT39PPz
         nRxEZFVN89+hqOrfCC3BseQcpre8K42bcxNFY1oi6vVqBOqda2nlzq8vukKcq526KocY
         23Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137694; x=1796742494;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSQf10NmAxr1VXFZ5dhJHF+SApniiW4KGIF/dy4STcA=;
        b=hSM4JAvgZeXgcyJl3TIWJ7c7hUx2woiTI7zH+PsEXRCRIKGumgo1Sin7sYNM0NBepN
         6j+1Bhm090GL4CGHG3r9tT20koqZFUJ7Jq2rNO6z9TsUUqV7q669LqUAh3N9t22U/2ZX
         cmRFLR1XOJ9wyKZUba6JZgC+e7guTJU9hjeKTlRw/kYD5EQlOQNOOxsBSvojoJyMHi42
         6N3PnSsN5NOMS+85VAJ13oqmrQ+HCOYbr4vYJyKbw5GPSvoeNbc4SLdGVEzg4AAQ0om0
         3s2v5lmdc5QyRyAitqRw3tAkmQUAa6yr9GQu09eFwPc1ndgk6RYUPnfS1oho3VlivN69
         u27g==
X-Forwarded-Encrypted: i=1; AL+hErFrRmxRUrzAx+U91vARTgOQKM6/jiZVztg+z566UAr276ysKhlvnKgUjFMpUh5m60tHP9RHJjGJaytYyJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6cs2HkvUP33BmHg4cyB+MTjuzI5OPnW5iAh++TVTl2QiyL9Ek
	qN9CDi+bFOWIJJjwDh/ql1jzL0aOggJnG4Mk26EXkTMIaR5XJw/t/+pDPWOlJt1h6+dL7B5kijU
	15/FTWWSB02pOkdPsVZtKSA==
X-Received: from pgjk18-n2.prod.google.com ([2002:a05:6a02:81d2:20b0:cc7:52da:b682])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1cc4:b0:3ac:ffb8:1809 with SMTP id 98e67ed59e1d1-3b41caea9e3mr32768436a91.39.1796137693838;
 Tue, 01 Dec 2026 07:08:13 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:49 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-8-jthoughton@google.com>
Subject: [PATCH v4 07/18] hugetlb_vmemmap: Allow architectures to make HVO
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
index df145776aa6b..1cc503a22699 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -685,7 +685,8 @@ static const struct ctl_table hugetlb_vmemmap_sysctls[] = {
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
2.56.1.839.g22a8290db9-goog

