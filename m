Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529811;
	b=QBvJTPtaXVjxHFsHD9OgLdfdUm2zIXb/SCxYRCIMdzmY6c3Cnh6cXZrJsGdPkQTcyfQW
	 jSbhEQkJ55TwJqt3sKN/QbexswMINHVQqQVolFCyVZDsMPu4vLwDm0VJwzpGbEgn8/fFq
	 ojYABv++GuOQmgu7DH3Os6nV3mZWzjVfXuMMwC3c/ZzZUpfCMlTjABQ+baCwtEd++9PFG
	 GIT0vPilZ0XnhPx+mYyn7UhJutF6auEESOlfcVtp7c6IQiTONwm7Z5DiceGwrsuRMNa8y
	 Gi3o9rr56RqzVmTxhY9jFd0Est+hvVZvVJDB7WdjrEkPtVudToc9iv0fusoYJBsuxhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
	b=ngA48Q67kObSynKbLr8uQnFdwS+a2e4WQBxIV/YmB0qkEzA82H9D9kTx4PViqD9HiuGY
	 izUtqfAaSpH5ctfXOqVWHSyYxQk383avz9V3ya4SlMiXgasb3hcim7vxZQSlo3UKivZd7
	 A8mFmVze5FKR0ceNdrCieq5NSioJkqtRAo6eL20WJw1OSQEEePCfowuTdSpQwxR3P1cX5
	 LSZfMjdA+kPo27kZJ52jdjrEEv4q6qErQNjxLYFlWgKUbV9XnWjPktNUfFzVNzA0M6h4s
	 OZho38y8a/mpZLD+eZJlX7OhwHz89SmER9UeOPwGy7Ly9tZ3kNXVhWDZr4j+sCw+Y3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=muAREHq2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C9F606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C9F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=muAREHq2
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55df91cf1e0so51271cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:50:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529810; cv=none;
        d=google.com; s=arc-20260327;
        b=SEOxDQSGX586hyaZ9bou8ZIj5JWHBr0+l9Vot1CsIXDJOXBe+H5b41TCit7EAe9Pcd
         JGMreGEKpsVVwU9pdCwmudYEsXhyfZjDnat3IajR1MZtmwDceBpOHNydl9xg13su197m
         GJhfJXSKu3PQpLXV0tZx3a8C8WmjmmaAHL3talAArzIbiqVlkjF+2vgf/xT9/mdZJy05
         3D+AiouLcE3U+nQsGhXIT4/Rht1vyBwbzKW4FQGyh0M8dyJ9daSCWbZQSdkXl115cbby
         XMTu7vl/njLXDl3jFaDyHYzrQzBP/gAQ9vfFlTarJMrx8bDsJQyye7LVXUV3PDC8UiG5
         02AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
        fh=b9IC/xiUHPm2ka7DIQwY6fxw/G7XB3fE4nXDpXE5lHo=;
        b=ckgV4PPyDsikfaQKEKzgg/qV94iUAyLyaRD8h/1uOqvM/j2TDDVKG4kMDlD8qoJUF6
         eCzWHoKyDcaIO/AV5HBl/IH7Gthin4XtkJU1e5KX9U8p40MSDF3oTvp50+tOSylqmS1b
         HjxxyqIcvWr/jYcHM/yVCHouxcwYKpRhX4KR3cDN7yybBsDPOBQEjp6UXlWC+sHmyOYJ
         YSyCX+ugDI7oUSxywHKZSedajbdE7Tr1GEl2gk4bkAo483O90qJhbTiJ0U6ElYn9x1pb
         diGmHSoxsNzoTzHIP/ucLnMFnI6MA8NaQIfJSPbTjhX+OYUxmMP3WX0GTkQq/8lxzNVQ
         BV1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529810; x=1798134610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
        b=muAREHq2g0oqdeEWoXz6DidXUMz48v5+fHxo1qtIhiXn6AkU/CtlekT8Z9HXnFUz0M
         bWdDynY6C+sD5g9nlyg911/jqjsJe/6cb0RzlLhc1Mdcju4x/zb+qX5MR27HWYacpHwE
         g2KNqcdx3p0tk/QEq6cFV6X3g2114MKYRBIsZnKWZn4+5qbwgrHQrYKqwYeO/Ilqgm0C
         OuNQ6WVho7rOubk+V+2NwZQFX3IQwm8BYqK1zO4B9ZgEUrSa6SVrQ4plh+FdKVuGQRLP
         FeIlmLyqsjy+7FlGHgAJ6TOIyhusiH8eTd1KnSJbXe/+3TADlGToUoXLnAQKsqKdZOLd
         F8jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529810; x=1798134610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
        b=gpy4ugmKBl4ZSE3BsnjDWXILFBdh44nXafik+aOVM2HkULfxv4VtGgomdb1gsRwmhH
         0KGt/LFpHfVWzmWkH+EmGc6Df102DfTGLw7OjjbZStvSumZ5T2JepkyMFCm2dmy++Zi4
         RnoQGsCyQDGjYPVgbHaLRCT64Vqm3ni8Wpvq6q6lYIfR0WU6XSbqmrS5+6AiL+Vi96fy
         CK3JaVjS7TUYAZzZYApasxHCTq9G9vjqH0AiU7oqJq7ObzEr5+rfXNvm6RS0cK4ZlCht
         yYsoa/XHsXQFKgBd6zVswhIHU+/TNVZLlTIeakfiNrpLQwOQ3lRSu9a1RBv0gFpg9hdI
         PTvg==
X-Forwarded-Encrypted: i=1; AL+hErHyqqHXq0of3HTMyZdRo+DYdzmJyra80sLkuiAPm3OjxefjK/TIq6dZydobMtR6Tjopq/HqI/12RkcYjOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE5EN2NeaYiaYItZinivhOADNmWOkI6BAy1WthZuexF/1Da63J
	XPXUOVGIvOOStoNl6+VZkPdhQxFH70HezbPgSoLqItBxujzV1ZbTxpDXkhSOKO2Tlhn/ehS8LZk
	6oOYvfzCOdrYZbwJdSPIhv55r4bEqCjk8zLv4B9LC2SOAmAChwFEyYt5tAT4=
X-Gm-Gg: AZFdTZch8drzo5rMO6TSIe/g7VXuf+MzBJ8Rh1e9n2HQLi2nN0OCTjxeg+siSyqfO5i
	/0UrhZz6VsNjjWcnv9SUXxzgkX8CdHTUJmj1LaTq43mcTnwQ4pzR6Uhm6qTx+PqfiFvvaKl/p0G
	YafJw4RjtH/FgjwT0tEW96gZ+Z++NyAEe87/8V3Fdps+L3KnG6mLsZCF8KgfHJ3PdscCVRIDl1S
	kQq6aNFZKfms4uS6bsAjE8UdM9gQlyNZIESh49F8K11TwPqqkW8AFDACsOrWaXCcntRlR8QjFm1
	SrPcLVbZrdW/by04YnYnrG3HBhwJ1x3U7HFwgvz4jdotYNw1OmuOatE4ZDjYF8/Ispm15Dcrw4+
	WVvy2+2DZmYsol473Ih/JuXcw+paKiFpjEA3Q7iABW9DvwK/nYHu9PbGw8xThmJWBMvhFoFv+Lo
	u4Hw==
X-Received: by 2002:ac8:6f16:0:b0:560:2717:ea68 with SMTP id
 d75a77b69052e-5605ab8d8bcmr1093921cf.9.1797529809338; Thu, 17 Dec 2026
 09:50:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797456751.git.avagin@google.com> <20261216225235.1537849-2-avagin@google.com>
 <ayPtg-4uSI4MMwsi@seanjc-mac.roam.internal>
In-Reply-To: <ayPtg-4uSI4MMwsi@seanjc-mac.roam.internal>
From: Andrei Vagin <avagin@google.com>
Date: Thu, 17 Dec 2026 09:49:55 -0800
X-Gm-Features: Aa3M54ogbJ_az9cKJA9uwwmXmTaKNxK_Wes2Z-g3JKJaZHQiDSoQUu3c1KHtT6A
Message-ID: <CAEWA0a4izUuxntpiDtd42Y=gmRk9C0oLkh-gCpp85LOcXJk2Sw@mail.gmail.com>
Subject: Re: [PATCH 2/3] KVM: Don't corrupt gfn_to_hva_cache if
 kvm_gfn_to_hva_cache_init() fails
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Jim Mattson <jmattson@google.com>, Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:11=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> On Wed, Dec 16, 2026, Andrei Vagin wrote:
> > A failed kvm_gfn_to_hva_cache_init() leaves the cache partially
> > initialized for the new range (generation, hva, memslot), while ghc->gp=
a
> > and ghc->len still describe the old one. The cache looks like a valid
> > cache of the old range, but every access through it fails with -EFAULT
> > until the memslot generation changes.
> >
> > This breaks callers that use ghc->gpa to decide whether the cache has t=
o
> > be re-initialized, e.g. the nVMX VMCS link pointer cache: after a faile=
d
> > init for an unbacked GPA, nested_vmx_check_vmcs_link_ptr() fails a vali=
d
> > VMLAUNCH/VMRESUME with the old GPA.
>
> I would much rather invalidate the GPA and HVA, e.g.
>
> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 40ad39e8b1c6..3c6f50d89953 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -3557,11 +3557,11 @@ static int __kvm_gfn_to_hva_cache_init(struct kvm=
_memslots *slots,
>
>         /* Update ghc->generation before performing any error checks. */
>         ghc->generation =3D slots->generation;
> +       ghc->gpa =3D INVALID_GPA;
> +       ghc->hva =3D KVM_HVA_ERR_BAD;

We can't clobber ghc->gpa in __kvm_gfn_to_hva_cache_init(), because
kvm_{read,write}_guest_offset_cached() pass ghc->gpa back into it on a
memslot generation mismatch.

If we decide to go this way, we will need to invalidate ghc->gpa in
kvm_gfn_to_hva_cache_init(). Yosry suggested doing that too. Please
read the comment below, maybe it will convince you that leaving *ghc
untouched is actually what most callers expect.

>
> -       if (start_gfn > end_gfn) {
> -               ghc->hva =3D KVM_HVA_ERR_BAD;
> +       if (start_gfn > end_gfn)
>                 return -EINVAL;
> -       }
>
>         /*
>          * If the requested region crosses two memslots, we still
>
> > It also breaks callers that keep using the old range after a failed ini=
t,
> > e.g. the Hyper-V VP assist page after a rejected write to MSR_KVM_PV_EO=
I_EN,
> > which shares the cache.
>
> Do we care?  If we do care, overlaying the VP assist page on the PV EOI s=
truct
> is a horrific hack that shouldn't exist, and kvm_lapic_set_pv_eoi() shoul=
d be
> responsible for restoring its cache.

It isn't just the Hyper-V VP assist page: kvm_pv_enable_async_pf(),
kvm_lapic_set_pv_eoi() (even for plain MSR_KVM_PV_EOI_EN), and
kvm_lapic_set_vapic_addr() all leave their state unchanged on a failed
kvm_gfn_to_hva_cache_init() and continue using the previously active
cache. In all cases, they follow the same idea that a failing operation
shouldn't silently break an already-enabled feature.

With the current change, no callers need to be modified. Invalidating
ghc on failure would require updating multiple callers to preserve or
restore their caches, which feels like a clue that it isn't what callers
actually expect (regardless of what was originally intended :)).

I don't have a strong opinion here and am ready to rework the patch if
you think invalidating on failure is the better approach.

Thanks,
Andrei
