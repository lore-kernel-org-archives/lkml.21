Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859611;
	b=5KW0OkBdqWxDcfieEnpAn9JMMat65jWKv5W0dIF4HTuXHyBW5yKnLjKwTvikd4OvroGf
	 BFpgHyE7IdJNY7wFs2vDfdYvYVvrIDBnTfD2wMVpnE4Nlww9U4vrmao3okUdEzAkhxgZ2
	 8ApfsR33OMYOXc8reWHoxCohpYEr9939FtDvnOG/fAhu25FzNB74V3oI8U43x4I5klHow
	 7nnvHS1TIusM/txk6mnKmcrC6Q79w3PAeuQYTVSbQOSPSev+pB9WMaK5GFIClf/uuEDn5
	 /w+tkt2k2xPTcLqIyVcNRcQzjAI1mMaCyEPteaAgfS7NZehEqTkPXvK5tAUDHA66OuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
	b=eM+CnHKHnftMkAvtft0bhWAiykuRJmaEzktGNrE4Jswylhv6fjprbczt/ZzsGaySPMd+
	 Utk6j0YZ+MoEFoPw0FUHogl1YPlowFmaIwH1exWAdOYE2GCutIHkPQTWXfrIC3yxR6X6Z
	 akNeSKmIJhUKIGLHtOhT9YQ1lzGcxTD0TjwxSz4mXk10Z7V4HAcR+FyD8Oh40488JdAYR
	 v+raWzXyx+T/cte55uFH/qwgoB1BTHxieQxMCXO8FGpk0QP8xurnT5zHXQxUU6u+CTEhF
	 enS0HPOXvxOxsrdCGggr7LwoyhFIy5JP+9fcwz5pHg1eTzoh9SwCV81SZEUtA6gifsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc81sPt0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503E8606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 503E8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc81sPt0
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso114426e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:26:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797859608; cv=none;
        d=google.com; s=arc-20260327;
        b=UK33/VwSlEQwkmwBO6qpDxUJiLxA7BYRdHjiXTOO4VvLt1Y+KO00qeSzoyKaujWgXf
         Pzoj/d3bKXZ4qGWHfSg6BC3aFCl7qmloGItum3k8VAEpaImnHTN++9OK/3qbTIAkSkyP
         9COtxjxT05bwNmWzgQYZb+b83kXY1S/K0TExQMJtsQEYw95nSsMpm4GLsTDP2F8RVG12
         Sn2uI6DX/C63YekrraCN9mD9fPFzDtyM60HhaZuyw9ykOUtBd7cVP/a9lMbEhCeml9h7
         USUj5cJlDUDDOlxipKfB2xe5veJlNynSLdYnr+Ms3uYb/O6JLo6JbHCon7GRTexU7b5U
         cZQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        fh=rgnF4OAG/IE9oGz13wyiH0zjxzk8spivMDswjA3NE5s=;
        b=I3NL1ny4ytsq2VcA1k+ELeyM5GZlmNbeIWb+wt+ffyjuapS0FC2rvj7Sp898dS1W9p
         2p5buJnwossyhyiGnAJVkKKyx9qYZ/+atc79FORx8lDo6pWZjJ0fJXsPOx9pPjU9C/gJ
         M0bR3HfBnNua8l7Sy6BS/XGShuGqyiKTAB6+h5AlXGkKVDNIxvVtV7t+pIzQsdPWX4Ev
         Oly9ErW/QE7MsHBJua8q5LDJv1HdTZyiMhA70OmZyVwNBKxNzDDi/o4o38Zoxy9LGouO
         XuCg6bVofNYxP3f3DTSiJdEboKU9ixWPoluuasw4dNtweK9oY7dkOS77Af0usAPZ1vjm
         RhKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797859608; x=1798464408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        b=kc81sPt0CFWwlb3NEw8zdDFsgloOSZ5oboPjstq9sVQEl9tFAXpQiRSN3vPKux2WTB
         qe8NzUqDpkS+Hm/ao7twv9SODSCbPFqqanb5IAUvkgrjjePU09bDoCvsmS/riSOYAXvE
         +yUf715tttRGWuYQf9cAIQT5YJPKyUOWJWt9MmXAngHltV4vu5HpAckmmIeoVIFpeO7+
         fLjFJkITdC+a3SnMeoRpjy1jg71cIY8fHkhyfeyFB5wDVH7G8mMbwqOzVJvatPZT9iyQ
         qoS+qCnJgMLkERhD6IEYXPpnQLdar7OjlAolubiRT8K6LgokuIJYpq5Wpt9bFHvKdeuq
         Oe2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859608; x=1798464408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        b=dyJ6WtXDvYhJ2dHa3aHK7HDwYOzNGMqTUa5bfQeAyYxz5EEIn12JiogcTxItKXrk49
         UIQqwtivfGkHbxOvVCjoCK7elJXKtpLVP1p9JAe6at3EJHIEPASSs8SW3Dt3pAtm12bT
         yoPaHp2Ct7UAiJK4XiMss86T3eMkEnZ/N9Q+vJmspY7hhfjf2H/6HREfAViGDdfKpGFF
         uiS8tPC6qO3gWJGLLJYQwWcPWq26gQW95is8Hf3bHfcKszEbxWAlCA/m7+lYVXOlVVfs
         k8+Lo+1BNIQLIIM852eoE4ttpqT6hIek9sQ4T5NsTcMFhJoqksQqoDzzVvaghFwvvu7w
         nB8Q==
X-Forwarded-Encrypted: i=1; AL+hErGKEYnoOIarbnGpT7V3p5/2l3qPOcF2QC/p/GyWlZJywTg/A+J9VONc2eeUYkyK/wAV7QI24bIdh18akiQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpEQprFTbRTZCXDlnxQubYUQMvz+vGsiAv2+UaCF0iDMQFf2C4
	S/Cxam20UKa8rNXJykWq3urWZeFlx/O7ema7JuhqShAQpANDXDFdkG4a3jtJGAjJqR343vgQeQu
	nFck6ySFuOlO74UEzQnTHHWYn9AOy48A=
X-Gm-Gg: AZFdTZerdVUm3CPla4+cgp9MGew9xFzEKJl4vpcfw9bzBTmXH+OHLZUT3c5rus0WB0f
	hRAFCd2lsmh0TiQIwCZzawi6g2CamPsfZlkY5ftdHq51J2VPD3pbCe8iTDCfzjqRGnbXZ/ynzYZ
	NS4mN5rnKFh+bosof/b1Ay0bd8V74WY0AjizjKT7aQ2Fkmoyz+3yS4FyCT5KDIirynGtUNn4G4x
	fV5VV5G+Vq5o/2ZmbjG21Zk9gVQAX0mRBftLpyphPJsVmrzI5L1FhiQtzHeMSI088v9NVbCdkf/
	rwnjVa6YDpiRyUmJsDUNLH4SvnfkR7KUMU+DfnRelUPZBc9Fl+DfUeuNqrsP2P1MWvPC96Lv920
	TG4XJ7mUtvotnZ6trmt61CustSwPXIX3c90HBNxYbOyCHS2JymwNVo1DdqWcsOjbfTyxbdwJqX+
	LCJvq6V/bQ/pntszOf
X-Received: by 2002:a05:6512:2306:b0:5c5:827c:5e4d with SMTP id
 2adb3069b0e04-5c5827c6061mr1160285e87.38.1797859608078; Mon, 21 Dec 2026
 05:26:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
In-Reply-To: <20261221105315-GKA342804@kernel.org>
From: shun peng <pengshun2007@gmail.com>
Date: Mon, 21 Dec 2026 21:26:10 +0800
X-Gm-Features: Aa3M54pWs9VJw4FbRvSHHT-xlWBq1oTzS68R1u3duhi6McTdrcZ1Eb-L_Dcxm5k
Message-ID: <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Yixun Lan <dlan@kernel.org>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yixun,

> Could you clarify the actual reason behind to choose clock source 0,
> or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?

I did some experiments on CAN0 to check this:

I switched the functional clock between 20, 40 and 80 MHz and tested
both CLKSRC settings, keeping the same number of clock cycles per
nominal bit. I also verified the CLKSRC bit by reading back CTRL1.

The FlexCAN TIMER counted at approximately 250 kHz, 500 kHz and
1 MHz respectively with either setting.

I also removed fsl,clk-source from the live DT and verified that
Classical CAN, CAN FD and CAN FD with BRS all passed internal
loopback with the driver's default clock source.

I haven't confirmed how the two inputs are wired internally, but
I couldn't find a reason to override the default. I'll drop
fsl,clk-source in v3.

> No need to repeat above, I think it's a default policy that to have
> device status set as disabled, then enable at board DT level.

Sure, I'll drop that paragraph too.

Thanks,
Peng Shun

On Mon, Dec 21, 2026 at 6:53=E2=80=AFPM Yixun Lan <dlan@kernel.org> wrote:
>
> Hi Peng,
>
> On 16:35 Mon 21 Dec     , Peng Shun via B4 Relay wrote:
> > From: Peng Shun <pengshun2007@gmail.com>
> >
> > Add the five FlexCAN controllers in the application processor
> > domain. Each has a 16 KiB register window, an APB bus clock, a
> > functional clock and an APBC reset.
> >
> ..
> > Select protocol clock source 0 as in the vendor device tree. The
> > driver defaults to source 1 if the property is absent. Leave the
> > functional clock rate unchanged and use the INT0 interrupt for
> > each controller, matching the vendor configuration.
> >
> Could you clarify the actual reason behind to choose clock source 0,
> or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?
> Not we do like this but copy from vendor.
>
> > Keep the nodes disabled so boards can enable the controllers they
> > route to a transceiver.
> >
> No need to repeat above, I think it's a default policy that to have
> device status set as disabled, then enable at board DT level.
>
> > Signed-off-by: Peng Shun <pengshun2007@gmail.com>
> > ---
> >  arch/riscv/boot/dts/spacemit/k3.dtsi | 60 ++++++++++++++++++++++++++++=
++++++++
> >  1 file changed, 60 insertions(+)
> >
> > diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts=
/spacemit/k3.dtsi
> > index e89d2cc5ca8c..716c7515d777 100644
> > --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> > +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > @@ -1276,6 +1276,66 @@
> >                       status =3D "disabled";
> >               };
> >
> > +             can0: can@d4028000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4028000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN0_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN0>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN0>;
> > +                     interrupts =3D <161 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can1: can@d402c000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd402c000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN1_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN1>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN1>;
> > +                     interrupts =3D <163 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can2: can@d4034000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4034000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN2_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN2>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN2>;
> > +                     interrupts =3D <165 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can3: can@d4038000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4038000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN3_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN3>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN3>;
> > +                     interrupts =3D <167 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can4: can@d403c000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd403c000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN4_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN4>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN4>;
> > +                     interrupts =3D <169 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> >               spi0: spi@d4040000 {
> >                       compatible =3D "spacemit,k3-spi", "spacemit,k1-sp=
i";
> >                       reg =3D <0x0 0xd4040000 0x0 0x30>;
> >
> > --
> > 2.56.1
> >
> >
>
> --
> Yixun Lan (dlan)
