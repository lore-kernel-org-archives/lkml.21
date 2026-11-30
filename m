Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057090;
	b=z2k6qNak7MvvTrzyuxtbvc9txSav7KuZEEZQnmXTLfQiCo5mhKF3Nxl18yPBdg51pL0i
	 o47sjkly5MU/2N9dD544mQfCrVDcT0aOZFgzP0GdOmgZ1XzlTPXgcC4kBsQdj1MQdyJUP
	 sb5DH3aQBy59Yr9kBYYuPz7Bygc0YQGoYNztnuIayeRbjr7D/ArjbtHZqSAIL5UGBdEE8
	 Xv7OPCXPV3LPBPlol4cIoWf5IyIKnVGRpS4wxY5uXgxyKjiYDakK1kg94uk+jxXiIBVaw
	 MSCq+6Qmjgy7cLfJNjzl87Kiv8tRt9Jt7jDJs/UUNkwsLrvrjqHKbRVL4v+GKCxTQqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hpP8fU9LBPtNIQeyLzmvjh2DgKsVhjxdsJF/fGo/gg4=;
	b=KNSZESdmQ7OSKLVSbRsOKCOdrXhI7XyVPp4EDvVih864pmTcbhaPXbPQaMh33tkXmS6N
	 PgUCfoVxh1eAI+6ZrOA+1g944GVOaqNV2Pq5XIT25GU/b9OkB4pD3snWaOzskJNKz6nx+
	 U/MQvWKY/rG7MARFS/SUq6AZIK6fxQf3VmOAAukhEoJvgdo9xpu4Vye+SlDyghYGokeJ2
	 oG0NjjG24byFAAJrOcBXVi4T4dXttKdpUQgDjco7wss48a+NctrVR0lj8g05JjiLU00R1
	 h4Obm0YzQeFie89/5z5hqNiJU1gbZZb/EvR8wWP/Bqv6cCf1xMoG21R1hglL2areSZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEVfudFs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D6A606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D6A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEVfudFs
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3adfed9a887so98564001fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057088; cv=none;
        d=google.com; s=arc-20260327;
        b=D/OZALJQRimW7XCuW663r6TQj97GTPQ7CgkD9OfizGzpZau3kJoacgVJta5dFkbovx
         hwGUxhrzo8ZxvpL1YeGsSjkZAXQa1x1EM0anNlpYOCUYoPGTyezWtuliEb0hMr3k/L4P
         uX6N6N7IaoDs5+vAczH5a7kpzpAkMujjloMzKzCvwTcFKZ01aCd12eht5pLzCfFDcXY2
         Ntps1m68nzRZREh4MVy1idUIQ/aTNeyOQk98aVDfeAwlODuOanqUju7oc9nvOnSy4ALb
         4IywcHyXxa1KtChHWPHuNvVCBvZdqWMgTrlTBGGWkJ87JUrJx5k3PU0DfIe7gwm5zMjy
         yA5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=hpP8fU9LBPtNIQeyLzmvjh2DgKsVhjxdsJF/fGo/gg4=;
        fh=JCmR/DJiYn6pDUTJe9TfE93oID+zfLGqJ12NxtHkfUQ=;
        b=T1vVBMxTv0eExb/zT2P+2iY/DEqXvTnfWHshCYN0NqsLBccpZ9qgN5RdKihuxlIk7j
         h50cbt/orA1FFkiHH1O7UIOfYQaDPYNw+C9UPKtnMmShmybyG7p7qK8z0RhHWNfQdE/c
         68Amp4RxcO9kuzPR7lLPHU1PtEg1Eegb0IN++cWlOHGwFV9kRMiDsjVnh3nICfvbXk7I
         yM/MJ0llPFYnHxFldttMUHk2GUjfml7Rz83CwFJWjkCWQHfWGNtqKoyQ+GvdRUFuQdfW
         AFKC89oPSszazumWk47jz4ZTV26L6cdFZyPFoFPhI78JUekpwgCP0jZmAOvbHKFilXPh
         dnlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057088; x=1796661888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hpP8fU9LBPtNIQeyLzmvjh2DgKsVhjxdsJF/fGo/gg4=;
        b=xEVfudFsHUEMrBUVj0FVi1gXHbDd1Cnt4Kwwa5xnlk3+28qwflCnQNKzvloLZNCBYE
         YaU3sNbF53vp9H4k1zPdUbJBfMd2hgn0D55qwYTAg9E0z7Z0GtvWT0ZVwIuxNWYAkC8+
         r6FXI3dGRpXMdgEG+6xrANY40IDMcJnXxxmdvP4GSPni088n4y7RNA9Nlz70367m+fiQ
         sXv4AudMkmRYuIImUmXIqP+vkoFSxci33/nuyJLT+BsRSw0dU1h3cxadaNpmHp0dwhg8
         aWVIVsL1lFPBDcmOQPRVkJvJ03WmTCE+KFMH3DAYY262thKlB6razU0nonObR+4jCLEe
         i7jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057088; x=1796661888;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpP8fU9LBPtNIQeyLzmvjh2DgKsVhjxdsJF/fGo/gg4=;
        b=B8OgCZRBzHLM3OXJB+jmkAjSgXqbfVbMcALNa19kFqKFvhAfCkToe1M9ThkG3y9JtD
         NQAmeGu90HYiWAI/H4c+mu+s3D36qutkLzjWMcrfWncO277ZCfIA4NTx6jVXx4LmdT1Q
         bqdPabCi1IDsNI4v/sSSR9HMFckh3Yzhk5ZVKdF+8xAFZZg9Ia3zpgMMeT5T8gPKCGQ5
         5ealyL7H7JjiXfUaIUaSRxEw9lB8WCuI4etoqXOCQ008dmxDhKO7KWN80f3tTBrMSveW
         D/QhCWWTA9cxkPoz/B2I0kRFopss8zpncREtUdV7P99JruL9uKTa1Uyda7Hyk2NVOG2I
         Kpzg==
X-Forwarded-Encrypted: i=1; AL+hErHvLUj9oIEjht0wab4DhA8VDFg4wpzbczJy0SUhk69p48gULaoFEE2qObWoJBHxq640WlwUjIGA+KX0JPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VzuOly4b/q9OjFDCfwdTaTOVoEU5ITNBr1MKuoKhgIhTy0/kY
	viCJRZUqkw4UhP4BPTnWc8bQG5GaNUhh4sAxlQqYT4D6BRdqHgl1i+bNk9HKSm72dpqrSwFqOmq
	jrcpJ3F2vvo8lgyue7YBDvjLMW6QsAwM=
X-Gm-Gg: AZFdTZeWWvvyXkiZBcmxXPYZVuvOhmwZCgmVbBFNABQSxAvMfomiha9L5cHX7EyBHEb
	7kMxPt/TWwyrplDB5NEC3GJ8qHxXPuSCI+mAFlG9C9jUPY4eej+4MpdNjSabIkc3AE26wyJFtRW
	MH7vfgNEyv6Kcq35kn2LEUov4un9XHPFgONe7k87KcnMmiLTFu+emsMZu4838iteebY+Ayo/2MN
	8KHuQ337IfEqKt8cfhEAoCJjR+akE/H+W2I75a77FuH0vf3TDdH1KriXvxqfq+oUBkeUjtCEZVE
	ACOmzmgvDPTVHtrxme6MCw2PWtYRxL8BjvhUyKnrZ727XcHV/+fxNvkVl+c7xJlNosw9xOpvOt2
	3nnZMal7/ruo2+fcdzxX1IwH0VMiAtaLLJNeS8q/usHVxv2aVzDA5ybopkW40kp0dTm5uonpPeL
	+Uw7CZl4ZLSH0=
X-Received: by 2002:a05:6512:b91:b0:5bf:ce1f:674d with SMTP id
 2adb3069b0e04-5c1bc7b5b0amr10450995e87.15.1796057086264; Mon, 30 Nov 2026
 08:44:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 08:44:45 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <aw2fLfCw1k7_SUUV@gremlin>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
 <aw2fLfCw1k7_SUUV@gremlin>
From: Chengfeng Lin <lin2530632123@gmail.com>
Date: Mon, 30 Nov 2026 08:44:45 -0800
X-Gm-Features: Aa3M54oKXPrLPDhY0QJmX18ONGzDd8dyA1VjLWSO3QUSCGlh1c3SO5SQ3rvmNzQ
Message-ID: <CANGjgdkxcEXQY5ssDB6x9_VFFtYreUJYRz3T1wL63UAiUCMkgA@mail.gmail.com>
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: Dev Jain <dev.jain@arm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lorenzo,

Thanks for taking a look. I meant to share a microbenchmark result,
not submit an RFC or patch. Sorry I didn=E2=80=99t make that clear.

I don=E2=80=99t have evidence that this matters in an application workload,
and the follow-up test actually showed a slowdown when most offsets
were nonzero. I agree that these results don=E2=80=99t justify adding the
branch, so I won=E2=80=99t pursue the change.

Best,
Chengfeng

On Mon, 30 Nov 2026 16:08:46 +0000, "Lorenzo Stoakes (ARM)"
<ljs@kernel.org> wrote:
> On Mon, Nov 30, 2026 at 05:21:47PM +0800, Chengfeng Lin wrote:
> > Hi Dev, Pedro and all,
> >
> > On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
> > benchmark used by MMTests. Before timing, it writes to a private
> > /dev/zero mapping to populate its pages. It then changes permissions
> > between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
> > In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
> > took 8.1-8.3% longer on the commit than on either parent run. I saw thi=
s
> > both with and without reading each page before removing access.
> >
> > To isolate one cost, I kept batching enabled on v7.3 and skipped just t=
he
> > two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zer=
o.
> > At offset zero the subrange starts at the first PTE, so neither the old
> > nor the new PTE needs its page frame number adjusted. Nonzero offsets,
> > protection commits and TLB flush decisions are unchanged.
> >
> > Means of nine uninstrumented runs per arm:
> >
> >                                    stock before   guard only   stock re=
turn
> >   libMicro with read-touch,
> >     us per 128 KiB request            2.462113     2.377241     2.45693=
8
> >   Separate 16-PTE fixture,
> >     ns per NONE + RW round trip      2669.41      2591.66      2676.70
> >
> > The first row averages libMicro's default usecs/call medians from all
> > nine runs per arm. libMicro filters batches within each run. With -w,
> > the pages are written before timing. With -t, reading each page before
> > removing access is part of the timed work. The result is time per
> > 128 KiB benchmark request, not syscall-only latency.
> >
> > Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/r=
eturn
> > baselines. In separate observations, all 8,192 batch queries returned o=
ne
> > page and all 16,384 PTE advances had offset zero.
> >
> > The second row uses another private 128 KiB anonymous mapping, with
> > 64 KiB multi-size THPs, pinned to CPU 4 and with no page access between
> > the two calls. I separately verified 16-PTE batches in both directions.
> > Time per complete round trip fell by 2.91% / 3.18%. These reductions ar=
e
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
> >         addr +=3D idx * PAGE_SIZE;
> >         ptep +=3D idx;
> > -       oldpte =3D pte_advance_pfn(oldpte, idx);
> > -       ptent =3D pte_advance_pfn(ptent, idx);
> > +       if (idx) {
> > +               oldpte =3D pte_advance_pfn(oldpte, idx);
> > +               ptent =3D pte_advance_pfn(ptent, idx);
> > +       }
> >
> >         if (set_write)
> >                 ptent =3D pte_mkwrite(ptent, vma);
> >
> > I checked mainline v7.4-rc5 (fe6ff8d5d675): both advances are still
> > unconditional. I haven't measured that revision. I'd appreciate your
> > thoughts on whether this small change looks useful.
>
> Is this an RFC or a proposed patch or what is it?
>
> I'm a little confused as to what real-world this impacts, and why we woul=
d want
> it? It seems like a microbenchmark-based thing that just adds complexity =
no?
>
> >
> > Thanks,
> > Chengfeng
>
> --
> Cheers, Lorenzo
