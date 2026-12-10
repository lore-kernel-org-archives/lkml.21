Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913153;
	b=YJaRgFK+TMTqOoKwvzdjdWPqQIaG5DqWst6bivieNGhEKHYG+IiR+T5/oprJNxFR+Y+N
	 TIZGAlg5Sli2icugrY+7TidLjfxVW8D+P60z85w/n2r5MbmEk30LaFtw9OMoZyPaflwZJ
	 s86mjoYI4t6CcoS2cjqtwyFpLli0mW4dsn0IGdXgSmvYqGPnbybufzNXPRkiReseNmMwe
	 xCMeP7qBlSlpGSzrw0hXE/Iu17ae/Xn+i7ep2lR6fET7YS2y0VJGImM29+Z+RmdGkLPZe
	 6NAMXxr/25z0Ep5xgwPqxREfxutTUF1gnQ+GzGBUcbJ5YFJ4SJfoaOjoU16HQQMfD3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913153;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ijiV58pLm8g3lNLynPVQ0XOAObz5bGtbk8LAl+kV1VA=;
	b=k9u05GzD33zLSmgTsNPAjlqfyasQ/YFyQ/MfNuIOlxXE+dnGsGAnL4KsWKB80JF5av3p
	 3W461v7LXufpYUWv7V79TYDktW41j5OjFXkOp26Cd8rYuK38xnrV3evwjQQYf1DVvzJNy
	 4f67KfSqpP5/WY58XGpoeMLV79XBSuysES3wCAHEIRQNc2mo/pD6kxslxzFLio2A72Yhi
	 p4tMzYHNa5Zo+R3w2x3lVqB3TeqlRSEZzx5u5VyIdoj70uqIlJr2xxs0XDFtL9zVnaWsX
	 9/92NIMO3StQ+TAQpaHQZQCuUbRy1MF0bv1Zcr+xL1yi1CgGmi1teshnkjprPCuyN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgzRZ9mF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC62606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgzRZ9mF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A00B1F00A04
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913153;
	bh=ijiV58pLm8g3lNLynPVQ0XOAObz5bGtbk8LAl+kV1VA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OgzRZ9mF12dRwXeTsc5hFWdXyqoCmPwPsJdBFHTgb8gNpghOSDxZBU5EZDJ5BEPqS
	 vxxXB80o4KX4VaARWhp/zSC9+06luZoHA/jq/7dUF+QUVAu4tlbNcXuNkzgJ+kx0AY
	 RFllxVZ0XKySs0q5f3oRGMdYm2zPJaNFIMbtx8s8K6URlIDolyGsmyVDy3djaGjXyF
	 X0krzA97wgZsmLhKDOCG1fLehNqszWnExZO0YGCNAL1Y0AK051S5uHsCRJu7xsfiXy
	 1jIHjffHfwGyox32WWkKLO1LagPokGyuw6gYArXnhr5gcQl0O0NQ144Wa7L3rHJZlM
	 Om22FqKbtLxhA==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b22635df33so3368551fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:32:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERj5jCFa/6slsrqk0vbRWPqyAjxOsS5EOLM4sm/uvb9Wplt5VPm7/LwJljRkYyRMYthpx0CuOgTQCtkyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uERVa+LR8YRXAWK3snJVtiQjCoVj3Y7Tu/PPPTB+rDQqI2eya8a
	MwiItNeGqiNKMWAOSj4ke89T2Np4DMHC0f7dKOhk92RNqdCRUCDqhP5EXmhsJ3hIOdmH8nAQ23N
	u4fmBrTeqk3xAH/QNcD6jr0Jp5x9V9yk=
X-Received: by 2002:ac2:4e13:0:b0:5c3:6bf3:3a73 with SMTP id
 2adb3069b0e04-5c3b4c805femr1387858e87.55.1796913151810; Thu, 10 Dec 2026
 06:32:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:32:17 +0100
X-Gmail-Original-Message-ID: <CAD++jLn9gwz5yfj64LGgiRwVJYsw3AtSEGGN=PtOK2azqSXXmA@mail.gmail.com>
X-Gm-Features: Aa3M54ojDJHZJKJocyqnPa3pPKBj-INsZPEJwEdZ7bnItG247xM3O1SUI6ZXGQI
Message-ID: <CAD++jLn9gwz5yfj64LGgiRwVJYsw3AtSEGGN=PtOK2azqSXXmA@mail.gmail.com>
Subject: Re: [PATCH 0/3] pinctrl: Set missing .owner = THIS_MODULE in modular pinctrl_desc
To: Ian Rogers <irogers@google.com>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 6:20=E2=80=AFPM Ian Rogers <irogers@google.com> wrot=
e:

> Ian Rogers (3):
>   pinctrl: apple: Set pinctrl_desc.owner =3D THIS_MODULE
>   pinctrl: max77620: Set .owner =3D THIS_MODULE in max77620_pinctrl_desc
>   pinctrl: bcm4908: Set .owner =3D THIS_MODULE in bcm4908_pinctrl_desc

I applied all three patches.

> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
> prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d
> prerequisite-patch-id: 26f9350dcd783c8ffcac88f7e3e2f1d028a199a5
> prerequisite-patch-id: 982ad0108955f86a3cdc1e2cfe8e15dd9574f8b1
> prerequisite-patch-id: 78896b3cca0ee57ee1f3b5e933db6f5418ab9733
> prerequisite-patch-id: b9293b0b5bca13bafa0bf5eda354a710215d8ebf
> prerequisite-patch-id: dad780e4bdec405329435dd8fbadf4b4b7ba5891

I'm not a computer so I don't know what to do with this. Let's see if
it survives in linux-next.

Yours,
Linus Walleij
