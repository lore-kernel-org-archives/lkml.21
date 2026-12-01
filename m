Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132053;
	b=hMBoARl63nshaWQ3wWcDkm+LXSPJV8MywHHtoxADPadcnGK8OVouD4NPSDjQyckpztk6
	 65Dz++l2WvNgqTdJmpp8OWNu9VQ1o0YA2Cr2u0HwUzv+6j9u9z4af1aW8zGdpd8wrI1pf
	 nOcpbt1VbqRmBqMaWJYA/1TOC70tmGm4u8Yx11zLlg9XLCzdYhp94HiRd33uPOUW9z+RA
	 3p9nuEX1bGdNjri918vUltBUa5J52bgWV2p9DCEwQFUFS8qQrB2/yJMkXNe7H7enqRPlD
	 8mZl2DQSFi6GIJ7DzpmhrfESVj/OUdOTag0T+RKnYBNO02L0Nz51I0xr4gosASXlAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132053;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+DbCLtEoW+A7j3M21hwTqXypN4NJMF/mh+QGwipJK6g=;
	b=W1lRVHabDhUH2I9ojieeObmvB0GKJHWMR36pdlRsm4w7Qqn3mUthInQOVIJNr/69GLFd
	 ONfmCtuHXqG8zh5MTRDjXLFhmRI+JcqYNOwAtchLgivkpsEek1WhSFOUpZm1PRTT01s1Z
	 oLNo3m+icQwLBFF2fOTvNcrYFQhIKvtYG2QC4pv0890vS2rwrJYkl1FIVrXPi0zzVNZEO
	 RuOTx2UcHU4cc/hbL/ZCfEHe5JhdLQV+1cZITPvutef3qYEHWbjZpeBgNc8VtWJGFpnd7
	 ANnZ0mIhGSxpKabFXmR/0Pgiz0SQQlK/fSQccLTuoBP0eUNjDqLflkAm4KnkJBN5tpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEfThlpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE14606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEfThlpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C62401F0089F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132052;
	bh=+DbCLtEoW+A7j3M21hwTqXypN4NJMF/mh+QGwipJK6g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lEfThlpYD6hz/QKIoTqQTzyxF1r0mfqN+i8PqlETvRfq7Y3Aw0GD+f8FY6Cn/0GJ0
	 ulBsXuhlMOwoJhywSN309b0Kg+vdpoRHQFDj54k/n57RBEO0EMpURS7RLozZuUh9mA
	 72Qur7sEGEKqhrkAReO7SVlskf3pn6RC8ghMIg5QwJ7TZqasjNL9pmlmgFwjJ6iIbA
	 NerxuAeAdybAyRirLzlZhswIAuYJ3RlM1ghXvNclN/Q3Qk8g1sjPgX0/TWetiiQ6zM
	 JQrD8L2MZzQWYUxCPL0egLPPAE1X68PiAsz8ZwaN7XbsTBCE6CVCofmPemgD8htcJ7
	 N8WKAb6xt483w==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5bccecba199so11390827e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:34:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0wYqGmZoLUgxsn5TKOswRuv64OISU/ZXq/fF4SWaG+w1entj/avMYatFfgwc3rVUjYOFeIMDT83pLs5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cdo4CAx51c+4aZndilMY5OVqPX2kHtL/gGeJtpGBtuA6S2Fyx
	4roR/NPJAxqwLpJeTIPer3EOYKf67+PVe0gd82cUfSnUWwZh6kKnr0gjlWRh2hgJ3cFbk0+BG9Y
	VA5MdqazxXg5GIghQaC0Hofw8qe6SulU=
X-Received: by 2002:a05:6512:1042:b0:5c1:4bd4:9913 with SMTP id
 2adb3069b0e04-5c1bc662a16mr12949274e87.5.1796132051618; Tue, 01 Dec 2026
 05:34:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-cs7542-syscon-v4-0-3337bb0d3b48@gmail.com> <20261125-cs7542-syscon-v4-5-3337bb0d3b48@gmail.com>
In-Reply-To: <20261125-cs7542-syscon-v4-5-3337bb0d3b48@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:33:59 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Eb2dVZHJSSZmmzFnA1wZN5j2pC28AjgAff9gVmMJ=9A@mail.gmail.com>
X-Gm-Features: Aa3M54qSNaO0Tw65i8fEKiKC3wlWZmwtBldDWPHBeQJ_3bdPtdGK94FCzVxeIhY
Message-ID: <CAD++jL=Eb2dVZHJSSZmmzFnA1wZN5j2pC28AjgAff9gVmMJ=9A@mail.gmail.com>
Subject: Re: [PATCH v4 5/6] pinctrl: Add Cortina Systems CS7542 pin multiplexer
To: filipp.dunsky@gmail.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fil,

On Wed, Nov 25, 2026 at 11:34=E2=80=AFAM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> From: Fil Dunsky <filipp.dunsky@gmail.com>
>
> Use the global syscon regmap for the five GPIO mux registers. Each
> bit selects GPIO when set and a peripheral signal when clear. Support
> GPIO on all 160 lines and the six UART pins exercised by the OpenWrt
> port. Do not guess mux settings for the other peripherals.
>
> Use masked regmap updates so independent pins and users of the shared
> block retain their settings. No register changes are made merely by
> probing; only a selected state or a GPIO request changes a pin.
> Register and initialize the controller before enabling its own hogs.
>
> AI assistance: Codex prepared this change from the existing OpenWrt port
> and GPL vendor sources.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

This looks good. I'm just waiting for DT bindings review
before queuing the two pinctrl patches.

If nothing happens for a week or two, poke me about
it and I might apply it as-is.

Yours,
Linus Walleij
