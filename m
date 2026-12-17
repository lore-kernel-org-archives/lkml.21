Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548840;
	b=BY3cisHwrHjhzB944fTfJeJj0drBl6chUZY5Tb73ItQr2dxX+VrpksFuFXVUdogEwNoq
	 rdgJsFVOwABWvTNrNfTlmN/yEVUMi879lmD+DOvk7mFfUJHbMaX8VsuKptMou+FcJp1xm
	 3PTWTDJ2+HtKu3PW6k9agXhL5AK/xpaJsdxav1izbQYFfbBMNmOsFoS+SOeAEMqumDo+7
	 HkvieS5WJXOaDTDS/OmclrhOfzXnbJerY9g38PUyY7syXGsrvDL+N6wIESNSQ62fYEFnf
	 bdDoLZxMyvnfWheENiGqJdy6piGQncSNWe2fAMUftsmLAZZEPZHG+5JdxU1DT9y93gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
	b=wnIK9LrSNNJe7IzVCvVU7LeSmjJyRV8+NZzFdZ95mxpWf0xKKjSJYea2cp1JD9MhDMR2
	 GpevAax443W3vryYpRq/uaZbCSR/p7SOmeLkrVdeME939J0/+6GCG1rALqrqCkACjTJje
	 m65VYAcEZUGt6FCclgiEvXAC6zs7L7/JTbM3Xifv8yso1oJYnL3Ga1fU8GtytyNk7/cbT
	 jUoe6RzMVDisbT78cM8LUeLdkNXrTYzp/awymC6BWjM56HsmgryEStkpUHls1xV9gPDHx
	 Fn7L2am/EGkHR4/djzbue47R5zhgUEvX8dkxDxcUrPEdISWdsYMj+QphCRHJeNhOxAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="gvv/cfsK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BF8606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18BF8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gvv/cfsK
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5605ae666fcso96361cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:07:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548839; cv=none;
        d=google.com; s=arc-20260327;
        b=EKGkIugTlMIeh8p3b0d0DTj6js+2ww6FIclVr4CTeKF99R0Ymqeda6O1QYIlAPeOph
         YrAgkHukxinYPE6pVNBANGdFKQag8PZYnn/u4qZmtjhb9f9H0+hhOkAxTJGcW9olGYIn
         SntfrkBXi6J4X607WutlYYfxVm759Kqf6XeeyamleOqf67PGkHeB7fBnnWTBeTPQ5M0i
         spBMY7ncrvNhPx/x5PjGu6z4XHBYu8GZoOc4F814RfCYd6S7h05MlWn5AB/tYN8e31oh
         EBeotk6EECmOxakd7dNde09fC9NYSUcFo5B0TexlBMGB09ClcedFCBduRmppxtlTxv/O
         o/fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
        fh=oE0CxX38I9m/96o5+wqQgtcBd3U6AVLdzsbtlwaf4hQ=;
        b=YNrmBPWDh2P6CbcMtt4eZWEya3MpX40EslJYWY22hHiTDyPVsvRyk0wYmZYbN2WMFb
         XSPOsxCzntJsuwnfFFki1CNrele+FUODcgwNtn/JlJYrgY5rkpPDCdC9VKegpU6n5h0g
         Ha44pwvRW6aQoJu0s5Z8zXOo3F3vQa6JXotcnTa/cHTdW//iiQEmWi2847dS7hVeMHY+
         ETGLE8prpn2DCc+Ax3bg1PDasY6+u4m9vPfy5T1IUSFdXFdHa0ZIgaFG20skfP6t0p9I
         8yccNUJP2EEnQD0lNJx3koFLV1FjWbRQkN+JTXDJzsH/u5AM9Sqd87ObL0FJwqBCB0Jk
         W3Gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548839; x=1798153639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
        b=gvv/cfsKW8xdmh5CEqos8sLehFoQuPZ71RWym0pxZgIvO8ws3h0Q+BTZ9esFfPv2EM
         spPyE/PgUxAOud7TsTddiDbCYtTwWPoROdENE8tlZwoiWUvntCiZw1aonXI8WReTHrt+
         jU+5hxU6znS26E6W95SUs/klmYFQAOyQ0AvitoB55Xy8UX3/LkvTEZ3QehRYD0c70jDR
         se7pEH1SSKkvia6IbU5QcDx6hPKrjfRbYdU1IDkfBrMCqnO5MuwK0nrxB9X/g1+DY3KB
         EXmUYYCaRDGtsdtQaagAiqA9MkmopcSBP2aUXnuBgFLrpHz35obvLOwLkKqik0BjEm7Z
         hsxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548839; x=1798153639;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
        b=bhn2yUJSF8mVQNBK8/4jVq4/vQsJB83sLQ6CSLh3ojK+aLp9uVyQNW0YI4xfoMEpPm
         GhN83Hd5elLGQz8iCvISfCUvJW8ta3dM2opMTWItJmJZf8ZbBYR18ESsfZ/kqw/RfSnQ
         qpi+ufhXoskBvTY2TyVRPZcyFj+NmoXfH29Mru4Ivv5cMG4w2Zqeafap3FFvOTaog97R
         6NaeZJDxA0MIm24cPEqCdZTiQMUxX/1FHm8wCn1IkrgzNOhpPBG0v/WVU2J1NXGQqdpk
         aFYb+KobuBdGlM+wntkpC6RuTqcIZ4Vem5BCq+iEMJVCBNo9kxwYW4jGMaXgDdAJPN6/
         OiTQ==
X-Forwarded-Encrypted: i=1; AL+hErGqvh1e1eUfVDA7K3GAF1jFuXWw/Ha7YekQAph8Wi1NwYLZJPsrGQyGmGiTi89Ac9ioVQ5tslVmja7/6wo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPdu1cR7UTjGojKhCcepMwcO8t/tOlZmFwH6FMqXwfG19JdWTB
	QfEYWKLuHx8YeUXByt2nrhl/7Njj2fzK1egwuYV/TJFHuC7PDx5qZCT3f81I9kH+ybx0esGQ60l
	YCQOB9EYwu4FhvvXfcGk8PjP8mE4er8dwstNkmaH8
X-Gm-Gg: AZFdTZcRLmDrhkBu1kLrQ9Z/uHDdVVWpt6qPxbIbjCpf6rTZOIgN9ng4Lqay3B0g/Q2
	MhMKY0BoOjKo64Iv31d3JMyGu+3McxdUtQPWfQAeX4VsU9NsCr1baGBZCOZP2QJzx0QnwwjXnSp
	s7pv+WedsKIeyUInhECLmDiQDQbCXDs71LQMSE//scJZC/yuydiuu6USl9XOsrCsGi3UctNa4Fs
	xvEcQoB+iPo3o6h+xrVJGSpK2DgDoA83P0WEbmJw56isaN5pmuIoX6NHcEizZEVkCjm2oLs/CVa
	VYyqfBrOpY2ZdtuE4V0S2GvpBxOpOsP8zsskNpzAnkmmkT1NUYnL7zP7e4BZWjYYA9kfmqAu0eL
	x4xdkk/n8Wry2wgRvXBD6IHZrYfisiU+Cwqh6/ZtPUJPsNxiBJfiFBXusehtDokh6Kvwj3PfyrH
	2Cfm9rQ1PTUJTv
X-Received: by 2002:a05:622a:8412:20b0:532:eff8:3491 with SMTP id
 d75a77b69052e-5605c33329amr3480571cf.14.1797548838310; Thu, 17 Dec 2026
 15:07:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 15:07:06 -0800
X-Gm-Features: Aa3M54roji017RTykC5_gWwkMaVdgQl1i_pr0SU4f9G0b8TQ7JMBesF8tlmGX2o
Message-ID: <CAP-5=fUqyfM97Y4peZLE6kUQiHjTwRG+UKaw6cjhsdsnnB6E1g@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: jremus@linux.ibm.com
Cc: dylanbhatch@google.com, Steven Rostedt <rostedt@goodmis.org>, 
	Linux Trace Kernel <linux-trace-kernel@vger.kernel.org>, linux-s390@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:46=E2=80=AFPM Ian Rogers <irogers@google.com> wro=
te:
>
> Overview
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> This RFC v6 series introduces Minimal DWARF Call Frame Information (CFI)
> user-space stack unwinding (UNWIND_USER_TYPE_CFI) in the Linux kernel for
> deferred user callchains (unwind_user / PERF_RECORD_CALLCHAIN_DEFERRED)
> across x86 (64-bit and 32-bit IA-32 compat), ARM64 (AArch64 and AArch32
> compat), RISC-V (RV64 and RV32 compat), and s390 (64-bit s390x).

Hi Jens,

(Trimming the Cc list to keep inbox noise down.)

Sashiko finished reviewing v6 [1] with 0 Critical / 0 High findings. On
the patches I wrote there are a few small Low items I can fold into a
future revision (handling -EINTR in unwind_user_next(), adding
array_index_nospec() on the s390 FPR path in patch 12, and x32/i386
timespec/syscall portability in the selftest in patch 13).

It also raised 4 questions on your patches 4 and 11 that I'd appreciate
your input on before touching them, especially on the s390 specifics:

1. Patch 4 (unwind_user_next_common() SP monotonicity check):

   In kernel/unwind/user.c:

       if (!signal && (state->ra_valid ? sp < state->sp : sp <=3D state->sp=
))
           return -EINVAL;

   On architectures without a link register (e.g. x86),
   unwind_user_init_regs() sets state->regs_valid =3D true while leaving
   state->ra_valid =3D false. If a topmost frame has not changed SP
   (sp =3D=3D state->sp) and recovers RA from a register via
   UNWIND_USER_REG_REGISTER (for example an epilogue that popped the
   return address into a scratch register with CFA =3D SP + 0), this check
   rejects the frame with -EINVAL.

   Since unwind_user_next_common() clears both state->ra_valid and
   state->regs_valid after one step, should we allow sp =3D=3D state->sp
   when state->regs_valid is set (or specifically when state->regs_valid
   && frame->ra_rule =3D=3D UNWIND_USER_REG_REGISTER), or is there a reason
   to keep strict sp > state->sp whenever !state->ra_valid?

2. Patch 11 (per-frame get_user() on user .text in unwind_user_sigreturn())=
:

   unwind_user_next() calls unwind_user_sigreturn() before CFI on every
   frame, so on s390 every aligned normal frame executes
   get_user(insn, (unsigned short __user *)state->ip) to check for
   svc __NR_sigreturn / svc __NR_rt_sigreturn.

   In setup_frame() / setup_rt_frame(), the kernel installs
   VDSO_SYMBOL(current, sigreturn) or VDSO_SYMBOL(current, rt_sigreturn)
   unless SA_RESTORER is set. How common are custom SA_RESTORER stubs on
   s390 in practice, and do they typically carry .eh_frame FDEs? Could
   unwind_user_sigreturn() match state->ip against the two VDSO_SYMBOL
   addresses first (avoiding get_user() on every normal frame), and
   defer svc opcode probing for non-vDSO SA_RESTORER stubs to only when
   CFI lookup fails?

3. Patch 11 (raw svc opcode matching before CFI after noreturn calls):

   Related to (2): because unwind_user_sigreturn() inspects the 2 bytes
   at state->ip before CFI runs, for a non-topmost frame ending in a
   noreturn call (such as abort()), state->ip points immediately past
   the call instruction into whatever follows in .text (an adjacent stub
   or literal pool). If those 2 bytes happen to be 0x0a77 or 0x0aad,
   unwind_user_sigreturn() would misread the normal stack as a signal
   frame (or hit bad_sigframe and terminate the walk via state->done)
   before CFI can unwind state->ip - 1.

   Splitting the vDSO address match (before CFI) from SA_RESTORER opcode
   probing (after CFI miss) would seem to avoid this for any caller with
   an FDE. Does that work on s390, or can non-vDSO SA_RESTORER stubs
   also have empty/unusable FDEs that require running before CFI?

4. Patch 11 (empty vDSO sigreturn FDE at UNWIND_USER_MAX_SIGNALS):

   In arch/s390/kernel/vdso/vdso_user_wrapper.S, vdso_syscall wraps
   __kernel_sigreturn and __kernel_rt_sigreturn with CFI_STARTPROC /
   CFI_ENDPROC without .cfi_signal_frame. When state->nr_signals
   reaches UNWIND_USER_MAX_SIGNALS, unwind_user_next() skips
   unwind_user_sigreturn() and falls through to unwind_user_next_cfi().
   If the context is at __kernel_sigreturn or __kernel_rt_sigreturn with
   state->ra_valid set, the empty vDSO FDE has row.signal =3D=3D false, so
   unwind_user_next_common() bypasses the UNWIND_USER_MAX_SIGNALS check,
   accepts sp =3D=3D state->sp, and steps using state->ra instead of
   stopping.

   Would annotating __kernel_sigreturn / __kernel_rt_sigreturn with
   .cfi_signal_frame in vdso_user_wrapper.S be safe for existing s390
   userspace unwinders (libgcc / gdb), or would you prefer handling the
   UNWIND_USER_MAX_SIGNALS limit inside unwind_user_sigreturn() (setting
   state->done =3D true when it matches a sigreturn trampoline at the
   limit)?

No rush on this given the holidays =E2=80=94 just wanted to capture these
clearly on the thread while they're fresh.

Thanks,
Ian

[1] https://sashiko.dev/#/patchset/20261217054630.1711222-1-irogers@google.=
com
