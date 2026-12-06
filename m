Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591311;
	b=TO9diRqIH59OufTMSzpT9ebZPV4qxqGsihX3uAykMoqosIzPEP5orYan0RYr9yBw0rQg
	 bGgMEL0VeFRgpKI5MGXVJEYykmWgdcWPurB2eTEfTB2KR+saUvQvG6jRBdClOF+TySJxA
	 e47/Xnu2B5g+eO8KuqGFDjd/3WAcXJ1ywfguX0tuUU/gnSu+RsXfYYcuIaLrBj9MsxVQy
	 MJqOHlSZZ2iTYwNTIb4qgDfRsa0QA5Frr7eUMiHaC1ZSsmuUFmUPscGYQowSaUhJJMSW3
	 NauM3ko+8zVd8oCYSLvTPeiy2B69WgwYnviY+ligcBlltbCkETu0zeL62FSvvN+EarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591311;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BghqLpNW4nWZZvxYDZOYxmlY+KZxmGWp5w1wnSh2MMw=;
	b=rBiZ0vqyzQ12tA5qsnywryY8gSzNDmV6W4CLiJH+ITDf8UAjlMqIX/RlBJn3fNkSAmcQ
	 RKqVO1qc3X0Y0UBe1smslgZfPrPR5eHFRIuBLlQ3n2Yh+YxS1ZxQdXfK+F9zzhxAI9U1l
	 q0xWeg/PMK4+cs8WV/fTfVcsE2eg+gynlSthy2PZhZGgLL+8RPiO39ln3mRgUp+EFXS+I
	 RNAIE1fLOZUHtebEtPVo4Uj/yiyAef7tUW81IKXeGDa7DJFQYk/cT03tZWBxpUSWBmx/S
	 obRQSBRv0SEOa7lzmx78k11Vp4YVGDQoCJgixdavjm5IitZpHwu8TScf58f6GTpLyQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrZZg3Zg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F51606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrZZg3Zg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88A581F00A21
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591311;
	bh=BghqLpNW4nWZZvxYDZOYxmlY+KZxmGWp5w1wnSh2MMw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XrZZg3Zghk+wk032ovGtnBu2wLB1s9z+u7LDzs0HzKuXPgS92mpadRImjWnANMaoi
	 gaGfVHuI4W1rQG8+n2y5IhgyDu73yjNWlgz+ck9vXYIyA4Cn+qDYSO43uNcGVXJkY0
	 JsRb0eOJuSRgAuyE9CocBtgQVe1YBg+gFo0idV9EDSKj2PXY10Kvg0KCYcvn+kS56B
	 vxYQ/eEh1IdnIw8kPH67Rar997OSN3T3Eqwhlf4vWXY5Pmj8M03E5gmTv5INc6a07c
	 OOWec1UHR7c4VWBewmZqnfNPsndd/aOwBy+sGktR4WwmC0KfEwRRcUmHFcsQUd1W24
	 DxQGu4bGnnH5g==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so3067436e87.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:08:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEV/OJ7NNGTql6Pi+Jq8BetavlNX83ZgYQh0jdkoDhMLda/rO2aTfbbsOh9nkMicoVLEwP2/gb9E125+QY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzDUHW7HT9mTLcVKVgxvOxJKuldlHDh1129krATgDZAOFsQnC4
	aYZ4h0xgVF6PjVtQZwWLpiUbaGtp8reDF2MHfMSM9A5xXnGk3N87kMe/8yO9vSDQ1zbqoWINCC7
	ijd6L3F/4E5qYuqd+l9qwkKQ5ruqgiK0=
X-Received: by 2002:a05:6512:3e1c:b0:5c3:99ae:a5b5 with SMTP id
 2adb3069b0e04-5c399aea81dmr564390e87.17.1796591310328; Sun, 06 Dec 2026
 13:08:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-3-wafgo01@gmail.com>
In-Reply-To: <20261206193528.136838-3-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:08:18 +0100
X-Gmail-Original-Message-ID: <CAD++jL=SyhddG5aX7J9JmtZsT4VNBGP7tcHYgTEzhAqpwfxxuQ@mail.gmail.com>
X-Gm-Features: Aa3M54ryIqhp8JvwdfQte17KVaYPOh4e8mTfprbDoNj7nQX3yc2tjqEaZXaNjVg
Message-ID: <CAD++jL=SyhddG5aX7J9JmtZsT4VNBGP7tcHYgTEzhAqpwfxxuQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] ARM: dts: broadcom: bcm47622: Add TWD, reboot and MDIO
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

On Sun, Dec 6, 2026 at 8:35=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

> Add timer/watchdog block, reboot via its soft reset bit and the MDIO
> controller.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
(...)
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
> +
> +                       reboot {
> +                               compatible =3D "syscon-reboot";
> +                               offset =3D <0x8c>;
> +                               mask =3D <0x1>;
> +                               value =3D <0x1>;
> +                               priority =3D <128>;
> +                       };

Skip this reboot hack, use the patch mentioned:
https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-res=
et-v1-1-9577d65223d5@kernel.org/

Yours,
Linus Walleij
