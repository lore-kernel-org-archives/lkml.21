Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797179536;
	b=oKY1LKuEd4iws4rNyRIUOyuUey/mwnEQi2pmWoWOfBwSlkttW+kzsBUUYHRxgGCjRmg6
	 KbCAtttoITi5Mav+xRoUBoBJ/0/PWvxWvb6HWTSElvJUydNiETQGh+BPyOITldqytggZG
	 75n7qBpGy1XelQJjP7J14Viq18X4KqELJBnPmYC2x3nhtRMcXLBdadzK7Snyu1lCd0mjQ
	 F2+H9dIepa7Pn7epa2ViIAVhT7ew6GJTcZ30LJvcD1FoiQ2WnjEciUAUEHiWcfLPJ9vj8
	 vpzaV4rcClHwDhcWBCmsUBcfQNiVglTpnA3LulsZU/UDeFPifgLG9b+31nBlZ7OpB1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
	b=i8DEFrHLWP7bAzn3627Bb8jnxIFrUNJSruaXyO1y16SkTD9EI0J+EsQJWElifslsvOix
	 5P7odA3VHvMwSeUG6f7tOZEuLQImSEC5TrD8PHNWCLUm6B0GvtY8H/5zDU1Tz8sLpzdtt
	 GEWKpQmvhXHZGQaVGkX7oeTxVQoUvPreqe7llvymqA3GZ0OuBeLLTahAnTjyH+7v1fD4H
	 NUazczKwKRtJ5ptjxfPZke+sj0sTAKQBS1v2L0Lmp2Dfs7cuJratI5g7Ub1gvyy2fnqLG
	 8+Y39CbYTpUNSK9g4oh7f97iCwaFHUZTY/5sKSDkBUV4Wy9UxmWIDDgRLofcFEsQKFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hjeO/rrl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FE9606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4FE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjeO/rrl
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3866a784546so3304153eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:32:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797179535; cv=none;
        d=google.com; s=arc-20260327;
        b=krSpOSgyluTdQj6WivxJDOWBdufuKicnHT+Dz6Neveip6S3OZFc9OcX2HlFOP9rMab
         lQZ8VzUW/vPTJ/n1A1DW+8xMI5wMCyiRaqpCs2lTwam5rUOvbycX/XyiNltU6lMGDhIU
         XTPquCTHMv0cLtXyswTD46DhO+S/A2Xxm/NZB4ToP28e98K/x/zVJ8HMS30Jmbds0wMh
         e3slZS2RsmAvin1v6TcUmSfzrsZJMHx2ix0SRxW8x8a+jdMZMD5K1X3LEStV44zXb+zn
         Yd7QPKb/ZhS29Me0s/gaJkaYMtJW3EGJPZq+Hs3BM2Y2jYpVadtRhcR4s202dSsQIFil
         IGeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
        fh=JB6O4wqduXq0BX0oVBBEdwOlIc/6YWukcmhASgBoado=;
        b=l9VmGjMdZdEWigN+1/Fwn+hUUxvE/BdbHRDqQTVaLhi13j/dd+JhoTxXMnsmc445YC
         Iol1SbeB1raW9JkYg8/QfBV/ZWZ384bMDxNOEIGNoy4r1kQEYyMvYnfqNvKAa1WByaAi
         B9GkKUNS76EAFUa3zgAasnr+XfJhq8REsp4hpuDiRTHcf09yi8IZpgpBC9qQemLQodn8
         iK/UOzOCKAFFQWXTfZWHp5ueXXP3cxD7jnwWzRQRXb1X6ICl6Gtad46ly+tHe07SFFhh
         i0dxZqvsSaqfk4cPygQBzv5EGnFWjTWqu/fl+X20HtrPx8l3Z6mN5kns9dM2p/Uck2ij
         PfEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797179535; x=1797784335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
        b=hjeO/rrlwer8dLdi8oXo5T5Aob4VeI3w0c0LO0xHHfqIX03dpNXr0CijGU7cOBN50B
         HIugIqTfw+CZzPEwwRg+VaeolQSzATvWaO/9Q+yJcj4Uq1gp3Il7C9TAdZub+V8VA90i
         sTm30jNCpsYr7VDSSZr/nT7cg/p5hfnWtVUdLBt+FaqimM2PYxg8UQJJLQqnruS1+I9g
         mNKoP0WHbfETM/hDTvGyyffHZkJy0h7z0l0IwbWmNQOnw/rK3on6yclSMxzw1YY8Uy7M
         Vi0UZKsYxg4LuvRK84IVogA5TSWMyTllEP7+JjtnCTk5oyiQDt5OxwvYnCAjpHpcyqF0
         a6nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179535; x=1797784335;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lolNKV5aqNnwe+dwPbB7TiPKyGVE2mzWY4Qu/xsXIXM=;
        b=C8sRwVjuPg+JtP5+xXEUPeoAW77P/iNXShVR+za4IFajmjW2VM0x5GatXStq2j5Lis
         z1t18jYBUFReqFUaM5j3DqLmjtE3DfXfHIsKb9WHNZHA4HjzCWLaL0lOMmQqq4O05Mvp
         jdxpfPwOGJT5mfnP8gpb4C1bePDcwvpYgN2KUAPPcnYXojDSmaHq+tfW+i5uk8WLZ8Mn
         1Q36jVPprTHcf9Z0kPnSJ8KPgItNp7AzdnJFuRHaVxzEEELUgUX0eskhEkVStXzNSJ3l
         HryIPB1lveEBa6AP+jvClgw4x7yy0epsgAmeTYaH35hMSUeHRfGhyGgO2/5KAgt97IqE
         FBTA==
X-Forwarded-Encrypted: i=1; AL+hErGknMAeSYXVmOyxUeMz+XPYXwvDIACR3BTI0DldNDWZWz98nDT1dJtCipU6f65n88qN6bUlbu0Qgw7p7IY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6yAoglgGJnW9CEqzAkQW92OVD2W33/0DIlpGie5YTs+i7rCW9
	TPotQMp5ACjc3okU64az9PEOr2uxK/WbUe+7d+tsTbstdvBGoGBcFuHctm9f6yPZn9DqTygQ+mu
	FCUVIZvRqKP2aO4T1wO0ckOiplwlZPdc=
X-Gm-Gg: AZFdTZc+JFmWosdXiszUkQAnNZK2+tc2/uf7jTsr08FGKe1ALDomBrzKQD0X+ArYn9k
	5CQM/Jp4Zz0ACPAc/zTxfeFG001i5QzJEqxRBVCXd3cLhXvWZqz+4RLBPsZWlTEKW0+EvNpZ2sf
	xs3lkLJPYn0gzeX2mF+418O9dWY4FJs169qf6ACjQIrdxadJCtWBz74SLswUCaLSQdjLB4FuQ3Y
	ExUGZbL3KNlmKtTpF9kfX7tmNLQXX6cSwHKauzWWWiS3pkyV3mbXUIMFTtuKn72Eey2sXgFJ+52
	9jnD6aPkJej3+VrgkJBgk4rhdYGHsb9d+MMxnnWyxK9xVS8azHNYPIrutazB6YYrLbj/9NkTKif
	huYferNhfku7q0GMBoQBGF2UzKOaR2utyATWbgEO0YTabrli/rc9uWP0GZr5PoSr3rkw4HP47A/
	VeuiTSn7CcOBItDxLegOOW7ik0Wk6qOQ==
X-Received: by 2002:a05:693c:2d92:b0:386:c5b8:960b with SMTP id
 5a478bee46e88-389f6343912mr5712382eec.17.1797179534667; Sun, 13 Dec 2026
 08:32:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154802.5990-1-sidchintamaneni@gmail.com>
 <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com> <CAE5sdEgCBdX9xnYrfYBY90DZfYae46x4uEeuSJJ7p3_+4moiBA@mail.gmail.com>
In-Reply-To: <CAE5sdEgCBdX9xnYrfYBY90DZfYae46x4uEeuSJJ7p3_+4moiBA@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 13 Dec 2026 18:32:03 +0200
X-Gm-Features: Aa3M54oBlZb83NXa3qOAYtrBmMsyXIMmT8J6A-37vZwUaUrvJa_vy6HaYYllGKo
Message-ID: <CAPVz0n1nrMYKjugpavMya63kB16kK7rWj76r1fq2gGHeynL8uA@mail.gmail.com>
Subject: Re: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to
 the DFLL node
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, linux-tegra@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:1=
2 Siddharth Chintamaneni
<sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Sun, 13 Dec 2026 at 08:03, Svyatoslav Ryhel <clamor95@gmail.com> wrote=
:
> >
> > =D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE =
17:48 Siddharth Chintamaneni
> > <sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
> > > clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params(=
)
> > > if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
> > > property, so any Tegra114 board DT that enables the DFLL without
> > > providing its own nvidia,sample-rate fails to probe it and gets no
> > > DFLL-backed CPU DVFS.
> > >
> > > Add nvidia,sample-rate =3D <12500> to tegra114.dtsi, matching
> > > tegra124.dtsi. Existing boards that already specify a board-specific
> > > value (such as tegra114-asus-tf701t.dts) continue to override it.
> > >
> > > Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in t=
he
> > > board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
> > > scale up to 1.9125 GHz.
> > >
> > > Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114=
")
> > > Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
> > > ---
> > >  arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/d=
ts/nvidia/tegra114.dtsi
> > > index a5958f3a965b2..74c35fa3a4187 100644
> > > --- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > > +++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > > @@ -987,6 +987,7 @@ dfll: clock@70110000 {
> > >                 reset-names =3D "dvco";
> > >                 #clock-cells =3D <0>;
> > >                 clock-output-names =3D "dfllCPU_out";
> > > +               nvidia,sample-rate =3D <12500>;
> > >                 nvidia,droop-ctrl =3D <0x00000f00>;
> > >                 nvidia,force-mode =3D <1>;
> > >                 nvidia,cf =3D <10>;
> > > --
> > > 2.50.1 (Apple Git-155)
> > >
> >
> > NAK, nvidia,sample-rate was now added deliberately since 12500 rate
> > may damage other Tegra114 devices if they do not overwrite it. See
> > here https://lore.kernel.org/lkml/12734451.O9o76ZdvQC@senjougahara/
>
> Thanks for the pointer. I'll drop this patch and will it be ok if I
> keep sample-rate
> in the Surface 2 board DT instead when I submit it upstream.

nvidia,sample-rate has to be defined in the device specific DT, so yes.
