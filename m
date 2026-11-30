Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067636;
	b=46lgjUeLsFz8waK9aTYUBdI0acK0KkcvY7bUyByHGZLW0T4Dtjxe5z8G+Mzdu9lMVnm3
	 LzvD1+hGL4YxRo/VgJrqw1FcxC9Y3Lbjds0SapzPXBZtDCeKYtav6EmOfeaBUH0lnLm8P
	 B0MA3al+29JTDvHLamY2CjeKWiW79qCuj4tZC/EJI3WgCeVd7TIQ1VhAnyClgwbX1fJb2
	 ogs0xcAfkJ9kLdDCosTWa71aHhzN8Om7jJbeoG6dshQW5Mr4By8CXEjl3siYMOsruNFOh
	 j5NdNmdsUVX4lTSsYIWIhxBiPIhzKgc21KYX65vJ8atk7Oy/OLQSQL77nxky4uMTHTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4lIseXWjd9JAzz9yQc5OgAf0J7vGzwUDdcbAotZ1lnE=;
	b=p8hIpdTjed75zOPUUzUJNBjd0IB9G3jl3UX4sD06TxjSiYqofnAaocvrjMGMxFwh4SFe
	 /xeHagMLUPyC1mpLiJny8PH2oaXbJJoXhVbQyTTd73EK3P1Zd28uyBoiJByoaXYJ/rP9e
	 y9uE2GK32LVftZjhwqJvnPTkiWWbXM+gpJake7H5XPc+SmuP47EfMrMXtlgeQ4CmncWO/
	 6Ptwe70NVODByGXW580RLh8Wcqf7ig0BO1PUxW3uP9TX5TnVJ9kKpjR+l7ijB1f0pzf8W
	 Rg1OIJ3MwfrZsg1ExXlaM7f2GZ7WgvuAD4Jpjb669qXjIJo4LtOg0WFYaCh6fpGGYBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naIPpCLW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A50606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A50606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naIPpCLW
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso5734233241.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:40:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067634; cv=none;
        d=google.com; s=arc-20260327;
        b=NbqW9v6uteHL9GsYRcmtBA6R4HwwUxcloSV8HdyewBwdowdq9uSbdvLB4fnT8l00zd
         LeKn2ww5TSIPWtDBs9RhGUqyjiY1E/JwXySraUk+rWddYXmxGdUo9a4IfY153nFS9r5/
         /HlIedUHykWV6/KOMtNLf2K2L69uJELjpIhh22RTm5HIywAJ9E+INFRaVsVVvjVeWqny
         y0Kpd/eL7kzgt30oPXs4v/UKxrQ2+F0GL4zKYWaU/N1Lztro4Xi0jIMMaYQ+YsnKhpiR
         9ILR54F4tleuRcKMbtueviaf9L5XJy99ExuduT3SU8F4NiortNiz1wwgSByFogRwiSEV
         ZZ9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4lIseXWjd9JAzz9yQc5OgAf0J7vGzwUDdcbAotZ1lnE=;
        fh=vjvFHxZ3Kqhe0uYBgsbBzcPZKBULFVvHLQEs4Q3qwTI=;
        b=M+Rgzbng+NSPsv+oA5VHZhfzLM0ZRaGN/rAEeUdUTePWP9Pv8VU9nJdxQjCykkZ8Yd
         4QmspRaV3p2NjbEvcWrP9wmmOIqTiGD9oR/qQL4MijAYwXLPzB/Nj5CMDyBdMQIpfHBw
         13VHHMK+bDbBuV6jCPgpABoFTR6JN9DKIGJyTO3+TC2KPY5XsanNglwRdWwhPOp6rFym
         A/ltOiF2GxaZlUr43W91UEdA1JaRwoFm4VNd4QvzVwgSxBTisIuJ1+KnBDXj7sp6ybW7
         pOooBTKjLTcoGVCiEtT7SZzDMFl9a3iDTRFRhyheb7fz55cOn1DiJ0aEvOUUoCf4wbEM
         6+Cw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067634; x=1796672434; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lIseXWjd9JAzz9yQc5OgAf0J7vGzwUDdcbAotZ1lnE=;
        b=naIPpCLW4/4KHEZV2XClRQB7v6EkrmGAbQj0DUKuaWdiTwcp4aziMHExfU7zQHjOw/
         zQ15LRV21nuevAfL65E0KVCdeVwPPhpVo5uckhd1cIIoYb1R3mpVCPhvFgNZAHv8OQ8x
         nbr6MEwnZlTq1ocUsGG0Q8W3Tllgk9VPwe74yMwYSMaG48MSQg0U9dfSFRRPxJvr2751
         YuzkAurYk5AIB6TpklJizSnpWV1iIjXwuZRPUBdinVyZRYd9T/g5uyYdeIbUo9PeRL/l
         G4heP//VgleJNYEzE6JKA3/YnyV4EeuPYNSdFMX03C6T7zZ3+1sApohED93zifEtSvjX
         YHZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067634; x=1796672434;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4lIseXWjd9JAzz9yQc5OgAf0J7vGzwUDdcbAotZ1lnE=;
        b=RJlC3swZpCEDBJAxXXmn89EEiZNxKr1xlnHrooxTA2KrR6wJi+BhXMmIO4tYRC+DTE
         0n/dirln6TBEGTIdvjbWdyk7vUVw7PbbLOODnxk9g+WYJ0wDxw0KmrTvqgLDKKCC6o0y
         69yZnrAzh6nTy80VtlkesjJtKMDEoAxcSuV5WOyJZ10XwBIKDUEYVfaMa+lUSe2dZ48c
         sIce2rpKrKPVrcX03sOnaji68WXBDTlA8B8ih0p/kqt+9R/iKYu70WyZ4IJDIH0R7C0m
         pTphYQTRByi4sZ9c2cFWu/3JCyhtuD5yLathnPCtyHCnFjMbUwm1Qp4nK8zisl/FWppb
         6BgA==
X-Forwarded-Encrypted: i=1; AL+hErGncsdsg7h5SwL8B8gJllqv9CsmfGZiTYXw1hG7Qc+FvKROnFCmVgse2HdTWBGAHYOMfRqpC4ReXmVir2A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e5hMksnnJVlP+9RgpK2vsRcltJrZRYx+Hv11sHejvm7sAu29d
	+NipDe2O7uPhl314nuEg2cx/yEjQi4DDAyjBrvtKtcf8o2u2XRmJyXshy1EkGyxClOLNqjEWzcd
	SYuYcBsz+95VlEaqN8cuEjmGzuQNtlww=
X-Gm-Gg: AZFdTZfDssEdOiX7vwq8pf1ooGcJ1tuRv0YOIAngtBT/F9nNeo+DXfUun14Cqe3ghyg
	8Y0hlfPUIS5rBX+LdoRxlbYMKBx6PWejKAdEr8VwEQ7BVsOHF6ewiWTnxvGuhEeLUSqJhYopaI2
	7Z3T6g1pWiK4EcVqo7cGatqRQDf9PsdY+HJuHg82b5sOBK5jdwrvCqPJ6HsZlouRJ/yjBJq7N+N
	NyeGVwtWJDsfyob9kvtDbwxa2lIUXeIzf7ZXMosq2P/IWGp6Hzi3IXkYdwDrjcp6GCtu7kPF4ng
	gB3Nqo4sB+WfBm8DP9qBQG4wCcch65yQIatZARQw7VgvlapSrbDNDgI45zJhHPqsQauxnJflCxm
	PBP0cWx+IBBlabtBaCtERCYMiyhXLEUtKAv7eJTswxBxTP78WY3LthHeemvU8cuCBS3iTCckq4O
	SNHnfcKaXbRTRjEV5njngl8fLgFgtgJQd5C9On91jrXaR+5DX0K05zktpgvXnsyA2s1gsq4COX4
	xca2VlrQesPH2HxQXAEEsNGKExOHjc=
X-Received: by 2002:a05:6102:4245:b0:7ce:62a0:6a14 with SMTP id
 ada2fe7eead31-7d7393908e2mr22252951137.9.1796067634360; Mon, 30 Nov 2026
 11:40:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129085612.22266-1-jackwallner@gmail.com> <20261129085612.22266-8-jackwallner@gmail.com>
 <20261129173816.1e27aa56@pumpkin> <CAPtfcKhoDEWA=xXQEQEkPJY3Fo-bfy6La0TD8NC9Rhs4k3ZNtQ@mail.gmail.com>
 <20261130104605.52646f5e@pumpkin>
In-Reply-To: <20261130104605.52646f5e@pumpkin>
From: Jack Wallner <jackwallner@gmail.com>
Date: Mon, 30 Nov 2026 11:40:22 -0800
X-Gm-Features: Aa3M54ra8hldZUc59UgeqCe9nFSmHkMU2dCKPnfI0rP01ltD5qt-YZQF-4xwfL0
Message-ID: <CAPtfcKhiEjr4UG3EuB5W28yMdchtoejzo0b3+pScw8R99OX5ZA@mail.gmail.com>
Subject: Re: [PATCH 7/8] vdso/align: Preserve object size through PTR_ALIGN()
To: David Laight <david.laight.linux@gmail.com>
Cc: Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Andy Lutomirski <luto@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Mon, 30 Nov 2026, David Laight wrote:
> In a quick check (x - (x & 3)) seems to get compiled as (x & ~3).
> That might be enough to keep builtin_dynamic_object_size still
> returning a value while stopping the bloat.

I built it, as

        p + (a) - 1 - (((unsigned long)p + (a) - 1) & ((a) - 1))

with the pointer arithmetic done left to right. In a userspace test it
keeps the object size. On its own it compiles to as many instructions
as the old macro with Clang (3 on x86-64, arm, arm64, riscv and
powerpc, 4 on i386), but not with GCC (5 instead of 3 on x86-64, 6
instead of 5 on i386). In the kernel build it is larger than the
current form on every target, though. I also tried the mask form
p + (-(unsigned long)p & ((a) - 1)).

First, a correction to my last mail: its Clang numbers were wrong.
allmodconfig enables RANDSTRUCT_FULL with Clang, and my before and
after build directories each generated their own seed, so the two sides
had different struct layouts. That changed code in hundreds of
functions on arm and riscv (834 and 351 grew; with the same seed, 28
each). On arm, for example, the stack canary's offset in task_struct
went from 0xc84 to 0x1f7c, which no longer fits in one load.

Below, every build is the series with Alex's changes, and the Clang
builds reuse the base build's seed. The GCC builds have no randstruct.
Function text growth over the objects that use PTR_ALIGN():

                  current   your form   -p & mask
  x86-64 GCC       +1394      +2330      +1941
  i386 GCC          +980      +1802      +1761
  x86-64 Clang      +695      +1686      +2485
  arm64 Clang       +760      +2036      +1700
  powerpc Clang    +1476      +1688      +1456
  arm Clang        +1140      +1468      +1832
  riscv Clang       +704      +1800      +1788

That is at most 0.07% of the text in those objects for the current
form, 0.11% for yours and 0.12% for the mask form. Both alternatives
also lose some of the new checks: 6 of the 18 on powerpc (5 of them in
p10_aes_gcm_crypt()) and one each on x86-64 GCC, arm and arm64. The
current form compiles to the same code as the old macro on its own, on
all eight compiler and target pairs I tried. So I'll keep it.

On x86, arm64 and powerpc most of the current form's growth is in
functions that gained a check; on arm a bit under half (I could not
count the checks reliably on riscv). The two x86-64 GCC functions I
could not explain last time: ismt_access() gains three FORTIFY
"field-spanning write" WARNs from its memcpy() calls (my first count
only looked for __fortify_panic()), and the copies fit, as the
changelog says. ath12k_dp_reoq_lut_setup() is no longer inlined into
ath12k_dp_setup(), which shrinks by 335 bytes, so the function text of
dp.o grows by 86 in total. On Clang the largest growth in a function
with no new check is gf128mul_lle() on arm, at 176 bytes: Clang
addresses the table as array + padding instead of through the aligned
pointer, and the stack frame grows by 80 bytes.

> Although I'd have thought that the compiler could only track the
> size when it already knows the pointer in aligned.

__builtin_dynamic_object_size() does not need to know. Its result is
the size left at p minus the padding, computed at run time. The new
KUnit test hides the starting offset with OPTIMIZER_HIDE_VAR() and
checks the object size exactly, for a heap object and for a struct on
the stack (the member size there is only bounded, since GCC and Clang
differ on it).

> > I'd rather keep that out of this series, but I can send it as a
> > separate patch if you think it is worth doing.
>
> It is definitely unrelated.

Agreed, I'll leave it out.

> Still long, maybe just:
> /* Add padding so the the compiler still knows the the size of @p */

Taken, as:

/* Add padding so the compiler still knows the size of @p */

All of this will be in v2, with the changelog's size numbers and their
explanation corrected.

Thanks,
Jack
