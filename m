Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875363;
	b=we4P5N7zt+K1FUo+9Jl30H9BzdSNEOFWEujzp6wDFwi86fA9/pc+yP7dH1S1F3ZaxC0I
	 SMtbd3XulMwzTP/JTmREDRBDJH9fnzWykwrgt9kQ7Wj5AUHh856XAzeCgm7kSmVz34kPX
	 9oLpJsS+V7/MzCRRvv+laeO14RE1YVcFT4bSfWpQEKWb/ySdQ++GVyWcSfZ02zgrI07mR
	 PYSy+lkmgh2YvJ+GJPboE61hNjxMRd7QnHSnnCGwAXD9wSGgOwW6HbCV+bFYEWRPSxHXG
	 vIUjAqN0L7OHI5vPniDtLQ0Unabn3t9zrePMb3k43nR3JR74hNlnwOIs1NuzeT291Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=zOWerf3n5WjTwOriCc/8r8xoQ+L1n5CRnbqtfyQqQNc=;
	b=YSjSI0C5nGlCjOUP74DhiJnLrqaBooUZoCG4/1xeZFHEGy5PqIPXly3W9XgVERxD5L/0
	 jrEGGiZI0uNHm8K56f6o4gz3wco7yy0h0qeU7f5vmtAeYGLe9FJG/ieTHalpzFCqSnCCC
	 s4lk3CRKr+0+hIuAg9tnaJNkmaddy7YILnQtzndrZm7Ij00n4NIKfX6kl0rpYnhe4o82Y
	 KIYd+MSJmLJnekLW2cosj9p6InPkmpGUrK+K2E48ZzLcxBry9CMCnQ0saqIu1HT7j7ISY
	 couwRDj57aMk6v5VUXx8NdSIvKXr5qGMr+hrOYvxjiEd3zNCHzT9iPyNrjM24bml3hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D1BpLqAA;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD2561A8127
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD2561A8127
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D1BpLqAA
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so944513a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797875362; x=1798480162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zOWerf3n5WjTwOriCc/8r8xoQ+L1n5CRnbqtfyQqQNc=;
        b=D1BpLqAA9/jJFXYOlGDZAPCreimnDN1gGJbzONjiZAmAoKQ0gvVkcKsA1SEyMG+4Cv
         2CFeIILC8kOUPb0ci++xs8hium+HcWp6lzZ5O4OJY9tCMQcocyIjNJpiflM4MA56uPGZ
         94Dr8tl9WMklsh/1jWi8Wpwu7bGBIiGP/34Vnyyl0BnYlpq6JIjQ69mMjLG7qk2wZz6q
         EckMjQ1Qe/8Uai+5OXr6To6N7XQM3BYya+xg/JrSoxM1Gju9j6vvhdzqI0+UowAiTJ4l
         c9Vs2kHPET8vyT3gsITnJEXwWsZPGTsHhH5iKWYCVnNF5zmDZnYlXbURtWBTK/hE7paV
         pC7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875362; x=1798480162;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zOWerf3n5WjTwOriCc/8r8xoQ+L1n5CRnbqtfyQqQNc=;
        b=Hsa8t6P8cOyhQ2r/XhXHVRXuU8eJ2OZS0HPHwrFsSsicr0QqUfOyaRZ/8p/bft5B6y
         QMs7iGrGpNJC+m1fHJV3Tp6mHWnM6EGQyiv881ddY7SFjDhUxs6/AIX26jvHik2qpUZS
         NVKl5L41kR3Xp9abpVejjF31qZJjiyGRPn4/Msbpb+lvwRm0TnZ0LeapM1McrCgaQnsS
         /nalr3aBTNUJj5rGJLSHTx7LnaslQwf0WFvH/Un1sOL9CRp4Rl+hze7UWPTWsR09xeVj
         8IKz2CjSIt1sbFMXjm0VzRCNJG+qiiR564/xAbTtJ36mpAy9KHjVAkbeblbvGT71YMAk
         wgnA==
X-Forwarded-Encrypted: i=1; AL+hErH4bTdXo9Un8hztGFQSxcEojxHYqXnuwT2M+XhJcZIyp9VsyYYP7TEauNpLr1e43R/DroqZwstAJEsbaJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTtO3Vk6qtTjHaOqzcb5aOoD1DCkLb+0vnlVsChHlepDNwBOC/
	AQGhwa0sxJXPH51JlAm+1Q2ziHWCH4tOhTlVsSjPZIe/I1+3sDbFZwZIifa/T17vr6rWY9+qRO+
	MHYwdYQ==
X-Received: from pjbhj4.prod.google.com ([2002:a17:90b:40c4:b0:3b9:357e:f3a3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:40c4:b0:3bb:9fbc:54ea
 with SMTP id 98e67ed59e1d1-3bb9fbc5538mr1127267a91.22.1797875361739; Mon, 21
 Dec 2026 09:49:21 -0800 (PST)
Date: Mon, 21 Dec 2026 09:49:20 -0800
In-Reply-To: <CABgObfYcFxejfqmJ7WT457b5_iLgFNqKggrEBe9_fLmeCKZYYg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-7-seanjc@google.com>
 <CABgObfYcFxejfqmJ7WT457b5_iLgFNqKggrEBe9_fLmeCKZYYg@mail.gmail.com>
Message-ID: <aylmoP_8pokydSvB@seanjc-mac.roam.internal>
Subject: Re: [GIT PULL] KVM: Uaccess hardening for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026, Paolo Bonzini wrote:
> On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@googl=
e.com> wrote:
> >
> > Fix the underlying bugs/messes that contributed to the now-fixed bugs w=
here KVM
> > would perform uaccesses using the wrong address space, and add more har=
dening
> > to try and prevent such bugs from being introduced in the future.
> >
> > This will conflict with Linus' tree (KVM fixes that already landed).  T=
he
> > resolution from linux-next is right (or both Mark and I got it wrong; h=
opefully
> > it's the former).
> >
> > https://lore.kernel.org/all/axbN3eKahCVhnErQ@sirena.org.uk
> >
> > The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa7=
5244:
> >
> >   Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)
> >
> > are available in the Git repository at:
> >
> >   https://github.com/kvm-x86/linux.git tags/kvm-x86-uaccess-7.5
> >
> > for you to fetch changes up to 26efe7b31b60aca005a6bfef37b494820f675ea7=
:
> >
> >   KVM: x86: Rename __x86_set_memory_region() =3D> x86_set_internal_mems=
lot() (2026-12-03 08:39:15 -0800)
>=20
> Pulled, thanks.

The resolution in kvm/queue is wrong.  Looks like you clobbered the changes=
 from:

  fca5e4804655 ("KVM: Set mn_active_invalidate_count when the VM's mm is re=
leased")
  fd00a80aa395 ("KVM: WARN if there are in-flight memslot updates when a VM=
's process exits")

E.g. this is what's sitting in kvm/queue

	/*
	 * Sanity check KVM's tracking and internal use of start()+end(), e.g.
	 * to detect a unpaired start() or end().  KVM increments the count in
	 * kvm_mmu_notifier_release(), so the count must be at least 1; and
	 * if kvm->mmu_invalidate_in_progress is set, then KVM unregistered
	 * its MMU notifier between kvm_mmu_invalidate_range_start() and
	 * kvm_mmu_invalidate_range_end(), so kvm->mn_active_invalidate_count must
	 * have been elevated further by kvm_mmu_notifier_invalidate_range_start()=
.
	 */
	WARN_ON_ONCE(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
	if (kvm->mn_active_invalidate_count)
		kvm->mn_active_invalidate_count =3D 0;
	else
		WARN_ON_ONCE(kvm->mmu_invalidate_in_progress);
	kvm_destroy_memslots(kvm);

Versus what's in linux-next (and what I expected):

        /*
         * Sanity check KVM's tracking and internal use of start()+end(), e=
.g.
         * to detect a unpaired start() or end().  KVM increments the count=
 in
         * kvm_mmu_notifier_release(), so the count must be at least 1; and
         * if kvm->mmu_invalidate_in_progress is set, then KVM unregistered
         * its MMU notifier between kvm_mmu_invalidate_range_start() and
         * kvm_mmu_invalidate_range_end(), so kvm->mn_active_invalidate_cou=
nt must
         * have been elevated further by kvm_mmu_notifier_invalidate_range_=
start().
         */
        WARN_ON_ONCE(kvm->mn_active_invalidate_count < 1 + !!kvm->mmu_inval=
idate_in_progress);

        /*
         * Squash the invalidate count so that arch code can update memslot=
s
         * as part of VM destruction.
         *
         * TODO: Drop this once KVM x86 no longer relies on setting interna=
l
         *       memslots to munmap() the corresponding VMAs.
         */
        kvm->mn_active_invalidate_count =3D 0;
        kvm_destroy_memslots(kvm);
