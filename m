Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545636;
	b=48pvU5w2KOXsH3jyrWGIAywsDq2EygzvsD6Udz5UWzbCnkx4WXeNib4mzpVK7Avy05Gc
	 y8XdrBkAn/ZqrcRdA42afesNSKeD100Obs9S0wSR+5QK2HUYq0pZLPlqyS8Z5KZIb9lic
	 g6f65c1O1jBEnUh+cD9z7iQgJL80T3aX29sXNULkJy/M9dmNOv2Moq2TOIXc1RWtAXO+R
	 4xAZvDnfa1QHGDALf6nByXcTm8uIYYHUaNkDJWF39K90zNlfUdGSWQXvgGm94U1J734l/
	 CMox1R6gLt02JUrJN1B66BrsFKsbgVaKbR1snItNNEcHssThmdpLxmTNQuq4xhQsWiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jgR+3vJohnzrG0Ndc8v0h3Wku8AwG4iZQvveHvHLLUk=;
	b=Rwa011uTdweCcM6Q2WeYZS9sYWgnNTup/dJCHpIHMihoqnyuLRN0H3ehKBWKg1Z4jta2
	 usKGNVkl2E+deju7jUwvfj+FnBWwbErSOBY22RSVIdFBSU4yBUrWhee05G1wezYP6owtI
	 W80YhEV/7uufwypnrMF9IwYudCUK0MdUmOXIn/QjE4AvQeVYexiiTgEv67yQRBEd2F7nE
	 fbLknvCW90NneTO2DjOl6rum7DktR3jn6lj1oG7HbX1r+FXj86JAWQ1tVBQ9dzMq/bxmI
	 TmT/xryLQGApJmpfRUxqaWkxV8VcWDRVTLz7Qyqzuw5Qvn1PpCHP1yNMtDvEzxY4JTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYqS4U7R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E75606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYqS4U7R
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso12269075e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:13:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545634; cv=none;
        d=google.com; s=arc-20260327;
        b=egs5Rs3lR7xWx1lZ/sHAGkSk6ZT9NdQAXkO4g1kUFhjnqaIpk3xbFi1jkyoHcdPcXr
         8Bx7hrvcAdnKH5HGbBePDAPKCN0N3EkyfVVVB+qG+SAFhcYLqF7xguTEoW/A+TfZuiVR
         gkDUNWeFD5McuChQEh12NivD6qlzaubSP4jzmXic8/QAVijeL2u1snBtA1y2Bq6tiI4G
         C3Sboawuw1FNJkCwlOuLzfrd8eJpJo4pZaV7TOs6eMhNDFpW3nTv3P/KxCoDhGUjLtDI
         bSI9IeVci4o787UHBitX0erf7udHfCIYG4+cSiw9IBpzC+eDSsk0EERZr7xZc/SElTwg
         mjsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jgR+3vJohnzrG0Ndc8v0h3Wku8AwG4iZQvveHvHLLUk=;
        fh=5YS7EPS6NgD0ijdS+AIimEeoPZAiET6bTuB5DdyMghE=;
        b=gYZkA6zWDbg/hXpeIqTXRnA5LxMkPELt4RLK/KJ1AtKaXnHsO1Hii6aCI5b4Vmd3RK
         PCpk3NOv4E54HjeDCd+6xKQ47zFeylwSZWadaIsePlOGmQW6dzssjRhzFwIyysXGprJL
         U6E45t/ybZ2kCQc0BAZsYPotvfI4xwdbcSpYwK3otp8jbna0MIys9ICmVER8YbNHfZlZ
         L6LWDuY8SUN+dgmGSL3+JJLDVO0IMKGS07xdXG8EdU6jr3hzaKBIvXh3trF7Klb5pg5g
         a2hHwz3rGJgKpYGXjxqpZE8KntwX5GNumvfu9aZ5ACvLzNp6ZJvwrL5QgLocCKrf1qN3
         71zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797545634; x=1798150434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jgR+3vJohnzrG0Ndc8v0h3Wku8AwG4iZQvveHvHLLUk=;
        b=gYqS4U7RaOybzSlSHMZLdFFvS8puaX62a8e4WMsDa8atbBYSFktqpXGl6XyX6bt3mX
         ew4AOagxnjlsOsO/8hz5f2nTj7GM17c8iexTagV3GLRvXWwRKIb5804y/Fn+bd2dGdXD
         hZFeM2nQK6b2tk0MwdC/iHjZALiawLy+dZmAbXPEZiCrhYzsjog2dDJNudbgsJ02t+cH
         d/laWmKteI34rayF0AHegvQsKUWN2S8iZgU/x27EQrxKXKMsStfaxGgkdA69cp9X8/ZB
         FTdPfCd6W6KOYBbpBBkIPTiqoq9lL9fUFLxRkHucDiD7TZAUeDv+6Pz+nr+3sLBzFnw2
         m2CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545634; x=1798150434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jgR+3vJohnzrG0Ndc8v0h3Wku8AwG4iZQvveHvHLLUk=;
        b=XcSXoKuIjkw3+Th43giqMmyJSUXw1EQEEBQ5U9wqjRreFuk6r52SqKT6oBv7Sv5yjR
         tKd9DQ4SEQ2PiAwm6m8imncYAHnfPfKUkLtztsZLU5d6NLQc0fH0XEXTVFuqP02l5jl8
         D9YxvuVizjN+o94GAK/NNWfzZlSfC2F+7l+g36n3eiYNXiC5yIM2flL8L/En5C5QZHXq
         UM4Z9YiQwE4E5FXiAeZNuaVeL41XAiVtHYac2hs6kCHx23BFFBO0k3iYnDLf2MOuMjDa
         kwLwAK80mZbGqrABBsC4mW8e7PahxaLllXnz1/u9+Jp2xanzFgaEXy4fhY/Zbm0/yLj6
         Gm0w==
X-Forwarded-Encrypted: i=1; AL+hErFFAOdtEfjsQqx3xVE3GF0WCxvc84bR26TKWkj76rLBvL1JErKdgxa9W2EKMNZIsLogzeenI+h9MO5I6N8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXZlcj8jAy3uRA0Yn3YxAjzkRqy55upfDggxWb1sQuv12fqzEW
	AekEy4wjK6Jz+ieagmYLQRtjpcvdmS0rQCf156zCSMwUZTPL0DWzNrN8JEeMiqbMuSBLqH74mkS
	5C2iN4Jx6fJvueE4K05otLlwsC9s1pZ5boKfjE+N6
X-Gm-Gg: AZFdTZc8VgwRKDKf3n7gLVFgTRMWhWwHUhK6DBhBDyoyO1RKKAf16vUlpBvQMQK3GXr
	TjDNBc6ViivlzcBtHwJvOvm65fFwAInB7OgaHHC01P7qDPuvvR6pqWGEseziuvrXI9RZCqN5JO7
	J+CebZQilA3sVN+MqctCxLkjdWufppSvHYzxTaPLo1QNihg3H9JBXYZaID5UVFafFGUfqutlLz9
	3coiCGGJVPjbYUK2KprZHzylYqJL4/LPIguhuaHlZ6RYo94GrdMTzH8DnWQciodF5m4Ns6v3zZq
	CCaU/lh2uPbDGmcEqiPCIA15UGM0MZPHXJ7TXSF8BYUHZ6HYp4fgkyMLsQPSE5QJlIgt4ueJTPW
	PlQlu/w/5r45lLYgL6QVCIOOCk/hXCcB3gRW+1FqEs+OVUim+MZOznDxMndpnZ26Iv6vfDLq0KS
	jicMyHwnEafaWfo1avjZ12B0DRtei6oYCpw8cyghVWa/TmtDou
X-Received: by 2002:a05:600c:4e0e:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bda5f3fea7mr414405e9.9.1797545633591; Thu, 17 Dec 2026
 14:13:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209223459.3959288-1-weihsu@google.com>
In-Reply-To: <20261209223459.3959288-1-weihsu@google.com>
From: Wei-chung Hsu <weihsu@google.com>
Date: Thu, 17 Dec 2026 14:13:41 -0800
X-Gm-Features: Aa3M54rLQcV5jtj-s55sMsSKbfD3b9lbedqJPWfobQo42bbjAXiPyzXSx4JQRgs
Message-ID: <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: ptrace: return -ENOSYS for user-issued syscall(-1)
 when traced
To: Russell King <linux@armlinux.org.uk>, Oleg Nesterov <oleg@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	kees@kernel.org, arnd@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM Wei-chung Hsu <weihsu@google.com> wr=
ote:
>
> In arch/arm/kernel/entry-common.S, __sys_trace treats scno =3D=3D -1 as a
> sentinel indicating that ptrace or seccomp skipped the syscall and jumps
> directly to __sys_trace_return_nosave with regs->ARM_r0 preserved.
>
> When syscall tracing work is active (for example, CONFIG_AUDITSYSCALL=3Dy
> or seccomp) and userspace itself invokes syscall(-1), syscall_trace_enter=
()
> returns -1 without updating regs->ARM_r0. As a result, __sys_trace return=
s
> the untouched first argument register to userspace instead of -ENOSYS,
> causing LTP's syscall02 test to report that syscall(-1) succeeded.
>
> Pre-seed regs->ARM_r0 with -ENOSYS at entry to syscall_trace_enter() when
> syscall_get_nr(current, regs) =3D=3D -1, matching arm64's el0_svc_common(=
) and
> ARM's own syscall_set_nr() convention. Tracers and seccomp filters runnin=
g
> afterwards can still override ARM_r0 if they choose to skip or emulate th=
e
> syscall.
>
> Note: without _TIF_SYSCALL_WORK set, ARM's fast path routes 0xffffffff
> (>=3D __ARM_NR_BASE) to arm_syscall()/bad_syscall(), which raises SIGILL;
> this patch specifically fixes the traced path where syscall(-1) silently
> returned success.
>
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>
> ---
>  arch/arm/kernel/ptrace.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/arch/arm/kernel/ptrace.c b/arch/arm/kernel/ptrace.c
> index ed7a2a87a..1164394c9 100644
> --- a/arch/arm/kernel/ptrace.c
> +++ b/arch/arm/kernel/ptrace.c
> @@ -850,6 +850,16 @@ asmlinkage int syscall_trace_enter(struct pt_regs *r=
egs)
>  {
>         int scno;
>
> +       /*
> +        * __sys_trace treats scno =3D=3D -1 as a request to skip the sys=
call
> +        * and return regs->ARM_r0 directly. If userspace itself issued
> +        * syscall(-1), pre-seed ARM_r0 with -ENOSYS (matching arm64 and
> +        * syscall_set_nr()) so we do not return an untouched argument
> +        * register as success when tracing does not override the return =
value.
> +        */
> +       if (syscall_get_nr(current, regs) =3D=3D -1)
> +               syscall_set_return_value(current, regs, -ENOSYS, 0);
> +
>         if (test_thread_flag(TIF_SYSCALL_TRACE))
>                 report_syscall(regs, PTRACE_SYSCALL_ENTER);
>
> --
> 2.47.0

Hi Russell, Oleg, Kees, Arnd,

Gentle ping on this patch (+Cc Kees and Arnd since they were missed on
the original send):

https://lore.kernel.org/all/20261209223459.3959288-1-weihsu@google.com/

It has been a week with no objections on linux-arm-kernel. Please let
me know if there are any concerns (or if you'd prefer it resubmitted
with the full patch body/Cc: stable@); otherwise I will submit it to
the ARM patch tracker after the holidays.

Thanks,
Wei-chung
