Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899905;
	b=5lhCR+uWXwJk2Q1sM1AHTg3d2WdbMTN9LMiybD7GeSgcny6m9HFcwXWAPmUBH/q/LyL3
	 +0d+xT4AxKYn8NDxlbLQG/ag1qV7iHkuus8aisvPcSfBixAmhfbJsT0OvyS5T5QolXVPh
	 +/V2zemJ9RsJH/RoRK0aHN6YoRCUWmEawIw138RvWwDpFpiI6bwqIX67uZVxyEQZEhhQz
	 y8+/vCDq3mUbhQIKwYXQMJ211iRjQpa+jpiKPMjd6Vh2c5p02SunTcqXWoNmZkoTxDYF1
	 zUPqFzq9tRO6UZlLTOEL2B38JNQ8Zc/5a17Ips0pntxZTU+XzPzdRKP4L8XcWP2Nj7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
	b=kesT0Q/x60tMfnGlyVUWIVsXqzWsnKL2x2iTFXKB+i5Fodc98x+B8OH62OrqQ7oEox9j
	 NxPOcU7OwNdAP6wwdYKUeSs+DWdk4RSuosvxuf8cUeps/YDpytGELmoSYuaKJmPj7ExRE
	 esg60L9Wwg40V4cVv/iZ+rgN77pa9wvfkZ0LZLJeDmkrKZko6WXy2dOBBUwVZ+62HqWR8
	 /4DivScu2cdy6OAnqKkCt3af3h2pXz89F2pgfJrV8rwP7iGchrkN8g3FSWLS6FHA83v1u
	 Fjb+Ow4g3OP/z0Q++z7tP/JPwp049/urU7YuW4uJ8mGWREpF4F96AljLKohlOxUvaDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3+0mo03;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1A5606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3+0mo03
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso488853137.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:51:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899904; cv=none;
        d=google.com; s=arc-20260327;
        b=r8pM4bzEEpu8FsbJfxprILggB9CstV2l7omqLaGxTDLngSyemG994AfbklZof+qPBJ
         3vNN5zoF0y7Y2PNXW2RDAYeRfJGXi8K7Sf/flGz2UP0s40ATCefKJL4d5nVyFi+Rpvsm
         ZBrRsmcVkEjiGQLAwPQRKszL/N2UqziGRe8xAw3HTGGxRIj+ikzd2JpogTf1Df254bKV
         4f+vvazr6SHvLj0kYhbREhRJP1m7Yz6SnFaycVwthG9AsnJAV0lk95wh0PWjXCsgl3Xr
         yaRGj5QxC4bkBaWepiozDf9CYHHfHupS7wgWdGj8GBISniwXdeBIi/LrNC1yYbQxMUFl
         5B3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
        fh=fZJxiLPzApU+TsgtxbYvswyvqckBo+gs0Y7siI1zy98=;
        b=QeR8em+17b7m4D6p8KOJfXKK2dfx7lUfhbOaoHeYiTdcOdkfWUbXKNuPj8YcfoXlCA
         HDc8JqlVDIW/n1cfkUFMdGlRF99UeahZ6GWMGrPCH0IWErKPmD7njFY+o+ZtV7dp9YQM
         GEIEl8yJdVQkuCzy7s2ekaK4TNzQ86Nzeo3w0a4tWsF0kUR5Iiyh4P349pEiUZBT01Uf
         ne3MSVKn9EI/OPcO8ItyFIJrJcSQZxnh7uGy6mDgTCknJFu7yIUa3ZeLT12QgpJG76Ci
         ctqMaGBXOr3rQMZNSVjtMRcQb9rw0ODhdrKkkZyP7ZN0e3eUoW27yTGawTIuhCxPpQKL
         uCRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899904; x=1797504704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
        b=q3+0mo03VfxqygWN9DoIwnDwJ/DZ7/fCAFNBb/bjdWLRcJlk/Gs38yDECTr6zeu0OJ
         P/O8fS/A3TO4QcNhoD/ME6F5VzAMkyg+aN98cVKdyKmDstlkjD6veVP5MW+9FpZJaWZj
         PnUuugKZBlQWnLd29EtiwFHpKUI5QWDQVokSf+iD6OUgPh8haragy4Gt1kw2aMCipD86
         Wcak8DhW7E8+s+kt0axlOqJBBSkf3e1QC0g9nRHzlIGdmRT+5Jm0wZ+4z/22hxTwB1Ip
         6YNHzJoT/+C60khzNXkAs2CaWKIF+Wu0cG5Tvo6q03QcLjlwZWLgf1X4XmJh1nz9mtO9
         w9nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899904; x=1797504704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
        b=CvcRAp+VNqsKJklCY1MHFDV+A7I/3oNc0kq+rrsCVLwROpbhA57bEAov9F4BlZSWRf
         QbhFFHw3QJx/zTZFUA0E8f6ClDmZ3upizL6Nj3vy7kxwJxsIRSb19DGrKnJGCXjQVWZx
         JpOgsBI8Ub3YdUmNCFONzxaiuO5QONRnq+ltjXStq5vxsJrKVR28F3dzki60WJ0VeRzw
         98ujNZHjkDunexwSK00rBQ9/QDS381AEBarguIfudkJV4wWmPxIrJwL0g1qlVQqUxOid
         w/ywgpxOxQvmipx/bZG9lDI1s3YvB7jeipW8zmvk+VqJvJ72kXkEMNFHHWg3q0/o1hwE
         RRGA==
X-Forwarded-Encrypted: i=1; AL+hErGdaF8hus/RYxDwvKh8W98weW/BD+JJ8ZNlcubBQwynwu9sel57xx7Bf39ayXo3gGqEZvR5hQICNCHNAto=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuMOgwAZJ0i+6MPMHgPZ8GaTefJ22deKNKfUVBHteWkekeJhvl
	i2e7zg6/NF8kv02eEPDOWNP45RM8jDdlO4o+fHICsaRgiIpHz84bNoS8PUgrjNfBqam4pr5Kaju
	r2ArMeQvVeTbvZ1lB0SbqqJesCwar9oU=
X-Gm-Gg: AZFdTZd/FnVjLI+trEkXBjs7cHvHztxPTlxtwRgw+nhE5WSeR14D4zOAIO2fRjcf2BF
	1Bkk9MbJjzuHW6OxEljxTL5086spOYbzFRvb37Gl35n18kXQJo8xhwFR1y9DK5jXkdtEoVTFg0K
	jQ1SLaXZ1hlEoCsKx1+xzR0OjubF1mVyByPJJ5U4Utt+qqmuPiGqvQ+wwHkdcmRzOUv3Ttw5MkP
	zbIYMPmzDmbDvAhWvfiV4+RSyos9Qth79YvU81Z2nCaLvOCc556ruS3mgK/cnAnVI3AMwgLSetn
	9a9zgFS1hMcclYQhzIhGNOYHJOSELY8ioRpifEwv1K+oFIWPyZwA5T025e4rRDcFcTwQ5+Ondhb
	Jxcf64SFv3xY4chRYo32lQ01SrOm/Sw0mcMFxjYOOU4Zr6PlVK0xrR8Cv96VQXK3BetIZyUZxaL
	8zm7qEvnzRsgDsQnhY0fiP2XTfNxz7cXR9kHeDrdC9H//IviaWZMyf7Z6J7bZ0lEugKRA0zSgyZ
	Tx34en8ZAfNWhufxo4T3MGfySPiMH1gSWnjMsjt36h/uK1r7oNF
X-Received: by 2002:a05:6102:149a:b0:7db:153e:1a13 with SMTP id
 ada2fe7eead31-7db48879377mr3351982137.0.1796899903949; Thu, 10 Dec 2026
 02:51:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
 <875wx24tc9.fsf@bootlin.com> <CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
 <878q1x1lfe.fsf@bootlin.com>
In-Reply-To: <878q1x1lfe.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:51:33 -0700
X-Gm-Features: Aa3M54pSDPsLTvuTzVPTSNBYUtQOYAdvIYYecUt6YjlMeMtPvMPomDDDY6ETWiE
Message-ID: <CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Thomas Gleixner <tglx@kernel.org>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:26=E2=80=AFAM Miquel Raynal <miquel.raynal@bootli=
n.com> wrote:
>
> On 10/12/2026 at 02:44:47 -07, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > On Wed, Dec 9, 2026 at 3:54=E2=80=AFAM Miquel Raynal <miquel.raynal@boo=
tlin.com> wrote:
> >>
> >> On 04/12/2026 at 23:53:32 -07, James Hilliard <james.hilliard1@gmail.c=
om> wrote:
> >>
> >> > A spare-only read that ends partway through its last page can copy m=
ore
> >> > bytes than requested. Separately, OneNAND uses low bits of the main
> >> > data address to select spare bytes, so a read or write can start at =
the
> >> > wrong position within the spare area.
> >> >
> >> > Limit the last read to the bytes still requested. Take the spare
> >> > offset from the OOB request and have the bad-block marker writer pas=
s
> >> > its offset there as well.
> >> >
> >> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >> >
> >> > ---
> >> > James Hilliard (2):
> >> >       mtd: onenand: limit the last spare-area read to the remaining =
bytes
> >> >       mtd: onenand: take the spare-area column from the OOB request
> >> >
> >> >  drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++-----------=
-----------
> >> >  1 file changed, 40 insertions(+), 90 deletions(-)
> >> > ---
> >> > base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
> >> > base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.g=
it mtd/next
> >> > change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
> >>
> >> Prerequisites are not relevant. The onenand patch set should be
> >> independent. Please base all your series on nand/next or mtd/next, not
> >> on your other series. Otherwise when I apply them it creates an absolu=
te
> >> mess and a lot of conflicts. Order and pace the submissions if needed.
> >
> > I based these two OneNAND patches directly on 4e5457fcbc14, which was
> > the tip of mtd/next when I posted them. Neither patch depends on the
> > mtdchar series or any other series.
> >
> > I rechecked both patches from lore. They apply cleanly, in order, to
> > nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
> > other patches needed first.
>
> I don't know, they pulled many of you other patches. The dependencies
> need fixing. You can maybe retry since I updated the tip. You probably
> don't need deps at all in this case actually.

I'm confused, none of the metadata specifies any prerequisites in
this series at all. I double checked this applies, the metadata format
is slightly different here since I'm using a pre-release b4 but none
of what is specified here is a dependency and should work fine in
older b4 versions.

When specifying a dependency in b4 you would see tags like these:
prerequisite-change-id
prerequisite-message-id
prerequisite-patch-id

>
