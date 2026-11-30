Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031947;
	b=Glubqbx0xmiSXuiwq9GPeksqcOzzCJw8OCsoZNzNyz9TGdXJ48sJloq4ZUrMROfskd6+
	 AMmrI1l3Q0PcoDwGgusAbFBwC3yuGbFjNIxNb8qsbkFAXVCFgCCdzOD+ZceHnmtegJpBf
	 qrpFsEachKpCRfHJJQq2ZIP6ropWkLDqspx0Zv1YJ3OavXgX8AdwP/7NN5R0TBw1bAD46
	 4KQCsPiVM06e/mBukgd0gZXUoZujPR8CaH+SPnPbNfJLxsizW6O6ljmc+BOKIlQSuJSdX
	 yj6B8MSYs0330izTp3DaAPPMHJKsB9HkwZAGDAqHcWsQrDNeGhu9ZcLh9ukpc8CcPMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
	b=z4/9XPwts026ZDK2214GakZh/bvKlGmLFTlCGisekRvtlgQY4fsZKdSOmC5xd5bui3Mm
	 f4IGDpz90IQCJuRn3ATXQulJxGkqEcv0v+3l0KRCdXzMBo9mCu97wWv19svHAl1X/Zlxv
	 4eyI+NCBAldLmuu8fzyvkxyP7JE8wV48nR0/NAiN1uGI/ldgvmOCzH9r/D9b+3DiD9Fpy
	 q0+YmEEQazkhfeOBmCqW3G7IAzNMdpE+qJr1oX30mmW6JYn4d94qkX0YSfoPCrzWalIyS
	 KIMEAW+VmBwTgmoQuN775/FzgPa0btMAS8vfjT6gdnOzjTrPCrNE2vqEfgZ2Haz4CkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzN6xiGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568ED606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568ED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzN6xiGM
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso7021521e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:45:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796031945; cv=none;
        d=google.com; s=arc-20260327;
        b=UOwP6Dkm+0wGSZnd+YAu2x20Azq3i27uKsoXsi9CG3AzV9ePEVevRBeJSm5CIPP21m
         4YX+F4jI+LeX8YnKtGu5qysHH+nqgt6Bh9JNyR94HBLY0W45KC9giP60pLgW9y/8Yoe6
         j9O9WMbZVVL0WxiHiBWa8TVXGUNJEeAyOimG/YmxFiXjILNPOpNNE+/8OdP0cy2zdZ+G
         DegOjY09cvf67c7pGBtTrw1ge+oxutmhOgmDRzOoeVxtIXzf5OUTldV0hzg8x6KPJUdr
         zZ+I+gC/wMgLFqHm9Pcy4pVGGzaqpsd4OyT2vfiqfPQ8TXL/HQ2KX+QxTSy5KEwsowll
         k00A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        fh=XYztSIOmgXpLYiGZ6fPbrVRQreNs0Jj2JH45BCYKWHE=;
        b=VyNG27ZBveXcKZfEXSmA/avPwVhHNA++YxQwuSCZdJslZS9o473Dlute7d26af76rs
         c9Aj8IQpwYNlYr4gZk/qVkK2+mVQ0KalVd6yRJyejKii0A4foTP4CB6/b/ewtOjaWCh2
         wbgKeOrdQ+VhRO+0nnAx27+aQZpsPAU9eq7CLyiToKObME6UH+Qm19+3/3sXsVPTdAKS
         rBOZTPLn5HWxhcJbWiPLIMw+b0rJJiY92SljW+DR5QJlgsjIspKxfPpTiW8OyFXOfhA0
         +0sCixB7DdchevvxoklcoUv6ER7S53INfQc3lJ/MmPLLZKasf5ro2v86OStihQEaULGz
         ZvLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031945; x=1796636745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        b=zzN6xiGMfvpqxP97rbV3z+uaOV44LG8FHRTpai4mjSeuw8kdl7YBRmmU4o1bdbR6Zq
         z6KHyokvDxLYnbauUbPaXJELY6CnzbszVNRWA2BCPrVVJX/ZrVe+l/Rso3Z1wyO8+8CF
         QsXcqJpvVRuSB/QRI0ZlPLfNGFzHTpUE/fxiTmpFG5+3pnrp/ObgzsNDKng7+UzReuky
         5mj4ZOKkWbKS10lPj7mMwgmhOqiuIbJik8Lh8w2Y0bCZLt6lJCL7VlTDXy9styb+Y20j
         FZT68+LdZzuefAXW7Qg197jVedukv94ffdVvh3scS9JSD121Qq4Jw/nakPKw8Im//Mr5
         kJ3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031945; x=1796636745;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        b=zVZfreauL0hlDclE5woOyWmJZpqdD5JKDo1iSTp08nz/c+tx7NuhCVDseT8+lMgSPr
         OQ3Qyd3LOcZ52kU+fmaZE+KbICfmb9hTJzgjakkH5Zpc5YyQbSZf7lqFr6C43lMsu2pg
         NJVPTljn5bELnF5C60UMH0jUmGeHEuL9Zh0Q0me089epDpD+uvzEheufgJ1Q8w7P++rw
         y1YoQCesRG6FdWkTyGSSUf7r6JeHQxdXaSPTVBqdu3BzFGlNYMpFidnb+mGOP+Tr4ZCg
         RqgZvyST+1FzDY4fygoYuEAlMZVKDy4V9ALYDJg4TX7YI53IRno9qAV87B197oPLYfvu
         xAHA==
X-Forwarded-Encrypted: i=1; AL+hErHeWbsGKk6mp86/voRG3ZVZuVkZxwcVBDqVhp2JZFn3GTdFszER/Ivt9MAkHgMYf5hGBm67uFqlLmWTdZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BFIaqba2875+Wg4sFS4nC50/U03twzu3qB0RUtGISHwvdFJlL
	rMCcBpZsz6ENP2TVhyGOfX671Go0atRjoYxEdju9cSubCr4RkZtYFgK2mJj3a0grtcnaESw1Qrm
	iisabiCsnmCUOFEgB/Lzf2oldusRt2xY=
X-Gm-Gg: AZFdTZei3q57h5ZE1kuPxbPT3JD7YtiTQSsR+ASc0pH+BVfvBInYmgdDSSWTp4QPNkX
	VGglc6pHcsyZynBmdZ+z9mXziKLZ5ERkGsy+X+Qc1Cr+Ns0sxmncEiQLylVxxIExzqXZVa0TnBG
	p6llM3zUqT/ZIGHIbjQqK1Obo9JNjZWOCwooGp3n+5J3JoJCWgEYGtCLca6SuWCsbkn1M1KUFwp
	W6m6zKAi5QYgnlfCH5E9o/Uv6tslvlx9ahQ+qwuNXK1b0MN4xKUFk7eBEOLKiS8Kbp0AzI6OpOM
	1Yex0BUNJ2COLcJQkrEKgNtaLYe254NXSd7Svf3kVwepEUzRDwELmU1Q3b/2vtR1r6R3r3pRGbf
	52pQQ/DoqjuOoGziShhezFUy40Q3sefNQbu4zhYm1WwHfURkIsn0yYXKWeBSz0xEchfm0cEKhyD
	56iaY3nT9+c+01NcWS2iycK2axiPp65RBqeQ==
X-Received: by 2002:a05:6512:b9a:b0:5c3:3776:a345 with SMTP id
 2adb3069b0e04-5c33776a3efmr3376696e87.61.1796031945199; Mon, 30 Nov 2026
 01:45:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260827175850.89395-1-gvalkov@gmail.com> <20260827175850.89395-3-gvalkov@gmail.com>
 <87jyly1esi.fsf@BLaptop.bootlin.com>
In-Reply-To: <87jyly1esi.fsf@BLaptop.bootlin.com>
From: George Valkov <gvalkov@gmail.com>
Date: Mon, 30 Nov 2026 11:45:33 +0200
X-Gm-Features: Aa3M54oBedt9oFFS-05juKMo4B0-2-F5WYQJFHUVnPAP9rGEPU9WVQCdfUfVR78
Message-ID: <CADOrJmYw8J7kH+wAhK6P8_J432R2Usn0Tv+Xc73pwFOaXM=_xA@mail.gmail.com>
Subject: Re: [PATCH v9 3/3] ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: briannorris@chromium.org, johannes@sipsolutions.net, andrew@lunn.ch, 
	krzk+dt@kernel.org, francesco@dolcini.it, johannes.berg@intel.com, 
	kees@kernel.org, miriam.rachel.korenblit@intel.com, rongqianfeng@vivo.com, 
	wenst@chromium.org, rafael.beims@toradex.com, avraham.stern@intel.com, 
	error27@gmail.com, s.kerkmann@pengutronix.de, sebastian.hesselbarth@gmail.com, 
	robh@kernel.org, conor+dt@kernel.org, Frank.Li@nxp.com, 
	chunfan.chen@gmail.com, arend.vanspriel@broadcom.com, 
	peddolla.reddy@oss.qualcomm.com, linux-arm-kernel@lists.infradead.org, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Gregory, and thank you for the update!
Is there anything else which I need to do or just wait
for the last patch to get accepted and backport to OpenWrt?

Georgi

On Fri, 27 Nov 2026 at 17:21, Gregory CLEMENT
<gregory.clement@bootlin.com> wrote:
>
> Hello Georgi,
>
> > WRT3200ACM and WRT32x routers always report a fixed US regulatory domai=
n
> > from the mwifiex ROM, which conflicts with the platform regulatory
> > configuration on units sold outside the US market. For example:
> > - phy0 mwlwifi 5 GHz, hard-coded region 98 EU mapped to FR
> > - phy1 mwlwifi 2.4 GHz, hard-coded region 98 EU mapped to FR
> > - phy2 mwifiex 2.4 and 5 GHz, hard-coded region US
> >
> > When the system boots, it detects a conflict between the user selected
> > region and the radios, e.g. BG FR US, and applies extreme restrictions,
> > preventing phy0 from starting on any DFS channel. phy2 works.
> >
> > Add node wifi@1 with a flag marvell,invalid-reg-hint-in-rom to the
> > WRT3200ACM device-tree, which signals mwifiex that its regulatory
> > hint from ROM conflicts with the platform and should be ignored, so the
> > platform regulatory domain can be used. This does not allow the user to
> > change the regulatory config of any radio. It only allows phy0 to start
> > and operate according to its certified configuration. All radios in
> > WRT3200ACM/WRT32x are locked to the hard-coded configuration for which
> > they are certified.
> >
> > On WRT3200ACM, the platform configuration is stored on the devinfo mtd3
> > partition, which is read-only: cert_region=3DEU modelNumber=3DWRT3200AC=
M-EU
> >
> > The Linux kernel sources do not have support for WRT32x. An equivalent
> > patch for these routers has to be sent to OpenWrt.
> >
> > [1] https://github.com/kaloz/mwlwifi/issues/173#issuecomment-307879699
> > [2] https://github.com/openwrt/openwrt/issues/9956
>
> the binding and the driver was merged, let's apply the dt now
>
> Applied on mvebu/dt
>
> Thanks,
>
> Gregory
>
> >
> > Signed-off-by: Georgi Valkov <gvalkov@gmail.com>
> > ---
> >  arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts b/a=
rch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > index 4ab45f294de2..2bf29981a031 100644
> > --- a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > +++ b/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > @@ -165,6 +165,15 @@ &sdhci {
> >       wp-inverted;
> >       bus-width =3D <8>;
> >       status =3D "okay";
> > +
> > +     #address-cells =3D <1>;
> > +     #size-cells =3D <0>;
> > +
> > +     wifi@1 {
> > +             compatible =3D "marvell,sd8897";
> > +             reg =3D <1>;
> > +             marvell,invalid-reg-hint-in-rom;
> > +     };
> >  };
> >
> >  &usb3_1_vbus {
> > --
> > 2.55.0
> >
>
> --
> Gr=C3=A9gory CLEMENT, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
