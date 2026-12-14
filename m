Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229809;
	b=0gmfPbgqoC7eO24tqVNdguEG5ewH7p04E1B+EmKO0D5vuw+VDXSOhYWsrUlrnAZ2mvic
	 LG19uxVbfFljNzNJ8COOkXPq3Y34lqjnmglbnMOo3xm11NGYzdORxxMhR7IMR6Qa6/oJU
	 ZpzJaPHDnSp50z99WJriSyKCu1eJUF/Qlxf7TEfrCBE4RE0WLJkJKOWXydwfQ5IssnROP
	 wpOEDPOcoPBVivzXydjZcEchDJaoE0OT2QEUf1C2rJx6zM3Sh4P++PeEc7QUZwRcRnGdI
	 9FJDQnVEGk3KPC3lUCpVedNqhV1xIS9XhpcJOrndQ7zyzmSuyD3jjashbLezCzU9P1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BuXWuF2YTpGK2CC43ums4/G4pR9PpNCs4kg6GY1P7rQ=;
	b=rmQKT3VV7HR40Cvr9Pk38Gd1yxEsOwuMWGeE4heXbqoj7QHmOPJPqI3GxvCcDHYbwjvB
	 KSjH/ccBFnHbhyFsqJk6YCkc0b7u3qnYo8QjF1533fi782qIOhuzjPsPu7DiIgVnvKIaG
	 JjcPX8XyetB+NA8jvMYtWlMPwHJishRFUrnF5pTCSYHOGfXxwp0VR1xfy8d9/0gjzD5jP
	 foD8edggUbG9YGSk6GB6S0Ca8IbCjSBEX4RG/H+Cb94kpmr2F3CmvZ/ZASWRi+4jcEN0X
	 eDafNRpMEdGJa6gwXMSwKRohUn+ens/Shf6Ezehuv4ug01KXukczz3qNbdZH8R8+3cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjEmYlKR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588AB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjEmYlKR
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5981c4834so26294927b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:30:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797229807; cv=none;
        d=google.com; s=arc-20260327;
        b=a7gWWtuArY8FJVHcEJtxNxySl6Y+C9vC31vurP7VQO8DNqQJtwVJPm6LMv2+UBI292
         heQAkVvqNKbHE5wSyUbEOPxKgaRYoYaBmp30qf6Dx9NHJV2aApUN3WRues5HkhxUtFTP
         1TZPDJxdSGug5OxEfHWA+vFEnhCsZ3wUFZy13irgDjNCYVk4JaCZz2Nnq4bt43ZMTbRq
         UkrVP/4KveiAA9Qmw0ElzHDAEgydPyUm5oJvI+2V70G0Zusu7qiv954YmoKRTK+mGrPI
         qRPlIvUK3AXasWFZRJpIXt6hyBTiEfhD89JnAlL6dHtKPK1oGKsa6uDXh+40v3PdtZso
         L95A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BuXWuF2YTpGK2CC43ums4/G4pR9PpNCs4kg6GY1P7rQ=;
        fh=//j8HqkkISY8bJ6AK+N+SbENG1cMZo1Y9sT4nMRtomY=;
        b=gIX8mEd9zIgs1U4nd/CC1YB/beA/JdYokapY5QDGoFJROC+rkneGDacCuJ8DkbkozY
         BxeBAApQzi263dBM0vNS8dGbEAlkERdBoKMIHnjZlT721+b9hlWG8I4a5Z6+R4A0IJCi
         UsAdxtZZmXJKVyV4o1WzKof3+CzlOW1AMwzdM13chBk9HTMrfzacu2N8nI1Gz5zV6J6h
         VYTa8CobXCqIpwLr3YgmeOcv1yi7Sfr5YXuf0NuPbRWpcHNz394NaN9Ycth0IV8H3xta
         xVeG9tOq/EKjt+qLx+98MKne4j0fVdhVZXDCSDP+nTg0QeXZnEO8LUPhiRiOeA8ZF43U
         0aVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229807; x=1797834607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BuXWuF2YTpGK2CC43ums4/G4pR9PpNCs4kg6GY1P7rQ=;
        b=mjEmYlKROyfQdlgXojeSMLu6I87BxgDLY00Ut5Hi/T/BmNHcLXHcZHSuxi1iOZqdxw
         QIjJFGSKdRWHQtwTLB9jas8r3vd1VgZqU3GoQbYeaxZSX7tOSEDOPt++zSCBQX0kYBB9
         Y5azSM7tHjxcl3XrIoU/SGWTS5UQ6id8y4m1xPjhCNhbBpFdi1xPEBvX/DkKzZ5ywwIE
         ypsI3jtVA4d4h4zI9FQaIYuK9JYycppdY4j8fjBRjUm8badeIIQzIFNnV3976erBwTCj
         O6G1Xo79J1KE/E1lF1I0FM5ByC2SXZgrukEvl4RtNrTGAr6XXNZzxZTKzeC1FFnnVcgE
         xGKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229807; x=1797834607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuXWuF2YTpGK2CC43ums4/G4pR9PpNCs4kg6GY1P7rQ=;
        b=jB2r0LzSsdY16lVxxkAAlg0lEr4lU1Gja4MbdoZ/NWrhFjt0A5V5qqD3cmhedkhwC6
         FwZKYVgWUNheUrgj3fVcijgBCCWM5zzidUEHz3PKy6MZEjcs+GnQgqdSt3PxJ6c/5l/Y
         DBgd/8QUuJJUc+H/kn89LFafhOZUCtl4ChavAM9Os9YuK9K7XtxxmyYlcnwfurGYR8VC
         5F+LEXqArZMHrqlZ1Izwj+I8PGFpmW6uMvq0dCuZf4J5YiHBMp+3ywka0vuTZ4s9LJe7
         +yUHWio0BcD2pg6OaOXX4Cf3FiYXxo54p2bg6U49z7zgXZ0sUpq+BpWf86jBQKFco5z4
         0Q4w==
X-Forwarded-Encrypted: i=1; AL+hErGg+/adGmsUEA2Hsb0dis1mnaAmDQioAMLuQk0NkRnnvel2KdeWQwh+qsfxo0NWTy3EcbHWnYxwkTKRlj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi9+b+4fqgbW9PPfUhqmLPfmHlQf9o2ayjPv5LTCXLxSfACbln
	+xL0/trMrwEnJEcf54QaYc9nSl0p9OGGR0jJy5qDitY/mI4CQBv/Msiy+EMG4Mw+h4vFkXiUret
	UYcHElb3sbL77c0aSF++padYajt6zB2c=
X-Gm-Gg: AZFdTZeBiDQnTY0Yc+7B8RmsBETGw0eTTgnWRI9W17s2504CobursEvBeIt7CkYhEBf
	1FkbSb6mChtocnXZeF9MVJingp2ucD0T408BbrGA56+DS3qnp0dJXo/r9FXruqno3Qm0q2UFCUW
	irxyWaNJgCGmAKOhjqyUpwSmLWiZFt9TiFKopfQMWgclNsJ3ryJPfN1Wy8FwSGJtW/hujnI4n8L
	rSeuiGfod8O4vMDrAUldrq3rkELiD+XeKQZnAsgCCeMWDC0xk1t0EVyIYP5auBXfjdNIM/pLR22
	y6GZ3pq9+hW8naWC3ETzVfbYs2obdNqW7xwQE/6yXBgnywWb/oziZ/6dvFB9b6dQzARTZZoAnkn
	7CMKSv9GLWcQ0boy28+jL/EwSzTF8lChv1iIvXYhUAYuVaB3AcLJDGMfv6t/qgTggFxziyAH/1W
	2nezFh7MhJxalE/UwgFQPI
X-Received: by 2002:a05:690e:b85:b0:671:506a:9fb5 with SMTP id
 956f58d0204a3-68067dc818cmr1996800d50.35.1797229807184; Sun, 13 Dec 2026
 22:30:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214021935.1451944-1-james010kim@gmail.com> <ax98uorMFgvkPoE2@stanley.mountain>
In-Reply-To: <ax98uorMFgvkPoE2@stanley.mountain>
From: James Kim <james010kim@gmail.com>
Date: Mon, 14 Dec 2026 15:29:55 +0900
X-Gm-Features: Aa3M54osEm--vEO9TK4DJi85Z-nPFqGX2kcXN1MB4tCf-7BLuX6-OzsT1_DDd3w
Message-ID: <CAPdMtfcB7J3cgBMULE3ueYZdKaMK4U3EZQSKG9RUrt7mW-AJ=g@mail.gmail.com>
Subject: Re: [PATCH] rapidio: mport_cdev: fix use-after-free on failed RIO_MAP_INBOUND
To: Dan Carpenter <error27@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Matt Porter <mporter@kernel.crashing.org>, 
	Alexandre Bounine <alex.bou9@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:21=E2=80=AFPM Dan Carpenter <error27@gmail.com> w=
rote:
>
> On Mon, Dec 14, 2026 at 11:19:35AM +0900, James Kim wrote:
> > diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio=
/devices/rio_mport_cdev.c
> > index 40d2953a9a7f..ae5187b2ddf4 100644
> > --- a/drivers/rapidio/devices/rio_mport_cdev.c
> > +++ b/drivers/rapidio/devices/rio_mport_cdev.c
> > @@ -1230,6 +1230,10 @@ rio_mport_create_inbound_mapping(struct mport_de=
v *md, struct file *filp,
> >       return ret;
> >  }
> >
> > +/*
> > + * Returns 0 if a new mapping was created, 1 if an existing mapping wi=
th the
> > + * same RapidIO address and size is reused, or a negative error code.
> > + */
> >  static int
> >  rio_mport_get_inbound_mapping(struct mport_dev *md, struct file *filp,
> >                             u64 raddr, u64 size,
> > @@ -1248,7 +1252,7 @@ rio_mport_get_inbound_mapping(struct mport_dev *m=
d, struct file *filp,
> >               if (raddr =3D=3D map->rio_addr && size =3D=3D map->size) =
{
> >                       /* allow exact match only */
> >                       *mapping =3D map;
> > -                     err =3D 0;
> > +                     err =3D 1;
> >                       break;
> >               } else if (raddr < (map->rio_addr + map->size - 1) &&
> >                          (raddr + size) > map->rio_addr) {
> > @@ -1282,7 +1286,7 @@ static int rio_mport_map_inbound(struct file *fil=
p, void __user *arg)
> >
> >       ret =3D rio_mport_get_inbound_mapping(md, filp, map.rio_addr,
> >                                           map.length, &mapping);
> > -     if (ret)
> > +     if (ret < 0)
> >               return ret;
>
> It would be better to introduce a variable here like:
>
>         if (ret < 0)
>                 return ret;
>
>         new_mapping =3D !ret;
>
> >
> >       map.handle =3D mapping->phys_addr;
> > @@ -1290,8 +1294,9 @@ static int rio_mport_map_inbound(struct file *fil=
p, void __user *arg)
> >
> >       if (unlikely(copy_to_user(arg, &map, sizeof(map)))) {
> >               /* Delete mapping if it was created by this request */
> > -             if (ret =3D=3D 0 && mapping->filp =3D=3D filp) {
> > +             if (ret =3D=3D 0) {
>
> Then this becomes:
>
>                 if (new_mapping) {

Thanks for the review.  I will add the variable in v2.

One thing I noticed while reworking this: v1 was wrong to drop the
mapping->filp =3D=3D filp test.  The new mapping is already on the list
before copy_to_user(), so a concurrent RIO_UNMAP_INBOUND on the same
file can drop the owner's reference first, and the error path would
then drop it a second time.  So I plan to keep that test:

                 if (new_mapping && mapping->filp =3D=3D filp) {

I will send v2.

Thanks,
James Kim
