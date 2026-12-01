Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114695;
	b=eQu4VQcn9aOY3ZNH7wRm8dF2owEeHA9ivsytTXpefxG7yMhSc8CHSvhlpYG7bEll7D8V
	 hYceNsgFK8V3KtMzDr3o2msxKbTSDGzzwlnYHfHY2Ef1vSYlDWkwOT1bkIC6s/qSLuRUv
	 FZtdz8T3JgjasVvspLFQ/mHmnZg7pRwtjjAM1AeHFNNqso3SHuL5J/guaKadNN+Nt9Ovu
	 PDfj1icH9Sb7h6QDic+Sk21g3ophbALnYKxUe0GEk5cq5o1NqJlMXKa5HYHwThVscwXui
	 UJBrvxJnsUAWf7bgTT3AEPmfhPwq5832VCbRK/BUMyVGeOJTj8vKLZQzpHf9AvrQ3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114695;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z/x/zGBcsQjPWo1HBFw3IJqb2ghDzEwDleZDPMuCydA=;
	b=WCjJoPS8y3//s1d2opdfptps3DciEVOyiuQxle/wsh3dB/d/PD8EERXpc9k1LieF6d4M
	 MIrTTqUQJCBMQGZr0XztytV9q7z1yqz7VS0aYZA1EwNO8mDa/JdntUSN36BJRJbYDIECV
	 8N6PXjbBiNLxIqJHrs3yhicv+UpqTF9NyzqI8kGGROWBKmiDDS77EjefO9gJ1Ov4fLxbJ
	 8AW+c/4tC+X/eF9QbLEAJCgRXPq86TH7ag8QGGuR+LjO+8VvNAqBafoypAJ/6DN3TwbCk
	 J6Twhsz//hU5Pl1ZWnJQfzPNkQeseyNmm9udZ+fY/Sm420tjGewN4XQyY+NZJNx/bgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xq94Iz7g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1392606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xq94Iz7g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6A91F00899
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114695;
	bh=z/x/zGBcsQjPWo1HBFw3IJqb2ghDzEwDleZDPMuCydA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Xq94Iz7gEMoUKUT0Jh/XjqT9gEbGWkarfPSCog/YenarX+9PhDmpdS00Z6Uizaz8M
	 WJZSQs6H8Wf2A/o20Qhd1bWdkln1wNP+uG89JEgQwoBmqFerZJAB1DQQJoE/xRhKok
	 08nDXmGl5mtqOiW/TUezkHBtqJJxuSkcdA4WztKnCMLvCfO0bCunw9TTQPj81v9hqe
	 lZJCkKIZAhaFT/QCgPavnHR7oonhHdRbgKZQB0gR5oYNeUa2qy15woHq7HhFaLog8c
	 yU5JTiPVWCiFiHzyoq8QzIt4hMpLz1JXbpJ78URe8Z8i/kwpsYMVpzec413OjBgpmm
	 ZF+Eq5WH88wrA==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso938990e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:44:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGAKwd5+E0T4E357B7sqV+hXfwZ+5JCjMdwigEDAxnZaUBOZChAtWnHqksfYesEy8Atpdqc6In0aSR/w5U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8c2cTL5ojfgPHppYFx45O4JR94EJTaBDk37DVD8F6qHVOrv/+h
	Ohi4SOrS2aBqE9vIL3cvH23MkOgY3vBV/K42IcZ8FCs9lzrDx86K7/LVjpgB34Cko+MIGRWiTnt
	6269aIoo3cZs1KiJeMn2ih/hRbpxqdRs=
X-Received: by 2002:a05:6512:1090:b0:5c0:d102:8363 with SMTP id
 2adb3069b0e04-5c1bc842c7amr9439733e87.38.1796114694001; Tue, 01 Dec 2026
 00:44:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-upboard-pinctrl-add-intc1057-intc105e-support-v1-0-f2322a91686d@gmail.com>
 <20261123-upboard-pinctrl-add-intc1057-intc105e-support-v1-4-f2322a91686d@gmail.com>
 <awSbkAjWErc0ac_n@ashevche-desk.local> <CANYHO6qir4Zb9TBG+JP36=tCpQdf+uUiOwv5XurP7XGRz5GnSg@mail.gmail.com>
In-Reply-To: <CANYHO6qir4Zb9TBG+JP36=tCpQdf+uUiOwv5XurP7XGRz5GnSg@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 09:44:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLk3Y0ht4tjVOcfd+T9PMciR3DWgbshmhy7urz+EjYFP2A@mail.gmail.com>
X-Gm-Features: Aa3M54oI7bu09aQzGDtNnk6YPy0FhdREG6bWUujb6pUNm6O7aQe5kULHTmx2T0Q
Message-ID: <CAD++jLk3Y0ht4tjVOcfd+T9PMciR3DWgbshmhy7urz+EjYFP2A@mail.gmail.com>
Subject: Re: [PATCH 4/5] pinctrl: upboard: fix I2C pinmux-select set CPLD GPIO
 OUT not function mode
To: GaryWang <is0124@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	BillyChou <BillyChou@aaeon.com.tw>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 9:39=E2=80=AFPM GaryWang <is0124@gmail.com> wrote:
> On Tue, Nov 24, 2026 at 4:01=E2=80=AFAM Andy Shevchenko
> <andriy.shevchenko@linux.intel.com> wrote:
> > On Mon, Nov 23, 2026 at 11:16:17PM +0800, Gary Wang wrote:

> > > Fixes: dca2f73cf19f ("pinctrl: Add pin controller driver for AAEON UP=
 boards")
> >
> > You need to read the AI slops, test them and add your formal SoB.
> Tested, but I'll check AI slops than add SoB.

It doesn't, because AGENTS.md in the kernel tree tells your agent
*explicitly* not to add a SoB, you're supposes to do that *manually*.

This is one of the ways we check that people actually read the code
they conjure.

Yours,
Linus Walleij
