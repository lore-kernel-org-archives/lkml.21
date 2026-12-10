Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935031;
	b=GqswZPgXQoHlv2kEM4/gM6U8r70scZezEcZN210Tsc8/hX7aYmXKaKhOskSPwkBwuobF
	 0JILVu8evik0n3+59fMSVbYeRSp9IeOYAKH56CQOCHHUXi33Ub+gTHYv4ZJ/0iVItoXqS
	 URChr4hrOqIRKqW31ESAfbUj4FC9pIP4jMyY3MbWs2qS6/Gx1HXSH8BzyOac3dnfn6pZD
	 WZ75SUlkK/mpUfPAJE/FukVH+h4r47KyG73IHLxVsCIhklZDSCeOCAbINV3Npr+4Aajaz
	 oka4Wz0cAkcBsxFqD1n1RJhnDKSh2Kkx/COfwvjTpRj+egzbj7tePSNWp8t7wAtyeug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
	b=qa5Q2lHCPcFZp2Xr9/Vt0a9/C1KpRIvCACiF6z2QyXVTTSWOfef32/oQvirPq9zQ6fLZ
	 61wa5cIRksGSa67c2houEIUe/Ev9FJRxtk/d1Gg2L4ekDiDGJo65A/log5Jr7MDvzfFks
	 q7Xq34yFvzqj30UVf8cs2uJQ/J9wNjjkLD/sUat+GBDEz392jruZ8dSA78dg7EAJ/vKxH
	 lITlhQtayziqV1E1gGX4ZLz+Ooocb1gCT5wR5x2abm2ofU3rG0EPKSzKWlUzzXW/cqnpJ
	 dXeM9uWdd4fh18VTKrjHGPDMjMsSrvWLxmDnENdmcnVc0FambEs4EDLahexj79BneAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="FvPGK/IG";
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECA3606A692
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECA3606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FvPGK/IG
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4c2da74c0so1859497b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796935030; x=1797539830; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
        b=FvPGK/IG1lk+OW5801H3LhKhtfx59q6fEMWzPen4v++Hxj8cMyUcps9n2KSNMSIre8
         KEwchRPMOp7ifLhxVSVcaLcL2vfaXhJsYgU333dAVAB3q8a74dgBZdnflBBAP8qxBZC0
         lnCD4bIasIFo5rBaQhW5QyUQ3wWOlhB1bw4bA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935030; x=1797539830;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
        b=O2jEuWowYA272pcK7t3q7MWRK9hqKRvMwRea6cyjp1UxSGnMUShGJAxZN007zIfnHQ
         AvDYPmSzVNyw5Ic6bdrUFrCDJqOF/Jla8pBG3XfIsxHHcJhN7lBiR/OvwX+zpErN2+62
         tNsL6VDAgddI6MT4UKK1oZfkLc6zFkTt1OR+DrxNU9Yd3MuP6plEPnRMNfazwd9n9stU
         L5U2F7Z46mlg9vwBZN9GPfo2uSEvGf48IddCK+mOVO8SW94kPk2tHqeCueGrXL0xY1ja
         aF2/eWZOo1C1W3zdBOVXHeuWeVkeQ/ULNmpmqP0Tb4BUHS2W5Hu3pmvuJarznev/AKRK
         6otg==
X-Forwarded-Encrypted: i=1; AL+hErGWF2qFCpIi9uwMmByPNQ6nDHfPli/q0B0EzTiYU/wCqknvP8qu61mT7pSW0+uMptbkxJFCuphLuRIhkXA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BZ5SQIOTq2z5kLVWfTErfvnUCApLVX8JAF81aV0klcBUravAl
	fiRZ+KKaBZF1VAWF2Pj8vWE1ZcrSSiLTq5QWkDMtTU80SD8s1Kfg4BrSB1tTSsOPPp8=
X-Gm-Gg: AZFdTZdkYk99hDDdpv497AvIQI9hq9jiLT/BtKCEUP71v2Iu+u7huU4/RHySDxP6IBh
	GhRkeWazepWVnXgtx24t7uyon3C/dz+eCaRYuiYmJFSbWQi3OiJWzy5zYI41COZipBBAsdbLSMr
	x2PHIQWEfrgrUGDwI3Nyu2rFjpmwtuzvCh2IpO487rEF8LPjwBeaoyA7KljqWiC+F4ZMEeOg49g
	xZDxbP/Xk0aVbvTQGysDi1euvNORgqNNy2nESn++tfr8ddg4dO8SRKvm92VkGyVvn2OYSkvEYBg
	ody6XyJ/kMnNJw5VHjJli+erSURQeUiP4vmZDn+lXukvcMpall/Pk5L1Erc+7l1aMlWU/KrpZpQ
	1XYigAolcLlYv1nIvfD/1YCDrbzzUfnY+1YUpjcu1diWFa1AzmFgmJIpMRyrh6QhKX10swIby5e
	mN3rxioCZ9Vz/ZEsDyPZ30Rj6SGHaMwyaubjTLlM1z3pR8Z6yBQMPMMFHEBViAjQrC1k0dLNl17
	krMGZnN0s4dQHD1bnI0G09vmuPvI1m1JnAULggz8LKwnTSLaV8bkrHbvYzqWS3MoUjAQmj4rCcQ
	zgJXbCvq3OZc/pvclexFzU5MTAQvb4mNy7OStq76OQXkY1yLF8JNTx1DzNeXJP6vZOVHPmY7KqG
	tnK9bS0SdDLMNm/jUmTRqo3Ai+yvqzKLfNZ/hJuygGWGnIvMH0tl17jls78NhIlcdEM3IP308Mk
	iJXQ/Pvqe5DxiYbpjUpW9i+8ARMBWGHs04ADzne30U3D64dP0hwhnCy6KWGBtKms3iFKx4auFEq
	M0piD1wbKUNUL7RLk4=
X-Received: by 2002:a05:690c:e154:b0:8b4:ce75:d141 with SMTP id 00721157ae682-8b75eb16cacmr730227b3.57.1796935029914;
        Thu, 10 Dec 2026 12:37:09 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm948337b3.29.2026.12.10.12.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:37:08 -0800 (PST)
Date: Thu, 10 Dec 2026 15:37:07 -0500
Message-ID: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] kho: docs: note that early allocations use memory without
 preservations
To: Jonathan Corbet <corbet@lwn.net>,
    Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Alexander Graf <graf@amazon.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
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

The boot memory regions section says that after kexec the new kernel
only allocates from bootmem until the page allocator is up. That stopped
being true with commit 14773e2aa4c5 ("kho: extend scratch"). Once
kho_discover_noprsrv() has marked each 1 GiB block with no preserved
memory MEMBLOCK_KHO_NOPRSRV, memblock allocates from those blocks as
well as from bootmem. HugeTLB pages that memblock allocates at boot are
kept out of bootmem altogether, and since commit fdd843f2be1a ("kho:
exclude hugetlb memory from scratch size calculation") they are not
counted when sizing it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
This is based on the liveupdate tree's next branch, since it needs
8bf088cb4aa5 ("kho: docs: update description of bootmem regions") from
liveupdate-7.5, which mainline doesn't have yet.

 Documentation/core-api/kho/index.rst | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/Documentation/core-api/kho/index.rst b/Documentation/core-api/kho/index.rst
index b09547e10ba2..92860ed1bdd2 100644
--- a/Documentation/core-api/kho/index.rst
+++ b/Documentation/core-api/kho/index.rst
@@ -47,8 +47,8 @@ Boot Memory Regions
 
 To boot into kexec, we need to have a physically contiguous memory range that
 contains no handed over memory. Kexec then places the target kernel and initrd
-into that region. The new kernel exclusively uses this region for memory
-allocations before during boot up to the initialization of the page allocator.
+into that region. The new kernel uses this region for memory allocations
+during boot up to the initialization of the page allocator.
 
 We guarantee that we always have such regions through the boot memory regions:
 On first boot KHO allocates several physically contiguous memory regions. Since
@@ -63,9 +63,19 @@ Regions that would be empty are not allocated. For example, there is no low
 memory region when ``ARCH_LOW_ADDRESS_LIMIT`` covers all memory, and there is
 no global region when ``CONFIG_NUMA`` is disabled.
 
+The boot memory regions are not the only memory that early allocations can use
+after kexec. Right after ``setup_arch()``, the new kernel finds every 1 GiB
+block that holds no preserved memory and marks it ``MEMBLOCK_KHO_NOPRSRV``.
+From then on, memblock allocates from these blocks as well as from the boot
+memory regions. HugeTLB pages that memblock allocates during boot only come from
+these blocks and never from the boot memory regions, because they can be
+preserved. Allocations made from ``setup_arch()``, such as the area reserved for
+``cma=``, happen before this and can only use the boot memory regions.
+
 By default, the size of the boot memory regions is calculated based on the
-amount of memory allocated during boot. The ``kho_bootmem`` kernel command line
-option may be used to explicitly define the size of the boot memory regions.
+amount of memory allocated during boot, not counting those HugeTLB pages. The
+``kho_bootmem`` kernel command line option may be used to explicitly define the
+size of the boot memory regions.
 
 The boot memory regions are declared as CMA when the page allocator is
 initialized so that their memory can be used during system lifetime. CMA gives

base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
-- 
2.56.1

