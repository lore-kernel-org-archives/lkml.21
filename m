Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227509;
	b=UM8sy8KksJ0Fqfuza+VDgWJq5JPN7rOGBr/Ruq/tP8akwGFDmsj+drs+C8Dzvm6BfZyR
	 SoGtpUsQWKC43zpcMN6eRrEf+P1/UABK5YMMbiqOZPjdkjeOjeXeye81nbIBg/ohqLLJa
	 1ttyR8SkgmVx875+UZYz57lswo6u4vQsaYSzqKaGY0thXYf9fIp9FeT1XNZ0erAGUYWi5
	 MC2XxHz4g04U/brvI3K6KiPz8yDCbNtTQ7MhbhAyW9a/bLlgx7GNtbpo05xb3od6dDrnP
	 wb5cJft7NhfRRt5XoVvnwC3L2NC8BxnIHyN3u9I+affXl1DlfAvyMdVFstUHsdoFW7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pVmQPaNQMERSLMhDSUg18co+hvwWhERFrg1W1qBJ6z0=;
	b=qqO2otkMbUuBiDru2sbq7JP8pytIDMJiXRJriuJvLA5u1LOgZpfMUP7jI/6vg4u++4TL
	 RG4eoXOpo8IBYMubdfbe0yyYPVn4MatMUsMrl5uhGMS+3nUnUaJqtL7HvgagVSt3+9+i2
	 FbSi2XkiOfYIOePFy6Rk+x2NZ4CnRWWl443ARt9ZxZKzMqW+2FlJnVQ03rP9oJA6LyWiE
	 skcbsrVs4sgshzJU7FzrRK0RVBb35kQuSm8zz/Zipd9Cg0giO5LC6P7zUi+hN823hDpRi
	 WRcqC+CPOTKULnPf1AsMAXFxqUlZm/np2R3TvnIakSqoUAAyvhmGSXPhcT0VwctvHhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUuSCWo7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E78606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUuSCWo7
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4fb5d96b3so204492947b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:05:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796227508; cv=none;
        d=google.com; s=arc-20260327;
        b=kwIAugL2wI8Mq8DhLehAN3q0/1rvfTMqCd68tsJwh8rJ0ubWtXRkDsNrFnGBxCGhgm
         CkMDg7Gp+PytqzXvlfarCMp8lto1dTNgGzcfsMR88i/xtM/GmS0H2v1YiYDxG31nB+e6
         3tsnwVDmWSTHZoQg6n5lptMZ4pWoDrQ0oJO9SvQdJWRdwMAftIW8v1n+g2CH1PMoj6Es
         gdlb4C5uY+26vlvK1N7G54LHP1fAvtdfM/Jzfq8cT/ATX9q5duX3wH/zcRyUqbjel06Z
         9ZqSI0hNJoN1cpBHuKNMFNjor/sq+zyC7bO0epmJsMaUsANak+4raTSWXY2FP88A+8rE
         wlpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pVmQPaNQMERSLMhDSUg18co+hvwWhERFrg1W1qBJ6z0=;
        fh=plI5b36y4fIe8kALnzP6jxE16hw7xWgbNIL7cieoMRk=;
        b=CPY+3MkZ983byOONyn4TKCxZRLu2QNHMhTtWaCA1kDZP99bcYa9FT8fQecc7QFb7Ap
         Bp8gnFHfVdfDZYDd1LMbP7t46ZI0tNIgYnpyaQwP8/IEOYtZJr8bPr+AkW1pxI76uiVH
         SAbJgxJtz+jiNL3lr96t5qXESqXjXAyC6+RnnVlUFgU6uUPK1TWuH6o+1HQvqg3OpPiQ
         SMcG+cOzTxxyuio1BFblNRWtdpaCnFWlLxfCciiNVlRL4/jHDHaAV6nRoZ/MPzwOacFC
         2Xo2SsHoK8Bo3ll8GGaFePOAqduCVDYyEVMqZfTkkb48F7mVM4AvPrijYalZfXBClsfu
         MF8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796227508; x=1796832308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pVmQPaNQMERSLMhDSUg18co+hvwWhERFrg1W1qBJ6z0=;
        b=qUuSCWo7wdyxtIwAjZLqQH6WM2P99LYvBosURKyhrA5CcOBP7q089nx60VIaB4dVRg
         eLMFjU94z3GnVbM70J0D0lcIkiuod+yV/+7vbFdgf0xnYNSL7rwWz0ackwBE5U82GChw
         87zELdM0N0KxQMoRcYONs+kwO7uxmj2n+eXxQyug58RmLzaee69/LGQGj25glyeF3ynb
         EIaZuvLD688jPa01RsvHPIxBbJ1uN+WTI5kVkrhgMcp+v2Rt3cA2UzcPP1ncF8rMklwD
         Q7bCIMkDTQB2Y6OSzcczsorFivZ+a9jlZxmZsLcoQ6MvfyjQ4KKxrfdaMfT4eDCuUSt0
         m08Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227508; x=1796832308;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pVmQPaNQMERSLMhDSUg18co+hvwWhERFrg1W1qBJ6z0=;
        b=NbplEjYaIxD2jYNt5KCc7GcyVoRwi73hblESjUxSXAvu2SLF9gowYKLH/PEYla+Jpq
         0nXmJibHVsh7jqaMrrx/0fg7xNljZjX3dZUWElc5sblyt3Xg2SzkOrA4j7EEdBFsrvL+
         PXuth7fZmVfgLS0/ceTeuRVmadcE2NFi2dCg7P764O0ptySBRMNeUtqY+u3K2bpDSoKz
         9O0Vp3KPYcNMqyxJkkqYFdLcE3RcipzBvKCPK1lAzu9pMJKxC0ewk+0aV6JY/Ex44/Gd
         1oQrGWxiNB5lNUI1O+oIq35TNOwCLL0NEaQe0vf7TBFrs+5mpYDwCKolDqBjy6cnXAnK
         uXvw==
X-Forwarded-Encrypted: i=1; AL+hErFjO39JVWscbmPO8BhlDRfseFOS0fc2/tikJSSLD9hfDXdaWl8IhOZhes/T8K+t4QqCcx+EgT+2g/4N71A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LRCWOjNNXXeHVPEeV9ZCgkRZYVhHrYcvoal5lqj0Tv6re+X/3
	lzZ/cZmCjf43HYky61KxfUoTr8x2NGSSyAVitDwY9EEFcdxVuCSW9jVZyzRNwZ8VfpCVeK5hmj/
	ndzclY4xXXPz7pKvw582u4kALm9eI1mI=
X-Gm-Gg: AZFdTZdbi2tM6+sobg4FkulELAbxcm8XFXe8sQ+Ka6dUEEqHYdcM/UC9qSCwGPv0Pwp
	0+Yl7tLRMN3Ypekzetfb/qXC7/EHN/7nFDVAJHw5cF+vqXXcrcQBeSf4mzIs714WnH6Dfc7JJcP
	5xNRAyDqqc5urv07S/tBvznOX7tArMDlRUjqvBUHmEX6/I6ngn2kcVGMxXJXIGZB6vpZVoqD2Sg
	pHopeHSaDEzfmriphg99z2/U5mhoZkMDYT6XCbeA4fePweGcYeCpxGTXfCExVXueK9aBiPF1JVq
	21Gg7rk6MBgZXPCIjK34gyNz5MbmbIZVqm/GSS7TkKTBD2O+YgThsBaFJMlIUseuxflSXA8Hxp+
	0llyFY6NbEP5jWHfJrHHgYcdB6yyx1pNqpWtb/qiD18xyMQRYuNmBL3XbIitE1NbPT6zAPZ1mRq
	7OApFcRkbFizE=
X-Received: by 2002:a05:690c:e3cd:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b518f44b5bmr156034367b3.29.1796227508273; Wed, 02 Dec 2026
 08:05:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com> <axAtX70XNAKQOaMK@thinkstation>
In-Reply-To: <axAtX70XNAKQOaMK@thinkstation>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 3 Dec 2026 01:04:56 +0900
X-Gm-Features: Aa3M54roAo4DVqfGLDy2YjczYRgip7W_mMNdwt1u5ZktZCXWZ-6ejqHdj2PuaUs
Message-ID: <CABFDxMHC0f-9dnB53dfqyeeUOb+yCzq=Bkk5ggERF2UEzY69Pw@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, 
	Hao Li <hao.li@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 2=EC=9D=BC (=EC=88=98) =EC=98=A4=ED=9B=84 11:51, =
Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Wed, Dec 02, 2026 at 01:52:51AM +0900, Sang-Heon Jeon wrote:
> > If SLAB_STORE_USER is enabled, the requested size is tracked and
> > kzalloc() zeroes only the requested size.
> >
> > But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> > the requested size up to ksize(p), which might be non-zero even if
> > __GFP_ZERO is set.
>
> ksize() says "This should only be used internally to query the true size
> of allocations. It is not meant to be a wqay to discover the usable size
> of an allocation after the fact. Instead, use kmalloc_size_roundup().
> Using memory beyond the originally requested allocation
> size may trigger KASAN, UBSAN_BOUNDS, and/or FORTIFY_SOURCE"
>
> > So copy only the requested size instead, like krealloc() already does.
> >
> > Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> > ---
> >
> >  mm/slub.c | 12 ++++++++++--
> >  1 file changed, 10 insertions(+), 2 deletions(-)
> >
> > diff --git a/mm/slub.c b/mm/slub.c
> > index 8e6e900fc39b..9742c2825a06 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const void *p=
, DECL_TOKEN_PARAMS(size, token),
> >               if (!n)
> >                       return NULL;
> >
> > -             if (p) {
> > +             if (!ZERO_OR_NULL_PTR(p)) {
> > +                     struct slab *slab =3D virt_to_slab(p);
> > +                     size_t old_size;
> > +
> > +                     if (!slab)
> > +                             old_size =3D ksize(p);
> > +                     else
> > +                             old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);
> > +
> >                       /* We already know that `p` is not a vmalloc addr=
ess. */
> >                       kasan_disable_current();
> > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize(p))=
);
> > +                     memcpy(n, kasan_reset_tag(p), min(size, old_size)=
);
>
> Do we really need this when kvrealloc() frees a slab object and
> allocates a vmalloc object(), why?

The case that i identified is below, SLAB_STORE_USER enabled:

1. process A allocates with kzalloc(80). write something to it and free.
2. process B allocates with kzalloc(70). get the same object from A
allocated. still 70-80 bytes have data from process A
3. process B calls kvrealloc() with __GFP_ZERO and allocates a vmalloc obje=
ct.
4. then copy ksize(p) =3D 96 bytes which might include non-zero and did
not originate from B.

So, if you feel the existing logic is not harmful to production, I'm
okay with that too. In that case, feel free to drop this patch.

Let me know if I miss or misunderstand something. Thank you.

> >                       kasan_enable_current();
> >
> >                       kfree(p);
> > --
> > 2.53.0
> >
>
> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon
