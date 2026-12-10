Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943409;
	b=VixM6cRrAZJu01wzgMy2r53l81n/0/i4n+OFiW9Jr8TILGEUrvJAbPztIPD7L2kCyyBI
	 KneUWRIROGh0OqiYiyqtjF+JRLAZOrM4zMsk1ej4MNRbGCwv6Qey9xNIi+CphDxIWgYLL
	 sQHl0XVBSaV9VyfIvlmuyZveX2FGU4Ig5gGFy9EP2sth6gTQoH3pjX2zKcYYd88oLDmmj
	 r7jzJq+oiNy6/zlWcVvIrRI+JtvmWT5HHN7qYo3HXwyxpUhuanNqX5jBt47C5GHbfpH+0
	 hcDO60L0dyTL7P8VL7TuDHhAzYi/KueFS928Bsi1eKTF8/cIUcoYsAqF+IOdBIgOISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943409;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r7w/FQKKB70QqHS+egxYkvHnBL2runldk5tiwcQIQ5s=;
	b=sePLdKIWNXawk8EgmTDzKUaGfbl/QoYKqRSLXO14GvSruNXAfKmYPSTUIjvLnZcDaEaN
	 0O3x0ERbNG4dpymTfYbBzzc+WEg9ikbVO4ADHUOhkMHOKHE3dBECAP0t3+i16jd12BUZL
	 FtSdIVcMc65ztEBrw0ePSj4agARuiUHeJWB4MWi571Z8cPG24hpfMlWLLr2zcc7YaOQYR
	 oYG3qCCnYA/fpzmJeSuEkjaX2JGvLx4yXBLbqkBHzwRMu40bAy6MBN2VIIicCpydptRCE
	 cj2UltokYTZdlpVsVoMHjxAvanfPP9KN4gvRPeXteMe8CRqXn0A+PguOhjc1zKkYEpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m321qajs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383B8606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m321qajs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 106271F00936
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943409;
	bh=r7w/FQKKB70QqHS+egxYkvHnBL2runldk5tiwcQIQ5s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=m321qajsvq/6IvobxqhkRZcoDq4Oi2a3gvpVSnrMkEsHhyvt9cN1ZImXVKZ9lkAMR
	 oOABlVy5yxtH664eMTFEFAkOh/+1/lR8FcwcRRDat53NQXeyXlPh6fL1aZWAj/RwGm
	 RVc05gXSIKljphglHC7uJ2A9ie9LNtyqYZMDUZOB90oRHSwBZHOoH8myzPC+1FNUTo
	 LnFDGZgdKZbPAvf/8RXhjM7i5OAL8Gx98lop7P3ZfR5A+dfsno29tVhMgaFT0QiPHZ
	 JD1UwHZHqlZOkvifZLkvz11SAScxk+TQRApnwOXGSSgi+wI6NPRdP6OaqtWiJdFsI/
	 2BAznVqC3+HhA==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so2974331fa.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:56:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHDXLHh1kg3hiG9VAXfp87WUpKH7VTi+Z0WrlbGXmANpn2xopQ90ZQpHjJ7D1vz9M2lLKpsfszJdC5Rgvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi+u1iXJQtMLlLT9+BJGqpi4HUOihIr6elR/7Tl+rJe31h6kLj
	IzsRDtNGbP7Q3uKdCXu7mJLz88d1sa+DZg8gTvGu58s9EEkAlEBBAPfpkluRHqap9nxN24JsDut
	/ur6PuVlCW2iGj8GD0VAUwCd+gMqznCQ=
X-Received: by 2002:a05:6512:118f:b0:5c3:a7a8:7a76 with SMTP id
 2adb3069b0e04-5c505561c5dmr139474e87.39.1796943407880; Thu, 10 Dec 2026
 14:56:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
 <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com> <a85347c73c0d023cfa1c0d0140e79a84ae9d69df.camel@pengutronix.de>
In-Reply-To: <a85347c73c0d023cfa1c0d0140e79a84ae9d69df.camel@pengutronix.de>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:56:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=amcRugWKSQBSfSTZ3rvS8Kd+JYjvRx6KRu9_J-r-fVg@mail.gmail.com>
X-Gm-Features: Aa3M54q8FvxWCjE_p2ii0u6O3P7lwHg6er9rMG--BUO4Qly4DAJM76zION6RosE
Message-ID: <CAD++jL=amcRugWKSQBSfSTZ3rvS8Kd+JYjvRx6KRu9_J-r-fVg@mail.gmail.com>
Subject: Re: [PATCH net-next v12 2/3] net: cortina: Add CS7542 CPU network datapath
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: filipp.dunsky@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Russell King <linux@armlinux.org.uk>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:01=E2=80=AFPM Philipp Zabel <p.zabel@pengutronix.d=
e> wrote:

> > +config CS7542_ETHERNET
> > +     tristate "Cortina CS7542 network engine"
> > +     depends on OF && OF_RESERVED_MEM && HAS_IOMEM && HAS_DMA
> > +     depends on RESET_CONTROLLER
>
> What is going on here?

To me that looks like what comes out after a few buildbots have run their
otherworldly randconfigs and reported build errors because
this doesn't compile on UM Linux (which has no IOMEM)
and x86 (which has no OF) etc etc.

Yours,
Linus Walleij
