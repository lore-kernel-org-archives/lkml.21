Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286272;
	b=wUc9vgriqDU7z/NmjYKFw0S6v9NZlcc8lMoTHa0Mq13uTusP0OjBrwNib2t8Vd0K1K7k
	 W/bkt71N4o0tFwZl+wcB15xYfQ/7Edj3w571lwkG7bGJ+dFn7LVqe2PcCA/VHkziGUwAs
	 Zj985gmRoLO+TxsjBERoFEVL92sWXGwKv2aHDFaCdh9KAllICJxhDrqPi5N0BBjfP1RPT
	 /1pv0kJnpAzQTu9CgJ+CTh1UIb7fA0Nv6VpOG4p0kugX4CB5xpPAH5SSmPbjLg+jx6pJW
	 ludyd/n3+18lDP39EBqD1AcN9IpaPk1/dO1GiqWXj7fOPcMR9WlcEY4kKtngbm70VhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286272;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8lctGH7PPy3HqPTQLhJ0u2I8hP+cUrj6LNcl6S9mcEs=;
	b=Ism0m15kNRh9src2ArNNgV7e6r2xvHkX9ZrN0ef4HLjzz5+CCc+r3y5d4mO+tNIx+b7t
	 y/FlW59NQEhjjtGTixBuFP46P8JE5fO7OetspJCiwwg9hHc9tA5BPQ9WrWrOCyoa15AXo
	 Yt2BmpXaBkYAgEHtGtiVpFqbS7gZuiW7dqDL2FIjYBxUVlGCx+m3uLV+0xlwcPEmY2Rhf
	 qbdgC8qqkld2W04H0AlMSkpEd0tPk+IiW6axpfpHXF60W0sMyRsbQWn/gIANIdiSHNDe8
	 F+3J+AN/bnnYnvqOuVTdqKkYv3qcd7QPLJFjH4XcSVrYdUeqVHumn1QMChRcCG1fusg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXzS2vSD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5CB606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXzS2vSD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D84A1F008A0
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286272;
	bh=8lctGH7PPy3HqPTQLhJ0u2I8hP+cUrj6LNcl6S9mcEs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OXzS2vSD6Dp5xVNBadYEGOfjiScAsLVimMGGqQHn0hM1xLz28101bLI+BjVdGItbs
	 iqM9ALaA50AXF/Exvd4CT3e4pEQ5PQmLx1w1q16B0LK1yDGnkcEc4xvJwaGIxIdMzI
	 q0uVabgGWLbi6d2uF2HRC9TDXrKRduzrSFj+OYHomuNxkWN2VwMTN8fvONEOyAX7r7
	 tGiOSeTis5Vxt2LJGpogcOFhUgyVhmto3LnzBDjK4DR2SP9uB0C3DWnYXENeuFWUy1
	 ybQPoeiCPx2KvxgMaII6lzCorovw1Nod+E3jeJZs8x41tGqaW+OIclcyqVnLurLp10
	 Y3RuwS+J8Au2Q==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3683680edso2187030e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:24:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErELTn89gqPMyGg9pj2hU6kvVmjjWG3rG7hgMA2SLeIdhCQWmbuRz6FAG/lpH5++8Ydo9LYNdJRlZQqrXI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IX4t8/KJlq+U1LRzkrfVFlzOmmcfxnYYgYply04cHrSAwRef0
	SfZNut0pgGa7clz/cDbPR6pvXUbEhhLEJWbEBqmA74xxUJ0MfOcZJG6sX3tTqXAsmS6HahOFbOW
	IhwM6PIYOLrxwwOkRSFdBuxPoqIDt2RA=
X-Received: by 2002:a05:6512:318e:b0:5c1:5a83:4285 with SMTP id
 2adb3069b0e04-5c1bc89ad5emr14517579e87.60.1796286270843; Thu, 03 Dec 2026
 00:24:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com>
 <7252b836-e375-4550-90c9-b0e3ab7fbb6d@lunn.ch> <179564372798.5.10006827612276789857@gmail.com>
In-Reply-To: <179564372798.5.10006827612276789857@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:24:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=DtpyBEo0JZB7ki1xfDCHK8LAfxB7ECPQLT08Nv7zU+w@mail.gmail.com>
X-Gm-Features: Aa3M54orIWFII6VmMC299NYBuxryT_0POzcFa7CxXRYWmHPZBhQLoHy6ypn0AQ8
Message-ID: <CAD++jL=DtpyBEo0JZB7ki1xfDCHK8LAfxB7ECPQLT08Nv7zU+w@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 0/7] net: cortina: CS7542 wired IPv4 hardware
 flowtable offload
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Russell King <linux@armlinux.org.uk>, 
	Christian Marangi <ansuelsmth@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 10:55=E2=80=AFPM Fil Dunsky <filipp.dunsky@gmail.co=
m> wrote:

> The proposed CS7542 Ethernet driver exposes two full Ethernet netdevs,
> eth1 and eth0, despite sharing the DMA engine. Those are the conduits
> for the external QCA8337.

The existing gemini driver has the same characteristics so this is an
indication that the two hardwares are actually somewhat related,
it also has the same characteristic of building up descriptors in
memory.

Yours,
Linus Walleij
