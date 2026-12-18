Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576746;
	b=Jei6PpYUsElTfVldN0E6yMf3ARqCmwByi+5a7+Yp43j5HBQzDLm+50c5nwqbjwvU1iIZ
	 IaPjFBQae1Z9k87hStsI9P/6TpX9Wj/r77lKvdrH9WcKMokJ7Sx1x8A/w2xFjh+SJRjZu
	 G2+rRNtko2I0KhRj3qvN+bcEkW8va7iX6jqMAxI0efv/rwvB03+ZhC1Rm74gagyJTDCDG
	 LQKcqGLXjttWS4huJ0Cr9YryetNAMSAqNcXsUs2q8/O4zv6ZArVlLeSfC47TSUSFbmcyU
	 7+LitZXNo6JIEl98JU77h0YU8Dju4g6KjhGxzKNRTgvTxMoixQxSriotf5/NI0rID7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576746;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Fqr51GGCpHBRzT856YwdOvKyRKBjVp08F0YtMaSNdnM=;
	b=rdnYodt2WAqp8zO2k0L9XBsI2Hk/boC7Y1skQ8nS7GjsucfW2QIZnSSZC5DXToOlb2fM
	 kVuol9qVWpnMapjw0HCwfpgsFwqmv3mTtW4JyVl2ApzY6BG/uDNqmIBWhRJ3xt/evgYY4
	 5p0yMHbHr7UYM/iX/m610/YOg9EmN9mhaTOZCc6SvFLjtOLI6NILb1CHMt/bK337t8RHF
	 VFEhJiCoDI8ZXe7AeLMPTHM4GNFvGJunWbPL4y/ufN1Dav4uxHl/8gfAGOmAL8D+J3Fr2
	 1lcHHhao3VHEA92oSFg16T2trsQ1UJzeVFNytOB7JBSpIYGrXngBqBjhLPO9JFYSGsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFaZT4rE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2266606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFaZT4rE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87DCF1F000E7
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576745;
	bh=Fqr51GGCpHBRzT856YwdOvKyRKBjVp08F0YtMaSNdnM=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=ZFaZT4rEGHCM2eo/FC1oTf31LxCUfG6vEW4ZD+0lpzgPenUXNso3CgUV9H5kF94I5
	 N+aKBGGIh7Jr9eqfn8NfwFxsdnxfQc+zmdZE7tquJJGcoMMRHESSfLz4ERylcTIGu3
	 X+K9fUB63zCdYqhFrOSroCeGvI7zaW6HY99X//qfIrdz016fWjjLps5942zqiBHRtq
	 D0dyVJjgzGk3vzn5+HHuJ7XcmMMd5+bL0ULwGHn87h+zqWXLyt9gH9Ay2WQr2omxGh
	 CpYHPYPmF2EUax3xCETFpK5z/SWZq4cIoJLfFCVpvo731aGQVfx3zg8cHA6Qi2wKZQ
	 kTsfqyx6z/h7w==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3bc7a073c26so8437901fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:52:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEpgoV1DPzRBkC/W13ls7gSnuuLe63qZW9awHKNjV7YALd9xzm8MmojZ1prki6aUA3bg+g1Vk5x6e5qoEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMJBkg6VM06/svk0vm7ayaQQiKbWBWscqcXMbCmPP5b/XARNx/
	KEDDZYoZ+4n3o+OnuuCysqar4V0XqFz8Zt6eTlIDEdnzf7gWzlWAafVUO727tugnIjBbLqO6tFw
	V8/u6G9BwYTxeCBsp/D0cfQbFPulZoP8=
X-Received: by 2002:a05:651c:1581:b0:3b0:4272:9201 with SMTP id
 38308e7fff4ca-3bba5500b77mr10222041fa.7.1797576743938; Thu, 17 Dec 2026
 22:52:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213013127.3204917-1-alastair@d-silva.org>
 <20261213013127.3204917-2-alastair@d-silva.org> <20261218-thundering-automatic-sheep-e2ae79@quoll>
In-Reply-To: <20261218-thundering-automatic-sheep-e2ae79@quoll>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 18 Dec 2026 14:52:11 +0800
X-Gmail-Original-Message-ID: <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com>
X-Gm-Features: Aa3M54o12KSmKOz5xawVQYhlf2C9ikptt7TNNHWMNzuKa7EjJqmSpy8nRmixYBM
Message-ID: <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com>
Subject: Re: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: "Alastair D'Silva" <alastair@d-silva.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	linux-sunxi@lists.linux.dev, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Daniel Golle <daniel@makrotopia.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 2:22=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
>
> On Sun, 13 Dec 2026 12:31:20 +1100, Alastair D'Silva wrote:
> > Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> > controllers.
> >
> > The A733 EHCI controller requires five clocks (USB subsystem AHB,
> > companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 MBUS
> > DMA) and two resets. The OHCI controller requires four clocks and one
> > reset.
> >
> > Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> > ---
> >  .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++++++
> >  .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 +++++++++++++++++
> >  2 files changed, 149 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun=
60i-a733-ehci.yaml
> >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun=
60i-a733-ohci.yaml
> >
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Rob was saying that the MSI-lite clock probably should be an interconnect
or power domain provider. I would agree. The clock does not feed this
peripheral directly.


ChenYu
