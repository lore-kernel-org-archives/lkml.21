Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357735;
	b=r2i2+/VM71SBGMO5nXkhdHo7uibgESLP4/31n4WrRK6ciXOt4C7fKdrhoxq2YiYRqjqp
	 2qPZw72bP163XkTzpeZ7xLmQXE8p7Lwy8JDa0efcZPnv1CFDwjCnNVnS6JBgscJOgn4TE
	 IV2/fAzALW/hmyS+vsKcGAQPDqU37TYj8woPS3EPZXsocXolbkmNba3EtNXxy9GenWd57
	 sApdcrfrlSVi/EQ9tinIpjk52B10uFFahbMpDFwZyAhjTrb2Xs2xM7blvldUTGH2OSzQR
	 CUl5PP17XbC4KWwxOzoN6bq4NIyZzV7cU1egl6J7/tlubENi4+N1s86oZgRRwtsc6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357735;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LthKFrs5DQOJWphxV8EewzpR3qIXLf2oxa9XMKebgDQ=;
	b=vZr2QVUIPvSdASBrAPq/9fmr0Lp9G6GXsPwW84A2rJLDXHZm5+Onk0JgfpG8Yyr/XpU+
	 PFzgA51eAKj4QwDiNGFETMXKCTbyaGCGaeWrG9PcahX0Ej89o3+ZJko6DkVKvP/xkg7L8
	 A8euUS2utESZgkT90G9ZWcxjgzVha9ZarybD7C7EKaSsZKqqglWKllDHq+SS+sCNlAabH
	 NFusU8yqwDzjZR1lSb39jqKmbn7QKesct5nSQSsIHqtiFkg91ANaqtlop0Mh9ovcNbolj
	 6mw1pnJD7hiPT8DxXloe+t/+K22w52CDh4fDxGoEgoG5M0Ol6ZlEtmZk9m6trVv1zOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTdHnCKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458C6606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTdHnCKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DED061F0092C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796357734;
	bh=LthKFrs5DQOJWphxV8EewzpR3qIXLf2oxa9XMKebgDQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FTdHnCKToaBh+fV1+Arn6QpnS38r5Yxlubk/MV33F5BGZ6mgv36awP68bc+LDLQrY
	 Ep/fBI3nPXBjDd7fLMl8ePi6MCNDrnru8ZC4n5rFYZPiLbrA13FVwr5HNcL7VlFjI6
	 71Zhk+SAEIFMZxZB43h0zlTkKcJLkbcFx/K6m45bPXdJLzLE6Qt409/lt4WB6PiDyg
	 UBCvXHinDW+LjMVDWV0gwIYf7AeL5KOd3iyeSZ3csx4hGObh76Watd/EkxIC12isGL
	 LuaQOuFe+5SPrx/pVK1DGaAqQbgan6+9Jygh3oA/vFGwa/ke55qg6+aLyzU0k3IWN/
	 r1CSuUp57J78A==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a7cf5badbso68747985a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:15:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGV+fp4Ed69Md3XTY41ANvE+mRs/WbigPgiOnchyx0DfrqYHZU3BSkPCGLY1oDrle1/ymJCVjhwSoihiN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fYr7c64cDN1Hek8l82R1ID8Ag8v7+e6EQp0imBFbtmyhv0zRN
	6nK+NB/tYUXQJFNZw3u2Pbdsmd5p8TAbxvF+lpWbDSnFeOD+IDMmcmYV+bRw1BHqD5dtRpZL1xV
	7+mi/7HQvyOYn94DGpI+0LAV1dldZnhI=
X-Received: by 2002:a05:620a:44cd:b0:949:82b5:402d with SMTP id
 af79cd13be357-94a8277abb8mr123365485a.12.1796357734303; Thu, 03 Dec 2026
 20:15:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123054746.2579253-3-senozhatsky@chromium.org> <20261204035642.582133-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261204035642.582133-1-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 12:15:22 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yDdXCprwLa9gv=wWbjUhCnMy1tjYH3mOBx0oHmenjQ-g@mail.gmail.com>
X-Gm-Features: Aa3M54rb9FVMMsRVXsj8j97YyF5ymiioTUbeljYDweKkXe9Etd7kYow1DlDI3pk
Message-ID: <CAGsJ_4yDdXCprwLa9gv=wWbjUhCnMy1tjYH3mOBx0oHmenjQ-g@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Jens Axboe <axboe@kernel.dk>, linux-mm@kvack.org, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:56=E2=80=AFAM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> On Mon, Nov 23, 2026 at 02:47:37PM +0900, Sergey Senozhatsky wrote:
> [..]
> > +static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > +                       s64 amount)
> > +{
> > +     struct zram_pcpu_stats *stats =3D get_cpu_ptr(zram->pcpu_stats);
> > +
> > +     local64_add(amount, &stats->stat[item]);
> > +     put_cpu_ptr(zram->pcpu_stats);
> > +}
>
> On x86 local64_add() is an add without the LOCK prefix, but on arm64,
> which has no asm/local.h, it is a full atomic64_add(), and this patch
> makes munmap() slower there.

Right. On x86, an RMW operation can be performed in a single
instruction, which is atomic with respect to the local CPU.
A LOCK prefix is needed to guarantee atomicity across CPUs
for ordinary RMW instructions.

On arm64, we have to rely on atomic instructions or disable
preemption for CPU-local RMW operations.

In your case, get_cpu_ptr() already disables preemption, so I
think it's safe to switch to non-atomic operations on both x86
and arm64, assuming there are no concurrent accesses from
interrupt contexts.

Hi Sergey,
Could we squash Hongfeng's change into your original patch?

Thanks,
Barry
