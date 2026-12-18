Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602400;
	b=YsP8ux/IN9i0UTvQL4na/pHea3nTi8GAPqQpmfnJeC6ILoR2VeALYeb3tQ834TASl5W/
	 Gab0IIn4NHn4v7okRBr1AmRR7eI5MRR7tZTLrtKHU9WOM3l8wRrz4nG0M6fx0KfIgEA5+
	 Z/73f6zXQc1y/au1GiJ4PEzyG544EqIeTbuf9qSMNkJVws2I//LmRnQhJG0A7DGr/w8Jm
	 AFpSNl0G7wxIgskTJ+wtUPFnAmCQNk4hYptfEnTb1ltCwlFFlqdFXmh8yuvZSwVqvWOJN
	 z+ZuKguv2mB97My3VIrX8cMVvbT/kvweEx19Vot2xRW/bE84+B01Es/DuIhpJWJLj0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZKweFneTP6Pak3qQkeBFwRsRBWmhegxAfiFOigPcvJc=;
	b=fkn1UTpGdAfYOCAXxlqw234aW6lk/yntvwBD/JoLr/5v01OqeQeiw84JkxQkGWz+gkvS
	 btzbwORj7MTcz54W+7nStEFSBay7cj+QZpNbxiDKgL0Rwp9nFDiPn1UAZne0G1xam2MUw
	 PAcXrqVE7oIwYg0gQMAHOZg5BmY20wKQb3WQWqXKp1czSktLqR2cK0968vKu0CuLmOC1x
	 UYnfFjr0AoqJM9yQcXaWt/Yzp3W/asrUjXfujRz7RahuiGi5BPnu3QqcBQPVSItEVzq5b
	 m4PdBfns7begLnXteNmELpJhuYOMjn3VkoCfrcyv8XgP5wtETmTE2AQYQAA1NPoBEgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HL8ZP7x9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145E7606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 145E7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HL8ZP7x9
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2577964c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:59:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602399; cv=none;
        d=google.com; s=arc-20260327;
        b=MLMWX0AkEb0xoN5UqkKfTv+v6HpR6UWWpDQ525wRN3DVtT+zLeLJFR8HGBnpJLDpBe
         Htg2RTHtwAuhlnqxuJoEXnrXohbgIV9BZdfB4n/OqCeN4IMGC1ds9m1anwb3b8MvuaR0
         UBKgP9gGQaFezYPtKC60zzPt3XFNBURX4u/vJD1mFUNfXDeuKtwaWA/kKa4WxpXCmuP3
         /mJVeMLumovrMLsmlUz47trX1LX1WKe2K0LnQfaaES6LMoRxA62k6NUaZx4qvSNfJFfR
         GzzPDchde/W0KEDalJN1vnUjFiXxCn28VhiKyPnMuvQYyQqp4Txsikj+1tM9RWamhnYw
         BpMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZKweFneTP6Pak3qQkeBFwRsRBWmhegxAfiFOigPcvJc=;
        fh=7oP133L4ITo63CjhtBCt+AKuy4Lllpb8OivV+bR6HWc=;
        b=Q5uTzh/vrYwESz17XgTY6G004kMwHfKPWC4cJJ52XWy8cCh6AQAgHdHWkzegcmFzS8
         ktAWvsWsBCrJFnsltdnwR/1z79KBweTnkClwDDG19394QyM4Mnja/sopogW5sVffVNaG
         3YWhqQDixW1SrgRB5cj7MEytINz8IMJdklQoqxX2MHEla9FQt842U1LqYRKnfr5CrLcV
         OGLwO0T/8xHWhHEK/lJA+FYlAXrujCMSoohXQwSMJx/chcvfTWX2ocHA/9RoFHO8gPCc
         RDap1bBWkC5mZdR3lnYFFEV8Gd49rJn1ZL977qXjGT4zosDyCziUsHe6PYTPVAhymX28
         lgpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797602399; x=1798207199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZKweFneTP6Pak3qQkeBFwRsRBWmhegxAfiFOigPcvJc=;
        b=HL8ZP7x9XhmFX/xQRKIN5AlnW7GrGLfYVcRq3l06TB2r4PUxJqcqIZGXBV9pCVGnMo
         dyxT8r022HSQuwUnSMUTG9bDmzuUnLBL2OBc2jyCDEzIuWCvSMX9yFDB4rKLyDy1KvYx
         Uzwvv5fUXE6ox+wu3lKGXTvZCJYWad21BgrWdqXTFPDZPuT8q7kIyI6P97Qz5W1w0VyH
         4ci2Q6VWYPCW3m3HlDXF08huPtVKsedzVIZidSGKdWPhiUp33WsWeI7la/8IK3z2CvBZ
         s2lgG5oO1j1IzCKwBYbvuMn0JpXkLnCy1N5o5fdX6spwVujgVAcJFmoamgoBDIggTnvd
         GC9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602399; x=1798207199;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKweFneTP6Pak3qQkeBFwRsRBWmhegxAfiFOigPcvJc=;
        b=nJQDWptlLPb7/GsHOtuDJIeaItxWqt9TYx7blOymuD9B5Z9xbt8AwV2e5KMkvAQHkp
         qaTx9O7G7AcO7uv3aubzg4+vf6A+Pxb7QexNZz3naXGhNkqHUUKIw0CFsBW9k9JmCCBG
         znESQh4VLt7ddybdKj6p2Wk3Z0IyPrGZWPwRrPaU8GJM0C6Q2K4gLrwPtYIPZIhOi9cU
         sBwMmyTIvhFv2Awp5KoSrVQfN5H2ePVSp2ymXCpJ3XvL/hMZP/tKSEGkL4mLFTIhyULC
         L3YkZnlizxofxursbkg0AQ2GN/i2/YroQ8zp3LZOuqaCCsK/i6Scc/OGW3vrawvpef2G
         oNBg==
X-Forwarded-Encrypted: i=1; AL+hErEM2SeNivj+Bs+uJzdyykJ0N25H01dRauo2evnOBrw4jhjziS4tQFSLR+3xs1Fp6DV9uTC3Ybcxs6QyBes=@vger.kernel.org
X-Gm-Message-State: AB4q+uH++B5ywr2n8HhuCEukSVaNQ9rV72C67ekEzj8YWS7CWQuNoF43
	UQG1tSnKrzbeMebNSKW/Oj5FKyn+eSmBwPRcW+UcL/uYmxgpL2yahTZBelberLwrx++OBy6pniL
	HqReYo6Pcyl/HD9Mm+1P9cbNP8Nh9UeH6aSNyYBqo
X-Gm-Gg: AZFdTZe+CMojBiZOwnz5ZRNBMFQRSije1hydHyNK2GZt6MmD91W2GE7QmQzaCHQiPS2
	BJg0e3Tu804LCb2EpTB/SkzIDqFR1JxMf6rWNDaYXaqqfOPbUZyP3yeAg14dHltv3YJtbeOhm0q
	WL+YQ5gWrsEZYkbWijFNEz5KXNI8j7lBZOy4r8LDMPpbSVFx0tRm9QJp6SVgIOJrL7BWxZPsYzp
	Cl/KRdOTqoB/ubYHRPchBwQxZvpELnPY9H0N3N6BtEzYF32AN3vAQRy2feu+mr3gJUCcrr4GPYw
	RCQ4ClwSIad4AFnYvhcL3ZI7hFNFa98x8dmSkB6MPKv9TAkytZmALuk83gyG1LCDvi5DrjaHrd6
	iOI+s7XON5b3Vhwa6tzgtGPEjdGdyIF11pjqVrZPby9KtzYPKp3bSpCvquMDvddcit5qLveHe0/
	SRthQ36ue2lKFK
X-Received: by 2002:a05:7022:29c:10b0:1b2:42db:8a1d with SMTP id
 a92af1059eb24-1bc09c5014dmr4380278c88.29.1797602398341; Fri, 18 Dec 2026
 05:59:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-1-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:59:21 +0100
X-Gm-Features: Aa3M54p8La6JEEIuPSpe476gDO4GSz2Kg9LbavNN57K5_3VNFeiQHPI3oN_40DU
Message-ID: <CAG_fn=VvPuEEK+QPX85MGnb9rvpYF_zJ4id36nE2n2R+8xGQAA@mail.gmail.com>
Subject: Re: [PATCH v5 0/6] kcov: Keep timer and scheduler noise out of task coverage
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Marco Elver <elver@google.com>, 
	Bradley Morgan <brads@mainlining.org>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 7, 2026 at 2:17=E2=80=AFPM Karl Mehltretter <kmehltretter@gmail=
.com> wrote:
>
> This series reduces the executions syzkaller spends on rechecking
> spurious timer and scheduler coverage. On a Raspberry Pi 400 with
> PREEMPT_RT, triage dropped from 26-34% of all executions to 10%, and
> 20-minute runs ended with a 26-82% larger corpus at equal execution
> counts.
>
> Documentation/dev-tools/kcov.rst says that KCOV aims at stable coverage
> that is a function of syscall inputs, and that it does not collect
> coverage from non-deterministic parts of the kernel such as the
> scheduler. kernel/sched/ is built without KCOV instrumentation, but code
> that it calls is instrumented, for example sched_clock() and the CPU
> capacity helpers. Deferred hrtimer rearm runs instrumented code in task
> context on interrupt return. All of that is recorded for whichever task
> is in the kernel at that moment. Identical syscalls then report
> different coverage, and the fuzzer re-runs programs to tell the spurious
> part from real new coverage.
>
> The code involved also runs on behalf of real syscalls, for example the
> hrtimer and timekeeping ones, so building it without KCOV would lose
> wanted coverage. Add a nestable KCOV_PAUSED bit and a kcov_pause guard
> instead. Take the guard with kcov_pause_scope() in deferred hrtimer
> rearm, __schedule(), try_to_wake_up() and wake_up_new_task(). With
> KCOV=3Dn the pause calls expand to no-ops.
>
> Measurements from v4 on mainline 551c722f4080 (before commits
> feb5c9a2447a ("softirq: Preserve interrupt context on return from
> interrupt") and a9cd14bfb0c1 ("arm64: irq: exclude the softirq stack
> switch from KCOV")), with syzkaller 29fd395f4ab6, every run from an
> empty corpus. Each row summarizes three pairs of runs, except the last,
> which summarizes five. Ranges show the minimum and maximum across pairs.
> Corpus size and coverage (covered PCs) are compared at the execution
> count of the kernel that executed fewer programs. The triage column is
> the relative change in the share of executions spent on triage, for
> example from 13.5% to 6% in the third row.
>
>                             executions corpus    coverage  triage
>   Pi 400 native, RT, 20 min 37-81k     +26..82%  +18..45%  -71..-63%
>   Pi 500+ KVM, RT, 20 min   126-189k   +11..12%  +4..8%    -59..-52%
>   Pi 500+ KVM, RT, 60 min   391-455k   +5..10%   -1..+1%   -58..-53%
>   Pi 500+ KVM, 60 min       339-470k   +0..2%    -3..+4%   -25..-16%
>   x86-64 QEMU, RT, 3 h      6-32k      +40..81%  +15..21%  -71..-59%
>   x86-64 QEMU, 3 h          15-52k     +29..74%  +8..20%   -75..-68%
>
> The gain is largest early in a run and narrows as coverage saturates.
> After one hour on the Pi 500+ with PREEMPT_RT the number of covered PCs
> is within -1% to +1%, the corpus is 5-10% larger and the share of
> executions spent on triage is still roughly halved.
>
> The Pi rows are real hardware. "Native" means that the board fuzzes its
> own kernel, without a hypervisor. arm64 has no deferred hrtimer rearm,
> so the Pi rows measure patches 4-6 only. The x86-64 rows are emulated
> with QEMU TCG and -icount shift=3D0, at HZ=3D100. x86-64 fuzzing has not
> been measured at real speed.
>
> The effect also shows without a fuzzer. Of 1,000 identical fork() calls
> on the Pi 400 with PREEMPT_RT (v4 on 551c722f4080), 218-233 still
> produce new syzkaller signal on the base kernel and 45-53 with this
> series. On the v5 base (d48723711bae) under x86-64 KVM, 10,000 pipe
> wakeup round-trips produce new signal 11-12 times on the base kernel
> (17 with PREEMPT_RT) and 4 times with this series (9 with PREEMPT_RT).
>
> The spurious coverage also breaks KCOV_SELFTEST. On the v5 base
> (d48723711bae) with KCOV_SELFTEST=3Dy on x86-64 and arm64 defconfig, with
> and without PREEMPT_RT, the base kernel failed the selftest in 5/5 boots
> per configuration under QEMU TCG (4/5 on arm64 without PREEMPT_RT) and
> 10/10 under x86-64 KVM. With v5 it passed in 10/10 boots per
> configuration under TCG and 20/20 under KVM.
>
> Known limits:
>  - Without PREEMPT_RT, arm64 showed no clear corpus improvement in the
>    v4 runs above, which predated commits feb5c9a2447a and a9cd14bfb0c1.
>  - RISC-V showed no clear improvement from this series alone, because
>    its trap entry code records into task coverage on every interrupt,
>    and KCOV_SELFTEST still fails there. A prototype fix looks promising.
>    I will post it separately after more testing.
>
> Changes in v5:
>  - Move DEFINE_LOCK_GUARD_0(kcov_pause, ...) inside #ifdef CONFIG_KCOV
>    behind a kcov_pause_scope() macro, and map
>    hrtimer_rearm_deferred_kcov_paused() directly to
>    __hrtimer_rearm_deferred() when CONFIG_KCOV=3Dn, so non-KCOV builds do
>    not emit guard types, constructors or cleanup variables in
>    preprocessed output (Andrew Morton).
>  - Update patch 5's commit message for commit feb5c9a2447a.
>  - Drop the removed Assisted-by tag from the commits (commit
>    1e035297ffda).
>  - Rebase onto current mainline (d48723711bae).

Tested-by: Alexander Potapenko <glider@google.com>
