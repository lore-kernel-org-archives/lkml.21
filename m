Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797726183;
	b=lUSrEZrBsaEdBGByHMxI05Jlds79aEUyc4tcQFglPuB+wIz070xl9XDUBgyCKcvy+lrY
	 cDBY5befDzWsEi65cRRFpP5mEKZP35RS0z1mSiNvxZgcfi26ehxzG2t3Wi31wk6OeoNTR
	 tznlBc6yfSThwgDgkHCFOTNi58IRoVjOsEjHiR+1RDq3v5Mm5X86f1EWpHlck57lIzz3F
	 CnSa6qPbhj6VnkJXXAicd6X6rc5WWLpDIWoHix+Zo4U6dp2me8dZIaOHxudJsSvV+wBRy
	 bPK/552MCPG1ATyeWPT1iQ1/7dTvP2Po3moY882FFYnO6NNJWGt+qoLRKVVcE/zQSNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
	b=f+C4DRR+cmIvHyXS4WiI1Nwf65ma3A/XrkeHc8lldxPhpYcZM3bK8tkT1YMbO0QKzDSr
	 YnctzELyE/VlBIYmBfyiIowBNlk++U5GJMRUttmLM32rCr7Sn6HItz7O6RUXZUPa4XWNS
	 i64UVag2wlAZpZOsSmDn0hcoES6VnXSmGUZrYVknNTNBQaZF14lAuaMuccub3bNtTrN3L
	 qL8/Jp27DIKEMKkF75GeOOm6yY9RG4oi9ympQk1u9m2Rsq2q8GTB3PF3I62y8XUZkOZj+
	 CLRCZIy01o8OQefkNKlMh05Gf9P4jULoCoxvukm5Em3AJEs2nqYwTufq+6KScczAucw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BknmVilg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C98606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C98606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BknmVilg
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921cf98f9e4so16025806d6.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:23:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797726182; cv=none;
        d=google.com; s=arc-20260327;
        b=g3cxnKl3uPQc0WoDkmO+D2/ZvCk5JAo6ZIvHX8Z8+6UPbSM9NFFrWRGZZVV0dQhFCZ
         MfrvdS/T3aw51n8Qw6rLTHTvk7tGRUkU2nHKMbL2VoftKCpyp78hPe6dy7LTGtcixYB6
         QvgO5CP1Z2lTpr4jSEyx9E8UaNg3n7OkNB7wEcYYIg89nIQ28enGDIh4AfEjbwjou9pV
         fIQ9bI4nMoonS13i8ml8zSJq4vPmPC1TpYVzhr9r2c6cq244qQ5vf7UtbLOiUkHSQ4md
         k6sEL6wrCjxABzzQb49K33bSz2wvIhMsrKoKPvwqpNDg0DX3eOLgMjPAr0KJo5IHbpsB
         CZjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        fh=by0/25M6czURuWBrco6GCyjTlzf3vtAuSTFoI2J5/Uo=;
        b=XntFfWQsgyyqWZ0zvlb1ZEaQBggP3mZpqi+czxanCWM537LzVc8a7QMzIlV9fjGv5y
         W9nAGX1G2PbYofF/F0alw6LC/NdFFVP4YXe9M7WJvoFzi1QJDV+LhmGJ5bI/rTpdwHBh
         nAJ560vylMSkiuz6C7MGcyycDafJ0ZYyYRVQ+t2m2XFDlW+NhYjrfQzUqstxgLs7aIIb
         hwqUmqiCtkKaB1yhhp5CKIf/WH1kkDUxpohGmz2N/1mA+IU3u+78JXMgBK2KNIYJAsUp
         tvhGFZ9zwllubSwmFzoV/h2odK4tX5c3vhiko/MlTmJcYtkMefGQTNBkBXXdrUpjF6NW
         c2wQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797726182; x=1798330982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        b=BknmVilg/z39XphSZNc1431667CP1G9oKi4u3vmcz+GhV9fz41BJb3qeZUX1OxmJbr
         HRO87+nJwViq6INPzrcJjRb0g1Jq3t8rTov/SAQeVEedlpYnFIMn7Jno5EcuNyo+GO6/
         L4N/C8cjXmc46ppQdcWRUVrYAYaplua/d6BCdkfZw7XG2l2aRoHsUMfUhndq9QS8rKN/
         9zgARxaQGFEDbO6Khg2qwapPDPwVQA5qj6ySI392Jq4xC/CGn4ZdFUH66rZXImazT233
         0J1IpYhGt7dOkitfLw3pKywF1wI+qIXwCRmMTa2y/uJ8pRedQRtzeXHwBLnwFDyGfe/c
         y7QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726182; x=1798330982;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        b=UxdJ2pB6nf5t/YKMdlHaJO95yq1Ho8pb2VVdJULBzKcQzqxSZUEVbSpyq1uH/ZTfsA
         8O25oDzFA9FwIcHRGXUItRcy/V6PjARmayOfcoh5QVJ/j8T2yHGVk2t299DM2jUT/l1H
         bEqaiodDKzJSpVfl+kzFLYF5BAFjKFJH57dX2Fs2TPaYTd/PJzwwWuz4ICUDmZa90iW2
         i7IIXoInaSqNZYB2tqkFeQ7kM1+HPIrKfE5it2rqsgwliGvfUCCQeW1SsfDufLXBorCX
         VPY2zjP59hQMsynFTz2QY7vSvbhtRN6Wypl5QkVIFY+9sXTi+XK5Ln5/JvNTa8m7JMCr
         EYuw==
X-Forwarded-Encrypted: i=1; AL+hErHHcEOB/Bocbk5QBVI1sLuF7wjUeHt1uYcpILYzrujPveJO5rMLRrzy1df79WWH7Vqh7Oi9qChw1uZTigg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4QXEWVVELp2VqzUQqOh2uXliVzYrpDleizq1XYckh9trPqFay
	P0LUOl/DDmDnFhNsOizVJ3bP4QfZUDEoAE7UsxoN1nH0LKp4jh3Mg+A06DmTSQM9995yVYvSt1l
	kt8CBTlSFCoeNG3meMEfLsMUGMlO4ZvYIeW/K8Lw=
X-Gm-Gg: AZFdTZeUFR4jzyIoAG4SBCW2EHXVEEeOj0pK86QQ9O6K5ou8bZHwiIV6bePYuIgpPzL
	JwmAX9xjx19qauLw1q/HhMQMgTQxAV0w0tS4jHW7yityGYvkSVlVeBSizhsGb2OdvICEAndiZVy
	ACI9ZzROoAQPYJeIWTISQnmvSYhpfGCXGH5aWSw3tkaRxslwAf0souvxsPc3ddPdBUuP2crIUcl
	7bFqbyfEVVJlom9jpAFrRI03641bBGjB6Lyrot+5fvCw+RG7IwT++UqgFUKSSyIxv33p2TK7lll
	MBtvibFi/e7CPdg2zQ75oXBI1d9Lpz9kZVHoONVodxIATwUgoog90/waMnzcQtiU9Yt9V69WJ0J
	+UvVjie0IjDoAaC28CJezfAYWuvXIqHZYdO7gGQHJApWECGCjtv9z+yC1CFmN4WPFPDNvcDLOOq
	R3UQ==
X-Received: by 2002:ad4:5ae8:0:b0:924:7a40:6367 with SMTP id
 6a1803df08f44-9247a4063a1mr36794686d6.34.1797726181847; Sat, 19 Dec 2026
 16:23:01 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 19 Dec 2026 19:23:01 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yaozhonguwl@gmail.com
In-Reply-To: <6900453.LvFx2qVVIh@diego>
References: <20261106061835.1316-1-yaozhonguwl@gmail.com> <6900453.LvFx2qVVIh@diego>
Date: Sat, 19 Dec 2026 19:23:01 -0500
X-Gm-Features: Aa3M54q6ZPw5gQP7oMQMF15as1zuf0xz8Nvo-baRqMYW3NEv6PPlAfHwVvGhCGA
Message-ID: <CAMMoWhc1o+Y0hAZn9-6K76ZHyaFiK3SuH2CT6OTHZH7foL0Kfg@mail.gmail.com>
Subject: Re: [PATCH v3] arm64: dts: rockchip: enable SD UHS-I on Firefly-RK3399
To: heiko@sntech.de
Cc: robh@kernel.org, shawn.lin@rock-chips.com, jonas@kwiboo.se, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Heiko,

Thanks for catching this. I misread the schematic. GPIO4_D6 goes to
AT18_RST, so the GPIO-controlled supply in v3 is wrong.

Sheet 20 shows U20 taking VCC3V3_SYS and supplying the socket with
an always-on 3.0 V rail, VCC3V0_SD. I'm testing a fixed 3.0 V
regulator with VCC3V3_SYS as its input so that the MMC core sees
the socket voltage. The Wi-Fi module's VBAT uses VCC3V3_SYS.

With a test DTB based on the installed Armbian tree the voltage
warning went away. Sustained reads stalled with both the installed
and test DTBs on the same card. I'll check with another card and
keep SDR104 separate from the supply changes.

Thanks,
Yaozhong



On Fri, 06 Nov 2026 09:09:30 +0100, Heiko St=C3=BCbner <heiko@sntech.de> wr=
ote:
> Hi,
>
> Am Freitag, 6. November 2026, 07:18:35 Mitteleurop=C3=A4ische Normalzeit =
schrieb Yaozhong Li:
> [...]
> > - Describe the slot's own supply, vcc_sd, and use it as the sdmmc
> >   vmmc-supply (Heiko). It is fed from vcc3v3_sys, and GPIO4_D6 controls
> >   the slot power switch: holding the pin low leaves the card unpowered.
> >   This is the same arrangement as vcc3v0_sd on the ROC-PC. The existing=
,
> >   unreferenced lcd_panel_reset pinctrl entry also names GPIO4_D6; the
> >   vendor tree uses the pin only for vcc_sd.
>
> I you're reading the schematics, this is wrong.
>
> In the schematics file Shawn linked to earlier (and also the one I have),
> GPIO4_D6 is connected to the reset-pin of an AT18.
>
> While the vcc3v0_sd is an always on regulator coming from vcc3v3_sys.
> As stated in v2, see page 20 of your schematics.
>
> So you essentially just set vmmc-supply to vcc3v3_sys. As I said that is
> merely descriptive.
>
>
> Heiko
>
> > - Link to v2: https://lore.kernel.org/all/20261105102556.1365-1-yaozhon=
guwl@gmail.com/
> >
> > Changes in v2:
> > - Point the sdio0 vmmc-supply at vcc3v3_sys, the WiFi module's VBAT inp=
ut,
> >   instead of dropping it (Heiko)
> > - Rewrite the commit message (Heiko)
> > - Link to v1: https://lore.kernel.org/all/20260922055011.14972-1-yaozho=
nguwl@gmail.com/
> >
> > On the boot-time issue described in v2: with the vmmc-supply in place
> > the sdmmc controller now probes after the GRF io-domain here, and a car=
d
> > present at boot came up in SDR104 in 5 of 5 warm boots, against 0 of 8
> > before. That is a change in probe order rather than a fix for the
> > ordering problem itself.
> >
> >  .../boot/dts/rockchip/rk3399-firefly.dts      | 24 ++++++++++++++++++-
> >  1 file changed, 23 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm=
64/boot/dts/rockchip/rk3399-firefly.dts
> > index 0568dfa..03858a4 100644
> > --- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > +++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > @@ -233,6 +233,19 @@ vcc5v0_typec: regulator-vcc5v0-typec {
> >  		vin-supply =3D <&vcc_sys>;
> >  	};
> >
> > +	vcc_sd: regulator-vcc-sd {
> > +		compatible =3D "regulator-fixed";
> > +		enable-active-high;
> > +		gpio =3D <&gpio4 RK_PD6 GPIO_ACTIVE_HIGH>;
> > +		pinctrl-names =3D "default";
> > +		pinctrl-0 =3D <&vcc_sd_en>;
> > +		regulator-name =3D "vcc_sd";
> > +		regulator-boot-on;
> > +		regulator-min-microvolt =3D <3300000>;
> > +		regulator-max-microvolt =3D <3300000>;
> > +		vin-supply =3D <&vcc3v3_sys>;
> > +	};
> > +
> >  	vcc_sys: regulator-vcc-sys {
> >  		compatible =3D "regulator-fixed";
> >  		regulator-name =3D "vcc_sys";
> > @@ -731,6 +744,12 @@ wifi_enable_h: wifi-enable-h {
> >  		};
> >  	};
> >
> > +	sdmmc {
> > +		vcc_sd_en: vcc-sd-en {
> > +			rockchip,pins =3D <4 RK_PD6 RK_FUNC_GPIO &pcfg_pull_none>;
> > +		};
> > +	};
> > +
> >  	usb-typec {
> >  		vcc5v0_typec_en: vcc5v0_typec_en {
> >  			rockchip,pins =3D <1 RK_PA3 RK_FUNC_GPIO &pcfg_pull_up>;
> > @@ -777,7 +796,7 @@ &sdio0 {
> >
> >  	/* Power supply */
> >  	vqmmc-supply =3D <&vcc1v8_s3>;	/* IO line */
> > -	vmmc-supply =3D <&vcc_sdio>;	/* card's power */
> > +	vmmc-supply =3D <&vcc3v3_sys>;	/* card's power */
> >
> >  	#address-cells =3D <1>;
> >  	#size-cells =3D <0>;
> > @@ -804,6 +823,9 @@ &sdmmc {
> >  	max-frequency =3D <150000000>;
> >  	pinctrl-names =3D "default";
> >  	pinctrl-0 =3D <&sdmmc_clk &sdmmc_cmd &sdmmc_bus4>;
> > +	sd-uhs-sdr104;
> > +	vmmc-supply =3D <&vcc_sd>;
> > +	vqmmc-supply =3D <&vcc_sdio>;
> >  	status =3D "okay";
> >  };
> >
> >
> > base-commit: 940de590b839f71d6dc846160534bf202401b8b7
> >
