Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417951;
	b=IXvc5tTX72LQFjO7d1O8B4QAlJj6O8juMZucNXuaHSx3xDLGKih3hw3bH0A8qOrcaHkK
	 jzZPIK5YfK+xxLrI8VGfmqaV6aLlHQ5MmmDcF3isHvXLM7Ls7yJyH9kbMVkndtTYeUCyl
	 UOFeb6gejP9qx+VM/hgcuql5UAxCYJMYg7U4F10dluoowxKd5fT8lS0JAOvRjD2VbQwYE
	 Ip9qCTVi5Lk7ApP06yk9dtCm2TE07hMtJi8miR68M8BNdNdLBb8P6+tQuURbBEZ6qIIsZ
	 g7l3dPEcHHfhXbcwU0w3bQXyBSxwM32dipWElMAw/CLtP5ZnCgMq3xiOGR8uEeI34bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=DLVqDCbOjnlVnzKsGTr6e7C0u7P2XpTyfFvqRoQ/syk=;
	b=H/6zt1CMWgbSEYcZ+yu+8n7srzz4PVNarx2IDbi6/bUvAf2eP0N4suWQlZJqIzSPHc7q
	 7sQLHAbRXj8qYfcLIvb0I2NpLUKFWyYfhTsLMor6Je+3OR4JBlT/GsCLwk4Wwl0H9WZbS
	 iij3wCD2wU65EME+wiEMkRrmw8Oez5EQAH5zO3lFTPhDPjOYLctBbStq7t4pmiGvXxUOn
	 rR92688ki1/WGbh1EJANvTScOgtdvIzcWZp5SN444Bd5/iJTYMuryv0O1A5e9uzMprZe+
	 +HP1JHq7AQVsLxdpcT0ov8Q2Jb0nACKegFz2SfpIB7LMMKWs3hgWrl6pQMpLmhtBrHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rGEIrcrR;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA59606A6B0
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA59606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rGEIrcrR
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b5f67966adso12792377b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796417950; x=1797022750; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DLVqDCbOjnlVnzKsGTr6e7C0u7P2XpTyfFvqRoQ/syk=;
        b=rGEIrcrR9xGRryZB04cPLeR9ntSqiSwDti5X+1jev63PDjqgSWIb+o51NW38zf+38X
         5BWcqKTOoVY0OfnUATKHl1TVh6W3L/Jxgd/2j7G5frDQV2Mj8lOWIL8te5ZlfuozuIE2
         89wWiBw5Iu32+TeKBBjQ66uaNgGnbIy0WWlnw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417950; x=1797022750;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DLVqDCbOjnlVnzKsGTr6e7C0u7P2XpTyfFvqRoQ/syk=;
        b=aGy2x4wbtkOIiYIr8knAfjXm6FVl6ANQYHUifzUyPxWe3IQQ2lzx/A77Eby92o946l
         BMiRfLcjfcT8UMe4pQ3++ksHix6OwQw4J2w3fSAtDphUa9ikZoZU+OF7AhFfPc7SPAyR
         7T+iWQe5CAGNBzTcrytN9UkDRIpEBKyvou3ePzkvNjUtSZZ8YVFcZhMwclIJbmLqNmJp
         fgiCU8ZQViPEH06dMioDPW8Bns6yhn4xb+wgzaK+gcbJmmkkgZxDAb8b5z3LkxaHgeVp
         Ad+DrjNvwkOhVbZ2XK77j562HxAaDpCKMtHX4vIhksHjU72WDnZp5EBmJBnnvwP1u3MK
         UbIw==
X-Forwarded-Encrypted: i=1; AL+hErECmqC0AFQH6MmEoa1tbBswM5Lmi6MJ1svyae4Ksir/8DyWN/AyTy1drpBuHVS4ajrb/IAyV1mvOIdLq0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFT93Eme3jvmzR+bCUZh5inwf2d1WrlJ5qZLyItJdVkxyNuE0U
	I5ERq0VNQwwrxDa77v+AOfFanIP2d6qF7QCJSOE0m/VpNbstBA4CFOAMwIKdCq9NVo8=
X-Gm-Gg: AZFdTZegzNV+cEgGO2/xtpBsyKnTbFP0tzzVfORvG41B76Uk4skLmrxvtURIRGodajX
	jEPpQ4pC/khrfDlb5rTEaeRCu1RJrPe7ib9uVdBTLE/1juaKO/XHk6gF4S9ny+lQ9714UtsnUqK
	s7ujmOnyg/p77HHbJwN7ONq/B+zz6EBPvKYCnfd/9LWxrzO/Nab61TbLaYPVp80A/sxlAAXKa/U
	f6gsq330dFgvQD2jkdlcuPvLVpk+FUiRutyEuAgc16O0sdlxdgUbnCEPF/sRDvUMZ6GKCRbXbKw
	gmF/8mfvR1a3WbPqtVa/060//xb+cNdEMFC6UVsGWfWY6ZP/3lkGhRYwRXcc7yIsfD6jjRgD4FT
	9b7JGJfgXOalv5HLsHSUXrWExEv1JBE4DVWknfBXdZJ/sMnxzGpZ5FvJcCQktZYjepn5fDtTRBU
	UoE3qO1VxLoN5EhVM+SEtsyKowOG8OuHrvwb5grcu3fqflil3ILPDPXAm91na0b3ouui8wl5ZK9
	UBslbQ36E/M2l4FAg1jVOOpOx4EjlBB9T3WMyRSLyIcZsQx35+9AJPUQD6hM5d2sEZIzAarPxYF
	vSGoOvL+mDEW71sYKFKByfF6azlOiomWvYr+cOh4/UuHexxHYiUhxepfXEa3IUMeqooDf/dmc34
	xVk6m08qhxbLwLoMy1XrZxt4tb8arGIAXBnDwYB35QUqHDKfAggNp5jg7npOe6+1oGAmsiI1EQH
	GWE2ot+x35nAVYEYGdfRK+q340xEwHVkmRHwnkdoFIYthlz4kDsjdc6XMrC4Jb1XdfQ1hjXaE0e
	+YR2GRuYASHTV5l+ZK8naA=
X-Received: by 2002:a05:690c:6f88:b0:8b1:7346:f1a2 with SMTP id 00721157ae682-8b660d437b0mr19464947b3.28.1796417950568;
        Fri, 04 Dec 2026 12:59:10 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fbbasm14939697b3.3.2026.12.04.12.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:59:09 -0800 (PST)
Date: Fri, 04 Dec 2026 12:59:07 -0800
Message-ID: <75b211a9a4dbd50816719d1f5867d33259a4b662.1796416344.git.chris@chrisdown.name>
In-Reply-To: <cover.1796416344.git.chris@chrisdown.name>
References: <cover.1796416344.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 3/3] Documentation: kdump: Mention that the crashkernel offset
 must be aligned
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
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

kdump.rst says that if the start address in crashkernel=size@offset
isn't aligned to the architecture's alignment, the space below the
alignment point is wasted. That's true for s390, which rounds the start
address up. But x86, arm64, riscv and loongarch pass the offset
unchanged to reserve_crashkernel_generic(), which actually has different
behaviour. It, instead, simply reserves nothing at all, which is quite
different from what the docs say.

So, let's document the rules here to avoid confusion and kdumpless
chagrin.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/kdump/kdump.rst b/Documentation/admin-guide/kdump/kdump.rst
index 7587caadbae1..7638881282aa 100644
--- a/Documentation/admin-guide/kdump/kdump.rst
+++ b/Documentation/admin-guide/kdump/kdump.rst
@@ -264,10 +264,14 @@ crashkernel syntax
 
          crashkernel=256M
 
-   If the start address is specified, note that the start address of the
-   kernel will be aligned to a value (which is Arch dependent), so if the
-   start address is not then any space below the alignment point will be
-   wasted.
+   If the start address is specified, it has to be aligned to a value which
+   is arch dependent. For example, it is 1MiB on x86, and 2MiB on arm64,
+   loongarch, and 64-bit riscv. If it is not aligned properly, nothing will
+   be reserved.
+
+   However, note well that on some architectures like s390, unaligned start
+   addresses are rounded up instead, and so any space below the alignment
+   point is simply wasted.
 
 2) range1:size1[,range2:size2,...][@offset]
 
@@ -341,7 +345,8 @@ Boot into System Kernel
 
    On x86 and x86_64, use "crashkernel=Y[@X]". Most of the time, the
    start address 'X' is not necessary, kernel will search a suitable
-   area. Unless an explicit start address is expected.
+   area. Unless an explicit start address is expected. Note that X, if
+   explicitly specified, must be aligned to 1MiB (0x100000).
 
    On ppc64, use "crashkernel=128M@32M".
 
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..8a41b45b1e47 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1061,7 +1061,9 @@ Kernel parameters
 			upon panic. This parameter reserves the physical
 			memory region [offset, offset + size] for that kernel
 			image. If '@offset' is omitted, then a suitable offset
-			is selected automatically.
+			is selected automatically. Some architectures require
+			offset to be aligned, and will fail to reserve anything
+			if the alignment is not cromulent.
 			[KNL, X86-64, ARM64, RISCV, LoongArch] Select a region
 			under 4G first, and fall back to reserve region above
 			4G when '@offset' hasn't been specified.
-- 
2.56.1

