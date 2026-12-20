Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761861;
	b=uoHvEZZWkYRSxWo4Eho6SZ0e9sLM1CeVylkHzAgBYMYV/jIxW+eRLGiLSUsGkLEexV9n
	 p6svfbkMOW2Kredutd0g/ELR1XsB8GXO2TYcIY9H/iyD5xPZcsZk9i5A1I4KkC/efimPV
	 FaAbTb8UunFsgD5cpLbyMf7Or7OMpfz2E4lQEgKSb/5LXjDsAxdsTOk8MPMltxZLjIAaX
	 P2/o9KBoalRS2R4M18ShnJUxODlW0N5P+hoDZWkqIzqeAE/bRwPMM6LFCCidhPbjvRYtQ
	 GnofJp+Y8qVA1klxkHRIIBtlGJrFnGFuR9xPgok4e72whIBVcdXhcBK5NmXRGX/swQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761861;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+0nC2KIsYqS4hSvhytXXqSzu4eE0Yx6v9cpgo5fdQ/A=;
	b=mxrsbnALbQv4BPC5c4rwbGGghAsyFCnM6DY3ZHEvF83BAiCxSoYhku8Yl4hVPDqCxZun
	 s5sLljxkeoADMzJng9yPNPUYND217cWzW+5n7GYs3qpmMdBgoUs0KhvE7obb3brQJHhhx
	 kh+ImSvzRIHgU5zMgqRfbSDhnXvleEYwjahHKCfRMXpuxk/nYlBD7gDYgOubmM4fwpBuG
	 hC2miIkKs6mAsHHsWZFQPvuj3GPVMC80LIJedCtc55lewycs1y7YOPTOWX9hQZljlziVI
	 Nk73BRsGJU6Suuh6q0Gm8ot261Q8iTu2kKADP5lbWLEvo9Hw4JQZWQI/VPEFpxcly0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8fO53Th;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC0C606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8fO53Th
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957B01F008B0
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761861;
	bh=+0nC2KIsYqS4hSvhytXXqSzu4eE0Yx6v9cpgo5fdQ/A=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=d8fO53ThheDGKivQT460WJWkSUZ2sBrebLRrfVCkK9YF5q51qmZ2S/0JE1wvsP3uZ
	 8gNmgve2k97PpOfBN0zghi8WyZDo+OvP6G5Uz7XI5ITyTv9uJgSqfH97IrX8Pjapm3
	 HWjK3Q8CM5hsSY/7ktVBxAyvk456Zsf2HiWDGPh5D3F+m3l5M84HUjspoAvNpXSa2W
	 3T2a8i4+YNrSmGJCbNQ+nOQgtwdWUdw2XuhtDCAqLQ315PIeWJE87cMuhA4rD/fFQx
	 MlB57EDxHO7o0Cfu3Y/kLBe1zhyQuepWdVLFvB+bWpnPrwFLdpr3OPikDCF/TKjMmP
	 lHG4jMQVkhLQQ==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso29834661fa.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:17:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0qaHGHpmSrInsmYSYBijRcXe4CryGyCsExO8El3+Kem6Lvdh206JEEmEJMNOCNwiyn24UFoY9V5sWahA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt/3szFW1PUbAAOnT5R56qWujdKgmdvSK99BYGKH32ju4MgOkG
	s3Egb7lgI86uR7et2c14XLBhp3lvIZrj6D4c8umnCO8n4gOhtSA1L5bsdOTFSXajzAw7pR2kIOq
	lUM5qfc/QYYUUkx0TeTI/ydBw/qujOu0=
X-Received: by 2002:a05:6512:a83:b0:5c5:7512:5857 with SMTP id
 2adb3069b0e04-5c580a46ac3mr702893e87.39.1797761859927; Sun, 20 Dec 2026
 02:17:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 18:17:27 +0800
X-Gmail-Original-Message-ID: <CAGb2v67FPtp3BrtBcZb6R-ESV07fkj7Qx1S1x+gdRuX-hC9EcQ@mail.gmail.com>
X-Gm-Features: Aa3M54po9YUzviC9IEUot3_8yKVV8OvX_Ga77nBuLG9QsXCOdTXg4Yml2FfhDXY
Message-ID: <CAGb2v67FPtp3BrtBcZb6R-ESV07fkj7Qx1S1x+gdRuX-hC9EcQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] arm64: dts: allwinner: a733: Add DMA and SPI support
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:12=E2=80=AFAM Jerome Brunet <jbrunet@baylibre.com=
> wrote:
>
> This series adds the DMA controller and the SPI controllers to the A733
> dtsi, then enables the SPI-NOR flash of the Radxa Cubie A7A.
>
> The DMA controller is part of this series because the SPI controllers
> use it. The request lines of the UART and I2C controllers are described
> as well.
>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
> Jerome Brunet (3):
>       arm64: dts: allwinner: sun60i-a733: add dma support
>       arm64: dts: allwinner: sun60i-a733: add spi support
>       arm64: dts: allwinner: cubie a7a: add SPI-NOR support

Applied (with some tweaks) to sunxi/dt-for-7.6. This branch _will_ be
rebased after v7.6-rc1 is released.

>
>  .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts   |  15 ++
>  arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi     | 154 +++++++++++++++=
++++++
>  2 files changed, 169 insertions(+)
> ---
> base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git =
sunxi/for-next
> change-id: 20261217-a733-dma-spi-ae52efab4a23
>
> Best regards,
> --
> Jerome
>
