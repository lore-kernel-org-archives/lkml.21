Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238742;
	b=OyBZwSQgunHt6w7q7puKKw/KjdBMLQUCBlhCcznZz7LcJAbwie9sWXxBqCHR5OWjcaCR
	 +AD6lTdNZzkQGDY6oAIorZ34GXun5WAx8OXGQE9woRdyUxOXf2yMcPzSgPnkvLQ5Bky70
	 XvfwwXZ5scaR99Lyc4mAFNJNMEMxhFfmQpyXv9eV45U+HB8TTw3nsYVuTZwgD3MKTF2J6
	 Jd4eE/s54PiEdRIUHpoM1sLG9ui/UKFJq/eWoPZvCKPNs8ZfEmZ7dRbMnL32aXJUBdT1b
	 PLaSY41incmYPkafnBtYUg2b5T9iPIXXjBku790txPeD577qGps3680duThlYbMoZag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238742;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MD82S1+FRuyfe5k6uZcW7ZIvveJ+CbPOBcICnpssa9I=;
	b=u2viJ1IN20tkvgLoVPiPsnDKTHY2RTnrmwXDRD7kMfhUBukZL89zjxJcF7mgz69wDmVh
	 h/GBk9VwmmPVcDEFaWyNf/FvDyeoAC9zZbAe3L/Vi4hmNdkdWs8IU991fxy175mmDhWRr
	 c8hc5n6FGw96nir0aStCLgg4AY1LZmvo+mYvEcDpJTLPkAgu0+3WCr/XCT4/Hy9BK2kH4
	 R/BS0Fco8GTslgiK/SLAGR55dp3eJfaQ4F+jdZDIbfgCy1KH6ol7cWmxP7JABxVHvuOAu
	 CfJZvJqFhho7ryi6lYxYMQxNgR0tC7VGmR5wA7YHlgKge3pYHmiPpoyindnJ2BZ/eRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGOzByQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648C7606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGOzByQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37B8C1F00897
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238742;
	bh=MD82S1+FRuyfe5k6uZcW7ZIvveJ+CbPOBcICnpssa9I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XGOzByQ2WiH8pS5JfN2LimaYtTLNer23eDcSH+4sFpC/hAR8k8BbklbieJLirbXYe
	 diHw+8J3ExxbPmsyp3qFFab/sE1+eeHOHWeJJt/BGAbOgNPgmfVmq22CR51TJGq7Zw
	 97iR1nANQxhBO3bh3eRpRx7dKjM0tjtULrCQQUKSRkk1V65SGoZQ3McsCEF1JpNDNm
	 JQEZNlx8zU7TdLU4XvROSdFXRrhz6HviLt/gzdqlWVw06pdpDdJD3G+iFJiG8ekoD/
	 6+QkyX6NzpgN2Nir3DW+aKAzbPF2PqTsnGqxbpSBs9x/oiv/trQLvT/uetPv3D5vp9
	 olKSyDYrfR+PA==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-949dcf80821so968973185a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:12:22 -0800 (PST)
X-Gm-Message-State: APuU4Z9FS49BGG+rsh6F6KfgLzNTnMS1jVntwp8zpgrigaf3538uPovI
	pIR5cvg2I6EzzVF47jEkns2iOLqF4jTjqJ81nUlFQ5Qd9brGTnA/YTnpjvcYSr+Iz8TPUJkA8q8
	9u1nEVHdvjn/DEyQJ79KuCzIMsj+jHwY=
X-Received: by 2002:a05:620a:29c5:b0:947:7857:bb7c with SMTP id
 af79cd13be357-949ba9e257emr7316034085a.33.1796238740973; Wed, 02 Dec 2026
 11:12:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
In-Reply-To: <undine-1796219381766788557-2cd50063816d16a4@undined.local>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 11:12:09 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
X-Gm-Features: Aa3M54pI0o_OcGvkUgmuiuAITeRz_AxzB-OfeF7wAhHhaWl_Mkp97eXkiWBh-v0
Message-ID: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, 
	frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Masami,

Thanks for your review!

On Wed, Dec 2, 2026 at 6:49=E2=80=AFAM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
[...]
>
> In my view, ftrace operates on the following assumption: it is always
> safe to call a standard `static inline` helper function from within a
> function marked `notrace` (or from within the ftrace recursion-
> protection path in code compiled for instrumentation).

Hmm.. Do we really have the protection today? For example, on x86,
__switch_to is marked with __notrace_funcgraph. But __switch_to
calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xtra
is actually traceable.  Is this a problem?

> If the `notrace` designation were removed from an inline function, that
> function - should it be generated as standalone code rather than being
> inlined - would become subject to tracing. This could trigger recursion
> within ftrace or fgraph. If this occurs before the recursion-protection
> flag is set, it could even lead to infinite recursion.
>
> In v3, there are still some problems here:
>
> - Patch 12 marks tracing_gen_ctx() and tracing_gen_ctx_flags() notrace,
>   but arch_local_save_flags() and arch_irqs_disabled_flags() that they
>   call remain plain static inline on arm, csky, loongarch, mips, and
>   parisc.
> - trace_test_and_set_recursion() reads current_thread_info() before
>   setting current->trace_recursion, yet current_thread_info() in
>   arch/microblaze/include/asm/thread_info.h is still plain static inline.
> - Patch 14 marks is_kernel_text() notrace for core_kernel_text() (called
>   by the MIPS function graph tracer), but in_gate_area_no_mm() that it
>   calls remains plain static inline.
>
> More importantly, there is a structural maintainability problem.
> It is impossible to know in advance whether a `static inline` helper
> function will actually be inlined or generated as standalone code.
> Unlike `noinstr` on x86, there is no compile-time check tool
> (such as objtool) detecting - across different architectures -
> calls from a function marked `notrace` to a function that is
> traceable.

To clarify, the motivation is not to trace functions marked with
"inline". We observed the issue when we want to livepatch a
function marked with "inline". If the function is actually inlined
by the compiler, we will livepatch the callers of it, which works
as-is. However, if the compiler decides not to inline this function,
we need extra work for the livepatch (basically apply a bunch of
s/inline/__always_inline/). This is not too difficult or too much
work. However, I still don't think "inline" means "if not inlined,
still not traceable/livepatchable".

Thanks,
Song
