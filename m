Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943168;
	b=t9mmdSeaqmEzHRgBUtY0GYN8glb/hcQGA6GyPkArxmKbJENh9Cf3cAg8NRZV7qDhomsT
	 +TulVPaMHvbYWzMQfEqqqgztLi6z1PLuN1jdVi3HIuL2RXxigInfkK/9DVVIhv0jxgF8Z
	 9yw1Vv9EbYPxXVshCRbknU+94JkFEl862aaERiVrzQN6kFYVkLvngdr14u11+Mz3E22mg
	 44pxPtIOP97r72WOhch1YE/0IPgJd1bBfUM9gpWx15AFIqO121dn8EsUi7qHKyqYtv7mY
	 Yt01mG+aJdr7vTDjpUYXpFTrMufUEJq7DWb8GrvZWb3nWXOrUu8hW6hDLkej0QdWVfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943168;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4kimT4wBZ2L/cd8YtwrEjwIbNOUOCCSFWNRNPgArtcM=;
	b=YQGO9rvAM1PMzf6cQIHTg3DN06uL+Gu5l8RGHmxmilTSSRQ8e/I/elBkYOFDPU2xjrXJ
	 yxLyK05lAP0YMK1X65Mu5EgypAGM4A9unVpi1RFFjqHv3MmnrRIczAGGVT7m7Zbtn1yEH
	 qPbPQLGztibfDxq9ImsTo/XPnl5ryUAunqdzr7FFl6Pc6vlS/mWxoSAMQD3Z42NxoCKo7
	 tK0wV666KlyiBKa+9kURI5RRbSDxi3yg5wkcuqBXSzWDrWpypid8aZbyIeng6QY6JhTE7
	 H2nBqbM42kuE9JACAhg0MZdIAPzVSOZ7hw8COEBE2lN17aE5bK/mFciVUoknMk6r73w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdnxL245;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF5F606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdnxL245
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B81B01F00A12
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943167;
	bh=4kimT4wBZ2L/cd8YtwrEjwIbNOUOCCSFWNRNPgArtcM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JdnxL2459eez89g1Bu300uP3mm4KYbaijbI7+BUzA6ooARCF1KhpDFrYawzaJr13+
	 X6MChU/yzDaB9ufD3kqRikNGoW4+BGGd6S+OkPg/3BtslSHiTE7LoxEGyblLK4nQyx
	 SmvFAceCLJVtka8xMNh1/+xOCofZbqDF0ncw2Tk+sHrZhhKizmIvR+zMaZRzRmpsEl
	 2psET3ywPUvZPPYE0skFyFL5AZh2XM1MBjI1moqAlsmPV28l6HM3uWkL/8lhPH7Y8F
	 YyJTFd+i5YdPvhNLjyxaSHMrSL5nvoxib6yNdXP78N0s9pXALx1u6CYpHx6gpqo4ow
	 cktUkOEUyTHPw==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso10991e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:52:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFbqEYWw5V5zxtFy1RrhRx9JGQabBXV4NlGuGSPlATDTSSF5yvvpLetznwZudwg2sDmBFsM+TyCo4rmn1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6PHOkvOG1OIFqPyrqCma/op+LpseJOT4s5CV/oXUWI0nd5M7V
	oHU0qLXhGFGoHSG+SNs98ICe3Xmy5jXikmNgsvPOhmcjiOE02qmqNR8+C4Z7531nEu3Tho1zj6O
	ZNVjoYq7+cb7yt6sNJ+GmDOEfJQlogWg=
X-Received: by 2002:a05:6512:224b:b0:5c3:17b3:3772 with SMTP id
 2adb3069b0e04-5c5055696f7mr144872e87.63.1796943166544; Thu, 10 Dec 2026
 14:52:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-3-wafgo01@gmail.com>
In-Reply-To: <20261209080629.24676-3-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:52:34 +0100
X-Gmail-Original-Message-ID: <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com>
X-Gm-Features: Aa3M54oqKC2CWJfs4XwuK0FraitRp3nsQ5x7uxDkHAZopd2juwZBwmq8ldEl9Vo
Message-ID: <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com>
Subject: Re: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wadim,

thanks for your patch!

On Wed, Dec 9, 2026 at 9:06=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

>         axi@81000000 {
>                 compatible =3D "simple-bus";
>                 #address-cells =3D <1>;
> @@ -126,6 +134,19 @@ bus@ff800000 {
>                 #size-cells =3D <1>;
>                 ranges =3D <0 0xff800000 0x800000>;
>
> +               twd: timer-mfd@400 {
> +                       compatible =3D "brcm,bcm47622-twd", "simple-mfd",=
 "syscon";
> +                       reg =3D <0x400 0x100>;
> +                       ranges =3D <0x0 0x400 0x100>;
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <1>;
> +
> +                       watchdog@80 {
> +                               compatible =3D "brcm,bcm6345-wdt";
> +                               reg =3D <0x80 0xc>;
> +                       };
> +               };

Is the watchdog really inside the timer like that?

Other BCMBCA platforms do this:

                watchdog@480 {
                        compatible =3D "brcm,bcm6345-wdt";
                        reg =3D <0x480 0x10>;
                };

There are indeed a timer at 0x400 as well but no-one
bothered to register it yet.

The Broadcom people should confirm whether the watchdog
and timer are really related or separate units, because if this
is better all other device trees should look like this as well.

Yours,
Linus Walleij
