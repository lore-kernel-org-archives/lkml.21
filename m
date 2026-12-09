Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796807070;
	b=SJDL7lYMCZ2IER4BxQvEKJhOrg/bwSEp+2pI1PyG/dSkJfpDDIjbDMmuZaseZhScvESm
	 Jzi34A5lUVdsMHNWSomZgzg+rOKunRMrDkjUW60InOrfZRfG1pTmyRdBCxyCan71dbyDm
	 VvTHt+vK8FnOEUvwP77QQZWzXxK71SrGNs7nLDrfbuMP7G7EuEMEPGILKRUVAuWR5+26Y
	 SkZqe7iahGnH54iWJzG6RGvQQFRIjC+HtgZT87Y8jv8Kz/hVEGbBMM+cMV7bIgtO48SwJ
	 0e6PMqZYtd3mKK24cMRNomaTLQcTdmYm9a9yEsVbD/Mmv9Lm/PZuiUn9OWPaxBjAY9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BOC1Xx2dbNc84/Kbk06hjpEWIznrKNHFYtiNM3jMs0Q=;
	b=YE2hOmiIVerq0s+ltcHbYhMwVcKfnZShg4txyatUvleh35Zv6AZnFeFaYopK+xiPjYpS
	 yETjlzXuljQm4gEo+KE/uvW3iT8fn274fTLTxpsPPqH0SzEqZdv0WT/9yXKwIfKu6bk6x
	 p4mUOxxTsTfgrqRkgDI+McbQsHErtWRGijI2x096KoKY2HSfjlKxKEmhI7ylwpc5AvbZ2
	 89LYRimEvluUbklCg6AHrF4pmuUAlDv69CXBj6pWip+4WblkzemVoiNWA61c58366Qh7u
	 A5Dska3H+PQ3XiXQtTwJrOJhILk09pyFDci7lNiog6r2+iqPlWROFuInyUPmhIB0MyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wo85AU2N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F1E606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F1E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wo85AU2N
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67990a45e02so717990d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:04:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796807069; cv=none;
        d=google.com; s=arc-20260327;
        b=iTsWMO88DDUED1lywnXnJFT+PRcHfKIEl1vFb9PanP9DLaiuFwgyWXIsVXHtUIaXQ0
         7nA6binIZV5T0UkJ4fPyo+XRMtRttRB7u837WMxnZ33hrpPLXJ5BaVDUd0ZRhRxoAsci
         Rp2jrDbBs+SXa5j2NKTz8/Eza6f5wPWXuRfHtbcqWFupmd+UpsQjm/AaJ0JTb8PkZ9f0
         yJuSFTtjtchuV66eDevcSgZtsKiGecr4y2mzkrQlp0CHiEGtnrCI6XBEikImzYRyH4tH
         +5ztXW2sdqF6Yx0wyYySK/tb42Bd6Bm0idSmt6atdfdLtytZVmN5xsHBQ6odixlRgIuL
         8ASw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BOC1Xx2dbNc84/Kbk06hjpEWIznrKNHFYtiNM3jMs0Q=;
        fh=mO5yl13g5n9sb67lJjkcdsMYhQCBEHemvwLESg9A2Mw=;
        b=TSlhcTaZylnSCCazxgjqRmFfNKCjzoyiYeeTZI/fCHhBXs5rSXgUj2WcpvccqQZyp7
         3YUUW8IBcmZInaG+1jx3Kz6oLV0Amd3xSOs5aE4yyygdvp2mdBcf/JyAkhaQHwl83EDu
         u6rvYO3v+S6NSdtnwyCHAaX4zw+6SOsoWDQ2/+qXZNVRiyhaqGvnwKnmyB1FExSszPgN
         G+u6qAmpG3h6cIPgfQTVNAO/GA2+msgjhvgeWDGmobFdzIhrZ6Jb1hJT4kmr18/oY/jk
         9Hkk6zrW1nZE5UAmG1xoQbZH/0NYAnb7NNdQ/UVFjpL/EhYFd2apBKtCgUvxUHTyXeya
         Q8uA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807069; x=1797411869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BOC1Xx2dbNc84/Kbk06hjpEWIznrKNHFYtiNM3jMs0Q=;
        b=Wo85AU2NzVMvOAKYdpzUfU4bc837hxm1NUODiYwGBSKcqcBeQ0zFHJhQkLGLbUm45v
         isXFQL7M8LnhvsxcerzYu29nDqZmgU2LqNyHprJY8Xh7aXdI9QOdkSCVDrPZoE4gOdOc
         8+sbOHaiv3WORB4ADphiz+gYDHBmP6jbLIo0KmDjXovLyeDYKV0ULqOyEhuVkZZ3l7ox
         kk5xBz20nqXP52OF4/eMERNHUstVxxUYKL8SNpYg4/sks/9ZJ8tCR0VnIDbNnVI79C6g
         /VX2/m+hG2z9SUL0KeCOgRRBz97JZxMyOK9QjErk2yHpCnBeapePkNSzKYk6ykqpCp5A
         k3Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807069; x=1797411869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BOC1Xx2dbNc84/Kbk06hjpEWIznrKNHFYtiNM3jMs0Q=;
        b=FZYiVaAtRuv27OOUpT9KcAb82B6gx2Y0k22NL0UJyxqsnYe7Ly62Mrde4okaLcrYBZ
         6BQDZcBHPAxw3ToDTdw3CIJO8c0kEZgfUn4Pr/HG77u1asxWFMNdmt+4ahnyqhrghqXM
         gOV4xhg50wyIcUBWxRJ4s7XneOGOTjOEtBCd6ZS4WQgkVJ1hTCcIdKMTBg0b1F+DYzHy
         kw5MULy3+0shbdFUcD58buNYHF9imyHlRPr/2bcXFONM5au6QoZD3jDvcOlYYcpauvQW
         RRV81PTc9nkP42sxAYzrZ486OOaelIMqtndk7kfvGCvAMKCwqspnuxUiJRLX1Ea9fbnH
         Cb3g==
X-Forwarded-Encrypted: i=1; AL+hErEnnAFsSDJHSaZL1VykzUM64+lrYmhokM0x3GVkw15w9ddrR17D4cyHOqPS+aKWeDb6ADWtYeJDJV+yBhk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qX9mtB1hl5KlxJ3HzqfxySXQJOuJSh1lj9kuVhtoxqJj2+t7B
	1pKWjFWk2CVQGcVmo8tMAuLJWq/N8L46VrksiMPHlIJahrjdZR/GdZD8G1zWXnCAehyQ/ZdhydZ
	FdFUdzW89BMMV3L61NmMVhjFk7DUr3lU=
X-Gm-Gg: AZFdTZcxXzkJMXnLFYZ+86hHGEowefvTaixpKgkCnBYtC7wFBVkqMWwbLxEkUNTGCPx
	rsxIshJg8mLKHlyUDYPwClzjXBXASEI/GINpXMraNFBjx+7HT6l37OR7Qlp8Cw4Up2BAxuqObbt
	VrP5uXWiL/++oQF0wGwRd4MEgm+5ohmQFFecnPJQz3iSDrkhKFAq7cRm+G5pLl9qsmT4VZ60NAp
	vHDorc5Rpl+Xd2IMp3ue/rFquZk94bcRlSe23SMjQ31E2P+cIDfon7sUu5mgQB2XcW/6qP6rNat
	YruduOafjhxgkS/o68y9T1F+p+r8+EvKMN7O8WVYI1ev6YhOFS70cj0zopAhINrQJdCdcNDo8O1
	cRhl+zxpVj0f47flCnsU/b1tizYgssYj+xUXNROVOSB913SzN2QJ2+9NlKN5e5mNyFZiUtTq6rO
	4aTJwDIelE8LZSbFiUeDY29PFQhRIBtlLBm63qost8MStYWAOGaWKoUAd7Nq9eAggkKWQGVDeE0
	4YySxpmYKfwK9BFFxQAt3te98ZNN43AFGqm/yEBc3KlSzoAz7mUhBKXBjh4B/igG79OflUDz50S
	SU8UELc=
X-Received: by 2002:a05:690e:13c9:b0:679:bad8:7dd0 with SMTP id
 956f58d0204a3-6802db06e45mr889525d50.27.1796807068743; Wed, 09 Dec 2026
 01:04:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <202304232146.7M89pwCz-lkp@intel.com> <KL1PR01MB5448327326B6EDA8001AF714E6669@KL1PR01MB5448.apcprd01.prod.exchangelabs.com>
 <ZEk4YNQeYohEwnSg@surfacebook> <KL1PR01MB544880BE86B3890E33609C5AE66D9@KL1PR01MB5448.apcprd01.prod.exchangelabs.com>
 <CAHp75VdFqL4e=awSg0pxnzEYLvWRenTYohRfZ5p-ZOc2B5Lzgg@mail.gmail.com>
 <TY0PR01MB5444D77F48A2BF19F3A44087E66D9@TY0PR01MB5444.apcprd01.prod.exchangelabs.com>
 <KL1PR01MB54484CA1950D9468D0228C08E6759@KL1PR01MB5448.apcprd01.prod.exchangelabs.com>
In-Reply-To: <KL1PR01MB54484CA1950D9468D0228C08E6759@KL1PR01MB5448.apcprd01.prod.exchangelabs.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 9 Dec 2026 11:03:51 +0200
X-Gm-Features: Aa3M54pEt35MtEpCKMQzgWyrRGejvv5t4TQYwSQEqMJ5OgyBvHSJh6JoZPJSHy0
Message-ID: <CAHp75Vd4zDugF_2MtEUN6pCp6WQxSPgysWxSOYhyr95XD_4Xjg@mail.gmail.com>
Subject: Re: [PATCH v2] gpio: gpiolib: clear the array_info's memory space
To: Yan Wang <rk.code@outlook.com>, Dmitry Torokhov <dtor@google.com>
Cc: linus.walleij@linaro.org, brgl@bgdev.pl, 
	"open list:GPIO SUBSYSTEM" <linux-gpio@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, May 12, 2023 at 10:37=E2=80=AFAM Yan Wang <rk.code@outlook.com> wro=
te:
>
> Polite ping

Recently Dmitry Torohov has rewritten this part, so it should be in
GPIO for-next now. Hopefully it works as expected.

> On 5/4/2023 10:15 PM, Yan Wang wrote:
> >> On May 4, 2023, at 19:36, Andy Shevchenko <andy.shevchenko@gmail.com> =
wrote:
> >>
> >> On Thu, May 4, 2023 at 12:38=E2=80=AFPM Yan Wang <rk.code@outlook.com>=
 wrote:
> >>> On 4/26/2023 10:42 PM, andy.shevchenko@gmail.com wrote:
> >>>> Sun, Apr 23, 2023 at 09:59:43PM +0800, Yan Wang kirjoitti:
> >>>>> if hardware number different to array index,it needs to clear to po=
ints
> >>>>> memory space if the array_info have been assigned a value.
> >>>> Can you explain a bit more what's going on there?
> >> ...
> >>
> >>> I use gpiod_get_array() to get a gpio array form the node of DTS.
> >>>
> >>> the node is as follows:
> >>> ...
> >>> gpios =3D <&gpio1 0 0>, <&gpio1 10 0>;
> >>> ...
> >>>
> >>> First scan pin-0 of gpio1,its index and hardware number are 0,
> >>>
> >>> if (descs->ndescs =3D=3D 0 && gpio_chip_hwgpio(desc) =3D=3D 0) {
> >>> ...
> >>> descs->info =3D array_info.
> >>> }
> >>>
> >>> Then scan pin-10 , its index is 1 ,but hardware number is 10 .
> >>>
> >>> if (gpio_chip_hwgpio(desc) !=3D descs->ndescs) {
> >>> array_info =3D NULL;
> >>> }
> >>> just set array_info =3D NULL, Should the array_info point to memory b=
e
> >>> cleared ?
> >> This is a good question. The entire algorithm is a bit difficult to
> >> understand from the first glance. I need some time to check it myself.
> > Looking forward to your test results.
> >>> if not cleared ,I use the gpiod_set_array_value_cansleep() to pull up=
 or
> >>> down pin-10 is invalid.
> >> I'm not sure I follow. The array operations are against the given
> >> array of the descriptors. If you ask to have that operation done, the
> >> all descriptors in the array should be considered.
> >>
> >>> I found that the set_mask and get_mask vlaues of descs->info are sete=
d
> >>> 0x03 in gpiod_get_array(),
> >> Yes, this mask is for the argument. The 0x03 is the correct one.
> >>
> >>> I think 0x401 is their correct value.
> >> No. You have an array of two elements, and not 11.
> > Due to hardware number are 10 and 0 , so this mask is 0x401=EF=BC=88bit=
10 and bit0 are 1=EF=BC=89.
> >
> >>>>> if (bitmap_full(array_info->get_mask, descs->ndescs)) {
> >>>>> + /*clear descs->info*/
> >>>>> + memset(array_info, 0, sizeof(struct gpio_array));
> >>>>> array_info =3D NULL;
> >>>>> }

--=20
With Best Regards,
Andy Shevchenko
