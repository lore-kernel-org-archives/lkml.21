Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921942;
	b=Y9p4hIkU6kE7oPc8DxJK2+qu4KL4yGoJtkUumijWtPtKlWI8NU1iKU153bYWFCLwZidR
	 T/HzzhUJYhMRATgPG/kutub1ad/G55fOr5NrDVguPJ7LumvEAwoBFCQ2N+uEoBc8TMgEQ
	 hUa/7Xjcbs2uV1PudjnykF3w2GX8M9OdS1FM1XP98RPZCb3Ap+ZZzjjsj6Jny+lfOqIvM
	 sO65WqMbU2JjdM/udxA8lXRzhY83u0yqwnJ33SuYxIS82UnnLIf0+FDwySQuuhI4CUoIC
	 XbdIU5H/8pTqsje/KQBPM/ZwD2ji5u5R6LnO8aaXFxebo1Pc60dzU367NIKwB9xiaOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
	b=BpyFw1183tk5fwSM/Y25oP4lrHvvtST95/vXHiu1Dkmwrd/RY2sR3D4XypHI00/8Dtnt
	 +4nyTCYjWFaFMQDn2yCf5FO1Flu6jXyzW+3OwZ8Fsa39xLf9I6kIIgG5KrUIPtowh3KYB
	 1cJ+1b/BjzgKFRUypH9BC8SdcVJH4wp1Gij7GfxEOljxqtqtZ886uTgIu2Yt3P9N/1qjc
	 jl8RqTcvHUbvu23NBl/iK6skhSju3V81NBodhDntobeUCEsL0UKqrTqKmZuty19lKbjds
	 ujYCn770CrveE1lanWAWAjaoqFdv73HAtipmG3WAez+8oy3nKZrd4o5+o3MItqgCfkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dQ9Xurug;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE182606A691
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE182606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dQ9Xurug
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55df91cf1e0so318771cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:59:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921940; cv=none;
        d=google.com; s=arc-20260327;
        b=RD3KatyUTQrXUX2gW4bNZTTtiCu1vj/8bfomhmmRn+BfO2FNyU7fcx3Ai24KPQAGBi
         JcRzsFqlqCpI3XgtdfIzMeDCWvM0g6vGulpGXo1dLPsDzc2+7k7E3rPpm3aEKxgDQMuz
         WoHQKkBlQoJinF6oSC5YAqMI7fevWDMM8v+ASeifuBHtChATLiYGyieG0t22x/4hentH
         0AEImgLHonKJa7hJJrkI4BnS3JDazPclKYAfpFDSiJvGYu+yuXSc5bBV4izrKcKut49M
         qx7NdgT1FW6ehCebg1i/xa6/6tdNNPcqn9KnjZxGbOkjy9z6LJKQNX2c5gnqIIvK5RSt
         MNpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        fh=r2B9Oe8yyMjTXRSUQ16YNnlTrp8NXXP5BG6HgESf4J8=;
        b=S8qj64PIJ8FqJ+Db9TnsN5c0obKnMYM7HnIJ+Qbuh98Pln6tmx95BzA1QyAZnJ85Ah
         jU2YF6fzYYYNXCafu9NaVoEUlpeBS4rJkC41h7Tf0HmtIo6RqsfkfPh+EnZvYnNoB8nj
         Esh/8QwGjHTA8UxfzL6kovIKFGCAE4CspSfbnJ0RMefZ2xYHImVgQ8DdHjJ5RF0oPFqF
         wEzQ1lWOinlTgBJbVYNPDV0dL+G10WuTfF18I5ppgliagc+l9LK9MK4EJ1HPigKReVYz
         tQGDHrrw/V87awWrYJUkkZa12fkCnGnFfp0X+okvW+h1FZvz1W0LWJ32dvDapfh44Hxh
         WqWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796921940; x=1797526740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        b=dQ9XuruglRvRhpSL+OHu1brXoaD0ruWaPofdT3RGnk4KRhZt/UK2NycCNnSdWFe2af
         8Yo6FmhSyW7LTt6PKj52V8wKNn5Ynw052WpY6wjT6zc9GFTRobe5ajkSG5tYoTPKHezO
         jDtBrLHBcR+J2eoHp2xJiiGz4UAc90LfLS+OToxLda79J12LeOnSTfgPcf2gMpKkZw3o
         JJP3DQyTjDkbRJJzxYqly6JqxcTjkrpNP9CQmcFw9R1WZEL1QC9iPNswG6Ng97FToN0h
         VtDFeoh9VP5dmfFPFiFAMvzZmDpmF3/zeMPDbilQSE5NwGIErWVE05HFAg/DjA2BTqED
         SGsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921940; x=1797526740;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        b=tCPhTbTjirCkZ9wlBRSPutJsg8R7bOE37jaZj91GPbbz13vQ7POYyrlAV6WvYmf4Ps
         m8vzZy6h+410MjN8ejeCXfZ/EJu8sauedn7G3a1o97/a+jCvTE6tCBVcS73D5udRsL3i
         ZA6z8uy1L7HRfGPjb+LTCfngGIPhigbbIiUmLYKcWXZ0Ob5o4UQsxJ2BK2o30IxuyU9T
         DBvKr1EyAh+g6FxPO7cvBKYnzok5gekmaAz6rGmZMB3a0k6li1aKXeBfIb2lbY7vmjYo
         k9PkB/hENByLFhzPEmrelfVJiEb/OJudfUHvO/QW176p3VDUTVYWPpUYic+ugokRTzrw
         TK3A==
X-Forwarded-Encrypted: i=1; AL+hErHiRQ3EWKdJ3o3JAhY2HRg54Ac5XcN83uAkHtjGZX+4VTannP8sX2DWe5eWE9XruHAmlc43S4d4XPdsplM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XLmJga6qAK6lweodRI+WYRz05ZNn1TO22kZV4ov4+Ptb9wbz4
	tkbZTB08EwKke4qv3PZ6Egjc9zVgQ/Mx13Qb3EFdRcTUqEkMu8v6xrb1o5FtK794TPlquIvd0z4
	EjGEW2Ptmj0gxDvEJxCWn9f7EHNT6iPz1j6XPl0Og
X-Gm-Gg: AZFdTZd9T48cIlNLkcTxfMKVlYFg2D7/UTdX4P1UK753S/ZeMOoTOkWQIxlZCQ98mcA
	vtzpnNfJ83UfOYxnHsYG9lS+WRkjNZkUT3HhQU1ihUy2Gp4aHFZv+4HnE88+f2C+Nerdu26EIaF
	vkwTSJq+1iXRG7u1F9iyzQ8C+y6kttWmPeQzEwfSKUy9q/zTi1CcCptDmimPMsxVrPFFep7rteM
	hvo9nY7UDLzDHmvPIGKdbD9zwPWET2TsWgGhCL8vKMYK0bkrrU2HE3dAkXBzvju16WKyLIDdbJs
	aR/ZPK3GC6y5tMcIGV+pOP5+D5jNF6DCgr2hmYLJxtyT/Cg3AAQtgN6lTex6DQaWW4lxvLEREwJ
	PfOX+lG3hLx4e9YDCgU0Lb32hsG5BegvhZHdBnL/ZHFuDtjw7vBTnqT2JQO/hK75gc9dHTkkez0
	sMqZx0DzF1kvYXj66dX1FAFW6HhE56f8sXSTu1ZieLbCdLv7Ln
X-Received: by 2002:a05:622a:a0e:b0:55e:36dc:c49e with SMTP id
 d75a77b69052e-55e8bf4c7b5mr10707871cf.18.1796921938983; Thu, 10 Dec 2026
 08:58:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com> <20261209020219.509452-4-surenb@google.com>
 <sashiko-outbox-257902@kernel.org> <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
 <4563b957-0c3e-4594-b7ef-25d1ae516710@linux.dev>
In-Reply-To: <4563b957-0c3e-4594-b7ef-25d1ae516710@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 10 Dec 2026 08:58:47 -0800
X-Gm-Features: Aa3M54qo8VZdibfZJldKbEIQUU33QO1rBZ1FP1wMs4PBbWk0d15nZmHeFzry0-w
Message-ID: <CAJuCfpEB1Gxd1=Qx_yeeaPKdyPxZn1q-dROXDwowSDDoTaErdQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: Hao Ge <hao.ge@linux.dev>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, 
	ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com, 
	usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:50=E2=80=AFPM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/12/9 11:05, Suren Baghdasaryan wrote:
> > On Tue, Dec 8, 2026 at 6:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >>
> >> Thank you for your contribution! Sashiko AI review found 1 potential
> >> issue to consider:
> >> - [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
> >>   module strings
> >> --
> >>
> >> commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
> >> Author: Suren Baghdasaryan <surenb@google.com>
> >>
> >> mm/show_mem: avoid unsafe locking when reporting allocation profiling
> >>
> >> This commit replaces mem_alloc_profiling_spinlock in __show_mem() with=
 an
> >> atomic flag and skips trylocking alloc_tag_cttype->mod_lock in context=
s
> >> where unlocking the rwsem is unsafe.
> >>
> >>> diff --git a/mm/show_mem.c b/mm/show_mem.c
> >>> index b938cbcd774a1..503c94faa0c00 100644
> >>> --- a/mm/show_mem.c
> >>> +++ b/mm/show_mem.c
> >>> @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodem=
ask_t *nodemask,
> >>>       printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned=
_pages));
> >>>  #endif
> >>>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> >>> -     static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> >>> +     /*
> >>> +      * Prevents concurrent reports from interleaving. Use an atomic=
 instead
> >>> +      * of a lock to keep it valid in any context, including hardirq=
, NMI,
> >>> +      * and on PREEMPT_RT.
> >>> +      */
> >>> +     static atomic_t mem_alloc_profiling_busy;
> >>>
> >>> -     if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> >>> +     if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
> >>>               struct codetag_bytes tags[10];
> >>>               size_t i, nr;
> >>>
> >>> @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodema=
sk_t *nodemask,
> >>>                                                 ct->lineno, ct->funct=
ion);
> >>>                       }
> >>>               }
> >>> -             spin_unlock(&mem_alloc_profiling_spinlock);
> >>> +             atomic_set_release(&mem_alloc_profiling_busy, 0);
> >>>       }
> >>>  #endif
> >>>  }
> >>
> >> [Severity: Medium]
> >> Can replacing spin_trylock() with atomic_cmpxchg() here cause a
> >> use-after-free of module codetag strings (ct->modname, ct->filename,
> >> ct->function)?
> >>
> >> Previously, spin_trylock() held an RCU read-side critical section acro=
ss
> >> alloc_tag_top_users() and the pr_notice() loop (disabling preemption o=
n
> >> non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_modul=
e()'s
> >> synchronize_rcu() until printing finished.
> >>
> >> With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
> >> dump_header() has no RCU read-side protection once alloc_tag_top_users=
()
> >> drops alloc_tag_cttype->mod_lock:
> >>
> >> CPU0 (OOM dump_header)            CPU1 (delete_module)
> >> __show_mem()
> >>   atomic_cmpxchg(..., 0, 1)
> >>   alloc_tag_top_users()
> >>     codetag_trylock_module_list()
> >>     ... collect module ct ...
> >>     codetag_unlock_module_list()
> >>                                   free_module(mod)
> >>                                     codetag_unload_module(mod)
> >>                                     synchronize_rcu()
> >>                                     free_mod_mem(mod)
> >>   pr_notice(..., ct->filename,
> >>             ct->modname,
> >>             ct->function)         <-- use-after-free
> >>
> >> Because those pointers reference string literals in the module's
> >> MOD_RODATA section, free_mod_mem() unmaps them even if the module had
> >> leaked allocations, causing a kernel paging fault when pr_notice() rea=
ds
> >> them.
> >
> > Huh, looks like the mem_alloc_profiling_spinlock was playing a hidden
> > synchronization role here... Let me think how to fix this in a better
> > way, so that synchronization is obvious and not hidden.
>
> Yes, I actually have a similar case here as well. Maybe we can combine th=
em
> and find an elegant solution?
> https://sashiko.dev/#/bug/linux-69756363-bd2b-478b-b5b3-fd6eef91a578

Yes, I'll refactor alloc_tag_top_users() to be run under
alloc_tag_cttype->mod_lock. That would be the cleanest way I think.
Will post it today evening.

>
> Thanks
> Best Regards
> Hao
>
> >
> >>
> >> --
> >> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209020219=
.509452-1-surenb@google.com?part=3D3
