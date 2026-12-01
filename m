Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134672;
	b=1plUAweW+uKhZIJFfQ+7fWsjWlULGniUxsj6gPo7zOmAER7Dj1ANt4+Zs1Bc5cu6yBx+
	 dWyqqQ/MknIOqJmzF3naNIlThs3FcSZLbKOHwX5c/rkHa1RZ3dWb3j3BVHM4wdcIEjLuy
	 1lICdk8aZ7JPqe6381KBiW79NljqYtsCD8ILxiImxudjt3h7qbhgei0haj0REVn/Pk53B
	 ji0AUlrVBHD9QwEd1Kny8JfNWXZHWJJa+7+mpRPMWapb8P/+zq0XLiC9XPcfo/lGl+lys
	 9xrCOVu+356tomYCLi2alzFKkQcMlXZWJfYYD95l2b/ghfcV2nklM6YcjgosakCCopg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CBBiHMRgtpIOMAH/HQTQ9ge7rQPU6BWv4frfP+RoseM=;
	b=yYrqPj9nUG/AFCgdZ1FKD3R/WHvTblSF/DJlEEIJ50+3NpJX3znO17ur1+TsKR51KZ8q
	 dHe+bv6XborFNi7vdm3XtO3GNdiVUkvNiqHv4LcXw2lYOlZXyUNcOAng/5xaqigsE2CpC
	 TyJfKdGMDRddPUPgPIAvdiy9NLsrrMxGTxMOBbrgZ78xfbBUIcgUAWYlRAaOEHH0d4a1w
	 QKC9WudDZY4ERYTBdTDdZYU56s4J7d/Hahm2ZLvL1eLzLZ6+b9oCllRu7xHvfQuas5l10
	 lLw2kIbXk58/X9fNJPxUISgQ1I/kM3P0Sn3Rbi+BHzIR07cQXw1XqR9wsu7KQ16I4aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMk9mlGa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DCB606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DCB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMk9mlGa
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae25c846edso80219251fa.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:17:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796134670; cv=none;
        d=google.com; s=arc-20260327;
        b=HaiPpfWsG57y6ObArNEfPUbzcbkToBwMr7cdtbFNUEEA2bgOA3VB7KpFFpoqjP75He
         mCUMidWxXwl53fkJN0Ergm32mbktpDsUjgd+TTWEYSK5r5oxhie2ARvaqAKblzlmIA+A
         CWdOtMlBozdhMs0drCXLrNSgV+yTSIdjliqEZLdiPHGyvNgi6ZEVPR/QxtgD7lEg0nzV
         RxXU98aNA2MF1Uiy9ldCjClxdeq82dqt76ulcSEupW7TTxcMndlVGeWeoi8UaPyvojIB
         O6Vemh+7ipAL8kjsKRXFaX1SI8kTSCh4Pj6HYN2yGYksaK5wMEg80XfQz5FUWFZC+2dq
         WigA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=CBBiHMRgtpIOMAH/HQTQ9ge7rQPU6BWv4frfP+RoseM=;
        fh=v3ktSq5Xv0/o23NV7wnDNd075ha0HYemN7DQFXT5gh0=;
        b=Ebl+vMDko+zUK0auVUA8L8rM4grXp72X/G2xxeJ++1YN5U4xvh1AD1581U/s9RQJoQ
         2CmJK1Mwk5tXrc4lTwpybc4ZirAr3GnT1LcUjjdITPqyjFYgvlCEVLVgMAp0Yuc3rtYr
         Gh+MD+AQxxbxGjf1Tr0MM47RC3yvYj6N0VEM+Qj6AepNqSUaT6H+fA2c+r2IiU/m48Fq
         c5Ug49DptTSfCjZR8aMiktFZ2H1XgxLPkpLOmWCS1Xcu5gDXfzeP81ct5QIYAu9JSIA3
         0SN0IkuDkSE0JFi8LjX8IUBcWzblSzH/fnERp5jqpPRnilCw/3UiIqqMYjWSguEtlvq7
         UMqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796134670; x=1796739470; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CBBiHMRgtpIOMAH/HQTQ9ge7rQPU6BWv4frfP+RoseM=;
        b=hMk9mlGaQKg3IHBcBzdvzGHle3MKFWnzGPrrBekUH/6BXeEVKdTLy4zqxPPT679/A4
         oZoBXubJMkvjXL2YY7akXvz1qxSBY3U/ZY3Ruv0INtViuQwGyIdwhrTMcLSyoXAiDf2o
         fwzm5hJ/ZRDKUJSBIHd0FDkhxENwYsEalbdMzypp7kzHuQSvSwFnvjaiAXewGVvRM/zl
         bDsFDx+JlggdmtaVwaC8r0foUwoHAz8/mA4xQZefpYhaqv2fxD8RaLfDqLP5etMGJ4lK
         QLhnBBoEd8mYV0MEC3SD/5DnY6c7zpW8qQjcMHyxEk/JVb7jEy1zX87aHJcriebo/1Kx
         8HeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134670; x=1796739470;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CBBiHMRgtpIOMAH/HQTQ9ge7rQPU6BWv4frfP+RoseM=;
        b=TS3c8yGPQ6Wk0DRe6Glyo21RZ6opTopRnqwubtDOyvLsXAxS0lm8TkSmhZDfQgOLml
         +7SpKRTlb7yJD2p6xZmEafhySi/t4mt7vZcsGs8NGG2/0XJ5l3qSj+krVj6jh40Bh683
         XAW4KKZkUjAVtPipMTwwdV1Wxy1h+y0rZOoRV9PrORfkHfnd0tPMocmt9YqSwV8z6Xo1
         Hw6OWLM9mAPacQ382Mi8I0zjxDaZp6KZwqtXYt5zt4gzB94TkEm+zWcL9GqKc93QYWK/
         JvcbZS8n7LOSuooWOK9F5MoWuzfb/eXnO8cjTbAsGkmUntUO/XAJe011FRI7J7Vz01Lc
         tt7A==
X-Forwarded-Encrypted: i=1; AL+hErE/GfVuTXAlhDvrBlgPTg33uWvMHWXroCJXHQKbphHdWl8TI70mAiDfrbQydLa0QsBorK6KNlF1nKADzAE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lAMu3Nq/oRyrU60JIQYGnwFeRVhIhkZqCdT2x70e7RGJboWo1
	8N1yJXYmLDWRv11aqyipPo1d+w2hWB7dlt9wxnWoZ1WKGgsbYjrrJ1an1VNez0F9zUwwPAC7N7S
	GZtoeVDMgS3F4IIQ7wm3B7iBjEmucnoLEXA==
X-Gm-Gg: AZFdTZebWtbXWc1AAcea6RunyagHid/4MMA9a5/r/m4+LNRBIU10ZAA2S33HzRVTCV/
	47vyeYUx1BSwqrRVi9NPzxKEQrGBLbFagb3e1gLj+XCXbLm5sAI0Acq/l3jclPI4JTfZuIcyncL
	HRuxCtxeVcstEi3/12/QGxu3oRntoKdw9LScTfQpmp4C0PqrSVraqYe9jDIkvOEz5019q4Myz2I
	mvo6ik8v4bV+auThOMO67KkrTdquL5Z+FCrGDlM2O5nDfe7n5m0AG7+Wzf8a75KQ/6TVAXadtLd
	H6Zm6zULzpVS82MhAI/T0+eAySgjhW5mz7COksBSERTujP5fBUXpDYkrHjlXq176AR3Fk5Io5ox
	7yuHgTrzIRn1FDDX4lYq7fal5op+C8LJpHGc6mtWCT5xfQb1dtUvqfk9M7c/heAPhNSg=
X-Received: by 2002:a05:6512:31ce:b0:5bf:ce20:57e8 with SMTP id
 2adb3069b0e04-5c1bc8978ccmr10514751e87.40.1796134670335; Tue, 01 Dec 2026
 06:17:50 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 09:17:49 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: lin2530632123@gmail.com
In-Reply-To: <946b0aef-643a-4751-90d2-15763b84258a@arm.com>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
 <946b0aef-643a-4751-90d2-15763b84258a@arm.com>
Date: Tue, 1 Dec 2026 09:17:49 -0500
X-Gm-Features: Aa3M54pCR7sS8D1Hk7cpyUYcfAj3C7seMcjOOXS0ePYElwFzsb6ZutVho3khYng
Message-ID: <CANGjgd=T-vswF=pJype7WirM60xofgD0KgJ8+ijQD9=hFYqTpw@mail.gmail.com>
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Dev Jain <dev.jain@arm.com>
Cc: Pedro Falcato <pfalcato@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dev,

Sorry I wasn't clear. The earlier reports were about the shared-dirty
PTE workload. This time I was trying to understand part of the slowdown
in libMicro, not report a new regression. I don't have evidence that
this slowdown affects an application workload. The zero-offset check
helped in that test, so I shared the result for discussion.

The same change slowed down a follow-up test with mostly nonzero
offsets. That's why I sent the follow-up, and I won't pursue the change.

Thanks,
Chengfeng


On Tue, 01 Dec 2026 10:14:09 +0530, Dev Jain <dev.jain@arm.com> wrote:
> On 30/11/26 2:51 pm, Chengfeng Lin wrote:
> > Hi Dev, Pedro and all,
> >
> > On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
> > benchmark used by MMTests. Before timing, it writes to a private
> > /dev/zero mapping to populate its pages. It then changes permissions
> > between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
> > In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
> > took 8.1-8.3% longer on the commit than on either parent run. I saw this
> > both with and without reading each page before removing access.
> >
> > To isolate one cost, I kept batching enabled on v7.3 and skipped just the
> > two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zero.
> > At offset zero the subrange starts at the first PTE, so neither the old
> > nor the new PTE needs its page frame number adjusted. Nonzero offsets,
> > protection commits and TLB flush decisions are unchanged.
>
> I really don't understand what your objective here is, you have sent two
> reports in the past as well:
>
> https://lore.kernel.org/all/662955ba.f499.19e3b2cf478.Coremail.23020251154299@stu.xmu.edu.cn/
>
> https://lore.kernel.org/all/7c9eeb21.1c04f.19efaacbb2f.Coremail.chengfenglin@stu.xmu.edu.cn/
>
> If there is something we are genuinely missing and is a *real* problem,
> please explain in brief. It is really difficult to read walls upon walls of
> text, even more so with all the LLM stuff we are getting, and that I am
> busy with off-list work so haven't had the time to look at the list
> as much as I would want to.
>
>
> >
> > Means of nine uninstrumented runs per arm:
> >
> >                                    stock before   guard only   stock return
> >   libMicro with read-touch,
> >     us per 128 KiB request            2.462113     2.377241     2.456938
> >   Separate 16-PTE fixture,
> >     ns per NONE + RW round trip      2669.41      2591.66      2676.70
> >
> > The first row averages libMicro's default usecs/call medians from all
> > nine runs per arm. libMicro filters batches within each run. With -w,
> > the pages are written before timing. With -t, reading each page before
> > removing access is part of the timed work. The result is time per
> > 128 KiB benchmark request, not syscall-only latency.
> >
> > Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/return
> > baselines. In separate observations, all 8,192 batch queries returned one
> > page and all 16,384 PTE advances had offset zero.
> >
> > The second row uses another private 128 KiB anonymous mapping, with
> > 64 KiB multi-size THPs, pinned to CPU 4 and with no page access between
> > the two calls. I separately verified 16-PTE batches in both directions.
> > Time per complete round trip fell by 2.91% / 3.18%. These reductions are
> > for the two tested workloads on v7.3.
> >
> > For the native workload I used gormanm/libMicro at
> > 976d502afaa2d9b919564d7fa8a08fec286dfc89. The single worker was allowed
> > to run on CPUs 0-19:
> >
> >   taskset -c 0-19 ./mprotect -E -C 0 -D 30000 -B 10000 -L -S -W \
> >       -N mprot_tw128k -l 128k -w -t -f /dev/zero
> >
> > The v7.3 comparison used this diff:
> >
> > --- a/mm/mprotect.c
> > +++ b/mm/mprotect.c
> > @@ -127,8 +127,10 @@ static __always_inline void
> > prot_commit_flush_ptes(struct vm_area_struct *vma,
> >          */
> >         addr += idx * PAGE_SIZE;
> >         ptep += idx;
> > -       oldpte = pte_advance_pfn(oldpte, idx);
> > -       ptent = pte_advance_pfn(ptent, idx);
> > +       if (idx) {
> > +               oldpte = pte_advance_pfn(oldpte, idx);
> > +               ptent = pte_advance_pfn(ptent, idx);
> > +       }
> >
> >         if (set_write)
> >                 ptent = pte_mkwrite(ptent, vma);
> >
> > I checked mainline v7.4-rc5 (fe6ff8d5d675): both advances are still
> > unconditional. I haven't measured that revision. I'd appreciate your
> > thoughts on whether this small change looks useful.
> >
> > Thanks,
> > Chengfeng
