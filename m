Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172393;
	b=H9ehOX19a5xks3+n/LCnBRNNIy1QKdMreGOc1mOsCBrId3bzYJ8lKkGZmQGMXtKQ3Qeo
	 8X6r2iE8hJ4uX3jC3AyX584W/ewbwbfMIDow+kTSOc53xvRAFXbNaoMKDnEeex6IpPXBG
	 lsEaKHxJtBsKzLD5HMMJJ5mjTYs4wTGTNmKhDuRGdVUkrh3DGG34KX2CL9am6sCRO/TVA
	 6xMBKg71QSR276uP+aw5HqveDclX41rYgUlqDHEskSLbIXzyZIOrJIOlommPh0qQEdNln
	 MJh6K7qPgSMxHQQnM1goYex8bpklHQoazVyc47SehZZaM8jlwutIMgHrvo5ioTEJzSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172393;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gvg1TbZeuX/kGq1TvxnJZhMBePRtQcaACraEWbP354o=;
	b=yWERWVFEeiUF8Di9ZPs9P+LmSkrPZ7MHSYqBPt7sNPiThwCgcopUatfs++wLYSzAAhVB
	 sNhhdYmblzmL8ZPvKcIfUQJZcQwUSW42tXRPvdEPJD3frlEOEBYeJEzyxogL2evps9gv4
	 JAnIo7sbDIdr1zQ5MI8xQLBjWDZNpiWFgtkGMjIRYnFMFRe5r08vXrCsuMI2NLphNINXE
	 eZ2vd5dg8JwUHS6WEBS2BDn28aJr0CainHM28jNCaNeYWw5Al7Z7ELRGTAUrCit2W5jEn
	 G6bAlOrW3s5LRUmm7kmFCY5ytkzVbiaDYh4V+5bqQjWyUGFAgYTlwb7u1LS8Te1umOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abREJDIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5ED8606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abREJDIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98D361F0089F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172392;
	bh=Gvg1TbZeuX/kGq1TvxnJZhMBePRtQcaACraEWbP354o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=abREJDIapi/NNfDOEbMBH7722x7OIXur+Ig6CIOU9WYGdafGayznvhTz9pyjmo4Qh
	 m07g6jIYn5QYxbft3Mwo6RKTj9ZnaMvYmmKmVAhf6/OdMtb2NcZ98q/OaohGyO03/7
	 FKCHsTzgwwHzufnAKcAY1JrFhSPxgXLRAB7JZMvrogO8xgF79hE03P5FetPuY68aFG
	 /C4hwz31RhJCxytzCG/icKjOF4iyoO0aP9YHVkutW5vJ2zVCwBoEIlGm3qV5ubkpb4
	 p77LMthTlOo5BHcRMRWOjMVDDIVop4p+KJ8daN+qZffpIlVQKgXmEqmpF1t6WRZpL7
	 4ku9i5ibk6Xvg==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1990426466b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:46:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGCzDSa2b7YAIzlbo/P9ohikgRohAP5UJLAYWL6O9larW2MFKJu+AYNORNSHzJnXNCiIaGQO017Ygit+go=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ybpz4WAWMM1RmOlyXnNgbyipLlF5LJ3BNonngYyLYzVVUKB1T
	2IWPBWG1B8yHx8Sn3737c7VRTW0KaKtkEBpX3zIdz54rvhwEACNI5+CrE8xvxxiy8TYvuFNlzdh
	fzxnzmsWC+Azy1sWpPDMvveewWj8ZMhU=
X-Received: by 2002:a17:907:60c8:b0:c51:de44:dcdf with SMTP id
 a640c23a62f3a-c51de44dddemr1349524366b.43.1796172391538; Tue, 01 Dec 2026
 16:46:31 -0800 (PST)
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
 <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal>
In-Reply-To: <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 16:46:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
X-Gm-Features: Aa3M54qGDxrrKdY7oo4L7Fsgx43wgNDqQwTLD3i-FIhrsJdlQO34eJ68yb0f04M
Message-ID: <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
To: Sean Christopherson <seanjc@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Mingwei Zhang <mizhang@google.com>, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:50=E2=80=AFPM Sean Christopherson <seanjc@google.c=
om> wrote:
>
> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> > When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> > switching to guest LVTPC. Otherwise, the host perf NMI handler may set
> > bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
> > through __intel_pmu_enable_all()).
>
> But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?

If I am reading the code correctly, perf_event_nmi_handler() ->
intel_pmu_handle_irq() -> __intel_pmu_enable_all() will be executed on
an NMI even if it wasn't a perf NMI (__intel_pmu_enable_all() is
called in the done label even if status is clear), but I might be
mistaken.
