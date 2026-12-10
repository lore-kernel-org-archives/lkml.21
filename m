Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796877565;
	b=c97rPIB2mLIIkcRRct2TTlc3V3pJCv+phqbYncrqzS4yJwfW5ZYXKrflZ6bBLifoJfEs
	 MMcezUeiRo2Tb3PXNNmnuidoC3xDwSjnOsGZIZ4uodmZ6+ysPUN7+Dj0JS0+xsZ33KusG
	 Zq6TgIgdGc3Y4VzAPRTnR5b6OMGlqCbE6xIz76rJ2HFS4z6p96VQaG/pjbjUpfoQ7Iivn
	 NqgUubG+3mw3z4BCObQyvh2f5j00iC4ZWfWT4ffJN64UBYEyJnCcPqtRtj4OhV0D8+EWy
	 1LOJPzHsrB0s9VFZ+7/z6rvlb923OEUJ2XG9nLHAiMqBUi1OA692NaSHugni/520EGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ldz+uUnORleholiz5NuG4bhd9GAFvM84z4SofFkPKqk=;
	b=Qp3TQJk88V+vS7LGWNnW0n93J7nozivmnpX3rx966wu8yY/vuIk94bO9MNov0+HYwFUZ
	 77VatEe/j5+4DyDuumXO/G6DlmXg/XHCF1qlk5GUqiPRVLO8/UzRAvECGoGmvSZv3uT5i
	 uxdxf2r9z8reOm5mJRt4B5esTAvLRiT3TMIlbiEZnwmwg+CypQcuVoWX6Iu43mDSYokGj
	 v7eO7iFWJekxo/0vPkt+idjW4XZPk4r+eNkWVyLjef5rZXgRYUaPuAFOnNTPWwMh7CpXp
	 1uRvgISy8wVCF4t0CMklXTgFiWYecG90O7czGe2BsFWfMO/rQFiwA8jZNMx5ZWGBXtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgYMGLsN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34FB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgYMGLsN
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso2522161fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:39:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796877563; cv=none;
        d=google.com; s=arc-20260327;
        b=mn1D0jtZmwDhKDyVbbaPTJ0MXWYgfGWnQTuqNCUjf7BJMdvNrezG9FqWmSq+ZPO3OG
         UeeDoXeVpl1VMdUz4BROZz4hlTxMXqYbOvfrxIUp1x1wk3kXv+TafdredSBnt7S+WbHq
         zERo0XQE8rk0rEHOMLtQJVNAy+V5oa7j7TjKLn4TWlsA4wrlgcZyh/T1JeAz6E1ZJO3f
         YIPdqNMEjauyfQ3Ts6nKlGhUJ50fjlfEoBkeJnc3Es9MGnt+2mK305TgwQIVM3EEn6PD
         xjhQCCVte+7RZxbyCKBybjAdnbK2TQ9lt0oqfMgTlKAlbWKN+g436x0DLGyl8f1WX9jA
         KKng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ldz+uUnORleholiz5NuG4bhd9GAFvM84z4SofFkPKqk=;
        fh=6jGCSRfr77pIYc8GnHu2NiPrTwAXhgtxfq9J4Xm3OWY=;
        b=Odby9YlqwIhomnG88+NP/nY/HPvly8l1xtEsv7izSxh72oY1jlpjIdZtmzCbOUgA10
         ayxM5Zp4G7hhYxwn1ayw7Bokt9xDLJQWNr8GTibaoN3iczPeFLBRc5ayEsPv4GMcke3Z
         Djvw1LBbywMUnfckJytrH7zrXJorbPrFqjBjU/CMpdD4LENt3hNdefrm2zNXM9DYkbL8
         sv7DMVROaMGn9b2b/6ZWBHjYqZp9Y4mqKoiBguz8KwTbITa9P89++ZLTI8u4XpEU2ZvA
         LswLWnili5z2ZBDc8y0v35SOOdU65XS/3nE/B/N80XtaVC3Loxbtj8MuHha/nXVuJVac
         nd5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877563; x=1797482363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ldz+uUnORleholiz5NuG4bhd9GAFvM84z4SofFkPKqk=;
        b=JgYMGLsNxH7Yk4aXXbNQcAvu6ixvTo7zgxgLey3kF1LSqbxk9Eeoho7dz/Asw99g1h
         JJ+TziP/X3hWlSTBlVwgsME6TvPVMMtiyeQd9MZhk5srFwbgfzGilC7VErX499uNO6Iz
         fljemFRRuHaWjSzywfVBN6TJjfgW6yL+kIWLBn8jK5jKtXWCer3jTtO4jxSbALyRmSY4
         o0pNX2EhDYrxyxU97Jr3kcfaXk9a5SeHcIaDGNNpO87F9gi24FSORTm1fM2dHvovPMAW
         NtdETtcfBUummGmHv34ThQ1w4FmULlOE2gkKPX4Lwaf8pyCZWU/X0KAotnEM2LtZ5E7k
         0jNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877563; x=1797482363;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ldz+uUnORleholiz5NuG4bhd9GAFvM84z4SofFkPKqk=;
        b=Zo3HBgyiGrcPQiDogQDGaAGGFUD2caQ1Fai1bkMG73/gR68P6/AYlybGrUUCgZ5v40
         AqYMZUP9bbtpod1batDpOLEa03ON3ymJLn/Ca9Pnk2taT1k5X6GW0kDSkujUW1M9c4Kc
         2KQZ0wNWVRS7nZlNfRFfT+eZzo/iwN/7a1TArL8/LLOt/b2INe3hclizHTpZdUSshHbk
         XzkbWi8uAQdPTSnzKCGJUb9penT5WL3vcll9L+ULHPBtuI1482wZchR6BDdln6BxgKp8
         oAtsBwpDFRmMIej+8QsCjRrhel481VaxZoBvUqYRVpppa7HRd3w+Q6SCsAXwtOZiLscn
         IEsA==
X-Forwarded-Encrypted: i=1; AL+hErHzZRxFETtwiD0ZKLY9o+7AkmbMplpv02L/R3UJjzhK9FXivcOlt/dAiNpS7Fgn+Gjm6PW0J+6loDHbQAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGrU03X+UjIDO9YJuMI4R+OBmkqBz7CXDtfkh0JocME0BXBSu4
	OuKIas1sE9uy/I/ZvBdcQYejdWCTMUUVeTrp1c1hifzFjubfsNAcsZWP3ZKdDsBolik5R/r4Gde
	bdB7CYWhTq9H+SQKuBEuISoyirrTFU4E=
X-Gm-Gg: AZFdTZfbsijMvYQwEoJwqo++/HOzGhwDsAqjSvHulOcmQdh37C38pV3TZdxISQKSD5A
	gqBWzZZDQ9REuisylnRlg4apMXj5cJJTZuwntNJ/XUmMJNt4xyiXCODIcF/HX+EJY5HPrfYUsnn
	zyT5zJiLDB/Axj295y3Bv6OWKZ19yyz9u1QDLEr1NGYLUUt07GOrApFffnBKXuckv590w7AzO0o
	yTS1SCekvCtTDJ2lOHlnkXFuMTu6XiTEhJQ9DygAQykwIPjGe7OzL94kXfyR47QBaI+QKIpPvPh
	1SkijCKf4JymIWYw3P87cMqI8q2qtZoqsDDqI5f+bmbHB4iGaqpL1IhbBb26qXUXTMm9S0doo6e
	4yJDvw5lDeBBQiL9FrbWz+6hbuABO/GEk1z8z
X-Received: by 2002:a05:651c:41c1:b0:3ae:68:d085 with SMTP id
 38308e7fff4ca-3b04481950cmr10850931fa.18.1796877562643; Wed, 09 Dec 2026
 20:39:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209111747.564-1-yogeshgaur.83@gmail.com> <axmIMb4GDtMBYlLx@archlinux>
In-Reply-To: <axmIMb4GDtMBYlLx@archlinux>
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
Date: Thu, 10 Dec 2026 10:09:11 +0530
X-Gm-Features: Aa3M54q_j6hokTDhM9w_dOL7TLoZ9Y7DT_k8Swv7n73olqfRlrf4TmypIn7WE54
Message-ID: <CAG6enPx0VtOPgYSZQs_7iKtCbYVvShrJEcvTp__MHjcLpexmEA@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add thermal profile support for
 OMEN MAX 16-ah1xxx (8E9A)
To: Krishna Chomal <krishna.chomal108@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 9, 2026 at 10:33=E2=80=AFPM Krishna Chomal
<krishna.chomal108@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 04:47:46PM +0530, Yogesh Gaur wrote:
> > Board 8E9A is missing from hp_wmi_feature_boards, so no platform_profil=
e
> > is registered and the GPU stays capped at about 110 W.
> >
> > Add it with the OMEN v1 no-EC thermal profile, like 8D41 and 8D87. Leav=
e
> > the fan profile unset, as this board's fan table layout is not supporte=
d.
>
> Hi Yogesh,
>
> Thanks for sending the patch. From what I can find, it looks like fan
> control is supported on this board, can you share your acpidump? I am
> curious to know why it is blocked.
>
Thanks for looking at this. I don't have this laptop and no dump is
attached by the reporter in the Launchpad bug
https:/bugs.launchpad.net/bugs/2190872.

The fan profile was left out because of what the reporter found in the
firmware, the GC2F table on 8E9A describes three fans and builds its
rows from CPUF, GPUF, PCHF and NOZS. Looks different from the two-fan
layout the victus_s fan table parser expects, so I kept the fan
profile unset rather than risk wrong fan control. If fan control works
with the existing parser on this board, would switch to
omen_v1_no_ec_board_params in v2.

Requested the reporter on Launchpad for an acpidump and fan table
output, will follow-up once have the requested data.

Thanks
Yogesh


> Thanks
>
> > Closes: https://bugs.launchpad.net/bugs/2190872
> > Assisted-by: LLM
> > Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>
> > ---
> >  drivers/platform/x86/hp/hp-wmi.c | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp=
/hp-wmi.c
> > index 0069af86800e..2a91fff91f1c 100644
> > --- a/drivers/platform/x86/hp/hp-wmi.c
> > +++ b/drivers/platform/x86/hp/hp-wmi.c
> > @@ -183,6 +183,11 @@ static const struct hp_wmi_board_params omen_v1_no=
_ec_board_params =3D {
> >       .fan_profile            =3D &victus_s_fan_profile_params,
> >  };
> >
> > +/* Thermal profile only: the fan table layout is not supported yet */
> > +static const struct hp_wmi_board_params omen_v1_no_ec_no_fan_board_par=
ams =3D {
> > +     .thermal_profile        =3D &omen_v1_no_ec_thermal_params,
> > +};
> > +
> >  static const struct hp_wmi_board_params *active_board_params;
> >
> >  static const struct thermal_profile_params *hp_wmi_thermal_profile(voi=
d)
> > @@ -373,6 +378,10 @@ static const struct dmi_system_id hp_wmi_feature_b=
oards[] __initconst =3D {
> >               .matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8E41") },
> >               .driver_data =3D (void *)&omen_v1_legacy_board_params,
> >       },
> > +     {
> > +             .matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8E9A") },
> > +             .driver_data =3D (void *)&omen_v1_no_ec_no_fan_board_para=
ms,
> > +     },
> >       {
> >               .matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },
> >               .driver_data =3D (void *)&omen_v1_legacy_board_params,
> > --
> > 2.53.0
> >
