Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838922;
	b=CJq3nyuzwPm6hGTN+aV1QFAvkJ23Isa13X3Cbn5dfbchaicy5uJ2D0y29MR1kuS1NXkg
	 iZeUsj1Am0Q3ZQk/u7ev+QCIAeJa5VG+cJOtynlWylW4oKpMt9YYLs9Uy2+d1TnGpjAka
	 YHSlVFu/pO1RZJQxRxcvO8bcLvQi2RPQkPQ/tu2veMR8gK0p1mhmPnlZhxAHFJXMf2vYI
	 lTB21+wG8zIK1nOtYNUn7iY3G6oxDDkiM3m9CbJf3cTeRP8cnFamA4FRN5HQzKZWo0Eri
	 7ubrF600jq2k5VHZ3F8grMmjhGc6NUhMU2d6MYVB5OjUh183ZUZZI5AvkPIF9zb8H+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o6GDB43ebotyI3ASIsewM8AbhA7/qYMrfAfE31jmBJ8=;
	b=0/pJiZDo5CqH0cjnZWkZO+r8Zzq99oLBOKFsBnVJ6shHabtvQAPkTCP4/s0I84/jOrFp
	 vgK3xYQqAHSsylBQyWn0ZcrZUrvCzgFlZbbAEuDo2cLz/RId0jjIQnHaFKiuzVe23Movw
	 MmmlshdhtjX9Wz13O/cDrhFaGYMuDOE+IfieWW+95vkWY72wtXrrtR95bq2SMxgyM+Bgf
	 o7OZ6WfE8050l8HlxejLAbpT7Lx/qZ7lrv0b0qx8yPa0re2XtwyqwrSze1cPiVFlMMMmD
	 mvgSL8gc3mS11VMMgXkDLJN+4TTBDkFHCd47kNv88yM+lq5Dr77ruhrH7hrGZnRkGCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tEw6tQmj;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5730C606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5730C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tEw6tQmj
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso500474a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838921; x=1797443721; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o6GDB43ebotyI3ASIsewM8AbhA7/qYMrfAfE31jmBJ8=;
        b=tEw6tQmjd78hbCnwn9T7KzvNdDb0xrCW4dioaG5dk86Dg6Kg8jcycKtPM7ix6rFFSO
         85gc2sbpxQsMqscOxeu+7s8iK7TanYzmKDweQS+XfgSV0cIfqfje7/Jl9MPzdP7HwETe
         NQySwlDyvQVrZBg+73zu97syurIMlOklj9jZXVFEDJrE4SOQ4sUh8Ku3mP+dpkneQPo0
         J2CGzh+UDW+7DkWbBjCcY06I4u/qh46Ny8KLAeoJoF8B4WQI9VFMvxfoLuntuEWWyEQw
         MEHHSk+kfpjt85EUefuLwzifeFbQSzJJwPjikFjlwJTvfj691GqGj+4NTao6AG0ne8Wj
         /X7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838921; x=1797443721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o6GDB43ebotyI3ASIsewM8AbhA7/qYMrfAfE31jmBJ8=;
        b=i7CFZtic8OEBtBcaXvKoJiVOX++qZH3QIZGs8fRjuJx0pAea1ugU6YWnJFGGAWlTCH
         ot/JaIIUO8rOgTXxvurzpEnircyZnc0r4fUu4FqxkiIlpCAyUXaREJ4ByrycE+avoV9q
         9WRAR8Fd3akhHoIgDhRBQeyONVEFGysMwzozXdPiwHAchoCJtc8El/x9UBbBYV6wx2Ox
         fnCof5UFC5leXpWvWuSoEUMCeiKN3ey0Z7gbd1eqW4un3zK0bZ7LxvIVN3nsiMjUPDwb
         w31IMOFufry3olU7akJhSBV9s+Tl/8/dOoo2bsXkgEendY6UNPA+AmTZAnwQFXir+2Za
         Rg/Q==
X-Forwarded-Encrypted: i=1; AL+hErGqS4WStubMZs2qS5fo3DTpIIVCKbf+gWtTj+8tt+wTH5WGSBavXbfXAyEYt8jz/KvzAS2s6vfff3Own/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWi9/XVpR7dZfBjkvydSwVtP4wdtmQtxiDWRyFtJsO2Ypl/YPr
	tGP/OrATRIpOZfVV6OoyFHqWKD++PHzYzSYHV8OSfgclEu4iit7ewwPK
X-Gm-Gg: AZFdTZcUULVV8EAkP2FKSopVNpIHT4EJxGMLinOGEM9lX1oL75HUTZn2X+dZwnv3dPC
	ZAlcBlbTbm8fS1SA8L+H1pNQB57nlLqpIMQzdTF2eBLY4/JBnZLUsG97tx7WSifNUMof6gXb5ik
	4oOjvROVBkMRbtOeQyMfKWS7VmlPslb5UPEzmtN+8rw6UmMSi9Sa4k0YZmadBOIKIoLK0RPVcXW
	6gZ4o25qGFJYcN7aIXHPl9PSG84XukN8czmY5gXc14g9MZ689n2EBa1gt6oPnAIVytvemr3Huex
	R2Q43BRHz04bz3WOzipasOws/OIA1Pq5/NzOdfevJp6eblRiXpO0AjOCHYis/SAjbx87aSdv2UG
	A/UbgUgXbu9yj7ttGJ8AI5Hj3Ct7lORfpuzUeAMYVOFpdZEVXVuRhyBafdyfJxxcwEr+t6ebyAY
	MkSBvZLj4KO6xHeI+B/hlmXRRpyJGPMRH0BRbSIoq3R9a7cIBrnBHqlaPzScHEmsZ6c5vj1NVpw
	4pN6NNkC42NK9QrT5U1yBpJxaHfVfgUL2UMEjb9c7o5ILObd2Te0m3DI6VlhoJgXL4URrwOc3Yz
	U0gdf70ENtlqe0ND9EBzb4znUNI7j7I=
X-Received: by 2002:a17:90b:55c7:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b86f6dacf7mr3483362a91.27.1796838920601;
        Wed, 09 Dec 2026 09:55:20 -0800 (PST)
Received: from google.com ([118.150.148.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d1e1eabsm269255a91.4.2026.12.09.09.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:55:20 -0800 (PST)
Date: Thu, 10 Dec 2026 01:55:15 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: schmitzmic@gmail.com, geert@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH][SLOP] m68k: Fetch all six syscall arguments in
 syscall_get_arguments()
Message-ID: <axmWA0i-STPd8PYJ@google.com>
References: <20261209094848.3559699-1-daniel@0x0f.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209094848.3559699-1-daniel@0x0f.com>

Hi Daniel,

On Wed, Dec 09, 2026 at 06:48:48PM +0900, Daniel Palmer wrote:
> syscall_get_arguments() is meant to return the six arguments of the
> system call, the first in args[0].  The m68k version puts the syscall
> number (orig_d0) in args[0] and the first five arguments in args[1..5],
> so a seccomp filter sees every argument one slot late and never sees the
> sixth: a filter checking seccomp_data.args[0] gets the syscall number.
> 
> This turned up while testing the m68k BPF JIT: a seccomp filter
> matching kill()'s pid in seccomp_data.args[0] never matched, and the
> pid was in args[1].  A filter that requires all six arguments to hold
> known values fails without this change and passes with it on an
> MVME147 (68030), an A4000 (68060) and QEMU's virt machine.
> 
> The arguments are in d1-d5 and a0, which follow each other in pt_regs,
> so copy all six. syscall_set_arguments() has the same layout in
> reverse; nothing calls it on m68k yet (PTRACE_SET_SYSCALL_INFO needs
> HAVE_ARCH_TRACEHOOK), but fix it to match.
> 
> Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>
> ---
> 
> ** The commit message and patch are 100% LLM generated **
> 
> My setup was testing Kuan-Wei's m68k BPF JIT on all of the
> m68k machines it has access to and found this.
> 
> I sort of understand what its saying but then I'm not sure
> how it was working up until now?
> 
> Kuan-Wei & Michael, does this make any sense to you?

Yes, this makes sense. Thanks for the testing.

I grepped for syscall_get_arguments() and found that all the other
callers depend on HAVE_ARCH_TRACEHOOK, HAVE_ARCH_AUDITSYSCALL, or
HAVE_SYSCALL_TRACEPOINTS, none of which are enabled on m68k. So seccomp
is the only user on m68k, and even if someone uses seccomp, they
probably only filter by syscall number rather than syscall arguments.

> 
> Thanks!
> 
> Daniel
> 
>  arch/m68k/include/asm/syscall.h | 11 +++--------
>  1 file changed, 3 insertions(+), 8 deletions(-)
> 
> diff --git a/arch/m68k/include/asm/syscall.h b/arch/m68k/include/asm/syscall.h
> index bf84b160c2eb..ca184c76ef32 100644
> --- a/arch/m68k/include/asm/syscall.h
> +++ b/arch/m68k/include/asm/syscall.h
> @@ -52,20 +52,15 @@ static inline void syscall_get_arguments(struct task_struct *task,
>  					 struct pt_regs *regs,
>  					 unsigned long *args)
>  {
> -	args[0] = regs->orig_d0;
> -	args++;
> -
> -	memcpy(args, &regs->d1, 5 * sizeof(args[0]));
> +	/* d1-d5 and a0, which follow each other in pt_regs */
> +	memcpy(args, &regs->d1, 6 * sizeof(args[0]));

One small suggestion: it might be cleaner to assign the six fields
directly instead of using memcpy() across struct members, to avoid
potential FORTIFY_SOURCE warnings like riscv hit in commit
1413708f990c [1]:

	args[0] = regs->d1;
	args[1] = regs->d2;
	args[2] = regs->d3;
	args[3] = regs->d4;
	args[4] = regs->d5;
	args[5] = regs->a0;

[1]: https://git.kernel.org/torvalds/c/1413708f990c

Regards,
Kuan-Wei

>  }
>  
>  static inline void syscall_set_arguments(struct task_struct *task,
>  					 struct pt_regs *regs,
>  					 unsigned long *args)
>  {
> -	regs->orig_d0 = args[0];
> -	args++;
> -
> -	memcpy(&regs->d1, args, 5 * sizeof(args[0]));
> +	memcpy(&regs->d1, args, 6 * sizeof(args[0]));
>  }
>  
>  static inline int syscall_get_arch(struct task_struct *task)
> -- 
> 2.55.0
> 
