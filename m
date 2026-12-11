Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998718;
	b=lyNOE1FfUp+8ZVvJoNm79fP/lLi12/LzcFb6lNCuKKLBIY0euBIzXgjboQwBha8FAoim
	 cSNzGmBjwrZDwY6YRJdvCZ7YO7YSNBtqQDO+KA7fV6jt3ZpKxz8ejdm/svXjKZ2ULwrn2
	 1TNH+XXjo4xqhcBsFx8WbFeH5AUHDdXZavwPJ8hcPKOHXtyP2bAe9cYdAYyV4M3ir3Syc
	 fP7MYA1kt8tHVJ6psW5nf4KUSALWgGnV7M+3mWE4kqb5d5GYKch0UIAcO9Ge/iBVFheDC
	 HWX7e9Q3TN2XaAKOSOE/XhYz0Bq2mFyrc2Cka6I8ox2BzomEtYd6kJe48qe/PF4X7YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t0jO40U5t7b0V67kdwZFeYLBaON/E8ard7oOwnNshao=;
	b=ameU81UIy/8lPrKl8p1uqM9qo9nBCS0hjK/ejD2aMBJtiAp/R8wtgEVp6KTb70ocdgWF
	 vgK5S35hOXwRgBJiC+fT9vvbFc7gCMRr8hGEfw4fMfzBuFlMbHEnLWJL5rhCAHVorLANE
	 DR32qt7c1gTXeneOX4dlgdn79U2Cu4XKALF/IswqYvMF80lN5pP43nO+/E29/n5aGtE94
	 TldhtTPJox/OuGqpnxaDxt/1nERxTZQ+SjzckB27OmKAqNw58QdBTwmE5y7ad9Fuz5ewG
	 B/Iu1uX2acJEQH88KA28DzkfVplv+LECw+EycJ0GXadUVV0DjynSkqcUfeW6sRtM4gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjNty1Ex;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED7F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjNty1Ex
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be9601f31so819027d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:18:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998717; cv=none;
        d=google.com; s=arc-20260327;
        b=k0B3RR4Gjd2MwWpZT79UHth8J/FA6cHcy0SxYn7fq+wsEb5/4PdwmP2pY9gZpYtzJj
         9pAJLeLzsWXnTghltX+Hg0emQDcvg2QD+9zRGi66Mc43Tc2cdHuaXZ0jd2jv9bYfPa/b
         8d/ODdFJS0gceYOti0hIK5b5h1UEFIKXGbSfmkEyXdgrkjGtO8LUpcIaZ5Bqfh6mM0fk
         pSgec4nUohhqnl3dz6/P3XBkVfoqr/RODpYlI0On8u6tGYJ3Diw3QAQBUrknjDXcvn97
         6UdUpgnPXOsxk4cUxDqolzPLEB1si631OiEFfappXmzD47bUAB2gHu3P38xxc9l9kJWX
         IbPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t0jO40U5t7b0V67kdwZFeYLBaON/E8ard7oOwnNshao=;
        fh=7yTPRZ6Q0/nok+qpfyiT01H5EmGN+R3nR4zaBpAtcGE=;
        b=DroHh8uh/hEiwU7sJRB3EKAAK8v1Bi2d/esRtxMKJ+0iAttdRX4bs/vy0AK6mmOufI
         6bl91sjKs3480hkhOvGL/KCda20l8f/lk5ygjbZyCMNCYOC0eX0hQS7H6B5LahfRk2dW
         mapnePsSxZwtQ4M986vT1bvOPnuMd91Nw1M02HF3P2lWQj1DnlSWj8vgmKeZ3dGYI334
         5Dx+5bMq1YxhgJY0CR9yQYV9MYfM3CkpVcBszCtQcjlO+FOvNAKoFA2gr79+Gta7JVnX
         3Wax+lDir5deer0KXkFbq/T3iS7XtITqD7UXVorRSGsbngYVPT1lBbxwFNKlw1JzGNQp
         dj5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998717; x=1797603517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t0jO40U5t7b0V67kdwZFeYLBaON/E8ard7oOwnNshao=;
        b=KjNty1ExSTSOgjuC7LHDW0dtpLENaCH1+7vbP67Cze6HN/SESw7tM6PB5TqfR3mog5
         7aqb5StvCxgAk/NR2OCicd0BLw7TUx2hev7e3fi0Md+JERvIqNdyD3n/ellyfiED1OJ5
         YEScVz+ZSduW7s+HOQ9Cm6GK2Ui073DkDURQkfKvFjxXY5zZ2g3wUxnhcv8N1zdRgneH
         GDR5rD1OSqzEe0HFvPl1J/CZIZ7HcJTjb0SlzlbgQNJafjOtx1uSr3mAuQE3uFniciGJ
         yu1Qa0M8PqcKeg+2yrhD2yumWmwKi2utNlxwP6aLszKDh4I4Z1Fj/nbbdd8/v8cJYGnC
         BGiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998717; x=1797603517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t0jO40U5t7b0V67kdwZFeYLBaON/E8ard7oOwnNshao=;
        b=2DGkJ+KegKmUoV6JTPbO7/s5AK6JvIfbdoaD1miwgX2icu/ugcSHG1yhRVxd/U0f6x
         POiHLCl5G0tvVriE8UZNt3CbBk/uFhVfstRSH0KeTW4KkLcwfTxvT2aKwQOhxZ1sMSgw
         VinEAYsgrQ1Vxz2/WB1zLTOIB0BfwMH1g0egVzTszHbDGdbF20xpZ5e22VRqx6EHu28x
         sIOpjTQt7ZUOS5J1enlsCJ6vsoHgyqJ9dOYHYbGUqcqrTuoLWrEe2s9/F/kBUFz+3Znj
         Qsho9MOQARSxwr7sOszA/OCYXooKVlKQyRfPO0muh57Rakjgpb8GuDTpwLxgNzqoR1rM
         OioA==
X-Forwarded-Encrypted: i=1; AL+hErGvSl5icd81gkILlj/2ntEfe/9sPHa/q5QmtbqVZgDIOgHyA06dbwHrl+f1E31cy78bIPDvQV/hA+ypqmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDMTF6rQZt+QpAWkEg0+Rs2aKmlGR0X6L8HeL8hl5oXsmyt6XF
	Xb9VSyr45qNGX5LTUsSAEorOMAFgY5T/LLAcrz92o0iFh5xUn3amQVA/p13DK55aTFQDres/q8h
	l1OEYrhQEqRNXPTEGi3QB/kJVtp5HEqU=
X-Gm-Gg: AZFdTZeFjZChlDybJhc5CqyPLZaHTh+7iwQb7qNrfsUuiwrnbyHw4DDoqLjGxBnM/vb
	HEg0tEYNmfXiEmV8hK2gxiFuuPFz1OU8JsDevvRvLiFpUEE3rAxHeh4+npoe3lRpfrDvhMthttu
	8nXkA0j4PeH7SRbozvDCXaFc5jwWfs62iQaf8omYxf/0ch56RtQui4DpZ+UhjuDNcXp0DFu6sfO
	fK2W1Ng4AjtzeOi3vc7Y3HkuUTf6/BFXbUfFlI0OjJn6eifguzvhN9j/N72w6FHfEpqAV7dIPTM
	VeZdI+yRLy3mScuDyqP+bo6h5KbfMpCh7wT7cBJZpxFwPRQt4cF/iQD6CQfUhhCJZ4FkqP5PwSg
	B6ewxLGyEVJQUWVR/DAqUbfeK/NGB74FlNt968aF8caEqKMYfkw/pSKGqrctB7LoOlUcx1hynKp
	zmyYROWxAIe9F+Of4CvEnjFHtgF0clrPOGs/sMpEHfWkMHnTw=
X-Received: by 2002:a05:690e:1917:b0:67c:58f1:80b0 with SMTP id
 956f58d0204a3-680500c070cmr1474173d50.80.1796998716437; Fri, 11 Dec 2026
 06:18:36 -0800 (PST)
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
 <20261201165256.1286791-4-ekffu200098@gmail.com> <axvmBRqFQdi6CKmu@minisforum>
In-Reply-To: <axvmBRqFQdi6CKmu@minisforum>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Fri, 11 Dec 2026 23:18:23 +0900
X-Gm-Features: Aa3M54qhoEsFMrGOmeqKgQTBTDzYgSCf6ML5UEHRQOjUMHApiO9Hq2WJlt0bY34
Message-ID: <CABFDxMHqJp+0=iGGhuNg6ZqoOw8o_HOt2f8oX1mGExCjv6=FrQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, 
	Hao Li <hao.li@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 11=EC=9D=BC (=EA=B8=88) =EC=98=A4=ED=9B=84 9:23, =
Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Wed, Dec 02, 2026 at 01:52:51AM +0900, Sang-Heon Jeon wrote:
> > If SLAB_STORE_USER is enabled, the requested size is tracked and
> > kzalloc() zeroes only the requested size.
> >
> > But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> > the requested size up to ksize(p), which might be non-zero even if
> > __GFP_ZERO is set.
> >
> > So copy only the requested size instead, like krealloc() already does.
>
> We'd need Cc: stable I think...
>
> But looks like backporting this automatically would cause quite some
> pain though :)
>
> > Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> > ---
>
> FWIW,
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
>
> with some comments below.
>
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
>
> Ok, this is to skip ZERO_SIZE_PTR as virt_to_slab() doesn't work for it.
>
> > +                     struct slab *slab =3D virt_to_slab(p);
>
> Slab objects and kfence objects will return their slab here.
> (and NULL for large kmalloc)
>
> > +                     size_t old_size;
> > +
> > +                     if (!slab)
> > +                             old_size =3D ksize(p);
>
> so this is for large kmalloc.
>
> Hmm perhaps page_size() (or large_kmalloc_size()) would be better?
> (It's hard to think about all the things that ksize() do and we don't
>  need that)

I don't think there is much difference, at least for the issue that we foun=
d.

> so what about amending below:
>
> diff --git a/mm/slub.c b/mm/slub.c
> index 947cdc1f6b4f..7f37bb7464e5 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7305,11 +7305,12 @@ void *kvrealloc_node_align_noprof(const void *p, =
DECL_TOKEN_PARAMS(size, token),
>                         return NULL;
>
>                 if (!ZERO_OR_NULL_PTR(p)) {
> -                       struct slab *slab =3D virt_to_slab(p);
> +                       struct page *page =3D virt_to_page(p);
> +                       struct slab *slab =3D page_slab(page);
>                         size_t old_size;
>
>                         if (!slab)
> -                               old_size =3D ksize(p);
> +                               old_size =3D page_size(page);
>                         else
>                                 old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);
>
>
> > +                     else
> > +                             old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);
>
> Slab and kfence objects will return orig_size here.
> (My previous comment was wrong, get_orig_size() handles kfence objects)
>
> > +
> >                       /* We already know that `p` is not a vmalloc addr=
ess. */
> >                       kasan_disable_current();
> > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize(p))=
);
> > +                     memcpy(n, kasan_reset_tag(p), min(size, old_size)=
);
> >                       kasan_enable_current();
> >
> >                       kfree(p);
> > --

Looks okay to me as well. I'll address it and send another v2 patch
which only includes this single patch.

> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon
