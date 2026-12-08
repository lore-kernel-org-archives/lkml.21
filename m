Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765896;
	b=PH343LE3loH20J59sGM6xYkF4rhNTMR+YazeyCEQ6ZAEIXBhdZ3qTSRE7krWwosQ3QuZ
	 0Jn0+S041drQhHC3znMCgEdOw964Wi5l4J0AYb7uaPBrZG2uHND3Y4BwswflbNe6XkHCK
	 N8K5BIQYrkA7pcgiO7q/ex/BPm1dyqA1XtDJXhK2QJjylKNyCKbHVU7Bsgp0OV5QhQYVz
	 9VBbyKF2BqlA+7fSl8abBTHO2T4c7+zM8r9wUmo41IZ8f+XRSLDD9EUVmXt9tixn9Kjm5
	 rnerl7R0thkMcAPFzyBC1k/wMYfteaPRMGvrBSDzQyfE5Ww+l6E+f6RsU34/9NoEwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=SJyi9kW5JSmmAcSQ6fbnjP9UUouDRx7dXpCshsBVOj8=;
	b=Kr5BPRKyrgZVufOjxU+WvCNUul2EEj7OLy0GzeLodcUgkEvZWzJRI4ziD1GDFXcUnp/T
	 eXYods6DSoN/945dEt56ZwE1SvuI2tQd0kABWM0XoZOndB+HpCnpwDubVUwgVCksNNApz
	 cNseNWJ9Cq/cXQamgVumwiqj7RILVlrADWWMhsznFYWylkKMlDZSWYAq1PVxKL1G9Hr/0
	 mguxj6kw/zm+MICDYWAqUERthGJ80M2uDSqnAl1WAvmGH3ADdF2U5+7QykFhp4Bn7bkON
	 71rZMD3DHqWr0JR+ONupoGIWBBrvqGHaZhRRPN/FbvnNaZW+la7c5HxTicwXjXYTgkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jSDZA559;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33645606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33645606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jSDZA559
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-6767d92cde6so82574d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765894; x=1797370694; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SJyi9kW5JSmmAcSQ6fbnjP9UUouDRx7dXpCshsBVOj8=;
        b=jSDZA559/m88Wrj51/Ufxvil/Uji1LsdgU8BQuEgP4uoJF2aE9dTBQ/9Zu7jf9wpoP
         qO8qn2DhjLj6epUVokPcXEl45yq1UzOS8WoW+avEvvX0ktWKC79b66cL4iSvFYsrqgRs
         N9TjJDnwW8yAAL4yfAx2cOcGGPepN0IIvRH34=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765894; x=1797370694;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJyi9kW5JSmmAcSQ6fbnjP9UUouDRx7dXpCshsBVOj8=;
        b=U9tQDeVonfFhn0Ba/AH+D9cb/NELfRCarDELoUW4GkGWJBwd28KLtNbYU1F5DQKp7I
         B2pxPLhnxq52FdKNeiAye8rzXyL1JGhk9Q6XEbfOUro2sh8F/uMlB413ezHiNmsJL6Lo
         OwFXl4xA3E6a2TnXkH4UA+Q++pnuyhf4QBVUpTObFtFGKhT1R6dS/OpnbujKNycpD8to
         24ye6VRjFVQF9/0TfNsHkIcaEj2Riw7duTcaR1I3/ms4LAwzsCGXqhfgjAcKTD+IuUhH
         uni6ElprHx3ewIl5PnK6lkJLnFJjnVEo4nwYk9tD5Ap6/PYTRnHOTIMKelxsW2AV6+7Z
         yKcQ==
X-Forwarded-Encrypted: i=1; AL+hErEfC3X4sRTaut7vCH2TAgKzfAH65TVeVTUOnWN/qT8TxswG7YasT3pWNU41donodOkG27cbUguvud07O+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmHn28+epSCZeMFeVKOBg82Tnq2dkndDHXvSHc+L0ERQ1TN+Oi
	U4nYGGXH3tZvrTJH9TMsydugrriy3d6twezQlMdQrrhG4bWSc3VK5HDCTT12iEKOxhM=
X-Gm-Gg: AZFdTZdr+pHKItgKNnPzhWfVNLt1GMIxpPLb5kYrzh9+7PvjHoPIQy7L5n12zU/Piac
	UZG21VkNff4ac+BUxOjOMjxMUDBweq2zupm8RzPKnO3WDq3c6DoAB49Cpt9xBPBPIqyCcigCund
	K2a135r3CqHdTLedUTeqBqVLEGPL4nmZYM2pP7qlyxXh9dTbPMLPTO7DlV4JKypD+IpnnDncaxy
	dbD+Vv80VZCEzzaLSYwFBLN3Nwb64alKM+ZzF34PI29KFkYlPRyxIb+dSNcbLXbrZML9R9Z72+d
	jZuM5pb9MkuOS/TsfGqNi6LHauNktBlJxHAe+vlGW55Aq68QdQK2lRhH2LbZpfbjxH9IJw9sQAR
	VSS3tnw0sUTChpz9wk0bICXMyjBfWbN0L6b1PP4a6AGgggpG0gYFlQcPx4kDfGjpiBrCpKgH0gm
	vmZl1iL0RR0Qgn5sIou9fM02hQXnlPaQkhJk3XeCsL8Q3x1u/aEpFiap+z/IcrhjOF+sNrlT6B0
	fl3a+hueIiXc69tbctEYnlMFA+CcD70/y5/Mmu3g/S9G64eLuSVQKFdRZr2t30qIgTmpWVrOKWb
	HBuCSvvABEL0Ox1VjSR5Gk60ryhl3shOcTNNGXOXK/E2w5/1lfO2tpqzO4FEbfcrh20hP51/t8p
	3jkrklmgnpHpigTGxRobV4TQpg226TCy9AvUnWIQL9zJaz9Dpr6WTw8VgP7/2kYt0kgWWT/lx6f
	TOIo7/+hnDGrbc04rfYNtFk14QbdWb8qGGINDqk55E+TkEMnkzkoowsZK8FRBw3o5gV94gcFhuN
	XgOZZ9+ZOpXTdZV48c=
X-Received: by 2002:a05:690e:13cb:b0:67c:17fb:ec8d with SMTP id 956f58d0204a3-6802daf98c0mr223268d50.27.1796765894028;
        Tue, 08 Dec 2026 13:38:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369eb4sm405406d50.1.2026.12.08.13.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:13 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:11 -0500
Message-ID: <938034baad21299a511a209feb01dac97e8adb9e.1796764253.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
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

Since x86 moved to the generic crashkernel reservation code in v6.7,
crashkernel=size@offset fails for any offset that isn't a multiple of
16M. For example, on a 4G x86-64 guest booted with nokaslr, where we
easily have over 1G of free memory:

    crashkernel=256M@1000M
    crashkernel reservation failed - memory is in use.

    crashkernel=256M@1024M
    crashkernel reserved: 0x0000000040000000 - 0x0000000050000000 (256 MB)

As you can see, the messaging we give to users here is a bit janky too,
that's fixed in the next patch.

The bug likely went unnoticed since the usual offsets are multiples of
16M, but nevertheless this means that a command line that worked up to
v6.6 may have silently stopped working.

Before the conversion, x86's reserve_crashkernel() only used CRASH_ALIGN
when it searched for a region itself, and asked memblock for 1M
alignment when the user gave an offset. arm64, riscv and loongarch
already used their CRASH_ALIGN for both, so x86 is the only architecture
whose accepted offsets changed.

To fix this, let's add CRASH_FIXED_BASE_ALIGN. This is the alignment
reserve_crashkernel_generic() asks for when the user gives an offset,
and it defaults to CRASH_ALIGN, so other architectures are unaffected.
x86 sets it to 1M, which restores the pre-v6.7 behaviour.

Fixes: 9c08a2a139fe ("x86: kdump: use generic interface to simplify crashkernel reservation code")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/include/asm/crash_reserve.h | 2 ++
 include/linux/crash_reserve.h        | 3 +++
 kernel/crash_reserve.c               | 4 +++-
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/crash_reserve.h b/arch/x86/include/asm/crash_reserve.h
index 047f638a766d..b5dafc771325 100644
--- a/arch/x86/include/asm/crash_reserve.h
+++ b/arch/x86/include/asm/crash_reserve.h
@@ -5,6 +5,8 @@
 /* 16M alignment for crash kernel regions */
 #define CRASH_ALIGN             SZ_16M
 
+#define CRASH_FIXED_BASE_ALIGN  SZ_1M
+
 /*
  * Keep the crash kernel below this limit.
  *
diff --git a/include/linux/crash_reserve.h b/include/linux/crash_reserve.h
index 30864d90d7f5..5c8cce363147 100644
--- a/include/linux/crash_reserve.h
+++ b/include/linux/crash_reserve.h
@@ -46,6 +46,9 @@ static inline bool arch_add_crash_res_to_iomem(void)
 #ifndef CRASH_ALIGN
 #define CRASH_ALIGN			SZ_2M
 #endif
+#ifndef CRASH_FIXED_BASE_ALIGN
+#define CRASH_FIXED_BASE_ALIGN		CRASH_ALIGN
+#endif
 #ifndef CRASH_ADDR_LOW_MAX
 #define CRASH_ADDR_LOW_MAX		SZ_4G
 #endif
diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
index eee37a11380c..d3364242e3a9 100644
--- a/kernel/crash_reserve.c
+++ b/kernel/crash_reserve.c
@@ -393,11 +393,13 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
 					bool high)
 {
 	unsigned long long search_end = CRASH_ADDR_LOW_MAX, search_base = 0;
+	unsigned long long align = CRASH_ALIGN;
 	bool fixed_base = false;
 
 	/* User specifies base address explicitly. */
 	if (crash_base) {
 		fixed_base = true;
+		align = CRASH_FIXED_BASE_ALIGN;
 		search_base = crash_base;
 		search_end = crash_base + crash_size;
 	} else if (high) {
@@ -406,7 +408,7 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
 	}
 
 retry:
-	crash_base = memblock_phys_alloc_range(crash_size, CRASH_ALIGN,
+	crash_base = memblock_phys_alloc_range(crash_size, align,
 					       search_base, search_end);
 	if (!crash_base) {
 		/*
-- 
2.56.1

