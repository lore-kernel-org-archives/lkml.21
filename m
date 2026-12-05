Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796429855;
	b=bu6n6Y67NVI2btf9dTjIukG58RRdh1cGGPHhkYZJSDpChCCm5TVt9p6R8G0s0nklQZxb
	 eizQC5msdDnYloRJ2miqvXighIF47cC7PqfM/xtd2kxSnu7VZeC+yTnqHI56VeQrD5fos
	 HvHRcRI2R2lEP856Q2kgMZWOGN23nKMD2wEJXjEpxrqOE/sH1O23qDXr6O3MWIF++BJpK
	 sIiEHSsWrYM2cLrZwfRVFvfaxb7p/t+nS1TVf+PFfju/A73GDPEZSc7Sf/QGUie2n8/+G
	 +RWe26KMyVzy7pJu+1xVLJjXJ3p5kIvhtJ6r7OamlknmIZI/RIJrFL55MfHR5/VtwMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ky3yBte0nCGKI+duk++MxdnZdZsDuFFjQw6FxDEoBpU=;
	b=vfRiyLjCdTQtg5AqsbQ8gcBjnAXbhDYU/gQRmTq2l2IdzIMadH6FVZFszofyWf9OYA8h
	 SV4H/Qp+3qhXkUkUEBiK2KiGROmLxgewStYz91fgWCyI1PSS3r6z221NlvYhukETMpzrm
	 qIzd3wdKxJqYqnwueDcoRKJ12tsNB+n/GHkLHwsMCCGT5flClTpbmvV+OD7/4mikzLNry
	 tZbqRQdn1z28sdDUlBZwWqLZvVt/ZIDmm1LCVvK0pMtAaHQEI63CTpQjjKF23rSjPfL0F
	 vhBNqPQlWazL8cZYH5R00f5H08EvR27G8S/4IBsC8epixSaQuNgMuWTc4uWfOYZvTYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFH3iFSZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61E7606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61E7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFH3iFSZ
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53634b8328eso14404221cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:17:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796429854; cv=none;
        d=google.com; s=arc-20260327;
        b=gLfwBoOx1xuZa0+BeL+jyhbdGCT0XqmulKFeJoGqiPoqjRKMWfHma7q+efxu8pMTo4
         aLYoO6RvFM5ITfGUlOcUVZvPLy8XyOdK98MicbHaVxe+NLYUprKIuTpFsjglBpGcNn4I
         tir0pSRLjR4uPg3TpJ44nJZhvjwz0A6z2f9RzEovCRysXqy/3FFaIL9zsHQmYv0t+oEk
         rcoh6+vBZUfQbIjMFb4nbUUEaPRNeSXklNyvX5UfkwuHc5O+gDGZeRWJ6C5rr+ijSSPc
         mncPqBmh8+yyXulwaUvt5rW47FcdbbXb71yVD9/6XuX0Sq/rpRxnAeNrF9gUnpQKD5rs
         X6Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Ky3yBte0nCGKI+duk++MxdnZdZsDuFFjQw6FxDEoBpU=;
        fh=u9PkpPt6aWlUat2oJ3nRyB1Ed4k1MWBma/+CD5qSD58=;
        b=d/4wWSnPpLVujHTbwvBbn5Dcpyamsx/rcfUmcTVWVpCEaXK3pF6CSFBL/dZliLkr5P
         6sH3Bv69J0soL4EXrISN+lRUCa1a7uUNZqG9841i+8UngMrkb3CtC1Q3QBRxKDI1tTBK
         46Y31yXkwXE9t8EVy0mlGdo4DFfAft+awwgEDu5shqVFSSrWnzf/KovuISnd/tRMlDh4
         0Zu/J3WTSGss2046CBnQtYuk7/ahT77rCyn4AjekusqMAKRHhDvJilRE7G2llKILsHeX
         rLVplEfRkyOm3rXCeb8cOFhkB2KWTWPgawkbdGqBxNKJcDRN4cvpPI/v+H8ecIPq9Oi0
         msqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796429854; x=1797034654; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ky3yBte0nCGKI+duk++MxdnZdZsDuFFjQw6FxDEoBpU=;
        b=oFH3iFSZzS8C0FasWhPtMgkq+JKW5icfqEhS4J/f8KkLpycP083lKghg8nBrkjJYyV
         j+PJvC+HkDr4ODP1qE1C9F5mKU183MUtzmtpBEl0ZuThWXdoSjwptmJr6YUOVGHbQC/1
         xTa8Vjn1bSUBKUV2JHyd1Zl3zEb1lhcuRJu3Xybkx2fKUZuJ89eehB0T9uolrM6Dsg/w
         R5uOg8a8dS5mxH08Q2J9NWYA5uYZ04BbzyuJUPjLYGR+I44TgYoVpe9UKSMlW4Ugruo2
         sWC1vJzTXKJToQZUHPq3brKW2G2ImpGmdu9ttt0enPdA5aD37ev7sYuyOaQFhWh5cXjf
         m4JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796429854; x=1797034654;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ky3yBte0nCGKI+duk++MxdnZdZsDuFFjQw6FxDEoBpU=;
        b=tVkR38/fT3+sYYvtLKsq9OSEkPai+kL1EA14GXYlb7Bh5+9ixVrGu1TxtyhEqGJ4lL
         4PoqBMRsbi919HFiqmmB0jWwmvcdiK5HAFQglwtgymuCQWUOn/dcT0AFygoWXZ9QTyOy
         ONf+mdoM/rDakM397KzLJM59oVO/E4FvLKD37PsmPs/xd2cXu0nva23z/8Y+AisIKR+U
         aQd3v/lOJPMI0EBz1HyA+29GWVOTMNfNBGSJekUoDv+FHBiPxdo5526Tv7ZXnl1VqX5p
         iRq43rjQjJKSlbp1YyDOwFWGjfVb4XqgZ0uHWxQpUpgME1+ScyTt9e343a66kOImfbpr
         Eeuw==
X-Forwarded-Encrypted: i=1; AL+hErEoDyJQV7jSGu7/lceChoSGJAQHrYkl2u9kLKnV09aYGRkZJ6W/Uzk6IjYNfhLso6EKdZPku5PldS7cWZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mHRzVn0FQ6CosimX564sH/7p4s6f7jLyJb7ynLjWUMRolXZLa
	aNe2Fp7VahWYHtT0svnBiTcgzwZU705TmVTayyTru1dg0BvnuYsOO8fB5oKbYJY8l1+NZHJJCqI
	78IkQsZxXhRLk/LeKpTjKzd9F0vuaJI9z/tEEeeW1
X-Gm-Gg: AZFdTZfzhve4DNjnOZd8KKvUVY30j1wKjsrXB0n7s+h2JmWPiz1WjnxrEjVV8DDBZxm
	s8haQj86TCNl9oDJDRTomcpNguQ2pvUPFSXHv6EGGza5heBkjJQkUYhFkuFol9jig2yib1CslzC
	R7SBf5Rm4hMPx1apogexj6umAB3UKISFc/oBxzyMVNksnRnhHAHflIVTt3dOgd742EFt7x/ehi9
	0j1wy1ZGQUkPpo9mgXHWBskabYwFmK45rQ6XBxQ9CYfjcLUl3kHeKOqIe+aXybCapV8xrmwW2L5
	jNKDxuNiYMaOkp2PD3VnEigA2Qy1BwoUePk6yGXH4dNNVVy1IHGfxaTssZlBpFk/pALDb0Ze7zR
	CLJBsebs/TXwBoijCcYZZ31fXwycJ10fBfZbZMEFePQ4FOikZ5uAxUdHybZtyzoGcKNhyUebPqW
	qspjH+6jHgXPPYeGAuGHfUf6s=
X-Received: by 2002:a05:622a:1f91:b0:55c:d707:5994 with SMTP id
 d75a77b69052e-55e389706bamr57709731cf.32.1796429853286; Fri, 04 Dec 2026
 16:17:33 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 16:17:32 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <axGtcHcmMbT1EXdD@seanjc-mac.roam.internal>
References: <20261120-gmem-fix-gmem-max-mapping-level-v1-1-108788914fe8@google.com>
 <OS3PR01MB1025187BCC2CA35B063090CCFE7462@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <axGtcHcmMbT1EXdD@seanjc-mac.roam.internal>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 4 Dec 2026 16:17:32 -0800
X-Gm-Features: Aa3M54qzL__KewHI54vISq1ZoWoCHU6o08qxixnsv-QnP5ccK3ZHvv4zM8LOJnw
Message-ID: <CAEvNRgGu17vhnbW1sY0bT9g13Gvs6N-2tdi8C2Fzk_dBf0PHBw@mail.gmail.com>
Subject: Re: [PATCH] KVM: x86/mmu: Prevent hugepage recovery on
 non-guest_memfd private GFNs
To: Sean Christopherson <seanjc@google.com>, Jiaming Fan <fan.jiaming@hotmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	David Hildenbrand <david@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Correction to the commit message

3. Mark the first 2M chunk (at the 1G-aligned base GFN) private. Conversion
   zaps that 2M chunk, while the shared mapping outside it keeps the 1G
   non-leaf PTE present.

should read

3. Mark the first 2M chunk (at the 1G-aligned base GFN) private. The
   shared mapping outside the private range keeps the 1G non-leaf PTE
   present.

(no zapping since the range just converted was not mapped)

> On Sun, Nov 22, 2026, Jiaming Fan wrote:
>> On Fri, Nov 20, 2026, Ackerley Tng wrote:
>> > +		/*
>> > +		 * is_private (set in VM attributes) should never have been used
>> > +		 * with a non-guest_memfd memslot. Return PG_LEVEL_4K to prevent
>> > +		 * hugepage recovery.
>> > +		 */
>>
>> Hi Ackerley,
>>
>> This comment feels a bit odd to me. KVM does allow marking a GFN private
>> when its memslot has no guest_memfd, since PRIVATE attributes are per VM,
>> not per memslot.
>
> 100% agreed.  And FWIW, I don't love the code, but I also can't come up with a
> more elegant solution.  To address both to some degree, I'll squash the below.
> That way it's more obvious how/why we can end up with a private GFN without an
> associated gmem slot, and it makes me dislike the one-off check a bit less.
>

KVM does allow marking a GFN private when the memslot has no
guest_memfd. What I meant with the comment is that the only provider
that really works with private memory for SNP, TDX and CCA, is
guest_memfd, and so this is a path that userspace shouldn't really have
been set up for any legitimate use cases.

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index 8848ebd9feac..408187ccfdc8 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c
> @@ -3489,14 +3489,10 @@ int kvm_mmu_max_mapping_level(struct kvm *kvm, struct kvm_page_fault *fault,
>  	} else {
>  		max_level = PG_LEVEL_NUM;
>  		is_private = kvm_is_private_gfn(kvm, gfn);
> -
> -		/*
> -		 * is_private (set in VM attributes) should never have been used
> -		 * with a non-guest_memfd memslot. Return PG_LEVEL_4K to prevent
> -		 * hugepage recovery.
> -		 */
> -		if (is_private && !kvm_slot_has_gmem(slot))
> +		if (is_private && !kvm_slot_has_gmem(slot)) {
> +			WARN_ON_ONCE(gmem_in_place_conversion);

Good to have this as a second layer of defence. At least for now gmem
can't be used legitimately with anything that takes the !fault branch
(this one being changed) but good to know if/when gmem has support for
dirty logging.

Not sure if you want to take this separately, AI found a reproducer to
hit this WARN_ON_ONCE() you added deterministically.

With gmem_in_place_conversion=true,

1. Use a KVM_X86_DEFAULT_VM, where kvm_arch_has_private_mem(kvm) is
   false.
2. Create a non-gmem memslot with as_id=1 with dirty logging enabled,
   overlapping with a gmem memslot with as_id=0. The gmem associated
   should be all-private (no INIT_SHARED)
3. Disable dirty logging on the as_id=1 memslot.

is_private is true since we consulted as_id=0, kvm_slot_has_gmem(slot)
is false because we checked on as_id=1.

We've been assuming gmem only works with as_id=0, which is still what we
want, but kvm_is_private_gfn() always checks as_id=0.

Kinda wonky because if gmem_in_place_conversion=false, VM-level
privateness is per-VM, which I guess can be thought of as defaulting to
as_id=0.

So the two options I think are viable are

1. In kvm_gmem_is_private_gfn(), return false if the
   !kvm_arch_has_private_mem(). This isn't as_id specific but it is correct
   and blocks this path.

2. Check as_id here in the caller. kvm_mmu_faultin_pfn() will be able to
   fault in a gmem-private page into SMM, but only for VMs that don't
   support private pages... so that's a userspace bug?

>  			return PG_LEVEL_4K;
> +		}
>  	}
>
>  	max_level = min(max_level, max_huge_page_level);
>
>> I could reproduce the WARN with a KVM_X86_SW_PROTECTED_VM on AMD (nested,
>> not TDX), and it's gone with this patch.
>>
>> Tested-by: Jiaming Fan <fan.jiaming@hotmail.com>

Thanks for testing!

Sean, when you said squash, do you mean you'd do that when applying? Do
you need me to send v2?
