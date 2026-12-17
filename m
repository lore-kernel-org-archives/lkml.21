Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500805;
	b=plKSWJCjdDIvAoRQkxoN26zZESW0eP89gSWembk6Cbt6pLRvz8+taftVQjhZfnM9pVWo
	 wa+YTs5ymlCt+ulR4lI2Wc4u7H6aulWp05LvqDbYasDkU4bWYZ1qnF5I0zfPE4xpt8r/1
	 upEHv5rzf1rjJSbjfi4a6fYUJsWzAXB4ZMV3YRabDpNZoW/kwpuBaLORu0jPnpffoBAyy
	 +hQS63VOvTn2awRYrHAkgLyhYi0JwO8sGY7lSQeizA0uhx2o62DLuJ+Awi5s2G9c1Neer
	 l/a4nt/7nigOpSZOcTHDSESIFjly3cYa0s1ddWzajm0PykocdEHIa+VvSTKjfmoiHvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500805;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vSW+qkmiKz2tnkLRjwgT0I6J5xrDBQCnpKpScTgeMek=;
	b=shv+1iyQ4TF3Ln7qL1v3OBM5rjqJce1GHcIVtKaRBjXGSleLOrCSJa+eZf+Iz536UY5x
	 g9rXqrUVDRMuxn3X4TgRBHx3iPbS9Ob9Vx8yCPBx+NXbAy+k2xIA1ssFBMFJZhTnKwJOY
	 DRbVLx3LjLjzcicZc9oxcfN1IS1JuwCVEf3dZGuvD8YqNwREaOdTGW2uPlGVlzB46CM6i
	 kgpUFYqSjTWFW/cwwu5AbQUMXS+bUb5uLe6kxKj19Z2G/toWMc09vtbCnPaUhgI+U0DEy
	 rKn8cGCUV95cktwEYsSDkUUe09iKGS5UVNUMyujOlZkx2z3/r09Gc/YMLUnnklUt+fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlO0eEeR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68EB606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlO0eEeR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97DF31F0156A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500804;
	bh=vSW+qkmiKz2tnkLRjwgT0I6J5xrDBQCnpKpScTgeMek=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mlO0eEeRrpnlnMcCVswLtJJwjZYH6tHmqH+E17W1ULDvRx/EuwL16QCI6sp7GCs5g
	 0TX420G8RaPscxGd42AyrvMnCA0OPy9Sv1SMwMMK1oFCS/VLIaGpXHmAHNrIBLvhtk
	 fjCTPqX9jjprVcysxEi137FiLSQ+1QuVuDCeMaF7/MMoYSAXmoSQD9mNtMoDRGY/cv
	 fUSlbjJ3rIy07jLTbfE7ojsXipi5aOHXvObGJf81ZKDdF3nOlpOwxtPM1z5XxC1kX2
	 DG2AIBvBmPWtkxenKLWxlKBzyI7xrfqL4w75T6gMg5MgwrnzCYOksx7uRdGSgIj7CV
	 wVx0D4aH5C7Fw==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so351257e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:46:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF3Jwceyr9Ni3rsBIhW2HOdF0TDdwM9bLqve9HxlMkJbSVjiqBry54hTBWQQMqU7VsuZq9hUgGRrGhx7WQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTSQSm2XFnDbK20HGW04xKfvO/jxV4AVKDXwN3RHBLag4MBG1N
	KUIEr99KAfIV1gLcXbWXljYzu3QG7fo7IIEeh51tF0UI17tl7Nz6qOKtKE4AH0BxsKn89dK+eCl
	LBTojTqFrqz0fMOiwbV4K1CbevzEaByI=
X-Received: by 2002:a05:6512:8001:10b0:5c4:fead:5f31 with SMTP id
 2adb3069b0e04-5c55ac84d96mr254957e87.28.1797500803331; Thu, 17 Dec 2026
 01:46:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213174812.54542-1-adilov@disroot.org> <20261213174812.54542-3-adilov@disroot.org>
 <CAD++jLnOAKZ4mk+RDXfDjDbZNvhVeOufY53vt48adRA7Q779DA@mail.gmail.com> <db2a003998b317a5cf13a330cd13899f@disroot.org>
In-Reply-To: <db2a003998b317a5cf13a330cd13899f@disroot.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 10:46:31 +0100
X-Gmail-Original-Message-ID: <CAD++jLm0ce9NRVY1DnaA4BhsoKZJSV_xNUsBFQiMKjJiQJE8Lg@mail.gmail.com>
X-Gm-Features: Aa3M54o3MZj8IO0aGxr6XxZvjXhEs3_TxE4TQr4nIW9Db-fyQ_44qroDUqd7668
Message-ID: <CAD++jLm0ce9NRVY1DnaA4BhsoKZJSV_xNUsBFQiMKjJiQJE8Lg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 net-next 2/6] net: dsa: realtek: add new mmio
 interface for drivers
To: Rustam Adilov <adilov@disroot.org>
Cc: Luiz Angelo Daros de Luca <luizluca@gmail.com>, =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:36=E2=80=AFPM Rustam Adilov <adilov@disroot.org> =
wrote:

> >> Add a new interface driver for MMIO connected realtek switches.
> >> That is platform driver just like realtek-smi but uses the syscon
> >> to get its regmap.
> >>
> >> Signed-off-by: Rustam Adilov <adilov@disroot.org>
> >
> > It's really a syscon connection in Linux terms.
> >
> > The fact that the syscon is actually MMIO-mapped is an
> > implementation detail so keep it out of these files.
>
> Oh i see. I was under the assumption that since syscon is MMIO-mapped
> under the hood, the mmio would be more correct and also kind of matching
> with mt7530-mmio. Though really syscon is there just for convenient regma=
p
> initialization and we could just as well use the regmap_config rc (with
> some modifications obviously). But i am fine with renaming.

I'm fine with renaming all *mmio* to *regmap* as well if you prefer
that, the point is that the abstraction is all the driver sees, regmap
can be pretty much any kind of bus apart from MMIO.

Yours,
Linus Walleij
