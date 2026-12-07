Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675716;
	b=Iu1lZ5vCZ4t2yEydqoOqh+1bh/8jTAv/AcAANmjr8GfpNY12qmRhjrTBHDE2KP40q10z
	 MpG959tPeAeZGK6Gstt3HH1k0KpAJxG7HmOc31j3MqoSdmAZzb2vzpl8jN9TAKQK8FN2z
	 lMsVaqxX7fPXQfqCg93f1NKj0eImFTGLrVbObxho5Cn6mrYmfvzRpInTnuPmxSdVFW6WW
	 2wOzsuqWmeG0LWP0trk0r49xsHvzhEdvix984KleOAuq4QNBN6sENNLyMO/78H9zbihgU
	 pAnCc6JFUH+dhmzp+3s1SO1bTfeFT1ugmJHYUhpCL+m7pSbbKGPP0YMeILr1MivMExw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
	b=jTgOfbAXi2/oQdoIRq5H+kZ0FgHxI0UNNahgUKXEPfBuk47DlYzplE5V96MQ/X4uGeOB
	 5tecZiZA7MSXcMtO3bz6NFDiHXqHd6ZBQ9AcMtCcfqfJUCFkp4EwqXUtCuGQ2wVSzFOq9
	 UyO9zOXz2JSZTbRt0DuJFmOEoy9a78C8Lde7mOBs1JqEHWewGWWCvi7FIdPH46XynYgSh
	 yFZ1X38sIaR1RdT05Le6XRrjMOVdm8K2fqEh+fr2v946w/43x3X6rWxzBNOyQ/l6Qbm0B
	 NODEQEs4QFnkNTO4ai0a84/zl6nCED/eiH2kobDKqftp+WGHys5iMgR6x+jETETlHVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cmoczkIU;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4393F606A6A9
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4393F606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cmoczkIU
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da62357acso82932d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675715; x=1797280515; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
        b=cmoczkIU05rmLSiJq6fPEyyIcnTEd4mJVjcM8B2JJ3rCluhYcQd/op5bIVnkdmkZFc
         0agXQRJr3QJW5ex7J3SaXD/BVYYv3g7fpjD6+Yi0F+yfvSWDJYN1GAsLCFttdoaXznXs
         97qAPdfVJDL5dyKk21WCXKjNGKgtm9Dg6NUKM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675715; x=1797280515;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
        b=vha4WU6Oj+Ybv54ZBb6kXcL3mm2Y6KJ9apj7uafe2Jrc3Suv9aThMlRbtD1OrxN4g4
         ILiWmLFR8aofEwr3XDUaq8laK/26Myn6Th2zqVLWmYrFkiJaA6JMrCwe2DNM1Kz8shGI
         AzAtRtI2N4XxjioEPhljWSi1YE+NCDzWh7HIUGkZc02Uf0laRLic+NzVpQPfE40/hxNl
         wogn7dekWAKaEUaUxKeAtZaUSkq8ZVvzXWr6xndaF2EB5krhs8+smuLIlk4zdq49OZik
         Ora6fjlLuXgKr2pxQBIITwr797cvnYLq0MLIeBjG8e+2bVR1OJicZ+TWFquwXiCt4Lnp
         r07Q==
X-Forwarded-Encrypted: i=1; AL+hErHo3T0YqyM4JG561BsiT/V/sha5C50EHJMtWxkrDQ7tSnhcSMuKbh7xP2mMVKLOOni9UoK6L5+E6Ugqtno=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqcWlNmUk/JZMOJ3zzAFywju6tEPw8yCJVFZnfL36FCsDBY3jS
	OsPxlyAnM5yAkP2SXBD3ZDT4r4rZf7e1xxsDSsPhZqh9Im9byJgkpCQ6JC++bfWAO7k=
X-Gm-Gg: AZFdTZfWGu81EuC9toclVSZm9Dq006iGx7Tl9/buRZ45bHY0ZtgDdVT9gUyg97w+SYW
	WXlxfxDEUhnKdvInpIJYv/xW/8fKGkMCgRoU21fTyGqG3yOIccwU33YDmPNzEGT2y8AAsDwuBcX
	KyZPTiAJNHOtHROsBggVhY+q6nZsHYD6+ns0N4PYOWFpG7zFUU0zqfAWRBZmSwXaVTy/MNz2Pyp
	tJMRWOTYqHYGbqU8zJoYjlrxyH1GcDZpVNld9SQWeYR5lv7xTPwp9PQ3xfZ3W11A0pntiY7kQU4
	Kd/u4Lvh9HRyohLgMmoSnat/A5ydl+LpSXlL+7KOlkwAvMMs7Pd/YA6KLUJ5hjiJdiMAU8LB1f0
	u+kj8pUvGR+5QZLJUMnQQexwGY+IbF62ggtHO4Syg5gipxNANixWP0Ss30dOtKX05+MxsokDr9j
	zB8QQd4tRkOeRDtYuV3vi6uSx79aF+XIgpFQ0m6K51Fu6RFqVMz9JLMy+p/B9us+/VZDuUG71tz
	Zgj3DCV0XyFdErXT4qCUVQvYPn+/5BFVGBaBw3QDDAbqv16b7bKPK/oEY87JuNwXPI3yIPOgl+l
	YSnzMUf/BuWWcUmAZ2/QbkhcbCC3+HREQL51D15BehjXwBWoaiGz0Oywa5balyd8PjAi8FFoSDJ
	c2fUtPdw43spqtb4N2j+btn2F04OwHj+iI577v5bs0Xjr1HCb6pEaRKb6NFAoR73ngjvPBIy6Vk
	bTBu9ATN8rFB9sN1o9pMBzVDmZZvBAm2yQ/PCdtvW6HmHcAb0PP7xkhg7TGAFh2HZ2XVx4mzBoz
	lTBwaM7oOwo4ibzCXrhZgL1s+SZ+wAYG1vK15o+fUfN
X-Received: by 2002:a05:690e:a48:b0:67e:bb56:2523 with SMTP id 956f58d0204a3-67f7242aad7mr5102082d50.31.1796675715278;
        Mon, 07 Dec 2026 12:35:15 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0378dsm5273860d50.9.2026.12.07.12.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:14 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:13 -0800
Message-ID: <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
In-Reply-To: <cover.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/3] x86/crash: Reserve crashkernel=size@offset at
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

For context, I ran into this in practice when testing kexec/KHO code,
and was rather bemused by the error given (which is also improved in the
following two patches).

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

