Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245452;
	b=vNMls59ivvYJ1BWcLx2A0IoifHUq5NC4J1Cs4+E4X7qjSS5WnW0j+rToUOon9/6JEY90
	 r6wH4iInJOCWfjIU1IkYQPTwlkX02ZNsagOJiwvmuXoqSTYGBHWDoVOWpD4U0TfJS6rGW
	 ZJrhobpkoTjv2ncrjp80XXhmWoOL3/L9VYpxt5AAFIu/mDd5GQmp4kCebA4GO0zkznDID
	 PyL+q2G34Tycf3FqOe4D+Fg9C8vaZnbakDYHH6ByE3MYlOwcRAR8xeU9fmSaFMOvJKRek
	 sGsWiyTrHksJ8x+qM18ZyP8wK6fDXEInnOKgLGzSY0GwL5/14uMDHBHAc8JRoa8AYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245452;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=AhSLzcu1PA0IQafJOTPsA+ayii8ypJyfDjQCZ6vFdHQ=;
	b=uFl8wocasLYFaiiGbfWW057g2TET4ybdGCPKaXLAPpsfsQeBH6QuJy92r6wvLvE8AOkY
	 mf/NT8k7fExkcSlIN2q4H5RggaoXiEaiLaAg/BYYFZMfSZxbADGyzujSuJqD2+tcDMCG4
	 aL1Au8KFz/CV+wd02rUMhU/dPUAOURpBELidGsASWValM7ySYcsN7j3H8QlMbx207qAsJ
	 /F74DPVhvV4GK8XzVBBJ7nabVD8znlhrNYQ6cXYJPZBVfbBl7P1ihXLo9vFuhCYEAiPUv
	 nbUOHofKymobnFqlqf+oEdXb4aNPA01ijd5t6BCu8BDRSB5MqCnnb6cZFjyixjxQFmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TupSTW0v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5607606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TupSTW0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67FA41F00896
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245452;
	bh=AhSLzcu1PA0IQafJOTPsA+ayii8ypJyfDjQCZ6vFdHQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TupSTW0vARHbukvhyMjhrBNHMh5qeM4oc3SlQUOdtP89DVxBZn97fIxqhuyCjB182
	 5ftEOkT5jVKYDyvNIAaWasX0j/j3udmoGNb6lMgk6TypAKfZnXgjQC7i23KS4lL00G
	 XbmR7rQ2/I1NkrMtCNeoBhCKZ6JiTL5n3Xun+9piD+y0rjiitMCRibVgnv7tKJCgnp
	 jlOQeN0uN9NhW6yxUyxJoL0o9y821v492MX+5rulL3VoQbB7u8GuibbTdYjA+DENiu
	 yOhBoYGeetvyoTFAUAD6sJv2SosxUJQTLkiGM0FbAnurT3Osu5+IUM2HzgQqX1tkDy
	 8cIdqzRAbWC/A==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so2169064966b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:04:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEWuCqOz0k0Ki+yIQMQoHQ5EuICf+LneKP0BGroZdOpyzbKgIE9Ij/eflMkCjVuZ2zCjxm7IMEquhzb4wY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8P0CwTPUaxyPv/MsCDhjnY8RBKJOQmum12s1dCNn1cy5LqHlMT
	5a7RxzA9uhRUP6jOoGxxCkNuMNLdTlqpCDFXiE6+1eJgzao8KpFdJ0eQl542agA/9NxFwHLDJW+
	Gyu4OQZdFQ63Z6YVf7nKh9tOct8OS7iI=
X-Received: by 2002:a17:906:f583:b0:c52:1c03:2cdf with SMTP id
 a640c23a62f3a-c521c03327bmr818369266b.34.1796245451400; Wed, 02 Dec 2026
 13:04:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201171413.2289887-1-yosry@kernel.org> <20261201171413.2289887-3-yosry@kernel.org>
 <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal> <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
 <aw9w9k2viyG573Km@seanjc-mac.roam.internal> <73acc0fd-a6e1-4ff4-9c0b-65bb3c757e63@linux.intel.com>
 <CAO9r8zOTTTYBLWsn_GzQNd0DtZRMm-EiZ4FTMoossuzce7Oe8A@mail.gmail.com>
 <0f15903d-8354-496e-8d03-3ea3e15e38df@linux.intel.com> <CAO9r8zNZ4fQA9bkTXFwjo4QD1KO5QeVCqU1irTjCYRttg2nb7Q@mail.gmail.com>
 <a46e2a28-74ef-4cde-bbd9-24b35e328d07@linux.intel.com>
In-Reply-To: <a46e2a28-74ef-4cde-bbd9-24b35e328d07@linux.intel.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 2 Dec 2026 13:04:00 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMnKaxY3LMfC6J13HBRFOvyf6p8t-yuC6j6K=sV+vc9tw@mail.gmail.com>
X-Gm-Features: Aa3M54pbCyISGVcs8WvM9SMwgv6JTrcGfoYgz-7aMmdjuGuJTuibiEvdU9tl_08
Message-ID: <CAO9r8zMnKaxY3LMfC6J13HBRFOvyf6p8t-yuC6j6K=sV+vc9tw@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Sean Christopherson <seanjc@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Mingwei Zhang <mizhang@google.com>, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> >> IMO, making active_events really track active events could be the simplest
> >> and straightforward way to fix this issue.
> > Taking a closer look, I don't think this is viable:
> > - active_events is global, not per-CPU.
>
> Yes, but we can extend the active_events to per-cpu, PMI is per-cpu, right?

Maybe? I didn't take a closer look to check how straightforward it might be.

> > - If active_events tracks currently scheduled events (which is what we
> > need here AFAICT), bailing in the NMI handler can miss a PMI if a PMI
> > was in-flight or delayed when the event is scheduled out.
>
> Generally the GLOBAL_CTRL is cleared in the entire schedule_in or
> schedule_out process until the scheduling finishes, this would prevent the
> PMI is triggered again in the event scheduling in theory.

Hmm yeah if we always disable the PMU first (and account for NMI delays).

> > - active_events is not necessarily 0 while the guest mediated PMU
> > context is loaded. Other PMUs like Intel PT/BTS could have active
> > events AFAICT.
>
> Yes, Intel PT is an issue. The simplest way to fix the issue is to disallow
> PT and mediated vPMU to work in coexistence.

That was also a sticking point in the dynamic PMU context switching
RFC, Intel PT and BTS use the same PMI vector but are not mediated (so
are not scheduled out).

I think changing the semantics of active_events or adding mutual
exclusion between Intel PT/BTS and the mediated vPMU is a larger lift
that can be explored separately.

> An alternative way is to move perf_load_guest_lvtpc() into
> perf_load_guest_context(), call perf_load_guest_context() between the
> disabling perf contexts and enabling perf contexts. Actually it goes back
> our previous implementation.

I think this works as an alternative to this patch, although it still
doesn't guarantee PERF_GLOBAL_CTRL being 0 when LVTPC is switched
AFAICT. I think perf_ctx_disable() may not clear PERF_GLOBAL_CTRL if
there are no core PMU events being scheduled out. Also,
perf_ctx_enable() will re-enable PERF_GLOBAL_CTRL before returning
anyway, so KVM still needs to clear it afterwards. So it doesn't buy
us much compared to this patch, does it?

Additionally, we'd need to restore the arch hook which I think Peter
didn't like in previous implementations:
https://lore.kernel.org/all/20250815113951.GC4067720@noisy.programming.kicks-ass.net/

> I'm fine with either way.

I think out of all the options I prefer this patch because it's a much
smaller change and is more stable-friendly. I am also fine with moving
perf_load_guest_lvtpc() into perf_load_guest_context() if others are
okay with it.
