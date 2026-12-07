Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671276;
	b=k//UsNDjGlBMUtWshPKp0rs2qAHW1DZYhiUqEFpEh0rSQcwEF3eZMu7qHo5g60DLK1xx
	 wIcORksSg578ZVCNvJOANkKFe3ejcWCwcAJbtDdYuwJ+QCWiygsQSFEa1KPhiCBJlXkBe
	 UYyca2ph6Fy7iUA63gVgOIDRkQaMTb2KWe0ugQcfk1HIw7MO6ARhfwHrDF3z+4Ky2mdE/
	 8ozC1CJ8lfDPI05Yyv0N41qufWOydcwlJ3PNrTL+Bv7boxNY1b076GBKe9ArkfFdB2eKi
	 8MZWxXAYtanc+hiPD4l6us+2cDJZsmriZ7+nCHTzjxLOc4apU+YzKowUjDEtqMTsB4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=cYPFOauAYw6p4KPsn8hCM63FaHhtUgeFxiDAuxP328GksPF3YeQTkhu+dD+JS30of7va
	 hzDxvznEw+g+DToj3fM5gQG9srBs5xHGcOEmxmuyDsYxPokuvUnReA+/Wyva4OIkq6GqZ
	 qOY187Lx+PwQo0gHB2MWoNpirdxB82xvaPyU1R6okrFjrEc1eUn2/lBiwFx5/MXoBtY0I
	 eug/3aLJlqTigpSiSaR7jPXCxVNfYhZfo/cClhTnKpn3k/nrgnE9fVChF3tLP5WjXMezS
	 5uTUfmxz0KJECYJc6bwfHfhabgVHJ1Pdzhe92QqtRLI+OqTWStCk2rwfwdNp6cS4yMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9581D606A33A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9581D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55be673e029so38011cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=AlaZ6Iky/u+jA9qsy+SdTxH2H+7shZq0GQryp5Uzbqo02yqVLOQJqmQVl6KWpoCKjK
         nCNEWdh0qj30vLf4sCnMolJsF/e4z1CYFdHQSVN3xwULc/ghg/gn8MIBRovrOgMSXV21
         EizMQmmjwoeCf7st98G4Hub90L0/yxkE28EDF9rnUMut/1q0snwD3YdB8pIQ4Fznr8J4
         E2Ikx4Vpw2tfT521ajM4ltt7SPBrJlZt3r8Qlv+ms7bXTZdeIK+bvEqsih3+PzR4P3UQ
         p7Hs0Y3kFAb13e7xzs1N9F9qdYcP3WDl1tEsqdul3wWcnnfcmNHpukBz2D8o2xNcxAvl
         quyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=QpOHcNTWnBDevVIPPyhWRg4b84tcamnjOe3OlypiP0Y=;
        b=UlPm0h8Cp1HOJw/olYHITaCMToYFNiDe254ywVcZOhCIw4bzc0O+dzsk2qEQMlmy4I
         0MMGysTf/lySpBM9lHwu1R45mRAUvt5ubLk1BDpbBUEvwglfmo+6UqpxaZtzLFoLiJqZ
         C4qbmpumh+iKjTaKm1rUxapnKn4fes0r+gHrnwezOAfJMQTc20dWe6Wk/lup3lDlMHOe
         1rTLb6FpB1MMYMgtPXmWG++/o5ZLNStfbFU1StWuua0cPvfKIw9ZWr3YvkCGRhnclKOr
         KSVmKWI6O/x1XlLJ6dFQZPWAZ2JflL3VSaYaoIoiUWW3rvJg90fUiTTmFuKPgim2fYe+
         HS0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=g7AO7KIdgg9r7wnhEDcZZ1UBct4LNP7hKH8l5ek0XM9/TbE5htbcrRLy/I5P+2yAlL
         pXQi6+zfux2m7y9WZz1SVejMUVZqvaF+anP4taqrjXI3d0oWjCh8p7zolH3/1Ji1axyx
         LrKE419tAKs+T8aQccg435cUwQoSTXwwJ4+Y+7nD2a8ScBMJyUTi9wM7x4TH7gwfJDEm
         0wQVPRpi4oZPfVLrZQo1N3G8wnjyixzsQjNuRr3uEc87AsihBu8LTfi1rDO2NDJ3vQX8
         HGk7cYb7CiMYIpDPjrwl+r+Y+tmjLjZ/I3/d/ThnfT0F1hLTN3thtJO2nCWbRgjcO2li
         Hfgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=XsT6GhmzDKt9a4i2eL+q2pbLyYj/e4/BennfmOtPOSfqbgJzZ777CJQgYMYl97xy7D
         brM7w/4XjeulMfHmeveKLY32fFfekUV2mA3Bg39zL7QjC26uoYiFMZ3P1QoNsd9BLdfD
         MDbCyw1fFY0T8b+1NDuhr2HWub7cj4OzrDsC7J+GXYLQPf9sVugZg4UtHnu1vJhNVyl7
         vFtQ3SCiPmuHc5z3qaLsp+JzIjXy1a6LRat3M/Rt8zVzAXcKAPeb0LJaFFaoALePJ6+O
         GJWxgCtL+I+FoFM0KcAgEIhq6eyds5+xpu5QCjOQKv3xLFDMUsH0MX5umXlLgOfqzNaD
         199w==
X-Gm-Message-State: APuU4Z+8+TkhAY9A2VXntk8bQTqDVE57+ocrfY7V3frAzVKocrrx0Vh4
	eMGgRG7zj6SOA+FrjiS6AE4IgDDgMHmb/PxhdYNffEBen+aqj0nuIAuXU9iNIA9Bn3dGR99LS3M
	TgynVxHBD8T+d5z81lPVhqD57Xn08TUhMVyrXtJeu
X-Gm-Gg: AZFdTZdA5IsFwOL4FRY5rrYbdiSXHShoCVXk04Lxk4qaoszCSX+JOIDbsk06IjdO4Lj
	NA1nJGVEgAvfc6W3Jz32JedoPSnANiaQL2ztX73NNCijZZx91DSEScg5k6exwhdjVXo5c5NK5DX
	ltxT4q73GTeRTbbEmJLdm8BzAKJeS2sbz02SHGlYiG2Qwfkx3OxFbEehJDW4/y/T8albNOcvePo
	bdwK2YYmCD8fPsJM3qWNr8zeBDfP9ubI18lQYirlmmXhos4yi1RgNH0SC7nQurN4/xXW18MvBaA
	a6s48ZqQSAMuh4vXzUXceRTKy9Q/k+PfrqwdTE8osaFb5avWjnJ9s8thLfsQVruzLHILeij+qVo
	ZK2dCC69pWlVWiZcaKt1B63BdYwoBURjjnv+Yvnt+H0ip1QIe3VcmRX/YdeLpD8UiaOI=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian
