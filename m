Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981125;
	b=oYLl3jKN0pl4eEb8rAeSK5aHmiSa4aJ/6729OAb1Gy4c626k8qPtXh5n91lbn+4g2qti
	 hJqBPm8zKorecM7TdD6halx+Ef750RRhLZvWp5xCcB0Mnpwb6IpnOMUt3gjWRX5ar433U
	 hWCOa6iB/IiKv3ie0VOqIT80le5obQCehnvCk0beb5zP44DKnBlhrYWwj/TxUw/0L/Kft
	 bV5Q14g8mgHOB1nYf32cb2HYjNpHLc+Ru08wyF4qFR6b77n3mdzPjPPdcpCAUmJk+5eOD
	 7N+Zg21ia2oTqdkT+cKQTO+aLz+zormrezuiS47rwwIJJFY0ljNVlfBHyDzIlbin/FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
	b=kxEbp7Bvte3L5lpzFEAhsIyFGNjKnOKlTunKHH/kKJZewKclYsxVqVVAsbIVl7iMdTo3
	 h5BG0xNaXuo4+d555GZJJGHQzq7TU1dHz7sSNGN5WINgw/ZOQZXSlvSQPVwUSFIIgWbQc
	 anZNOBw9gE1JMOa5II2XjrJP6rzmKIugbJwvyrWnjcJkTkcXeW98n6/sXO73gqLVnWmFE
	 HW9wjjMN/ISZRUEmXV0c5qoyi09W+IviqbF+uvyrTjcaWRzfV7fJEFv1pJCS0Riip0YZa
	 3CJR1GqmHGgI89S5mTk7ovLTDs2LXe/eIndeZOAhMGoDJIcWecA2mWVW1rGow3Gi9Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQMsSDv4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5116606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5116606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQMsSDv4
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92106d5371dso3467346d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:25:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981124; cv=none;
        d=google.com; s=arc-20260327;
        b=plLFDm9Y9//bQJcGRNUWbGm1Z4499htbALMgnDmYL5aHj6JsKWrwA8A8O0ryO+hyEV
         91iM8Tc0ujqaOuYnLzKqEXd7OSanCEfgXGpHmYa7Uh6jj7plz/T9zu7MnZ2pNH+J1V5v
         4gTPkkKFQ004ukz0e0tw7w0ygO30KMH2zeBG6CPr+zDuRPoFYXnVB3MIuy9wcWRT5Crl
         1wGjcr0/7G543x6QMF/bOHkyicX8/c2l7CrrDgYPIikAf3YghJYcpMyRfgCl8VlE9nP0
         qCY7dg8fiJGrdNO4ge7mUc+49lq1cdA3uJF6/Ubn7HJZfXCpmlMW/mNXtqSsK7pTRSxs
         VTKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        fh=S72vJOIkGu1oQQeff8mvJVo2y2i3QKAPEBXX4bVZ4nY=;
        b=hDBFOKT122z4R7hdwB1sso+a+Ex0+QR84AJ3aTq0NR9mwYdurLgZqw6UFD9PSL92Oy
         UdApodBkGQJgtUFq3RP4hC+ZtRixqEXJtnZiwLX8Gi3tY8y2CcbUusbQy97sEQo48BNK
         ezuT1bp2tE6zh5jk6Yk5yxdn+YeNxek4brwPl47dVZT70je4B0/n/kNe9R8v3wbwbCh5
         WTZpYKspLdCSyitx464OM2siEp2DyBPaOwyeL6sYv4jQZSdHfqOGihee2txjoubgpplv
         yqBwJTh4hyCIxrMUYg8pDb1c/LaTY11IT+njOVfn6ypbrYPfqhTEHrJCxZZM8l3W3CDG
         oQpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981124; x=1797585924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        b=KQMsSDv4yYYi9kFZYOI9P23CgyN8hYNI30UAJRwIrsQwJMdjSMRwtchE1x+PeAaqW0
         jLzdPyg6IVSZvRV/0NGrBE/Nf5fNisw8GJXjuEkDR1QBKzcwVuJEPcnAaIA+GjbBE7AV
         7EpVoOwVLdlQUo6JQvt5yhcrUSN3Sdn9zOeUHRNt6w83EW4Nf4K5VBDHbFuhhordc1kO
         G+2hxRgD4V67Ki2NOfdkvD8htMSlX8qUtSBZdPTMwViG7RUIDaRzLkr99bU4ikqhaLc6
         KP5J0nws+EnZD5Qfoku1e+nOarrkt4aCr0+PIUwyjG7bAIl6PM7b+oLoaCtnzCtDNnzU
         QDGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981124; x=1797585924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        b=0kosfi5DkXhmk5cVPo21Gaphd2GfZjZm567wfCdAWwk5FV1wNnI4kDjHq0yWG9q+iT
         FTwLKZF1uJY+V35yqABNSQfAVtbDB88j7QdVjXpsQN0GQApgcpy/AqhvZZPG4RWISXbR
         86k92h1Nr6Z3Ndm9AqtF+CC8en4bDrQWmDsT0UL+yYtCRpeXeqAyhWn2ityI8yFXY8Rs
         +IE4S+br6Doo6t/Wxfe6Slqq8Tca8clAJlZuayGH+KSq2Jjrrm0d2ObPP4JwS+iRUhcP
         xYmlbga4YyGAJXULXnyXS5x98KzvC9/yd13/SeWD69mK/nJx5yOXLAY8AoAWvpNA3UEH
         lnAw==
X-Forwarded-Encrypted: i=1; AL+hErGvTXyZ36CWoBBEDFNe5MFz0D3QTUOAIR0zE8VHJwncAnfF6TcCE0+UJCzMyBKuDb6bdUvncoaqwBGDtAg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rWe4995cG7gfQsCaFAlKVWjUBT3GdeDcoFW7CiCx1UfT1u/XW
	uT5Cma7Q1FsXbZGLrLnwsTe8zqQpOIYCAuiLvXHxZ4kGDsnBmw4CNXpMkZJgkSRbB1XS8r2h65d
	/JdDoifO2mnbMpPAcD4J1Y3HrodkBd6Y=
X-Gm-Gg: AZFdTZebCbh6y+sZDdHM4bNAR2s06qLGatcpzlCQBVoxzPhtXSgW+XSqkcvKPXvOlFL
	6a3t+MO/yLJZs+PJiflQtWiuFxwnHWSOAo0G5NH5jukC8dyiW/3s7j3vijLScPOljAcWZu42LZI
	WtbTzTban+Pi+deP0irKtKm1GFfF0HnYavqjKTqcABpq+mkMQwfRjhjqA+nFSTkEibES19u4M/Q
	l4NY1mu5Hh8aMHPkZkYpmDGHY8D1qVMpPjcmmaPAF3mfVO4LKYzFY3/t687Kuev9jlTeGyIZfDV
	TKzmcziUIWSiLjy6lxCro9Krf91SNGQysF2/aQ3whr0ICOLFOMfMYbUysNEBYFTid6aELQBEpy9
	xpICcxZ4YhESx1M0bxjKRm4J4koAltS/MP2wgB48=
X-Received: by 2002:a05:6214:4012:b0:91f:2374:9b65 with SMTP id
 6a1803df08f44-923eb44b090mr7886236d6.21.1796981123809; Fri, 11 Dec 2026
 01:25:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260730-upstream-sanmiguel-remove-hsc-nodes-v1-1-f0308eb8a00c@gmail.com>
 <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
In-Reply-To: <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
From: Potin Lai <potin.lai.pt@gmail.com>
Date: Fri, 11 Dec 2026 17:19:20 +0800
X-Gm-Features: Aa3M54ozQMUWywE2d6uwh8kTC28sCDPOOTvgAiOmO_iBOCcBVbwvVdwlSLyNBng
Message-ID: <CAGfYmwW3sZ4O8F9LGrEuEnEL04DPpz-DkF3i-6yHOzyCWiz5Fw@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: aspeed: sanmiguel: Remove HSC nodes
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Patrick Williams <patrick@stwcx.xyz>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Cosmo Chou <cosmo.chou@quantatw.com>, 
	Mike Hsieh <Mike_Hsieh@quantatw.com>, Mik Lin <Mik.Lin@quantatw.com>, 
	Potin Lai <potin.lai@quantatw.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:37=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
> On Thu, 2026-07-30 at 21:11 +0800, Potin Lai wrote:
> > Remove Hot-Swap Controller (HSC) power monitor nodes from the DTS.
> >
> > Due to design requirements, the HSC driver probing is moved to userspac=
e.
>
> Can you please elaborate on these design requirements?
>
Hi Andrew,

We received a requirement from another team that both the MPS and TI
HSCs need to use the same I2C address. Since these two HSCs cannot
share the same driver and their I2C addresses conflict, we are unable
to define DTS nodes for both HSC sources simultaneously.

Therefore, we have decided to remove (or disable) the HSC nodes from the DT=
S.

Thanks,
Potin

> > Removing these nodes from the device tree prevents kernel-level automat=
ic
> > driver probing and allows userspace to handle HSC device instantiation.
> >
> > Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
> > ---
> >  .../dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts   | 44 --------------=
--------
> >  1 file changed, 44 deletions(-)
> >
> > diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts=
 b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > index 3cc6e772cc8c..98f224d2c091 100644
> > --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > @@ -442,50 +442,6 @@ &i2c8 {
> >  &i2c9 {
> >       status =3D "okay";
> >
> > -     pdb_mps_hsc1: power-monitor@10 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x10>;
> > -     };
> > -
> > -     pdb_ti_hsc1: power-monitor@11 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x11>;
> > -             shunt-resistor-micro-ohms =3D <1000>;
> > -     };
> > -
> > -     pdb_mps_hsc2: power-monitor@12 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x12>;
> > -     };
> > -
> > -     pdb_ti_hsc2: power-monitor@13 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x13>;
> > -             shunt-resistor-micro-ohms =3D <321>;
> > -     };
> > -
> > -     pdb_mps_hsc3: power-monitor@14 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x14>;
> > -     };
> > -
> > -     pdb_ti_hsc3: power-monitor@15 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x15>;
> > -             shunt-resistor-micro-ohms =3D <321>;
> > -     };
> > -
> > -     pdb_mps_hsc4: power-monitor@16 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x16>;
> > -     };
> > -
> > -     pdb_ti_hsc4: power-monitor@17 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x17>;
> > -             shunt-resistor-micro-ohms =3D <500>;
> > -     };
> > -
> >       pdb_ioexp_20: gpio@20 {
> >               compatible =3D "nxp,pca9555";
> >               reg =3D <0x20>;
> >
> > ---
> > base-commit: c2b9fc3f7091157518a3ac2282a0a8bc797c227a
> > change-id: 20260730-upstream-sanmiguel-remove-hsc-nodes-b99c93ec0d9b
> >
> > Best regards,
> > --
> > Potin Lai <potin.lai.pt@gmail.com>
