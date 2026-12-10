Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923583;
	b=K2L/8yEF9Sw+T+XGLeeYGkwbm1PjicVuslU2s9dZ4H0rRiWsvd+5ngzN8z4OXjm7/a4g
	 GYvqKmyaXXEw6DSBIv9ZAo68XzF09LYXWrVvXGJuNT90KtovKXJCmNsUvV7p7Oj9x261+
	 kYrNradenkBEYtMN1oSM1j6FrSarIclVagyD1Pw/UQIlCANxSOER52RZZ9M9NeWJWBKq7
	 dhp9p/Y5IRTbjKcEe36+uMQ+c7hwInc6cEwt08CadiWPxy37hMEd85vXl7uhba1HHmwXw
	 V/RfJjD4zTTwUh+2r/+E1NPCObqaMOhovV6iUYxvMTQ/2rVioLRQ7lGqOQkacZpEusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QQNUAoWK5dLO4rhZIvIzAn6vQUAR5hM+T0uzz3RC/So=;
	b=dVWAomSME1Fg3eeGkA0XePlajwtVpS5IzfeGa+WpBQ+7Y2B1riRs6ptsSH6MYUeU+Dst
	 oGB3uZkVMsE7P+U1ltnIz07qK0x58BLhxnPBXbeVfwfRp7cJJuGKSI9WtTdJWgXl8xERa
	 ijA5MAZu4PkWUqChi03XS3vRXmk3842ZKufuEWplGiXeZKIRrCSmU+f2vObHquHry+Ya2
	 5H3+40MzByKGJvfMPkxvauylpgzqDxcV4vk2vkrjTTotPA6LUqVBD4mk0oes1rjVdMcJm
	 3/47Q4ZM3kbPPeZv85+UqZI0xfel/hzhoOPnqnaWFHFr42UUA0gsUQqqLttGKaCm1IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DyCdRuvv;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F52B606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F52B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DyCdRuvv
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so68490a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796923582; x=1797528382; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQNUAoWK5dLO4rhZIvIzAn6vQUAR5hM+T0uzz3RC/So=;
        b=DyCdRuvvz43Vhup9OH8Byc/ViSFo23yQcODAnl35BfBBuyfalQNVLbBW22Yfj6YI+r
         jabtHV+qkQORuwZBU+i5eLpIVFGJ5DnmrVSJ+ytx0WNE4u1ETAafBfmQbtP9nrm5n3Zx
         lSPyvQFCq9KJf2RJ7bIHYGq3Lyt/ipEnMEsuUCtS9eDr02ETIM2byGOiRRxRSsxb+HnF
         bmmYKC/KJNARYj1mHKYamUMiEyb3ntNl1w4DHlFmnquNejq6GqGN65wkun4D8egLfJiC
         s9xjZBYABuQqqr62WmUR5G5T7QnoMr5F0TsaOYSCqmy/MAgllcb64EgA3vS37PcQbz7U
         knhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923582; x=1797528382;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQNUAoWK5dLO4rhZIvIzAn6vQUAR5hM+T0uzz3RC/So=;
        b=rQBJkEMD5hphIuNLH4yUU3hOyl6TcPwqimkxqlvwPBZL+FMK9FXwgLqJd9jP6zhxil
         VCxyjIRGSYF+xfaN9Xhnp/U8BvBAHY1GDForoqv2bMBB25mueptBgnq38wdlYqK1Gv5b
         NwOprL4Lg8/9D4+7pwomodSSEeuhLoGcHHDNWxqOABD9DpdLU6HFvYRSKoUzHO+4CZ9i
         e0i0uDG5q6idLVnU2ELyyXvTG5LOwBQfTZ9AibUfU97ARyqgtGGsTPwTrz/sJ5OE9tNW
         6h9YYJmJ2kNV9MyxX5VhQycniy29dqCe2yV19ieSigHsCToDJ6HCAblrNPG0++ldpRcc
         WGdg==
X-Forwarded-Encrypted: i=1; AL+hErFJA0Sdfi9tEmxwkNjkrjGTWciwCTNJi/OY+eN6eXIY32puyAKAj1Rv5OtcW78bzum6an2MC6vIVqHBQFA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/xonF1biWlxqbgh786whbtQmcoJgeNOGQaaw58mJnr12268hG
	pj75+wTiZakYLtWV1NB5xVvrqcspIRv6g8NPk0PnZZ9U0V1O56xP3bu/6MskhhCGJcVfhhq7MRr
	CIsBCUQ==
X-Received: from pgckw2-n1.prod.google.com ([2002:a05:6a02:8d02:10b0:ce1:4595:4071])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:7f94:b0:3f9:da1e:970b
 with SMTP id adf61e73a8af0-41c5c7a22c6mr7929747637.52.1796923582291; Thu, 10
 Dec 2026 09:26:22 -0800 (PST)
Date: Thu, 10 Dec 2026 09:26:21 -0800
In-Reply-To: <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207180843.920630-1-yosry@kernel.org> <axrNLG6x8tLxjYdB@seanjc-mac.roam.internal>
 <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
Message-ID: <axrgvdtgxSQ7GGlj@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Thu, Dec 10, 2026, Yosry Ahmed wrote:
> > > Since sev_vmcbs[] can now be written/read concurrently from remote CPUs,
> > > use READ_ONCE()/WRITE_ONCE() for accesses.
> > >
> > > Note that resetting the tracked VMCB pointers is always safe. It can
> > > cause extra TLB flushes, but never missing a flush.
> > >
> > > Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context")
> > > Fixes: b56639318bb2 ("KVM: SEV: Add support for SEV intra host migration")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> > > ---
> > >  arch/x86/kvm/svm/sev.c | 36 ++++++++++++++++++++++++++----------
> > >  1 file changed, 26 insertions(+), 10 deletions(-)
> > >
> > > diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> > > index f91a477fbbbbb..d71856b8d3235 100644
> > > --- a/arch/x86/kvm/svm/sev.c
> > > +++ b/arch/x86/kvm/svm/sev.c
> > > @@ -320,19 +320,30 @@ static unsigned int sev_get_asid(struct kvm *kvm)
> > >       return to_kvm_sev_info(kvm)->asid;
> > >  }
> > >
> > > -static void sev_asid_free(struct kvm_sev_info *sev)
> > > +static void __sev_clear_asid_vmcb_tracking(unsigned int asid, struct vmcb *vmcb)
> > >  {
> > >       struct svm_cpu_data *sd;
> > >       int cpu;
> > >
> > > +     for_each_possible_cpu(cpu) {
> > > +             sd = per_cpu_ptr(&svm_data, cpu);
> > > +             if (!vmcb || READ_ONCE(sd->sev_vmcbs[asid]) == vmcb)
> > > +                     WRITE_ONCE(sd->sev_vmcbs[asid], NULL);
> >
> > Doesn't this need to be an atomic RMW?  If the assertion it that there can be
> > concurrent writes, then the READ_ONCE() can effectively get a false positive.
> > If the "resetting the tracked VMCB pointers is always safe" is asserting that
> > clobbering the cache is functionally ok, then plumbing in the @vmcb is a
> > performance optimization that can and should go on top, especially since it
> > sounds like that code is buggy.  Or we can just drop the optimization entirely,
> > which honestly probably has my vote.
> 
> I had it without the optimization first, and Sashiko (locally) shouted

This is why I dislike off-list review, even when it comes from agents.  I get that
people want to avoid posting broken code (I am one of those people), but 

> at me for how awful I am for clearing sev_vmcbs[] redundantly for
> every single vCPU being destroyed. I thought about it for a bit, and
> naturally made the decision that you wouldn't agree with (as usual).
> 
> It is an optimization, but it fixes a "regression" introduced by this
> patch, which is why I didn't add it separately. Previously
> sev_asid_free() was called once per VM and cleared sev->vmcbs[asid] on
> all pCPUs.

> Now, it's called on every vCPU destruction

Why?  I don't understand why the fix isn't:

diff --git arch/x86/kvm/svm/sev.c arch/x86/kvm/svm/sev.c
index b90c5f14c1ac..90fe8355e378 100644
--- arch/x86/kvm/svm/sev.c
+++ arch/x86/kvm/svm/sev.c
@@ -3029,6 +3029,7 @@ void sev_vm_destroy(struct kvm *kvm)
                 */
                mutex_unlock(&sev_mirror_lock);
                kvm_put_kvm(owner_kvm);
+               <nuke asids>
                return;
        }
