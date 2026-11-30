Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070837;
	b=W0GhwvXVH2isI2qIu9v2DAvaY6lkZgZF7ODGXch1xHz/PNZd3iN1VmpLOdsUjemQel+L
	 yA2pcaunXIxpOfdSTPeBxCga3sDkUzlo8NNFkqQC5SZqz9B40EuXfgJAW9kv1GUqLiwQ/
	 5Ia8sG6bKR046SmyHYQKECd2cjYyoPvQMBWulCewY2lnJzw2EVY5WqyhFmYrMNhoMxVLy
	 nSGdSbwtpibHO8a1YsYB/+DfAYqSLQZ780SiqKeZ8o8U0lBXPr6jPrqmXus9am1CDaPKV
	 DvHBDATs2cqg7hskYTilMZLpuMwBy4XVHEez9ymC/yKgBoOpoJd14xMy+FRBrcQovjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
	b=lsEMa2y/rySNMb9wzm5NIitP0xx5Lo8yMel0cybnTVMD7RHBTsX1zvLkAdfndVTq/PQD
	 pw+CAfxtWyJBALoH2Dt6z5AhzPzLIfzHwvyDpLLFc+c6PloyxyiYr6kbPH9hnBv4mAWZq
	 60QU1NGfvY/VlMZa/0boNxLN/hv8xzkk5LpgDXYzKbk++sIrAO24EF5GtU5Q3excLYXlT
	 wQUPE6CAJfWrmbGHwBd6W6NaEjW+K0ABP8VN9gs1GqhFvS07wOkaXwDSVkrfeG/6is5gM
	 rEyCXPfBJwnWWxJ4zN+ZOoR85lN4DV8BrAaBpRvifeIiXw4Cha8Jh+us+YKqjlaecLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hEvj5Sq4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9591E606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9591E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hEvj5Sq4
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1851757966b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:33:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070835; cv=none;
        d=google.com; s=arc-20260327;
        b=ofNGhW8NG3bM6+9HKJE85NrOok+n1aASis2k0YQt975v8oHxeFtNCGSeB+Escu2AtT
         aCcW061YBB1e1RKe9RuZSViCleqV+4pfDwLDD34mN08AbKyQ2nBHJaj7o4fQR3A/pxNL
         2v8MXqeGJV6ymRvytUlLjgJbMNwVC7DUnPXnpP4UOI3pnD1vT9V6zUx4lyVHeg7jpXn3
         13WKMZZ6jnVvR2NaANeCJpmjv6+ik6kwmUhNLUrPmF0OiIOwqvPdDxIETnjsDSuqZiwq
         n/K3uiWOPwCOq8rbODt1HP7aZJ9pABCU/wtBmZEjaiSSY6yWLq9k4PiQqv/9HAN+HDl6
         EhsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
        fh=PcnR482d39u36KQJ+41PNuJnFGudkWfFWy037aPWiF8=;
        b=cgWjXfQlGF86/+pt50/wfD25z/z8PfmN6na9mYhgclNs1d1DNHS40kaHN+sQHfCg/z
         x+IUrqUKUOMPLsQjVlKGbvc0gTcDuguD+PdDOlgyRg+3PIhHRLpGmR9lTvKmS2SE+VSe
         FIMNwBNb6UqV3T/b1SruM4fLisLl397E4Q/9CgI69/Xx18dk5/KnH9UFaEDJmfJ7EDZx
         fkyVK9ALxAmjxpceHP/Z8sl+qpKaervz2y8M/G986QR5jeMSN1hKFjdXX35g9knyIRD8
         ElIA9w3NeHc2eZ6uPjgoehPp3OmrSEJOhnQWt8WQ03I7Kiz5kI/JN0+n1S9gU+FD24nP
         K2Qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796070835; x=1796675635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
        b=hEvj5Sq4HWvaPmU5be8kGkfj6UaWz38y7lK0Vk7XImVaqJ43FI+tourYh9l3qry6gs
         div9aZuQ/30jrDnzSJU3o7aGmCowf/72WJAhXpD2LNEGY/2/iS7dod5nDStOacjL11RS
         qkEXuJGbdabmry2vD6PmNekhkuljSJpF+KcVakQv3cOcnEHVmtDmHUGXa9rLZ9GqBJGE
         uVCTEYiTeNG5fuQNjHqgJA48/0UDsZQwV1KzcBRwOI9hrtOYnb3wv59dfCRgGUA+jHg7
         Ed2GCpNg2kRbw8nStxx8sNx7wQ6NVPfSnQwYyCU9ASpXSrIYFX8cpATs7X9+fwbUhxAu
         OO4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070835; x=1796675635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
        b=rbfThgpPiSV/EEnGc1jR/mJoRdqpLb0y14Th/qiX9e7sHFVHHOkOXRKqkIwV9swOP1
         k64IbDDuNfBpg6zlHLAzWLWLPtzLoay7DuTetj1ti5NhyIeSVjyGtNt5Fqc1td3Veuf4
         ceLbn8pDGiHPOHDG4409z3m4NFkAPO2jrHKHpWTidhBFgDOqW2s+4u67P9qDy/V+qQ3w
         EaWgmjntcfvh2IxbY/uybpWNcNtkMGG1Un0Zx8q90okJkQv0eoTU2H3NAY1YyXzNuSDS
         qTHK20gRl1roWgWb1Qc7AsQT4hGcL/aDH/RBAvoQ9b5Z15GLw65drJmlweszWnVrh7A6
         Vm+Q==
X-Forwarded-Encrypted: i=1; AL+hErEjuoqA6EtzPMVcZt5yywMB2zDjExmQE7c5VJDJS7X0mUWkIoS4o7STcI4QtEkM6D2/6QaJiGMkCIjIVgQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9svGa/1PdhYr61DqbxAaDvZVSUqXwxLI5qrs8Uh5R6eO59WGDY
	tD0VW0qGm4SRJamyE1rJcRHxV8UTFTmxNQMFaXO3Jdvv1EKL14iF8lkkaT0+NzerwzxifyYgBa4
	xdP/6V3tNIF936RjkV8v6FxKqQqi0ian5Gs0n/WWC
X-Gm-Gg: AZFdTZdP7Ix423dVPdGP7sAwPpM7cUHvWOIxbyUE8d/zGIbHXMYLrzNWFVtf9Pa9zwu
	6klRATC3wgLYWeYcp4jHHOrpv/wfgKseog1A0GRL+UMDzQ/GEV83vK2vaZmkw7KD++7ZM7GJ/mW
	D/jxEC8O9oeDpEUnP9MwjSW6QQoY7bjYlIMu2MlC1wOPHrEy1S4SQbMaCAHpH1y/ineqEmxilwZ
	2pF4F6Jv2aEJmsi7ygI3TC5ZUyUQg9zA/JWdovGYmVEJQMx2LbGdbS4L5Bo66PPZb/CS0pPO7yu
	GZWCPK6IZntG9auQlbL2v7bFQNPLSYUqLjOD5BoaYzabS4qSbPSoFexgpDJ9wI5am5ArmL36ORC
	KCRXncXkKCDr0x70WeQWjfULg0pnFf50a4CrWyN6EqvXEqZ1Tndl5rG6ZD2YwBG4ZlJHQCX9yHf
	1scv0/+fGCber10sfYfYC/RW0d6Sgu418qXUKghuffjjdLDnBmlkFALbm+pt2x99yRdXZaNhglO
	/SD5muF
X-Received: by 2002:a17:906:b091:b0:c51:24a7:deb7 with SMTP id
 a640c23a62f3a-c513a39f14bmr2128079566b.3.1796070834498; Mon, 30 Nov 2026
 12:33:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122184453.2668189-1-jthoughton@google.com>
 <20261122184453.2668189-9-jthoughton@google.com> <9487E341-5F59-4245-BE0E-EFDD413E45D2@linux.dev>
 <CADrL8HXPKfUhRaVhVyV6CPoQ2apZx1FCpyqyPMr=p=Q_kF3HBA@mail.gmail.com>
 <0EFB24F3-D3F2-4B28-9684-68CCCC1E80B8@linux.dev> <CADrL8HXM6Or4_7LM+D0XP9++4eENFt0J4ssShuXQxcmX8mAkoA@mail.gmail.com>
 <84A17A08-7A1B-4057-9BBB-BE9959A3B74D@linux.dev>
In-Reply-To: <84A17A08-7A1B-4057-9BBB-BE9959A3B74D@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Mon, 30 Nov 2026 15:33:16 -0500
X-Gm-Features: Aa3M54pvzFkesr-mSb6hdakn3nFoQs7ZyVylBHfiBsnBu8EfDe930WhKIHBkXCY
Message-ID: <CADrL8HUuZ_nGmpSQtyLCUr-=b6cfez_SQhXmeqfo3Q82-fwsmA@mail.gmail.com>
Subject: Re: [PATCH v3 08/19] hugetlb_vmemmap: Expose whether HVO is enabled
 to architecture code
To: Muchun Song <muchun.song@linux.dev>
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 8:24=E2=80=AFPM Muchun Song <muchun.song@linux.dev>=
 wrote:
>
>
>
> > On Nov 26, 2026, at 00:26, James Houghton <jthoughton@google.com> wrote=
:
> >
> > On Wed, Nov 25, 2026 at 6:24=E2=80=AFAM Muchun Song <muchun.song@linux.=
dev> wrote:
> >>
> >> I checked the command-line parsing paths, and having more than one
> >> handler observe the same command-line option is supported. In
> >> particular, it is not restricted to handlers of different types.
> >>
> >> do_early_param() walks the entire .init.setup table and invokes every
> >> matching early_param() entry; it does not stop after the first match.
> >> There are several existing examples:
> >>
> >> - "kfence.sample_interval=3D" is parsed early by the arm64 and powerpc
> >>  MM code and is parsed again by the generic KFENCE module_param_cb().
> >>
> >> - "pci=3D" is registered with early_param() in both
> >>  arch/x86/kernel/acpi/boot.c and drivers/pci/pci.c.
> >>
> >> - "console=3D" is handled by an early_param() in
> >>  drivers/tty/serial/earlycon.c and by __setup() in
> >>  kernel/printk/printk.c.
> >>
> >> I agree that duplicate parsing should be used carefully, but these
> >> handlers would not be competing to own the same state. The generic HVO
> >> code does not need to expose its internal policy state solely for arm6=
4
> >> capability detection. Arm64 only needs a local snapshot of whether HVO
> >> was requested at boot in order to decide whether the BBM-through-AF CP=
U
> >> capability is needed.
> >
> > How HVO is requested could change in the future, right? Like if a new
> > command line option is added, for example. I (strongly) feel like it's
>
> I don't think so. The command line is part of the user interface, and it
> doesn't change over time. Ever since HVO was introduced five years ago,
> it has remained unchanged.
>
> > better to provide arm64 a way to properly determine if HVO has been
> > requested, rather than parsing the "hugetlb_free_vmemmap" option
> > itself and trying to keep mm and arm64's parsing logic in sync. Even
>
> Sync? They don't need to sync with each other. For ARM64, it only needs
> to know one thing: whether HVO was enabled by the user at system startup.
> And the only way for the user to enable it is via the command line, which
> cannot change along with the code. Command line is the only source of tru=
th.
>
> > today, although the parsing logic is simple, duplicating is really not
> > ideal.
> >
> > I feel like Will and Catalin will be opposed to having
> > `early_param(hugetlb_free_vmemmap)` in arm64 code, too.
>
> If that's really the case, how do they view "kfence.sample_interval"?

I'm not sure. :/

>
> >
> > Also, doing it this way, if an invalid value is set, we would see
> > "Malformed early option" twice instead of just once.
>
> Yeah, but it is not a common situation, nor is it a major issue.
>
> >
> > So let's just add that helper to expose whether or not HVO was
> > requested; I don't see anything wrong with that. Do you agree with
> > that?
>
> I'm not convinced we need a separate helper for this. A helper typically
> reflects runtime state, whereas arm64 only cares about the initial
> boot-time configuration. That is literally what the command line is for=
=E2=80=94it
> already acts as that source of truth, just requiring a simple parse.

Okay, I'll post v4 (tomorrow?) with the duplicate command line parsing
unless someone tells me otherwise. Again, I suspect Catalin's and
Will's preference will be the approach I have now in this v3.
