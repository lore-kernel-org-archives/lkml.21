Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287334;
	b=BVZKwp5eGIVkHPvMi+tfR3fwjKHvUP/EbZcvDhTFrM6vnyoOGcr9+8BK0lKne7hK14cA
	 Ep0+jIaRLUlN+fWnA3VeIqEmFMai8ka508gsEF0HbMSL/YW3R9gHuURwvW9fbTuVKvp0s
	 C1SReCUVSTVKK2tKeXKPeHZzSbin/vL1B7GWMCt9SHWD3+MpKntcKE1+Ak2XdlaPCccix
	 gxUavPLc2XLYsSGqt8Frxv3dTf90kuPiLn5kwzohNYEXY3ZTLFv32lOGvg/xByMa9rj2q
	 pHEAhTxAETGYsRmKQvD54Hqa3Sw3z/Vq77eEEiBVKUraORkjQHI/66118yDdNf2Lq+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287334;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/DfHXUjfw4ZLQhgTVi5FJiiPD7Kl+JvFYMFiTVAoppA=;
	b=hOPVTIMGFBEswy78DSSeCI7gvrkh+YoFRo/cX+iINzSCTXWdfLOUX2FgS7W6qY6K6NO3
	 xxBqpjpFhgWnPG18jnoPNWzoD3MEqr5x3RHk6+GToyJqiE8fX3DiZCq9ml7cHwNW4vVlB
	 sShv4j6MTuZBlS/f6lNPTdLGBJ4Sry/7VXyAWabSbpilFdPwWZi0gXqAXAWs9wkBJlea9
	 yRG/xQiPTZDpkikC/7Ycd0hhZ0EYjJe+kHCoBjp/o2dqBfkFMAXlF9JitFlQWm0D6lXLO
	 6he78GOepJt2vYMiuxb7RnFvA5cZkFsmP5GASYOLw+Md3X4YQHds1BSch/re1FmGxjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCJj7bl9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80A6606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCJj7bl9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D871F00926
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287334;
	bh=/DfHXUjfw4ZLQhgTVi5FJiiPD7Kl+JvFYMFiTVAoppA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aCJj7bl9Syap1+EmRF+hrovX5314ZgK30gDAlMhdvF8z1+VlO+LAeJms7gvxsHrE8
	 gseXSeuy2mjyNKn71fqvGHo0r8v2wnsmA53AfnJBTV6RyknALm0c/wCLJ94FbeRyFv
	 TcLE/3FK56nZHgFNrBfipml7dWnBg3HI0R0weK0x8dyvTfMeQPdn/kRjeiAffjEGtt
	 H+5NIqCAlMmZoawmIBlawX4cwsWvaveNnysZr8mAfyggNMkwBz05DykP5AmgieHC5l
	 Lj24WyhgR5d1ZifB1zGqWJ3JGJI7aylyOGuEZIPUbGUnR7UQAo7qrnF5YF3mG7/7ci
	 +TnOFUZ0rokbA==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afdac6a41eso28285551fa.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:42:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE4GR00ZIO/N+/iLQBjYBbENLRFFZJXwkJbpd30wnzEmX23XfKn7BUAubIDKyh/OoeAz6JnfIn0euGVpAg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jkFFcwDTFHx90ZoazvLIQo5DOflNGfH7J5MhfNRggNrA1sB2j
	s8uWfMENDnEQ5ntf/ITHa54ktkmEPnAkHbT9aVwtajVHld39urMWv0ENv36c7tN8aCxBWdSonIi
	xZ3XDJBbFcfg1YRv3SO19eMQJKmUgSWw=
X-Received: by 2002:a05:651c:a0c3:10b0:3af:9509:95b1 with SMTP id
 38308e7fff4ca-3af95099631mr63143961fa.3.1796287333533; Thu, 03 Dec 2026
 00:42:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com> <20261125-almondplus-offload-rfc-v1-7-703175c6340c@gmail.com>
In-Reply-To: <20261125-almondplus-offload-rfc-v1-7-703175c6340c@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:41:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLmwxKNUmXPX-3t+ee9wLPRHEps2g0S+c+2CErOO2v3O3g@mail.gmail.com>
X-Gm-Features: Aa3M54rhWkkfpqXSEz2bnUqahuaL9GFN5H30HqveGyA4nkC3GmYOnY8ol_VUnNM
Message-ID: <CAD++jLmwxKNUmXPX-3t+ee9wLPRHEps2g0S+c+2CErOO2v3O3g@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 7/7] docs: networking: describe the CS7542
 flowtable RFC limits
To: filipp.dunsky@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Russell King <linux@armlinux.org.uk>, Christian Marangi <ansuelsmth@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 9:50=E2=80=AFPM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> +CS7542 hardware flowtable RFC

Why would a documentation patch describe itself as "RFC"?

RFC is just something we tag onto patches, don't reference that
in code or documentation.

Yours,
Linus Walleij
