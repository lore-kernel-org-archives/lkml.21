Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360514;
	b=WFho2s57PVOxrhEb3ugbvXH5oN0HpNdS5s/2cgm34uoOySSjGLRcqQj7LUWnTLybkQ5L
	 /8G9wSDVlBL/bCqlFyUi7goeT4WShbEBN3SuGKWp2/vWXTeOZaaF4zFiKsaHGeWByA/S5
	 bEB4D+Zz5nK6Zj0I8dvgY7xU+e5rx+m4JHE5s7I1S6xv/lClWJSYw6QtkImhaU5vq7Flf
	 7NeFFOWE21khqz05fVuRFXMAdQ2D5wnsmsn3RXCt6cNDqVINpr7lIkClnNnTGx3hsxMw8
	 oM8DPj3Yv7ltVAisfKWIBhJC8w2iNud8f29c+Wg3RCznc+eU7Ba8OoOlRz/yuHcvLJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360514;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wQ6hiBgmACkM49dSsZXeQe5sSibVHLKFwB/goqltmpI=;
	b=wgP2d8s3WsTUZ4YS7Gln25Qi9c9XUfOjEDG9tJN0vzPh0tyT5do+mSd84oROsSReiFXq
	 rEraq2Jell2z/3VJ5xlaFv0uf7aycmlQMa6GR7sxxOoevxUgO5pZtk6gnrewXEOatOJW2
	 Cd/KCN56VAdVej4W3SE9CzCFRsueBcn/DFX9qdTdHRl5AzM3vOJdiFs03xTAU59scax6H
	 7LDLJKTu6Y+gohlfuK/SMB6hD8KPLMBva41fLN87CwAlMbdvmmib5tooCkuVzh/3x1BTA
	 r6GKaf4BxQ7A5vK8mnVi6IsOESs/JTCQ+/RXzF/z61N9Pg8U9cpRExLMpYlg4lj8ePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc8GQ5rZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59A7606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc8GQ5rZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82B1F1F000CE
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360514;
	bh=wQ6hiBgmACkM49dSsZXeQe5sSibVHLKFwB/goqltmpI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Zc8GQ5rZlgpfNLhVz1QT16PfS9UT91l2rT7KJ1RGbTM6lYTrSC0TpF+P3dVJ95hlO
	 qndfK1vJeBGnA5zjdokSpgknK5HIcnkhyHp0bEEpTtSebx0+mqebSPNp8UbHwKZZ4w
	 fZICqdDKQk1+BOfl22mXPaEiAG5SyJo/l6raG+M3Yc239GDgoIKFvjTzADNUTTtlsK
	 tPREZ/nAeoCTKTPtCCN3Cd0sSZ8lkZwtU56zvHARng3cnNlLzHXgOdec68+PauXviS
	 hSWpmpJ9b5IndFUBtM5dH1crUWQyEQX+otzhvtKJjQm+7if+GIPNqIyTuELy2NrOHi
	 p3YOg0q7HAf7A==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c523a954b36so86889166b.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:01:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEtwmDXLLxWI5HUMov4Zm2uRXJa803TeA1rTVa6+ojbhFb2wpqE5kkPuFxiSaptQi5rzPUtutbuDkk2VMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rpV/BZzjpS4JGvG6iJa75hCK4DoiNlkE2r9wUivlVIaRDnSNt
	O1OSK6wH2KX6qbWxv3NOqoa9rq72L4kn/hgBdSGXVmybvE/rKcjk6bQHU5OiaXJen1Dzwu2N+Bf
	QQ2ycovHfcUVsdxI4d9/nbeyexMWdu/8=
X-Received: by 2002:a17:907:d78b:b0:c52:50e2:2028 with SMTP id
 a640c23a62f3a-c52625662a6mr45112766b.44.1796360513247; Thu, 03 Dec 2026
 21:01:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204035531.10133-1-yangtiezhu@loongson.cn>
In-Reply-To: <20261204035531.10133-1-yangtiezhu@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 4 Dec 2026 13:01:42 +0800
X-Gmail-Original-Message-ID: <CAAhV-H5LV-e7sGQ=efuHpBsRYE+DU2YM8KYN_buEboymw7Z=3Q@mail.gmail.com>
X-Gm-Features: Aa3M54owiK2zUx1cLkmmurr04J1vEa0KRvXNA6iRO6JtAkK7PKhLjwEZL9N_5Eo
Message-ID: <CAAhV-H5LV-e7sGQ=efuHpBsRYE+DU2YM8KYN_buEboymw7Z=3Q@mail.gmail.com>
Subject: Re: [PATCH v1] LoongArch: Only send SIGTRAP for ptrace in do_watch()
To: Tiezhu Yang <yangtiezhu@loongson.cn>
Cc: George Guo <guodongtai@kylinos.cn>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Tiezhu,

On Fri, Dec 4, 2026 at 11:55=E2=80=AFAM Tiezhu Yang <yangtiezhu@loongson.cn=
> wrote:
>
> A previous fix introduced attr.sigtrap checks in breakpoint_handler()
> and watchpoint_handler(). At that time, the aim was to avoid forcing
> SIGTRAP when attr.sigtrap is 0, but this caused do_watch() to force
> SIGTRAP when attr.sigtrap is 1.
>
> Given that the generic perf subsystem already handles attr.sigtrap via
> perf_bp_event() and send_sig_perf(), the extra SIGTRAP in do_watch()
> breaks perf_event semantics, delivering SI_KERNEL instead of TRAP_PERF,
> causing BPF selftests "perf_skip" to fail.
>
> Fix this by removing the redundant attr.sigtrap checks, and only force
> SIGTRAP if current->ptrace is set in do_watch().
>
> Before:
>   $ sudo ./test_progs -t perf_skip
>   ...
>   handle_sigtrap:FAIL:si_code unexpected si_code: actual 128 !=3D expecte=
d 6
>   ...
>   Summary: 0/0 PASSED, 0 SKIPPED, 1/0 FAILED
>
> After:
>   $ sudo ./test_progs -t perf_skip
>   ...
>   Summary: 1/0 PASSED, 0 SKIPPED, 0/0 FAILED
>
> Cc: stable@vger.kernel.org
> Fixes: f087903018e3 ("LoongArch: Only send SIGTRAP signal if necessary in=
 do_watch()")
This exactly reverts f087903018e3 ("LoongArch: Only send SIGTRAP
signal if necessary in do_watch()"), if f087903018e3 is unnecessary,
why does it exist?

Huacai

> Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
> ---
>  arch/loongarch/include/asm/hw_breakpoint.h |  4 ++--
>  arch/loongarch/kernel/hw_breakpoint.c      | 18 ++----------------
>  arch/loongarch/kernel/traps.c              |  8 +++-----
>  3 files changed, 7 insertions(+), 23 deletions(-)
>
> diff --git a/arch/loongarch/include/asm/hw_breakpoint.h b/arch/loongarch/=
include/asm/hw_breakpoint.h
> index f4478936787d..c8a9aa264080 100644
> --- a/arch/loongarch/include/asm/hw_breakpoint.h
> +++ b/arch/loongarch/include/asm/hw_breakpoint.h
> @@ -116,8 +116,8 @@ extern void arch_uninstall_hw_breakpoint(struct perf_=
event *bp);
>  extern int hw_breakpoint_slots(int type);
>  extern void hw_breakpoint_pmu_read(struct perf_event *bp);
>
> -bool breakpoint_handler(struct pt_regs *regs);
> -bool watchpoint_handler(struct pt_regs *regs);
> +void breakpoint_handler(struct pt_regs *regs);
> +void watchpoint_handler(struct pt_regs *regs);
>
>  #ifdef CONFIG_HAVE_HW_BREAKPOINT
>  extern void ptrace_hw_copy_thread(struct task_struct *task);
> diff --git a/arch/loongarch/kernel/hw_breakpoint.c b/arch/loongarch/kerne=
l/hw_breakpoint.c
> index df149ff06dd5..ad677c985a38 100644
> --- a/arch/loongarch/kernel/hw_breakpoint.c
> +++ b/arch/loongarch/kernel/hw_breakpoint.c
> @@ -485,11 +485,10 @@ NOKPROBE_SYMBOL(update_bp_registers);
>  /*
>   * Debug exception handlers.
>   */
> -bool breakpoint_handler(struct pt_regs *regs)
> +void breakpoint_handler(struct pt_regs *regs)
>  {
>         int i;
>         unsigned int clear_mask =3D 0;
> -       bool need_sigtrap =3D false;
>         struct perf_event *bp, **slots;
>
>         slots =3D this_cpu_ptr(bp_on_reg);
> @@ -499,27 +498,20 @@ bool breakpoint_handler(struct pt_regs *regs)
>                         bp =3D slots[i];
>                         if (bp =3D=3D NULL)
>                                 continue;
> -
>                         perf_bp_event(bp, regs);
> -                       if (bp->attr.sigtrap)
> -                               need_sigtrap =3D true;
> -
>                         clear_mask |=3D (0x1 << i);
>                 }
>         }
>
>         if (clear_mask)
>                 csr_write32(clear_mask | CSR_FWPS_SKIP, LOONGARCH_CSR_FWP=
S);
> -
> -       return need_sigtrap;
>  }
>  NOKPROBE_SYMBOL(breakpoint_handler);
>
> -bool watchpoint_handler(struct pt_regs *regs)
> +void watchpoint_handler(struct pt_regs *regs)
>  {
>         int i;
>         unsigned int clear_mask =3D 0;
> -       bool need_sigtrap =3D false;
>         struct perf_event *wp, **slots;
>
>         slots =3D this_cpu_ptr(wp_on_reg);
> @@ -529,19 +521,13 @@ bool watchpoint_handler(struct pt_regs *regs)
>                         wp =3D slots[i];
>                         if (wp =3D=3D NULL)
>                                 continue;
> -
>                         perf_bp_event(wp, regs);
> -                       if (wp->attr.sigtrap)
> -                               need_sigtrap =3D true;
> -
>                         clear_mask |=3D (0x1 << i);
>                 }
>         }
>
>         if (clear_mask)
>                 csr_write32(clear_mask | CSR_MWPS_SKIP, LOONGARCH_CSR_MWP=
S);
> -
> -       return need_sigtrap;
>  }
>  NOKPROBE_SYMBOL(watchpoint_handler);
>
> diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.=
c
> index 790db6c1926e..bef02ca90429 100644
> --- a/arch/loongarch/kernel/traps.c
> +++ b/arch/loongarch/kernel/traps.c
> @@ -821,8 +821,6 @@ asmlinkage void noinstr do_watch(struct pt_regs *regs=
)
>  #ifndef CONFIG_HAVE_HW_BREAKPOINT
>         pr_warn("Hardware watch point handler not implemented!\n");
>  #else
> -       bool need_sigtrap =3D !!current->ptrace;
> -
>         if (kgdb_breakpoint_handler(regs))
>                 goto out;
>
> @@ -859,11 +857,11 @@ asmlinkage void noinstr do_watch(struct pt_regs *re=
gs)
>                         }
>                 }
>         } else {
> -               need_sigtrap |=3D breakpoint_handler(regs);
> -               need_sigtrap |=3D watchpoint_handler(regs);
> +               breakpoint_handler(regs);
> +               watchpoint_handler(regs);
>         }
>
> -       if (need_sigtrap)
> +       if (current->ptrace)
>                 force_sig(SIGTRAP);
>  out:
>  #endif
> --
> 2.42.0
>
>
