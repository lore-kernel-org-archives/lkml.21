Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796974646;
	b=AvXRw+jdBu8TOfyfMf7akkw8PRUVBSa+PktoLqP6yAh4gVPtS3Zm4BA4M625JbLBvmgf
	 j7UwmciV3Q2GtPEpeKBNaBOC17fiX6T+HUTB7yQDHiiKKu2LP1GIPH7+44BCgqFgCKCLh
	 YC5rWzkAt/rR+gb7axj7X63P9CCz2cb+7O23+CsxDvzYMmjX6cvzThs/oLSlRgi3Aohzs
	 FFObYjYjFBBytt3OisYGQiU7siywzz9b4FyfNctDufJ8TtiQB1wsOL3sv34CbN3fzIdR4
	 LAWJYlxcH9UsjKS9MkjQw7I20QmFI3qBSc/ur8bN5XxnlvwAwIbh1qnO/DEGBqNZNQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=be8TJAIhsU0p6NMshqmzkpDzJzVAHCSqsyKmawssleM=;
	b=ZJvbjRWhZroAGtpN+NoRv4HfPFsVH81EVl3AKKXYJUFOw2L/rf4L9xVRH+w6B8Yasx4T
	 64jWhYQzq+Zlk5asDr6cBFslQYE4ifdzAaAySKu+D8vMMpoq8kzp1MWDp+eY96ynrZK6A
	 03ztQeQ/wqYudBcWf1U7amY8udZAVfEs4PS8EibiIBb3tVZo0K8OttI/mIZRsVnS8G+F/
	 NssjxSD5sr0afXpRxtGgMDrqUGZy4ansDmktzILNewusTbXEme82Jzl18kpfBy0AjH03i
	 z8bPEWmpXe/uO2DctZiIkBwqgrXIX9ftKtufmFnRJkqSc2NuA3mZSp29gk8totpVXGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9fCLtvm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C70606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9fCLtvm
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92123f02faeso5537776d6.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:37:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796974645; cv=none;
        d=google.com; s=arc-20260327;
        b=oQZEHuClq7xbBC5W4ewnp4qr9LbWeXbfal42Ver6h/TLSD9wF9cHIzJNyKtA865y1K
         doqTt9bCal2RlvEvjTnucz7y0Ttaw/9nueeMQ7Fh6lvdkOCgFF+ako6nFvCrGeJhQ8v4
         cpW3iu/kOd5svvFFCiySceGFabWtVFe4z9941WXhO7rc6+26IsYBYs+098wUYo9q+H4D
         LrOBL9EXx+SUNAwB1C/PqomMe0J2AINfAfrVjYCsDCXASTJA0foHH9PNwGIaL6NTegex
         5q39GZbYSaOc5EibUXIcXIJ6w4HGR0cnDF05/OANyxs6+NHW/yTiMjXImDXIT7E/zhV8
         7NdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=be8TJAIhsU0p6NMshqmzkpDzJzVAHCSqsyKmawssleM=;
        fh=bJtlFK99x+A1YoaVepcve+w1deQ4PcKJeM8zO8JjMQM=;
        b=jH24NxuljU6bQxagljMVX1ty1/IWA2o3rhvB6Ahjsne/8sfWrgxCiUVOdgT+nPC4Vw
         HtHvDQU34OJOpZYv39RbkCvnGXGUu87EJD8OfMYAHOuPIPfGZP4g+unkgAV7D5AWZ5Km
         KgbyjQvCRTmzEvutZ50KDxLiZg5Zp+i4QuV2u8lblPPw53BqC8v+TNCzPCNijNZzv/fR
         qrjr/ceRR1RTSt/n/XUq7+mK9lyi7jLqlu1rP5Jlwdjoj6Rd+6pyD56QNwq2svRhWNxx
         lQloV4dalrY8Umn4a20y1kZq6EW9YYE790ltekou0u0W9aW9yz3gIGrEJ4Di/o/xoG/O
         jFvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974645; x=1797579445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=be8TJAIhsU0p6NMshqmzkpDzJzVAHCSqsyKmawssleM=;
        b=b9fCLtvmDUdX6skaQHVCtG6d4AtX8QbIeWk1Z3iNbIaaFouzpG7bDw55+OIPJcpv/m
         C+1MGEmObEbuyV1I8IK9TAZxHGisUP+RUFLrOilC3wlcz001L0UYGi8EYR0CzuU54ZFo
         Z00KBuTCVj017goYGkhShYnMBO0ExpWsC45BQe+A3Hd9H2uL+z4wuULZ94GhaPUrXCoS
         +U7RvTgVM0kY3UA5SXe9lnf1lfjxZunatR7hDRre8ksl6EhlffiknzqGmpIEQ+aN7LZC
         AwGMEUkY0t1c0K/rZuEqxNvWw+OyKJrWwHsCerrLGyRbBJ0cn2mIIXUySIQofbbli1vH
         n6Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974645; x=1797579445;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=be8TJAIhsU0p6NMshqmzkpDzJzVAHCSqsyKmawssleM=;
        b=JfOXUt/ekXFX0ab9211ezFJIlwFykoTNzyGU0tAjK+ONhe8tMYguRnZqJCtf8+M7fU
         HmU9AUybCFTWT7gjYtjWLuI16kWsz42CxkTLKDsM75HvrQ7PjWcijkv6FBnJqdzlDL6E
         vs90ufF9ouwj5tazsCtItHNbchkaFI3yow0azYmpvMZ0sj/YMxtLC4YA0RRQA/RgyZPg
         CCPd3fO6dB1j0VhX+znfn0v79L0RlbXQAnulPaynLZOXQwRa2WmtdzMUhXKOnrxbChD2
         o38t9VPLRMPvDJhPMhLqd39U5lzen24d2mS1I7QOJ4jaNdk0LsOKUuBm8HneTLneQM4e
         nzEw==
X-Forwarded-Encrypted: i=1; AL+hErH2QOw2tN2GGe5EZh213bPEnYmyqyJ8aKUyAqhkkEOhuuUnYwo/yZshEL5oKVIuznATAHTuRlSXyteQAyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf76XneqGni9DvJMeMziqeKFmNQ/EqztbAyE1hIcicJ8PAETeM
	x2og/aUyGkew2OF1nzPPNh+alNzH+76T8DH8DYFzs+wVbAn5KdpGDpsOp+uhJHEVm0MGmZ1dHJD
	JMd93/i690nIDVQEmMdQ/chnlCrntfnU=
X-Gm-Gg: AZFdTZcjCehyqStUwzc2hydTHAhwg4I49OBaN6DBlmewYY/OPebZWD3gUtbcfSMRD3I
	bpLjeJ12mFSq7yhgugCz6ZEo0Wdhz/oKazndY5N+38H16GweE4L8oOXAo6dkJ5yMvP0kdey642X
	cBwlRJkW57AwyUnXinPR5n50pfB40KsTaTlU4QkdnofwIB8wT92rPkyS8k8v15HK76O/kig480f
	9Xx0+4BoHzFbQh3RSCUnriWqrgeHsdP2DQK1IY4PSW25nbY9OlDSjJM//Ii5nGrRbA67VzpIuLf
	S/IuMZVRRrvmHhnQhUdWO8vrX7KFg7apch3qjiWdfHTxUCROLtdOF88JlEjprmIEOzDbZHhlIMm
	3buoH29VbqYAPZT397wRb8+cbyK/Px4reH5o=
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id
 6a1803df08f44-923e5280815mr23586346d6.10.1796974644578; Thu, 10 Dec 2026
 23:37:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130065719.174405-1-east.moutain.yang@gmail.com>
 <878a4116-b723-44a0-b73d-4e0b42656427@intel.com> <CALrP2iWN2rLSOvJjAnOHvnzF0RvDqmWOKEFiOsKUaCin+s0SHQ@mail.gmail.com>
 <ca62f487-86d7-4f0e-a2e8-f9ec0fda6cda@linux.intel.com>
In-Reply-To: <ca62f487-86d7-4f0e-a2e8-f9ec0fda6cda@linux.intel.com>
From: Wencheng Yang <east.moutain.yang@gmail.com>
Date: Fri, 11 Dec 2026 15:37:13 +0800
X-Gm-Features: Aa3M54pnhK44pXTYwNWw75gMAaL0aq1SVyVN-r-Th7MSQJvlOxqmXKSKoxwPpLk
Message-ID: <CALrP2iWHATw4FKymPzcMBBym2jv23irVrYUownhxN+akMQiBPA@mail.gmail.com>
Subject: Re: [PATCH] x86/mm: Allow clflush_cache_range() to flush large ranges
To: Arjan van de Ven <arjan@linux.intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>, x86@kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>, Vishal Moola <vishal.moola@gmail.com>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Coiby Xu <coiby.xu@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry, my driver hasn't been published to open source.

As to the side effects of the API change, AI helped to find the following i=
nfo,
it seems that it's safe to change the API except for the prebuilt
external modules
which using the API.

  Key effects:
  - The length parameter changes from 32-bit unsigned int to native-width
    size_t in both the public declaration and implementation:
    arch/x86/include/asm/cacheflush.h:11, arch/x86/mm/pat/set_memory.c:328.

  - On x86-64, ranges larger than UINT_MAX are no longer truncated before
    calculating vend and iterating cache lines.
  - On x86-32, size_t is still 32-bit, so behavior and calling convention a=
re
    effectively unchanged.
  - All current callers are direct calls; there are no typed function-point=
er
    assignments requiring adaptation.
  - Existing arguments=E2=80=94size_t, unsigned long, unsigned int, constan=
ts,
    and structure lengths=E2=80=94convert safely. In particular,
    arch_invalidate_pmem() already accepts size_t, so the previous interfac=
e
    silently narrowed its value at arch/x86/mm/pat/set_memory.c:358.

  - prepare_pte_enc() passes an unsigned long page-table mapping size at
    arch/x86/mm/mem_encrypt_amd.c:332. This is another caller for which
    preserving native-width values is appropriate.

  Compatibility caveats:
  - Because clflush_cache_range() is EXPORT_SYMBOL_GPL, changing
    its prototype changes the symbol version CRC on x86-64. Prebuilt
    external modules using it will need rebuilding when CONFIG_MODVERSIONS=
=3Dy.
    This is the main compatibility impact.

  - Source-level external callers should normally rebuild unchanged.
    External code carrying its own stale declaration will get a
    conflicting-prototype error and must update it.

  - A negative signed length would now convert to a much larger 64-bit
    value instead of a 32-bit value. I found no current caller passing
a potentially
   negative length; lengths represent validated buffer sizes.

  - The implementation still assumes vaddr + size does not wrap the virtual
    address space. That assumption already existed, and valid contiguous
    buffer callers satisfy it.

Thanks.


On Tue, Dec 1, 2026 at 11:24=E2=80=AFPM Arjan van de Ven <arjan@linux.intel=
.com> wrote:
>
>
> On 12/1/2026 5:40 AM, Wencheng Yang wrote:
> > Yes. In my driver, I call clflush_cache_range() with a size greater tha=
n 4 GiB,
> > which causes the size argument to be truncated and only part of the int=
ended
> >   range to be flushed.
> >
> > I don't see a reason why this API should limit the size to less than 4 =
GiB,
> > as flushing a memory range larger than 4 GiB is also a valid use case.
>
> do you happen to have a public reference to the (GPL of course) source
> code to this driver?
>
> it's common to show both sides of the issue for API changes
>
> > ms?
