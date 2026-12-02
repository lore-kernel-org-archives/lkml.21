Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188624;
	b=sJwTJU15jMor3Cdj4EPv737ObhLHJgEET0xHLW59GB9I3U//FmKtRaSknPi3ZPk7omG0
	 8Qokzv/k0AZnFWHp+RdAHk9Ff8Tz7TGuxUP5cT1/68ETwbAzLsm+cIFHxSTu9HZ64b6/Z
	 7l7y3BudONZai8iBRRiAWztOmwU3Rv8HIqUmCR9Yb5gfMdYMlmycZ/UnRO9KdWcaB0ZsA
	 Od4CnaQbbo63uNBJhCFWno6JgFBiL90FoUiTjD4f9lsI+pqDMu/kJsqnRsvuOLloQeTWM
	 yUj7f95Rn5apzJP/GqsuVtXehHaNh1LIBH92jW58rg2nDcvr0T6BQ9s7qQJ1vw0kM6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188624;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=kmgD6jyUlPj2PFvD3/+oogqxWdC0GgQFyfHVMwwVz8Y=;
	b=YepbCcKdPeMH7p4WcGWObBc7ud+fTW34cn1oHerq4E1itz9n/3Qw6MsZIcidWGycSroJ
	 IzLbMn12Vz6gBxoYV+go3B8vNYS6klFQOHWnusyJrGmQ1Y1euRrshY7RqFrcyo490cW/a
	 anIy9e+zGJmisrnb0G/yo6jheE+gXhK6+2tY4//DZJ1ODR2ec8vMbWwbJoyx6YCpEYsaw
	 YruFDXutTVOkr7KC1lycOKQgUn5UUnObRcI+W1yGB1Kk+hUst0DS4fPP7mWmJu09xIkD3
	 ipfOMr42o3SHTwfm3xmb2/+KCIdJm3/ZlhRC6y3uQcRezbjzfn6LNWk/eMEMdv+JOvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvkIF5Yy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DD3606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvkIF5Yy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B7A1F00899
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796188624;
	bh=kmgD6jyUlPj2PFvD3/+oogqxWdC0GgQFyfHVMwwVz8Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LvkIF5Yytkem5zTYhn+mvHyc6wnpg1Mf4J+kshAzeyb8uNOg8k/x/k/82o7qHdqhy
	 H3qIeRI9/ajHLPzZvabA2m5qQ7baweanfiRzN9E7s3uxbdJf3Et0Zi5XaLhSncdR71
	 JA8IgYI2V/DGAiyokdNu4upmBz0yIKhHQeA7uckxLFlm7aTN2p02+v4kusC/2gQZam
	 QZtEa4hBauAaZQOSaxre7rEhWLiLKrBaoQOBP+jc498A7NqU+kLV4LTdKSCjGC0zfe
	 909U9lM4Ixjn2ZZnHmStj4qKjArMQF6/tKcT4SyxPaMR0AYGRXtrDq0A+10J+LAnVJ
	 L6QygbbsPtlnw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4395d31228so2192793166b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:17:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHApjZ6FEPnrA0fCEiWAztzR912F9G+xLpT5L0Q6NRU71FwkdFL6p6U6qDzY7f1XKbVDFrHWZR1fR8EfNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T1fWGDJIQBvhQduX0QvNvpO689VnoNFSvIfxsYxF51aPiLOfI
	yktGVJRjKVSinDp40lgs8WQPI5o25rYCvzjPxq8VLZ9aV/bEnAHu+XW1dnNM50AjRaMuWLWNB0U
	nOVcysgY8YmPqKkIf2wEUQIRxYwGu//4=
X-Received: by 2002:a17:906:7c2:b0:c50:f0fe:438a with SMTP id
 a640c23a62f3a-c513a5e2526mr2641772066b.8.1796188623270; Tue, 01 Dec 2026
 21:17:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125182703.1694998-1-yosry@kernel.org> <20261125182703.1694998-3-yosry@kernel.org>
 <aw8AaM0HwfvUINaL@seanjc-mac.roam.internal> <aw8B4sRhtLpqM9mF@google.com> <aw9cgai0_KE3pV55@seanjc-mac.roam.internal>
In-Reply-To: <aw9cgai0_KE3pV55@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 21:16:51 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOznZstNRN5xQY2S+EcUXk-1_Btd4K5TWOztPh8iH6FMA@mail.gmail.com>
X-Gm-Features: Aa3M54oyi5_f4gKegteivGOrrvA5zaj2WDmRB-yAM4tWR8NaxPydTPpf2zwB31w
Message-ID: <CAO9r8zOznZstNRN5xQY2S+EcUXk-1_Btd4K5TWOztPh8iH6FMA@mail.gmail.com>
Subject: Re: [PATCH 2/3] KVM: x86/pmu: Always defer PMU reprogramming on SVM
 nested transitions
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > > I strongly prefer we fix the immediate SRCU issue and then do the more agressive
> > > cleanup.  I don't want to get into a game of whack-a-mole with stable@ backports,
> > > e.g. if it turns out there's a flaw with always deferring updates.
> >
> > Yeah I figured you might prefer this (and called it out in the cover
> > letter).
> >
> > >
> > > IIUC, it would be this?
> >
> > Actually what I had was more localized, in kvm_pmu_handle_event(). It's
> > consistent with kvm_pmu_trigger_event(), and avoids hiding other bugs.
>
> Well, kvm_pmu_trigger_event() is very different, as it's used from the fastpath
> run loop and we explicitly want to support that.  For kvm_pmu_handle_event(),
> its caller(s) really should acquire SCRU.
>
> I'm not opposed to a more precise fix, though if we go that route, I'd vote to
> make it *extremely* precise, e.g. put it in svm_leave_nested() or something.
>
> > I think we generally don't want to hold the SRCU read lock more than
> > needed?
>
> Eh, only if we care about letting flows run in parallel.  I suppose it's possible
> userspace would configure memslots and/or I/O buses concurrently with restoring
> vCPU state, but I doubt it's a high priority.
>
> > I can add this as patch #1 in the series for a stable fix, not sure if
> > you'd prefer that we keep it anyway or revert it later in the series:
>
> If we go with a precise fix, revert it.  If we smack all of KVM_SET_SREGS, leave
> it there.

I will take your KVM_SET_SREGS patch (and add your SoB), I tested it
and wrote a changelog for it.
