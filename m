Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185133;
	b=eQUuuIKGFl2EajDNIwd/M93WNSCy1VUYiG2cSBw5NTJ5YVWrXqbGRwOMQr4HQ3FMTGu1
	 ddKQHtnW2ivKDuKo4UsRpsfdnXOAMXQz2QF4YvCYQ7/t7UX4BNdvDSPm5I3lJRHvPG53V
	 aKt+fRoVMa/vQE9WBlYYIe2n8CIwcd0RNHoY2GjoncMxTOTO9TVTe9RUtWciD9I+Hr8Pt
	 JuCvdmdpk3rgI1z9ULA7eJXT7rODbvsORF1ftijUWnNP1Kg9+Eidu+39PsBq9dmziIQ9R
	 x0srkdaXEj7Lj+ZhZnsHaY2Q5pAVhwyI/VSwDjJKxD3VlkIf0TgGnV8583ohGAZbtXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185133;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sc5xdFK29o6dqROdhP9fSFS4gLByx4ygmfcsw6xjklo=;
	b=mr/FvsBHNJ+R4ak7PnY70BaEPX1QDWt2knY7AHuITHQ2V+Nv0qpgo03g5/a4Hax9KGHO
	 l6ya1gHsz1iO42VyOjKR/WIZOh0AuC32qv8qza9ofMbhD4vdL//ot+EWWDNTVFVfsxSD8
	 IsCUetTn8YAB5W1zZeCMohAZgCSORS2DmtHsQnzVVpF2uCCnmBogKOivJhVakIcTpoYf3
	 WM9DaA2/koP7UC/BdCCocdE2LVi0gqvZL73WZ4oKH/R1d5SGJpO4B6/lNGKWloXiSUj0N
	 hPWFfiHqjQYAJaRD8btq5rckwySZoFzeTr+yv2b5iZLbmym7OP8s6oWesZTJjnjVPfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAN2j3NE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C879606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAN2j3NE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289D01F008A0
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796185133;
	bh=sc5xdFK29o6dqROdhP9fSFS4gLByx4ygmfcsw6xjklo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nAN2j3NEtdEyC2hA23rNpinmO/dh0pg3OzcxiwwlEigPEb8A+mFnh5rdQxtNBZtcF
	 fLdo9Lq0liJenxbT0kfOWZUx0SxYM6JKjZ5zkracbUz+/IknM9A/LpKl7HImtd+lIc
	 Qj7qTDoVR3wfNAgRgPaECcs0tFYOHL5KbOX+N1jb9JD6Tn8+sn+EoVPAJhZHqV22Zd
	 sk8XCZkhNxDZTxrHUDgQA0SBBsvTBd7KC7rp3QmMO2TDrWaHhVCWY/so/ThQFKO/JW
	 m6ZSY6xRgkO5PGh3Lu58LHDrFR0hFV58X9AbSc8Za82bN7izHjrgH2nJ+vL94GRrs6
	 DPNgJzo+1dVTQ==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so16881611a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:18:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFBRXIuZk47t7Lc7D8MzYNwm6eQ4/SxgxKkknpJRSDBorZYMKpFZUxl8JCgJZwgacif99P0yPA8xHcnVeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z94Yy5eQJGFX9Xasl9wW0VETPvfbVtrgyj7rMpjufJ844L1GjXu
	UFKPlS3cgvhfd/E5qygBSxCgUjRql5X2VATmheuQMka7pxQAIxzOEzkGNclq6c1aFDL/WYKKzxd
	8Ug4iaEqPRiVyTTijPYoWUqP0VekB4t0=
X-Received: by 2002:a05:6402:2350:b0:6bb:2049:ca9b with SMTP id
 4fb4d7f45d1cf-6bb2049cd60mr16140351a12.45.1796185131905; Tue, 01 Dec 2026
 20:18:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201171413.2289887-1-yosry@kernel.org> <20261201171413.2289887-2-yosry@kernel.org>
 <916096cc-1b9b-404f-b342-f585bb46f05e@linux.intel.com>
In-Reply-To: <916096cc-1b9b-404f-b342-f585bb46f05e@linux.intel.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 20:18:38 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMnST=aUJMehH7KsbA6yPf6AsKdmRqOOPUZL4=i0=0Xjg@mail.gmail.com>
X-Gm-Features: Aa3M54pSd8NVUKOdGPy3ohrMkb-QAVLAfca2hWGEP4LgfJwYf8g0JXww9wbSYEE
Message-ID: <CAO9r8zMnST=aUJMehH7KsbA6yPf6AsKdmRqOOPUZL4=i0=0Xjg@mail.gmail.com>
Subject: Re: [PATCH 1/2] perf/x86: Prevent races between NMIs and switching LVTPC
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Sean Christopherson <seanjc@google.com>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Mingwei Zhang <mizhang@google.com>, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:44=E2=80=AFPM Mi, Dapeng <dapeng1.mi@linux.intel.c=
om> wrote:
>
>
> On 12/2/2026 1:14 AM, Yosry Ahmed wrote:
> > perf_event_nmi_handler() checks guest_lvtpc_loaded to skip handling NMI=
s
> > and unmasking LVTPC on Intel (as it is automasked by hardware on PMI).
> > However, when loading the guest LVTPC, perf_load_guest_lvtpc() updates
> > APIC_LVTPC before setting guest_lvtpc_loaded. If an NMI arrives in
> > between, perf_event_nmi_handler() will observe !guest_lvtpc_loaded and
> > proceed.
> >
> > On Intel, the NMI handler will unconditionally write APIC_LVTPC to
> > unmask PMIs, overwriting it to APIC_DM_NMI and clobbering the guest PMI
> > vector. The first guest PMI is delivered as an unknown host NMI (which
> > results in a panic if unknown_nmi_panic/panic_on_unrecovered_nmi is
> > set). Subsequent guest PMIs will be completely lost because
> > perf_event_nmi_handler() will observe guest_lvtpc_loaded and bail
> > without unmasking LVTPC. Recovery only happens when
> > perf_put_guest_lvtpc() restores unmasked host NMIs in APIC_LVTPC.
> >
> > Set guest_lvtpc_loaded before writing APIC_LVTPC in
> > perf_load_guest_lvtpc() to prevent a racing NMI from clobbering LVTPC.
> > The current ordering of perf_put_guest_lvtpc() is correct,
> > guest_lvtpc_loaded should be cleared before writing APIC_LVTPC to ensur=
e
> > that NMIs immediately start unmasking APIC_LVTPC as needed.  Document i=
t
> > as such.
> >
> > Fixes: 560ac136f25d ("perf/x86/core: Add APIs to switch to/from mediate=
d PMI vector (for KVM)")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> > ---
> >  arch/x86/events/core.c | 13 ++++++++++++-
> >  1 file changed, 12 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
> > index 4e344fb1ae3ed..c6608ada06ebd 100644
> > --- a/arch/x86/events/core.c
> > +++ b/arch/x86/events/core.c
> > @@ -2224,15 +2224,26 @@ void perf_load_guest_lvtpc(u32 guest_lvtpc)
> >  {
> >       u32 masked =3D guest_lvtpc & APIC_LVT_MASKED;
> >
> > +     /*
> > +      * Set guest_lvtpc_loaded before writing APIC_LVTPC, otherwise an=
 NMI
>
> I suppose "an NMI" here is a non-PMI NMI, right? If so, we'd better
> emphasize it in the comments.

If everything works correctly, yes, it should be a non-perf NMI. I can
emphasize that, maybe something like "otherwise a (non-PMI) NMI
arriving .."?

>
>
> > +      * arriving in between will unconditionally write APIC_DM_NMI to
> > +      * APIC_LVTPC on Intel, clobbering the guest's mediated PMI vecto=
r.
> > +      */
> > +     this_cpu_write(guest_lvtpc_loaded, true);
> > +     barrier();
> >       apic_write(APIC_LVTPC,
> >                  APIC_DM_FIXED | PERF_GUEST_MEDIATED_PMI_VECTOR | maske=
d);
> > -     this_cpu_write(guest_lvtpc_loaded, true);
> >  }
> >  EXPORT_SYMBOL_FOR_KVM(perf_load_guest_lvtpc);
> >
> >  void perf_put_guest_lvtpc(void)
> >  {
> > +     /*
> > +      * Clear guest_lvtpc_loaded before writing APIC_LVTPC, otherwise =
an NMI
> > +      * arriving in between will skip unmasking APIC_LVTPC on Intel.
> > +      */
> >       this_cpu_write(guest_lvtpc_loaded, false);
> > +     barrier();
> >       apic_write(APIC_LVTPC, APIC_DM_NMI);
> >  }
> >  EXPORT_SYMBOL_FOR_KVM(perf_put_guest_lvtpc);
