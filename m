Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134595;
	b=bLY0pXp7PRI3qShedPs9Vn8Myi/h9rVDdeF+sstcyg9hTzdHwEwu6RuMjR6MPCtINtoL
	 V0RcTSWxrwsy5CTDXsLM1s8I4G8hJGkckQ1Si7BVFFhk/GtYBJpRjGT0x3APwCdI/Wgyw
	 TWFvER+wyQkAVvDMXWX3eTAYas2juj5b3hV+5WOEjU3lBXj6lcBdO7Ee0Xq9ydDSG6N/a
	 1FIPaQ+bj7sY+sQHNKaOV9veWYgmBwp0gccta68RtQjsb7vfNFUz2+tEGD0zKswP7bZ3O
	 lAj4dFLUo8egucafxAKcTbfmXvicWz2qjN7jijUCQC616aEZXTok0AnzguHgqhfDX0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=N2FRMY7I7KZqKmkdh7BrEpFAc538Wowye7I3sY8HyUU=;
	b=xh+ukOA3PRvdRVWfcfSwvtOf1bskmMYNTqZlpuFQ+qngOccOsXNChnFHX/sI89qwsON0
	 cLQ8nfJznnqcRI3zEGv0Awi8esMmb/0YnQLICblPRxkf+IFPQA2YMz16iS3qZpXCa2eKO
	 41U6mza4kSi+bvDIdOYEljY5aYJT5kR9fdOyqeWS39qaHEUx7riq2l/kQaslRAxfcgFi5
	 dB8QHZZR01yinqZTDluyOGtXtroPVF+e63dCS11pLbpZIPbclkIOU41ibxQqPfzZmVczh
	 JKOWj7vFgx/1n22+WapM2zb5GrkZf4xwmN2IcO398rbWy7nSWmb2Nizuj6QrcI4IsrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdPg805y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F76606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdPg805y
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso108901781fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:16:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796134593; cv=none;
        d=google.com; s=arc-20260327;
        b=RxZfsKZS6ED5BDTI9zJTOhe2v1tN1lEcBxKjKJa5VNTthNEldP9MwrRn0KfrFJbbpA
         Qd8p3tW8lpMqveVWSYgGZN5X9AsflgyPLIoFgOkBNtGh0CYdBeHYGPDXv0sQVmJoLV1V
         ViSB8Dx35OFm+DnQSe+QXhZhmTk6+qcBQTcO9GvggBP3Ru25xwcn119sqP631g3v47aE
         40XY+uTsCI+gIi9u4hDGUswp0BuGkqmflJFg6RMym63mDGWFm/Vhc2qmzUYHTivBQUvj
         aarnaGePGLgSGc2VQHVqK4Uk9lCTduXbz0YUp4q3RUMKC1yXtUgTU4NmPUj9R9xir8cg
         KZnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=N2FRMY7I7KZqKmkdh7BrEpFAc538Wowye7I3sY8HyUU=;
        fh=ETJpkfQfwgGCKBUveMox3HhSuAvuuOKgpwn/Fc7ZGFw=;
        b=UyoTuieWWfdxPcUrXy4jseZPPQi3ZIXclSreDEB+NU5FCxqd1SpB9ankrHGomiVW6C
         bEvy+k2x4cVrcHLBOzBoL1L3DwF+LB6DILTL2h8fk7YHOKbpP14/vsXbC1i9I/nOZHdL
         BNx4InXXfEJbiHZRy1Ll+ggyUakecezLLujwG9KSlcBATX9FjNbpxyw6YRKhbDicbbcy
         fsVqtAqIbRoNGPTKh5JpJAe7UUaqUZUFj/20RPJfQ/SvL/FU5oAnrdi7CNXnUb2KF8HB
         ocoA/JoBtA1hi2fFjYRTY/7ucFfdkOhQMCsxaBH96dQ5uO435pT5cb5GAdKnszhGGZnQ
         oadQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796134593; x=1796739393; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2FRMY7I7KZqKmkdh7BrEpFAc538Wowye7I3sY8HyUU=;
        b=bdPg805yntiBOOkB7l6CdI02wF4dqrycs7U0luilHHTxp5p87CkIMEOp7WhEachsNL
         ODyxGFwgIA9cXchJoTnl9PfjyRC9d3qcPzOvH+oMgTltqOXikDZ2GCh2ZbAehfVu8XNA
         U0/fzrSqcIupruc96TgGRpUA4fxpjJPXcwzef6f3dQc+USvCSBNGm6KB+lP5yzvGY3v1
         diYTYVSDJ7i4ut+mm4k20+r/GlrBH+qZvmE8AD0ABnmh5UPxGvrjkWK+SMa7cHWRmbeu
         LvHj2ixpXey1lg+qwXldy4xuUqfNUhD6vVDOEi+2n4n7Pi94Sn9a0NXFAOhKylYjg8xJ
         uFXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134593; x=1796739393;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2FRMY7I7KZqKmkdh7BrEpFAc538Wowye7I3sY8HyUU=;
        b=BVq1cRJ9keivHYq5G+9fH07vj0W/Q1P1/GHTRygGYuvb2Gfiis4kz3ezaQGtJeF4fH
         itwAZxkR1SoZrO9D5YA+MalTm/e8EXa2Sdyu4qa0gpGjDbQ1gWnp4/yaCMOiKG4UXkHT
         bc/gi2qM/w2stEMng9Yk9acmJNGAJgNFx9Bqj4bw/zz4HSkIK2wtDcjjOTFwi7sWXkq1
         RBRj6oIJGipmcTO7B38JWdnQbKVSzbsvaCE1Mfca8byjs5Y0e84xMKS2zBeJNLmakC1B
         0TiAB5NMJnI9UwUaqBsFXEKy3RrWMISL9hVwt1rC51GfDxzHidaav7GRbZv2S+qXl7Rn
         aH5A==
X-Forwarded-Encrypted: i=1; AL+hErGBEqueLIshAflzoJBxtMspjZRjlzvDWrqUktPJPP7Esz576s4/K6vtA0PSJspdRGjo82B9qRHjMkSIJQQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4XQiwu6f+tP8ZCRRTuBDjhqGpnIaWdCtuPrGNPTbzo9WH6dk4
	GX8AVIvY+6vj4Xu1bQCsE4naln5k6qjbtzRNsj7lHXBLWw3A8Yi8U9TJHg09Tew5pv4hvEJ/1RX
	X2at5GRn7JHLoxsFu4KGqjA2BH9qfio1Vmw==
X-Gm-Gg: AZFdTZfUNFsp2irM3if5Cvty6ikPM7OXMOH8he/digWarzcuaqCUyjGVuCrDyTAwdps
	ur+Xc5NTVqkOlQZzQmsoydkVcYMWY8tzAiRhZA8TTbQHZoXk+eiN2X/gDcyssfT748CJOGIAMV3
	+EsjxEvlklLih6jI5YQDn1iuzN/pzoh0IM7f52Lv5E9inN6NvO6KY2wNxhiwoWvw82CQRsCpB3X
	/duZQczTakq4vboNcBbrdjUVmC9SLP9wLcJvAdO66G/dcNKp0/LyNfoN1Aq4vPOQD4UU9tdoydz
	UyD+ZFVJRrTZpximG1ImP4XqmQcdwK0H54oFRHMBdpxYQIhjxRYg6+vDfpP4ybO1uY85kSO8Fct
	IjDDKp9tCH2V3u23eBnTxUTuiV2aRCy4cbcPHA7TsGwL5Le9jPDvFBj6/8GF2zBjuUGo=
X-Received: by 2002:a05:6512:2522:b0:5bf:c94d:4b49 with SMTP id
 2adb3069b0e04-5c1b7bcaf55mr9936655e87.12.1796134592562; Tue, 01 Dec 2026
 06:16:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 09:16:31 -0500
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
In-Reply-To: <aw3ErpDOoG3FBr-C@pedro-suse.tail5790ac.ts.net>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
 <aw3ErpDOoG3FBr-C@pedro-suse.tail5790ac.ts.net>
Date: Tue, 1 Dec 2026 09:16:31 -0500
X-Gm-Features: Aa3M54pPDecQf42GIdFJcJGWa59-PAg7z40euUzacBQtSzq090qMKEuggqM-ccs
Message-ID: <CANGjgdn+yr9wJ6Qw6MDRUYohp-6Z_bvJa0ge_hOBYx3k0KYeYA@mail.gmail.com>
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Pedro Falcato <pfalcato@suse.de>
Cc: Dev Jain <dev.jain@arm.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Pedro,

Both tests ran on the same x86-64 machine (i7-12700KF), with kernels
built using GCC 15.2.0. For the follow-up, I used the same v7.3
kernel for both settings. At zero offset, the kernel made the two
calls as usual in one setting and skipped them in the other via a
switch. In a separate check, both settings handled the same requests
and number of pages.

For this follow-up, I used the same 128 KiB libMicro test. Skipping
the calls was faster in all eight pairs of runs without probes.
The time per request went from 2.465 to 2.373 us, a saving of about
92 ns. Even with the code layout fixed, the saving was close to the
original 80-85 ns.

The first test compared two separately built kernels. I checked
the machine code: the stock build inlined change_pte_range() into
change_protection(), but still emitted two calls to pte_advance_pfn().
With the guard, those calls were skipped at zero offset, and GCC
also emitted change_pte_range() as a separate function. I repeated
the test using one kernel because the original comparison also
changed the code layout.

Thanks,
Chengfeng


On Mon, 30 Nov 2026 18:48:21 +0000, Pedro Falcato <pfalcato@suse.de> wrote:
> On Mon, Nov 30, 2026 at 05:21:47PM +0800, Chengfeng Lin wrote:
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
>
> This doesn't match my expectations. What architecture is this? pte_advance_pfn()
> is a fairly simple function with (AIUI) a fairly simple, predictable branch.
>
> What's the difference in codegen? Could it be some artifact of code alignment?
>
> --
> Pedro
