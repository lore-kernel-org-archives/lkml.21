Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287236;
	b=Bf4Kv0e6cLMNHgPkpKf4QOuJG26AJlqsklc+z8AqO+sYkx/TtZ6oEMJV28wFCpEpCU4I
	 hG32wGOyEAS8y9hpCSGqdpqVelHCNcP5pROGO4LHI9BBANc2yqXhToGnXtJ8+GcJN0ckN
	 9pM1NVJbU5tbe1Tfp3RSB2BSPDwRw1Lh3juNzBgbt6m6HHQn9dObTHhtN5v5q+Ughdx8C
	 7IEFzTfZoZctMGoCz3+K3ceRivfmSQC1QER/8CipmFmJpRQd76RF9+qCRu2kDddSMFBf8
	 dKy+qeaiAUfr59OS4GY+3vVS4nv0A6mJBAtWCV1lJ+4rABzJepxReckcfLjmUGdOpew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287236;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XL45Wv5pB5BO39wM4bHCbsxqrNrtL4otphCDB1BRlyk=;
	b=hmLxHz9U9pHQo+kocQF6LLb6OxThEwl4bDsob8Yq3p+B67Cvib6JnhjoC/hQMqW+aXzm
	 WFIbM8FWfJBHlYJGwghRRNaQSvE8AdfB7ePF6BHB3P0MF7XkfyLUmwqPY7cPMyaLvmLq0
	 B9vE6SLUxKc3frIhHzXw4KgdIUx/nJxflNJ1EnsM+o1r4okUwFA38QqrUysGZYWXXBOSl
	 WC2o3Xf5bXmnwrNJ9jpPtQQ1SrSOlr5D/mbZdUMi0o+I8CpcJKFh9OfZHZZkNAq1be1AK
	 A44JBlXzXSSDqcmZfUQIKnwvxyqcd2bAFX0oQWel+qkW23xGv30YnbXzCu/uZbSY7Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnpKvYcf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DA2606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnpKvYcf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D71BF1F00899
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287235;
	bh=XL45Wv5pB5BO39wM4bHCbsxqrNrtL4otphCDB1BRlyk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TnpKvYcfvgbyHiFHkXpJZOQjyogoR5bSU8dKp00TXRc+ng5av7h+niOuJUOEtdTH2
	 1aaeobnnJI+x2bt5jxmvS2inrXgrOSTRsHoRc2IypHzjVM/LZCuq2Tph4zjoOW5IrK
	 El3UHjJcbOe2EsqywzmVhME3pYzhibAQUbHgBztT3mjbJ2eDaLUTkbYeLwkoIa53qR
	 etfDdt9O1C3rXaFLVod/YT38RV2XXyHjWJDJvKGH6p2L6kwWKI+o4r+yKDOojy/5vc
	 3uytJuN37jj5vVBNeLTyfWT5X3moBJxaxf2fhwpXpr/tGr9WbPKaJiJXVDH5OO0XSL
	 iGTSwCpCArFWA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so11486907e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:40:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEw3vHD9YyGF1ImI3NcY4xinmX6hLpnuX2ZziX6GrXfKdh3y5o391SNV0rc/FnmV1Pq+azCDF9W3tnF6j8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+45fDp+2j2b/avne9jgFXJnLk5JcPvd9Pzzuc9pItKwvs6KMO0
	w87n8AlTgrweDhVFRFlBfxCCGWQ/duB48D12Iqt/j8x+abyPiMyLdYG3gNaM8WAPZnHRoYzqbCP
	MX6Wm9fUKk1QZujQWH8qvBiWpckLR51s=
X-Received: by 2002:a05:6512:2342:b0:5bf:f39f:cfc1 with SMTP id
 2adb3069b0e04-5c1bc800ad8mr12623670e87.31.1796287234698; Thu, 03 Dec 2026
 00:40:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com> <20261125-almondplus-offload-rfc-v1-5-703175c6340c@gmail.com>
In-Reply-To: <20261125-almondplus-offload-rfc-v1-5-703175c6340c@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:40:21 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Jz=nZj8Sb3gWbt2UqzD8F+Nz_Lf8GNiXk2mXkSx9-fA@mail.gmail.com>
X-Gm-Features: Aa3M54oZcU-EeQaD9e3crPc0rtw6mY_vxxPM0jQ2BifFhC4MKmhDlv6AnBqJUZE
Message-ID: <CAD++jL=Jz=nZj8Sb3gWbt2UqzD8F+Nz_Lf8GNiXk2mXkSx9-fA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 5/7] net: dsa: qca8k: select the four-byte
 format before port activation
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

> From: Fil Dunsky <filipp.dunsky@gmail.com>
>
> Select the requested format from the CPU ports before DSA chooses its
> tagger. Stop packet actors and verify the switch header state before
> opening user ports. Use MDIO for management and preserve both conduit
> MTUs.
>
> On teardown, retire flowtable lookups before changing the format.
> Restore and verify the two-byte baseline before releasing the format
> hold. The initial supported topology is the CS7542 dual-conduit QCA8337
> arrangement; unsupported topologies remain rejected.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

Over 1000 lines of code added to the QCA driver?

Just to handle daisy-chaining this with another tagger, or something?

The idea with the taggers are to work independently of one another,
not to incur enormous patches to handle this or that special case, they
should be re-usable independently of how they are chained together
so this patch is just one big warning sign that something is off with this
patch series.

Yours,
Linus Walleij
