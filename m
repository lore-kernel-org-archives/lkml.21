Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286797;
	b=1klGhWlzoWyht2e56G+rFR/UXT95szpsC3/4uElWrOyXOIWMqBdcFmiVrS++vIOAoz8o
	 PFnl+vGe9gP6kdyGweu88kDFq4b30Rim+4sSSDtxr2slwByHZs82h03PbHdwpbRsGTfP7
	 0CRu3IaYxxCNvFYuCJjojEqflsSSPSa/mG1+En4b+9/ApRtG4VHoJYkWoFFpXez9PV8ED
	 tGbU7/oE/JBgG+/KpIDzKUCMOy4i65X6zQ87cj0pY5MkLLjRpTdmX8JiD7a6bUuTI14k4
	 EN6bTRtfZyE25oierIH3zO83S8F5TQA4gSlbgBGl9JQ6jn/AHJ+nwOxBtQ2tM/XWPHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286797;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nXOGZkEuHxPNapBj0bGTJynhX614S5xcncoMZbDi0Ng=;
	b=nk9JJuHYZqrHkPdFNvbQ/PtIFLGKs57AEkS2+3chX8QznwRHC9pPGzIkP9ku2b/pfgpx
	 MSfBhnmQVwogBMTWHadIqrVu62hnSt+4SUgSZdmGMiH+B62xoWcKhep/pjS+3SKauG9hg
	 vdP2EaI56+UWIXLxcRnAgZuvVFoP5v7X7EVwIyJ2W79mZUNFpZp/+0mgVvTv4Nu/E8J7D
	 S3sDP0088SvOoi20BP9NUNuH+UQfJqqj2vnLBjQ8WSV3y2x+B/E7M8M3sIdeyHEyYLyVa
	 v4o1oUaY92kCgDxfwJPQ80I0AB5LedcCM94Yy/cuXA7A0+qk9kib9AUqngnkE9Afm4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BG97oMav;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 160F8606A33A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BG97oMav
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB08A1F0092A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286796;
	bh=nXOGZkEuHxPNapBj0bGTJynhX614S5xcncoMZbDi0Ng=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BG97oMav1Z+bPca02aZqWRTTuzy5XOwmt2PWdmvBWsludgLLkRTyCYLG3qFYLS+m8
	 0ZsoBH9Bn+YdqQC8MGN+w6t4SfH6krblIiBO8q+jvZlkiDXNZuuuCvoUgJTxIUtS9d
	 6rH1Ww3oMNX1MH1NAsMUNoxjjEMvA95r2Y6gJ6A6CtzGkTzIdmiVQ3wyGugsDOgBwE
	 qrR0fBZVZHQ64TUPOVy9jagKWVYwE6jilChRMk5XQ9dRbm2LOGwiuQXBB/GZgHGnuh
	 9XffEl2U8o6ylMSMpRsSBwDkMs7FfUF9ERO/fhZA2RhGzm4Uk2CuJV4077HmO6fJ1m
	 9DU81lqIifiUg==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3683264fcso1926260e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:33:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFEyWGz3Lw+Fah2+h+HLXvWz2SGQfN5YxD4wI1AisC0/dQTt/APLMzvdy+dLBMvdgDNpw2OypCx/jAQaes=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6bC+rezO6+fVrm5wTYGvCEO3X38757c4MZVy9E+urJuwvzJzA
	49J1/pwH+3GSw+VU40LOBgJ17IHyXlRDpdbdIcKVXkscWmAMqdN4ifubBNxIND77M2CYoN0qimU
	DuEC7l23SR7yMmlMwY2a9r/1e13BITBg=
X-Received: by 2002:a05:6512:1193:b0:5c1:57d3:efd0 with SMTP id
 2adb3069b0e04-5c1bc80fd63mr12170083e87.35.1796286795561; Thu, 03 Dec 2026
 00:33:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com> <20261125-almondplus-offload-rfc-v1-1-703175c6340c@gmail.com>
In-Reply-To: <20261125-almondplus-offload-rfc-v1-1-703175c6340c@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:33:03 +0100
X-Gmail-Original-Message-ID: <CAD++jLkMSKSUe75hnaUfm7OcWiHJxcDJ9M2H-TW15gh5di2yKQ@mail.gmail.com>
X-Gm-Features: Aa3M54qs6TD_yIsrxitpTYGFNFfn_sPVRNWewOA9bc71rnkFKR-CFuP3Hoe31QE
Message-ID: <CAD++jLkMSKSUe75hnaUfm7OcWiHJxcDJ9M2H-TW15gh5di2yKQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/7] dt-bindings: net: dsa: allow the QCA
 four-byte tag protocol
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

Hi Fil,

On Wed, Nov 25, 2026 at 9:50=E2=80=AFPM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

>      enum:
>        - dsa
>        - edsa
> +      - qca4

Why should this be selectable in the device tree?

dsa-tag-protocol is documented as:

"Useful when a device supports multiple protocols and
 the default is incompatible with the Ethernet device."

So when does this situation occur? Does this device
*really* support multiple protocols??

Yours,
Linus Walleij
