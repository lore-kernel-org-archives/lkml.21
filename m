Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821963;
	b=l7bSzuOEzOVOGJJ1oHEpGJgkL/cA8e/iLehmnKCFwa54CF6/l3YNib5Of6aVFJB0kGsI
	 kurSc+cnX56syLeUU1+oRNXqU5C8gsgMkDfoRmT4RrBMP1m5gGTKcmIdoTR/JXkRY33HH
	 PnFgJbIyp1KgmEfTF0zWqxZTRgChZVj30d2cy+2NLPYW9IsrPv9GJov+GvU00//fVxiLd
	 PcX3Yivh56FLdmbccrjP3QBxXtPZujKiuMeV1LJDMCXiu1oyxSbzvyNzE3qsgWHBU/Uf9
	 4VuLf5+pBj30kLDpcoHnafcHq4TqDzpDqqD4/+Ktp0UEMltwMepqRqPTri27ffa7VMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821963;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0dekCYcmVB4L7eXlVgoajUgZs6rl2YgNEshdb6CbHOU=;
	b=DTzvR8XU5ErC2L7q3/WuyeXbpw26Q15n/Wb0vkm0fUTNwONsliLatSczjGsnFnwGLYqG
	 CnJIATPQinY1lQbQ2UAxmpzYMcKkYDe8J3ssT2CU/yjpSQnrGs36nGzYsnhvqRbG6YGZo
	 sk7Pu8qmUXZgifbWuM+lfcKF7QDizBYZbpOxwR+ZJ9TCys/hYIf7TZEAdtA+gsKufj9Qp
	 0upWLh3YR+v+PdbyuiZ2xthQiQz9DvFVVw2/zHFMLVQ3sXZK4pC/mQDvVExH29vwGmrEa
	 XjvaODe7WYnWpFuZO/KpisC1d4jC7iI/HiPgYEWVOHp++bp5g9k0OZc/isjIqQNkS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=jZjvne3z;
	arc=none smtp.remote-ip=79.135.106.120
Received: from mail-106120.protonmail.ch (mail-106120.protonmail.ch [79.135.106.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC02D606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC02D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=jZjvne3z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796821959; x=1797081159;
	bh=0dekCYcmVB4L7eXlVgoajUgZs6rl2YgNEshdb6CbHOU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=jZjvne3zIRhqSBv1EsziglkjbiI7Y2QM6notN2PsbHUOQCVHiQZYjHUBFPE3O/VWM
	 Hk2AIKJKKh9ofajMNtDbXhWJqqePdbmxIWvZyR9Qh2XHpxbdV3Ti/nrtYKHKgXDEY8
	 ErncU2tZpNhOeg72tae4psAcavTGY3uWuQMQgJpjWfELS1HaYZBpJls2AOILT6ESI8
	 ikTEIxLFQ9/KpR0UeTzo2rWmQWGnt9QBP4mTrcgcerdmnWFtHWoUiXtILsiHkr2ooO
	 byAY+Y28rson5WWegDLvdJrLl0tJWDCx1b8/KOYbDQIqLaQrVgzsOsC6A2BpOetvu1
	 yCcAnsEHFbsjg==
Date: Wed, 09 Dec 2026 13:12:35 +0000
To: Alexander Letuchiy <asalde.le1@gmail.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev, devicetree@vger.kernel.org
Subject: Re: [PATCH 06/19] clk: mediatek: Add MT6895 topckgen clock support
Message-ID: <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com> <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: d6a061971519b90b12326c558a0f7ef2bc960d0b
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Monday, December 7th, 2026 at 6:56 PM, Alexander Letuchiy <asalde.le1@gm=
ail.com> wrote:

> Add the driver for the MT6895 topckgen muxes, dividers and audio
> clocks. The gates of the multimedia muxes disp0/1, mdp0/1, mminfra,
> img1, ipe, cam and ccusys are voted through the hardware voter.
>=20
> The voter registers polled after a vote are named DONE, as in the
> vendor clkchk-mt6895.c and on MT8196. The vendor clock driver calls
> them STA, which on MT6895 is the name of the busy registers.
>=20
> The vendor kernel for MT6895 does not describe the UART mux in
> CLK_CFG_7, so its UART gates have a dangling parent. Describe it as the
> vendor driver for the closely related MT6983 does: a 1-bit field at
> bit 8, gate bit 15 and update bit 29, with tck_26m_mx9_ck and
> univpll_d6_d8 as parents. On MT6895 the preloader selects the second
> input, and the frequency meter reads 52 MHz there, which matches
> univpll_d6_d8.

Is tck_26m_mx9_ck a true clock or downstream leftover which can be
replaced with clk26m?

> mfg_ref_sel and mfgsc_ref_sel are only the reference/bypass parents of
> the GPU muxes, used while the GPU PLLs relock. Don't let them propagate
> rate requests, or GPU DVFS could retune MAINPLL through mainpll_d5_d2,
> as fixed for MT8189 in commit 838ddf25b4f1 ("clk: mediatek: mt8189:
> Don't let the GPU reference mux retune MAINPLL").
>=20
> The EMI muxes emi_n_sel and emi_s_sel have a fourth input, EMIPLL,
> which the vendor driver does not list; the vendor driver for MT6855
> does. The bootloader selects it, and the frequency meter reads the same
> 200 MHz on both muxes and on EMIPLL. EMIPLL itself is not described:
> it clocks the DRAM and is powered by the SPM and the DRAM firmware, not
> through its software power bits, so the PLL ops would either take it
> over at registration or turn it off as unused. The two muxes are
> therefore orphans.
>=20
> Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
> ---

...

> +=09FACTOR(CLK_TOP_MMPLL_D6, "mmpll_d6", "mmpll", 1, 6),
> +=09FACTOR(CLK_TOP_MMPLL_D6_D2, "mmpll_d6_d2", "mmpll", 1, 12),
> +=09FACTOR(CLK_TOP_MMPLL_D7, "mmpll_d7", "mmpll", 1, 7),
> +=09FACTOR(CLK_TOP_MMPLL_D9, "mmpll_d9", "mmpll", 1, 9),
> +=09FACTOR(CLK_TOP_TVDPLL_D2, "tvdpll_d2", "tvdpll", 1, 2),
> +=09FACTOR(CLK_TOP_TVDPLL_D4, "tvdpll_d4", "tvdpll", 1, 4),
> +=09FACTOR(CLK_TOP_TVDPLL_D8, "tvdpll_d8", "tvdpll", 1, 8),
> +=09FACTOR(CLK_TOP_TVDPLL_D16, "tvdpll_d16", "tvdpll", 1, 16),
> +=09FACTOR(CLK_TOP_MSDCPLL_D2, "msdcpll_d2", "msdcpll", 1, 2),
> +=09FACTOR(CLK_TOP_TCK_26M_MX9, "tck_26m_mx9_ck", "clk26m", 1, 1),
> +=09FACTOR(CLK_TOP_OSC_D2, "osc_d2", "ulposc", 1, 2),

Where is ulposc provided?

> +=09FACTOR(CLK_TOP_OSC_D4, "osc_d4", "ulposc", 1, 4),
> +=09FACTOR(CLK_TOP_OSC_D7, "osc_d7", "ulposc", 1, 7),
> +=09FACTOR(CLK_TOP_OSC_D8, "osc_d8", "ulposc", 1, 8),
> +=09FACTOR(CLK_TOP_OSC_D16, "osc_d16", "ulposc", 1, 16),
> +=09FACTOR(CLK_TOP_OSC_D10, "osc_d10", "ulposc", 1, 10),
> +};
> +

...

> +static const char * const seninf1_parents[] =3D {
> +=09"tck_26m_mx9_ck",
> +=09"osc_d2",
> +=09"univpll_d6_d2",
> +=09"mainpll_d4_d2",
> +=09"univpll_d4_d2",
> +=09"univpll_d7",
> +=09"mmpll_d6",
> +=09"univpll_d5"
> +};
> +
> +static const char * const seninf2_parents[] =3D {
> +=09"tck_26m_mx9_ck",
> +=09"osc_d2",
> +=09"univpll_d6_d2",
> +=09"mainpll_d4_d2",
> +=09"univpll_d4_d2",
> +=09"univpll_d7",
> +=09"mmpll_d6",
> +=09"univpll_d5"
> +};

These look identical. Rename array to something like seninf_parents and
simply use it for seninf1 and seninf2 (and other clocks too, where
applicable).

Best regards,
Roman
