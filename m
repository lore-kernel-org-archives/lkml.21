Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291117;
	b=J2vy4sqASoxMQO+SBlYOD7urhmVXATVlD/1lB2mGcyS6S10fmX3a4Je9g582M561ekLb
	 9vxqgDeN7fvDR+B80VU1pstzVQ3TlG17wfSnDBnLj5TLLRhMHYJdd9tjgjFUXAz8SDLao
	 uwKzSPs3ZHWbOIhncQ1Rmchpg8ekefC+G4JHoJOgX4vDfivDgNZ9B1XOSqaiW9L48xFsc
	 lxLRo7JUoxH2FGxGkhuDCuyW/wr/vKiTBVyS0Acic9iFFUOO2E3OXc8gWBMBGZx/kwR6u
	 11dvda/uT+8EWWiDGhD1oN1GI5Nh/vX0wKQ3F7Zjh/M4aZw33Hlfhi3NLOxQvrS2Gxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
	b=qGBxKjnqw9P8ObrLONeqBxKmwe9gQz8bjmTPw0/6SHBotoHHuM5MMvslM3wSMgHaa6WK
	 fUOFz8ekOiiTnjTgtmqx5S5u1MrqVLjH9a66afeFK5fvGwybZrDN55JX0cXSRictH3U1X
	 0WADUJ/LvMxxjqnox9OvEqebGH3Kdg0U+c4Ke6XNJMIRuy8Gbe6gsq9NNhFsnw+3erYNf
	 H6DzyXTd+FXFS7/Ih4cBeZvYholGhF4bbGWJo0obus90l/X/U4lnhCSY8bcKEBVsR/8Ub
	 w/dJdckjCnmN5QQ7KREGd8WJ8Nkyv3kLsxNvBP12sgkIO6ggq/Ghduhlyo21sItxMWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5GFWyfU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F94606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F94606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5GFWyfU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso99364825e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:45:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291115; cv=none;
        d=google.com; s=arc-20260327;
        b=Tdlx/ePDYzqrn3C8Z8N40CBUOHPQOE3UANU7+PQU2Me0noOSePu9R2omFbt+8US0zb
         rSeGcMP92J+NNv30bhXsO6wXYkapzmuj74gl26sM/nAnqwotQlLkopR/EFj1DlLht4C4
         6zL+K8z7HHg47syapAOY2MzVIgbhMqW9hLOUarZXL9C00rsIx+yl+ehDBg2qgfxdYTR5
         uUW7+qnz5dzakzBvduXWXfX6Ro9dienbYXonJqDu/Pbk+QPmK/H3gGIwdPBanVmknjZX
         wC2yNw5pu9A8c9Ug8ia5iNB16fsUqcCSahEwbsYUIiTJ2TpGKYm1TzdqX+xof8t8dGVm
         dbyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
        fh=gbkyN9Y98hlG2YNo61rYTrd8tQugO4oM7P4K6YME/3I=;
        b=n6gouJG/0uv5heQID4eAEBAhrSBFvLGXdH25UF8lLZM/TRT/fZruhnywCCOW4BAyNn
         QA1j2dVrPyr8/3BnstjC4C/YdlIyBkVgizOxGvUY6iwi8PiOx3aO7v8cMwFTcjt0QIo3
         9i4trMXNF0MYtbxmINX5uumYVzlB6sZjWA6v7Imp93kJ/z7QfYNb2pdnPxMYWNLa/7eY
         XGnajV3y0ArggEZpAOP72yfFOKpEDVLi35efMGD4Qk6EwMSEAMg7Wnkd1O+UnRVBVg4A
         xdmqt4PnJBffTBxTwUOi5NaJTSQ22RoPxqk/DkkkD4b0hh8/5UW5VODohNEIUIQHiC/3
         AISQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291115; x=1796895915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
        b=y5GFWyfUbzVSCPeOnAlmfK6jXFqfgxrkPTAYG1MGreupOirFt14NqVw6kyhUBMfjSl
         CLJmXc3lnAMG1pW8hsRE7Hg+Jv9WsBR2BFwVH/kYneWKhlKzFXuZ9KH1ez8qNmghslvU
         GEisOmdrcBoo9hJXQez8aOlwEA6pYq2Fyawk2ixspBKe8isTxStLQlVP5iPZyiS5yzNh
         USHq93hBoPeY0pkFKEZ/RaHQXmBmbH9Eb7L9gHUyogto1nFK/iDS9tc7uL/BFJzxOBNR
         wmx1quHwfFVGWXBw0DRarR/aUVKTHdFTDuaSz1MxJsdUS2DhFBwyDyX8uJh/2IvYPI3V
         7/sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291115; x=1796895915;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
        b=vWcA9vOBUK5Qpa7pBtpIeRDSh8G9sc2+jqzzzwp/IQMU9p3VJtw/O8bZEdex5qN+5y
         nFjh7PxUavtsBMsn3RdpvUIzf1UgzI2Z0ToSG6mK4MjnOnq/SNVINH2etHMl+yMx1GGf
         xrDcfnEKThLW9w7Otu49p+ewJhIu0/BiYGYDIc08C29q4pK2nhktEw02XN4bZHMCpPtt
         x6ENHWY2oetP2S+IYPitLko5TOljvC3MzJDfnzqw1O1Id48R667iLbPTPYjrvtGbtCdK
         zRQurYCU6cnCD6xVOsM73NADyaa5Fd2Q4LjKG38N+nGhbDFNSS0gfH2VN4oqL6CyVN3y
         ksjw==
X-Forwarded-Encrypted: i=1; AL+hErHz6ATBcD6N8IcxzU4NMa5y6woHAQs6nz3J8KLnh+e8WFCZQeCBez2ac1WXvCEJyf0A5c+qEJlsQ3ef4D0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gLvl+IQjk0n9NK1J5rJGRTf5UsSEqbTOwmd4aYm2iuNlmDbf6
	v/SugljoHmL4CU1fUI7MXfcx/VEelrRBMVi52U98QJLadEk/iR26VTvfdIQhR/nI8EH4Hv47jN0
	ZjtHEJYV80UNc8JTev8r+v3X2xl5GgrI=
X-Gm-Gg: AZFdTZfjOURvPMlHGye77Tq3Wyt20MzQCeh0Cu39EF8h9AOEF4q3SNQl06v5XCuD6NY
	B1cQGCDbaGbKA1+mwWC2iZnWn8Q2tKB8NvTCF1ozOhZAq07eZSCG+iF8FSKU0DLV7nusgyGJ+pN
	sk1XWI/CgsPvlGepro/28jpw/a860huJM25yPTEbO53H+Vedzf3g8+SeMCONbGQ3v8RUmxxIh8q
	m/0w5yx7iqhrbgKCsDZxlrZAfwwW45MDY5NM7KQU2Y/nwwPxFBVugXR9fyLzS3RMRWnzfkczn9q
	/M31WEC2M4o1gX5V8knjuDyKry5or8nU4ieoZmFtO+J3NuyHEkJlSar1A+tC8gVvxdMquL0xAN7
	YZONrJND9aLq76fVCTn2oZabCIJTtot976VlG40Om17SAvjDTaPxIlLNyVNWrwnAh3k3OY2kzPn
	iezdVhqKF8T/INBiEwJrywzugZE4Rp8GeOgB3u1HAYOwKH5q88rOWyTug4gPs=
X-Received: by 2002:a05:600c:3b83:b0:4b7:6b96:e431 with SMTP id
 5b1f17b1804b1-4bb88822242mr977397005e9.28.1796291115256; Thu, 03 Dec 2026
 01:45:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
 <TY4PR01MB4439297A38953121F8BA3837DFAA4C2@TY4PR01MB443929.jpnprd01.prod.outlook.com>
 <b044bcee-efaf-4d44-8870-060e2b436120@app.fastmail.com>
In-Reply-To: <b044bcee-efaf-4d44-8870-060e2b436120@app.fastmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 3 Dec 2026 09:44:47 +0000
X-Gm-Features: Aa3M54rw57QqfIvG3Qxr-HMmd6oqVGs7_20OUAWTvhKgf7pans7WUTqAW-MdyHo
Message-ID: <CA+V-a8vN9e3GMrLhTE+vVZ1hH6wHyHCYCDLRZuK9PU2jup4QVQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] arm64: dts: renesas: r9a09g056: Add ADC nodes
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, 
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Thu, Dec 3, 2026 at 8:26=E2=80=AFAM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Prabhakar,
>
> On Wed, Dec 2, 2026, at 17:51, Prabhakar Mahadev Lad wrote:
> >> From: Geert Uytterhoeven <geert@linux-m68k.org>
> >> On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com>
> >> wrote:
> >> > From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> >> >
> >> > Add the three ADC device nodes to the RZ/V2N SoC DTSI.
> >> >
> >> > Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.co=
m>
> >>
> >> Thanks for your patch!
> >>
> >> > --- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> >> > +++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> >> > @@ -626,6 +626,150 @@ wdt1: watchdog@14400000 {
> >> >                         status =3D "disabled";
> >> >                 };
> >> >
> >> > +               adc0: adc@11c00000 {
> >>
> >> Please preserve sort order.
> >>
> > I will fix that and send a v2 (along with patch #4)
>
> No need to resend, I will fix that while applying.
>
Thank you for taking care for it.

Cheers,
Prabhakar

> >> > +               adc1: adc@11c02800 {
> >> > +                       compatible =3D "renesas,r9a09g056-adc",
> >> > + "renesas,r9a09g057-adc";
> >>
> >> > +                       dmas =3D <&dmac0 0x25b5>, <&dmac1 0x25b5>, <=
&dmac2
> >> 0x25b5>,
> >> > +                              <&dmac3 0x25b5>, <&dmac4 0x25b5>;
> >>
> >>
> >> > +               adc2: adc@11c02c00 {
> >>
> >> > +                       dmas =3D <&dmac0 0x25ba>, <&dmac1 0x25ba>, <=
&dmac2
> >> 0x25ba>,
> >> > +                              <&dmac3 0x25ba>, <&dmac4 0x25ba>;
> >>
> >> I can't find the MID/RID values for the second and third instance.
> >> Largest DkRQ_SELn value documented in Table 4.7-22 ("DMA Transfer Requ=
est
> >> Detection Operation Setting Table") is 0x1b4?
> >>
> > This info is missing in the current HW manual the next updated manual
> > should have the updated info. I got the below info from HW team[0]
> >
> > [0] https://github.com/prabhakarlad/img/blob/main/adc-dmac.png
>
> OK, thanks!
>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> i.e. will queue in renesas-devel for v7.5.
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds
