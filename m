Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605534;
	b=Txi6lKoFA579fo69QqI4hG6MwLxkZvoZgU+eJveXRn8ZphYtXR6YSi7Mpg/fw/DhJ3Sy
	 DFaSAS4gGMDgbZ1k/snxVPVFcTEsny5mekdYA6AtL0tHEnGuR241XgokR9nhPfgoEa4B4
	 pKPVADbOcXs+Wc2m9gI89SY9V54nk5SU90zTd7uQV+S1+/X9Kz/0DQLsykkLh8L95xMtq
	 5ijGrTlbDeEU534FoMLLD54HQkStWUWqM9t759cmvazIw/Si2AZlPaLz/cuf1+q636NWV
	 LbbEnM+TQAiF1KnvbTh6wcGmt9K4CD62VgCHCQoirORs95lxk5+CjzEMzCDc69//54A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605534;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k0Hu2vPhf0vgAJTk7iHi6GaPdr7rli4BSDVCo/xcZTk=;
	b=3QLjDBPG4yvpmS0w/347PSjbjnHDU9KyrLB6JQY1dlXR8CWbjtkgbRPkuNLNiAJi63kM
	 zMQ9FrUnq9DF7tj4S1q79v1SCuQLwRQejBolJwxWMKblygkbNtnZ3V6Oov9fa2nY2qSv8
	 82R5WBjJzmtGv9oeNmDDJtY6mg0iGaZ28bAJh4CY1B8usTWEbCPElQrnR0t8XXc0LHAnN
	 NiTn8f6UUvrwM7Gz5I9utp8PiDiMWZPrA/EYiZ7kE1uGYhT2ebu2zTI676U19821xJGFc
	 PyPjzd3bAnrHB7w8bYBrLgACno6WieLQpcHN5x5c1ivp8nZpl7f2wiJO9ZxV4/isWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="tNEDpo/M";
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A854606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A854606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tNEDpo/M
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796605525; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=k0Hu2vPhf0vgAJTk7iHi6GaPdr7rli4BSDVCo/xcZTk=;
	b=tNEDpo/MxNVhe6VCY8kGlrVIXhgFgRxJNwnvA+JOAmL1rQERT8xKdNmxyZZ+zIrpE2+x5h3V1x7StH51U3R3+MGZSqyEl/BfzpmfCP+Aj+n6xuRTrOgePAsAYZTWQuDbYjih1uJ7KSB39YLr8UvlWZsn3kxa9SIFPlGJCe4EB1Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=42;SR=0;TI=SMTPD_---0XGMmlRm_1796605513;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGMmlRm_1796605513 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 09:05:23 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Shivank Garg <shivankg@amd.com>
Cc: david.laight.linux@gmail.com,
	torvalds@linuxfoundation.org,
	ying.huang@linux.alibaba.com,
	Hrushikesh.Salunke@amd.com,
	usama.arif@linux.dev,
	ryan.roberts@arm.com,
	david@kernel.org,
	mhocko@suse.com,
	pfalcato@suse.de,
	tglx@kernel.org,
	rientjes@google.com,
	lance.yang@linux.dev,
	peterz@infradead.org,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	catalin.marinas@arm.com,
	bharata@amd.com,
	tianruidong@linux.alibaba.com,
	x86@kernel.org,
	bp@alien8.de,
	rppt@kernel.org,
	baolin.wang@linux.alibaba.com,
	dev.jain@arm.com,
	surenb@google.com,
	nhuhuan@google.com,
	will@kernel.org,
	hpa@zytor.com,
	mingo@redhat.com,
	nico.pache@linux.dev,
	baohua@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ziy@nvidia.com,
	vbabka@kernel.org,
	tejavojjala@google.com,
	ankur.a.arora@oracle.com,
	linux-mm@kvack.org,
	akpm@linux-foundation.org,
	kas@kernel.org,
	dave.hansen@linux.intel.com,
	ljs@kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH v4 1/6] mm/highmem: introduce copy_mc_can_batch() and __copy_mc_pages()
Date: Mon,  7 Dec 2026 09:05:11 +0800
Message-ID: <20261207010511.4091411-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <d070009c356f7c7093555f1950efff19197285bb.camel@amd.com>
References: <20261201-batpagecopy-v4-1-dd82a573e573@amd.com> <20261204034522.302814-1-jiangtianfeng@linux.alibaba.com> <d070009c356f7c7093555f1950efff19197285bb.camel@amd.com>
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

Hi Shivank,

Thanks. Reusing __HAVE_ARCH_COPY_MC{_USER}_HIGHPAGE is cleaner than a
new Kconfig symbol, and I am happy to go with your version.

Checked against the arm64 series:

  https://lore.kernel.org/all/20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com/

  - 6/9 "arm64: support copy_mc_[user]_highpage()" defines both
    macros in arch/arm64/include/asm/page.h, under
    #ifdef CONFIG_ARCH_HAS_COPY_MC. Nothing else in the tree defines
    them, so x86-64 and ppc64 keep the fast path with no change, as
    you said.

  - The same 6/9 also adds the #ifndef __HAVE_ARCH_COPY_MC_HIGHPAGE
    and #ifndef __HAVE_ARCH_COPY_MC_USER_HIGHPAGE guards around the
    generic copy_mc_highpage() and copy_mc_user_highpage() in
    include/linux/highmem.h, and it is the patch that selects
    ARCH_HAS_COPY_MC on arm64. So the macro, the guards and the
    Kconfig select arrive together; there is no window where arm64
    has ARCH_HAS_COPY_MC but not the macros.

  - With those guards in place there is no reverse gap either: an
    architecture that provides its own copy_mc_highpage() has to
    define __HAVE_ARCH_COPY_MC_HIGHPAGE, otherwise the generic static
    inline and the arch version are both defined and the build
    fails.

  - include/linux/highmem.h reaches arch/arm64/include/asm/page.h
    through linux/mm.h, so the macros are visible at the point where
    copy_mc_can_batch() would live in the same header.

One thing to be aware of: the test asks whether an arch helper
exists, not whether it carries extra semantics, so an architecture
whose copy_mc_highpage() is a plain raw-copy wrapper would lose the
fast path unnecessarily. Conservative, and fine by me.

The arm64 series still needs a respin on my side. That respin keeps
the arch-specific per-page helpers, so copy_mc_can_batch() returns
false on arm64.

Thanks,
Jiangtian
