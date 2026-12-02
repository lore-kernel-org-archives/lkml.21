Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231367;
	b=sx8HGcOUWWs/F4VGaJrvIY64zU3DFLjt3ydUPvYwq5pPOCmA+7zpSSiYcOEGCVg2r2im
	 MsPxOoOZIbbLO8ZTqlC8S29880kgOYtRiYlNmJFn9PRQQmE4iSQMSLzneDr6sgucyyOcY
	 nb3MMRG/IY5a6eOaN3Qtgicbe6L6KG4fHiMu2zrq/fOFzuOz93Ungmz7VrR88/zAcwGbK
	 a+46o5XykZgDSxkOFbpkcL5dg17NBE1OIKu8M222lDL2QAZgUUbqrGYlsewRUvVjPf+T0
	 EanlwbFV/+59UyxlBffEwMwD2TAe95HXh/QKfFAuxzliXAx7CUnP571p7K+NQjLgjxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iiQM1mqjs0AsfKxNtVCw+E+UYngjY2BGyASaGNmsqYo=;
	b=Lnu94/hQ0aYmqCrt2H+uru1wmRurao3WJfE+uY6gV893dUaq0sSBp03q9TwR+nGDZ/Nr
	 8pKqcc0Vauq5bt2QCg6wqbY+8oGavzYwyS7BK5XUVbzqbb7rmhE8AcPh5hQF8V18iBe1I
	 Ea49ZQAyesEc/FUuwuWwZyrfqb8dY2woF03raQuTvbctPNm6pXilwqJqBnkjiC/toL66U
	 fYnxGQPLvfxA9NyaSUnTBcJmwfJT9p5lXf2FgCx40nGDUzphXyBkhdyNzVgzfmhuEXT5/
	 WUcUCzOd3yORX8zARYHht/UhzCkTJzbDQbZsKopYGd/AjhdayDq2yBphBsB+hBe2GfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihv93LSk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B43606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B43606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihv93LSk
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4c685c751so119862997b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:09:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796231366; cv=none;
        d=google.com; s=arc-20260327;
        b=ZSIvFCRJ/3ADNj4igMtG75mqotZB+liCLOBZL3XD5Zmxu2R+J9Jtc8yFYpzAUbE7JA
         85Qhn8EhKLGik1E/TMDznBRFN/TZplyOZXMeg5L8/CTL7q9zGqKL6iRcv94+Wv/TnF6k
         03dbm4nXG2Id4xWCLkcWhoa6xQw0e2ys69O4LDhOqkElyGxu1K0jZOeWLaZTiu96gxOB
         Fcixj/OmaqTBhy7wVGG2TjqfCI+Bp4h3ktG8BIf0zj6nRV2OMv/iKhlsfknk5fWsOZt2
         P5/TPvOhM6l9dCl/bzJlJN8Gg/M7S9PKsS70t0uh7rFpJ0Ss6D5b6YEg2+9th73e6Pfk
         io8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iiQM1mqjs0AsfKxNtVCw+E+UYngjY2BGyASaGNmsqYo=;
        fh=SMUt1oqeblvbQ7v8yano/+V+rdZiXDKe2pj2KWe7MdM=;
        b=LD9HTYK+NDvOli8jaz5DPysi2TUA9cW+U+W/PmWuQCgw1XZ1EMlWFixW4SdyxqYKC1
         AscLHPmDcMYh1HaP1zn7Vf1d4SiYQzC2m6i+4SMLwswDhzs9T4LUGKggBZk2R7S+hsMP
         itobcsvqwI3cDyQrq81TrDhtllckFjRjnE875r/wi84L6PvNSisM1hFh8w3ttMs1hHrg
         sv5M+FoshKFIvd5/mZ0E86yxWRCPGgWE0zK/aRwl6ADwDXq8RngO8bi7BzbUR12dN4bz
         V/H9+enjpwdnNdU4ABrAKQBKZTRRevpAKDkEj57FW4zgkGH8Fg+8g8H3E5IrFIafTJir
         2r3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231366; x=1796836166; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iiQM1mqjs0AsfKxNtVCw+E+UYngjY2BGyASaGNmsqYo=;
        b=ihv93LSk6SckUVgxij9dXCzXo3pUfe0DCqtukNdpJ4vosnRL/LJpr4gu0JWRL93AGo
         AWGtRmpU8gg514RGVhR/q9ooRAWsuyW+3NxXm0BzPr+SUILiGphcz+MepGN2CGS26iQL
         IFwDEhK/Bi+p706Y3ujBA9KEfVFrEglzXLSlq4NCkjuoq5snzW3Woj8D8cWWplLshp4A
         xC4NbU4ouPzzZ2EGWGW+At5ZXXSCHjjHgVvp0cSdTXYJ7SsKOWFoYqaRQdNzhSgGHY4F
         SU5yzOi19ixP9vafqC4ha/LVHHwsFP6m9cAvfRKRRUYxE3uNiEq4X18cGphoJHnjp2xm
         vUkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231366; x=1796836166;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iiQM1mqjs0AsfKxNtVCw+E+UYngjY2BGyASaGNmsqYo=;
        b=trmVh74/uad2uDxfptkZ6LAzTsTH0F/XGuQL5OiopxkATR2ZW6+AVK08+n7HAEuLRs
         Et+p/EkeYQemA4PxdsUIgKKygkJCcKps+0hz9LyvGVSqIYxs1ldfFDOgn/aZQDFfqsW2
         CnZ4mRKKyJ72k/m+VDuiaWD0ijI2tw6fpxTe5irKX6m6X7hL1CwC5g4mMVpPLA9xUBqI
         qjTgkajPAV4dgibpESVMKlcpn15vOEHeeH6jTZO43JgQgLJddi4a3o16lYbvlYY5fA+t
         MtQRL0m0ODmZJqnsixklJ3CQwU9El2nGFzyAGOf8Ept9O4oAxKTl00BjliBbMfcjn4sZ
         jMOA==
X-Forwarded-Encrypted: i=1; AL+hErEaEJayanXrvNfaTrSTtp9tc4L9PlgcbqChDegKZCo8Q3hPufayqOj/WrxSNXJJJhUPawQTJVRD0IhylBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uxGQ3UBHM5G9qGnJbWPQE7aJjv0skLh+AYcW5tBezOrBr7mYJ
	3tBHiRG5BKibpu1ssnK5mUIvuG2ch6yxn/FASm6zipzc/oWeGIY/7M4TR6M6vPp9XoUI8qlVcNT
	q1lNqYX5+Pi36PSu2A4gBAvbUKWvA6Xg=
X-Gm-Gg: AZFdTZeeF4Qat/dm6uzdqE+SWxD3ZdemT7peDwbNyBsq5sk9cQTD6YmHVj5cg/+Hv+2
	zA0s3FKW7TUk4Q1Xs0pAZ4Z2hCzJ3ttBg1fs5BepgYSZbkYQKylsUtCv4N9gd4Kz+951NejXEWU
	8ASiS19gsVrQOx0kpVkuY37vfkEgkWLeFD37vZHeL4J2ZSINzZQN8zGCur2KppD1UVrokUqrA4I
	QiCO4ZehIIaxYCN3HGUgfSjGa0/WUonuuvVQPnl6YA6Uk25PmU95hxXlSNgwxFvdya8sdAdguoH
	/3uGEmpHWliY71DsCTcvnau7mKqRNan0jdc8/689IwgkvtXWmZYSZ64Qcbr2l++S8moUUFjt2jw
	3CAZ12kcMHwFQ0bsUNECwEqvLufx2MLsdGXsA0bEK/ezcgNM4JoV8cRvYt9j/XD1N9Vc=
X-Received: by 2002:a05:690c:9a09:b0:8b4:f1a7:4190 with SMTP id
 00721157ae682-8b520514f38mr166484217b3.104.1796231366281; Wed, 02 Dec 2026
 09:09:26 -0800 (PST)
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
 <CABFDxMHC0f-9dnB53dfqyeeUOb+yCzq=Bkk5ggERF2UEzY69Pw@mail.gmail.com> <axBC-fTA2GHXbauj@thinkstation>
In-Reply-To: <axBC-fTA2GHXbauj@thinkstation>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 3 Dec 2026 02:09:15 +0900
X-Gm-Features: Aa3M54rbEwR_peOVLSNJltPiXNVoqRnyiD8bDm-MgxvCQpalFjMBLCE9KwR4B6Q
Message-ID: <CABFDxMFNzQJzHaFys5N=LE2JihFY+mCMhMvGN=H7zES6gE0VzQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, 
	Hao Li <hao.li@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 3=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 1:26, H=
arry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Thu, Dec 03, 2026 at 01:04:56AM +0900, Sang-Heon Jeon wrote:
> > 2026=EB=85=84 12=EC=9B=94 2=EC=9D=BC (=EC=88=98) =EC=98=A4=ED=9B=84 11:=
51, Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
> > > > diff --git a/mm/slub.c b/mm/slub.c
> > > > index 8e6e900fc39b..9742c2825a06 100644
> > > > --- a/mm/slub.c
> > > > +++ b/mm/slub.c
> > > > @@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const voi=
d *p, DECL_TOKEN_PARAMS(size, token),
> > > >               if (!n)
> > > >                       return NULL;
> > > >
> > > > -             if (p) {
> > > > +             if (!ZERO_OR_NULL_PTR(p)) {
> > > > +                     struct slab *slab =3D virt_to_slab(p);
> > > > +                     size_t old_size;
> > > > +
> > > > +                     if (!slab)
> > > > +                             old_size =3D ksize(p);
> > > > +                     else
> > > > +                             old_size =3D get_orig_size(slab->slab=
_cache, (void *)p);
> > > > +
> > > >                       /* We already know that `p` is not a vmalloc =
address. */
> > > >                       kasan_disable_current();
> > > > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize=
(p)));
> > > > +                     memcpy(n, kasan_reset_tag(p), min(size, old_s=
ize));
> > >
> > > Do we really need this when kvrealloc() frees a slab object and
> > > allocates a vmalloc object(), why?
> >
> > The case that i identified is below, SLAB_STORE_USER enabled:
> >
> > 1. process A allocates with kzalloc(80). write something to it and free=
.
> > 2. process B allocates with kzalloc(70). get the same object from A
> > allocated. still 70-80 bytes have data from process A
> > 3. process B calls kvrealloc() with __GFP_ZERO and allocates a vmalloc =
object.
> > 4. then copy ksize(p) =3D 96 bytes which might include non-zero and did
> > not originate from B.
>
> Oh, I see. I overlooked that.
>
> > So, if you feel the existing logic is not harmful to production, I'm
> > okay with that too. In that case, feel free to drop this patch.
>
> A bug is a bug, it should be fixed anyway...
>
> 1. Could you please try to extract this to a helper and deduplicate
>    this? __do_krealloc() has the same logic and this patch
>    doesn't handle kfence objects.

Sure, I'll do it in v2.

> 2. Please make sure that this issue could be reproduced before this
>    patch and this patch resolves the issue.

Yes, I checked it and will attach results in v2 as well.

> Thanks!
>
> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon
