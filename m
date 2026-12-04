Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417541;
	b=FjTYjIkzRiTnUmvXptAImaDzQt0lzYn8rR4c2/Xg/7dKtvURdM3idX9hEIleS8o9prRk
	 +G+Rdi+4/3nWoNYmztcz/8ldnvdiGMPEvg2hBpCQVfN44JKOEKwyOHpS96C3ePTc+o0qA
	 3kjlH/8gQAHovK8VHt6j9lo0JEcp5gYZE51vNBGTN2xHJbvm8uz9zHccQHhMn6oK8fNw8
	 OheXbD3jCuGFTBOMxuvHKcKNhcSqLnKO7KckfBENKQ+7YZjgikvATTYjAAmBL7gxpXyiP
	 ht2CzWBeYE0njusZe75KcK6jdaaM3jNdE0VwXBuh0h+BTyWK4cHc2plo4+DBOlDjSLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417541;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=faQvqczV0PZY2Z7DTNSW21/bjDxbD5PtCM33vguw4J0=;
	b=oXmneZV4hZRjeJcthaEBbTO3kbe2LNSUlIeza8oPqx60d06SlyrUcSgJV8EHYPvHw7vw
	 T09PZl9HyKexcN6bnrQwl2AI6e/0UoNLnvLnR1soJjb+596+eXd49uOaPCyf6GdSBDsGy
	 /Xg7C4JdS+oEk7LLu49/da0xfRhdIGf67ZzaTrZRZXQUTzeB4ZqtCs8yxnNcAjyDPGMNf
	 RSG5UpT1dbIYQoE6QkL9nmriFbDBZ6zY0LLJhJ0m/u+dVe7U16FKazpwK2xjsRlfgBmWo
	 1ALbb6vN9U+qGtq9NWrC/B61Yjvwvkr4/DZyYJgs3kZ11WJMIT7b4HDiMfYienIdRgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7PP+TfT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A143A606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7PP+TfT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416101F00A07
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796417541;
	bh=faQvqczV0PZY2Z7DTNSW21/bjDxbD5PtCM33vguw4J0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=A7PP+TfTvQmyLejwsjnJJ6F7Rpcy5yyEnTxkit8Vv2zGqjfNYZQ+x4vC8DTLRAk8/
	 phBQNdEp5UE3v+IUAzxXaD6t8qAmMDSvfSuJC4DMPrTY9MWmqwD8vMgrG3xHI2uGup
	 YG6G9zubPnG0XTOehxBbA2AieC1qVqvS/onJ7njDjWb9E1Tk2vqBZIZE88Qk/t1rax
	 TGUkbcS6w4eNRCbscZ5Kwz1dD/OJmWgdsF4ZElFaJDzastC5cKevPfNNoOfUjkoBM2
	 bGpR9AJXM6E7umis9VAxS8UC4PYDgiJyJr+Jt3nN0B4ieBfbiasv5bmdpXoSyweKaY
	 eCfSUE9xZYccw==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c52640e8b95so163647166b.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:52:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFlIH4pA/W7nvwty8x4SPzqirV8jeMEJabCgwfzPlufXhcpTocTmxQJMvo/ypDxUG5cHAV39eZvLwPvJuc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HAlQ1wzELcETcD8V/PJffGugojevdNdwn90SXL11Slu5srub1
	nE8+eXCYsL5mjFgSmYWGoR+XDPVcjG9+1gw1NBruSDbMIaGpw7/oAP7Chi5u2ypmOP2CjRCwCAW
	M5QnY6X0sFF4whQa32QzhjqDYxcNzuX8=
X-Received: by 2002:a17:907:d64a:b0:c52:5860:b90a with SMTP id
 a640c23a62f3a-c526254517bmr257256166b.49.1796417540248; Fri, 04 Dec 2026
 12:52:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261013231728.883001-1-yosry@kernel.org> <CAO9r8zOnLJdXtCmMaft40W-RrO9ZrOQmpQEPVUoAjbEDhxAwvg@mail.gmail.com>
 <axMS4khcuVeWWEAG@seanjc-mac.roam.internal> <axMesjR7Nv0fzcS2@google.com> <axMm61b_nvhy5tKk@seanjc-mac.roam.internal>
In-Reply-To: <axMm61b_nvhy5tKk@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 4 Dec 2026 12:52:06 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMj8sKrPVmx=3D98fCj3a+9b3O_4AVYv1J9UT5=u+ixpQ@mail.gmail.com>
X-Gm-Features: Aa3M54qj90R_sVxtaKkaSxLV5b42fgAUhSmjNv29gkyJ_-CHcji75eAgLQLCP3c
Message-ID: <CAO9r8zMj8sKrPVmx=3D98fCj3a+9b3O_4AVYv1J9UT5=u+ixpQ@mail.gmail.com>
Subject: Re: [PATCH 0/4] KVM: x86/mmu: Don't sync cached roots created for a
 different MMU context
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> > index 0b78c56f771b7..9289c7cd836b3 100644
> > --- a/arch/x86/kvm/mmu/mmu.c
> > +++ b/arch/x86/kvm/mmu/mmu.c
> > @@ -2576,10 +2576,7 @@ static void shadow_walk_init_using_root(struct kvm_shadow_walk_iterator *iterato
> >                 iterator->level = PT32E_ROOT_LEVEL;
> >
> >         if (iterator->level == PT32E_ROOT_LEVEL) {
> > -               /*
> > -                * prev_root is currently only used for 64-bit hosts. So only
> > -                * the active root_hpa is valid here.
> > -                */
> > +               /* PAE roots aren't cached, so only the active root is valid here */
> >                 if (WARN_ON_ONCE(root != vcpu->arch.mmu->root.hpa))
> >                         goto error;
>
> LOL, your assertion that I only agree with you when it's other people's code is
> holding true.  "valid here" is confusing because I though it was saying the only
> the current root could be valid (see the out-of-sight VALID_PAGE() checks).
>
> I'm going with this, unless you hate it:

I don't hate it. But even if I do, you're gonna hate whatever I come
up with anyway so..

>
>                 /*
>                  * KVM doesn't cache PAE roots, so it should be impossible to
>                  * reach this point with anything other than the current root.
>                  */
