Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310845;
	b=WADUtp4riMwUAdUNn7RCyTUpVAyaslCoq4CLWOQl24gyyEicPabLVYihVrk+UofdP9uV
	 fD8B1zeYFz6MWe9gQVRpCW+AgNZ0iL9y/w5odegDmoamj7QTIJgpyBgh5AqdIRbH5aC93
	 Y0Qsy8iVIxoIzfuyO3k74U/zeEFR8gs9bgbpx2qPamkVDFIebK8rRD8LA1pnTEVeuR5cg
	 mmLe46TDt62LJzOxUrxM/XjGE9IfkGPELjjT8nEK0HniEdSn3BjEhbM4MbHEn3uTSg6ba
	 x9N2dbD+bZOyFuDGDgR4sAB/c2qbRZgM0Xkj6PltWb0uZRQwIVMJhi32cQouhCNU1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310845;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XaWA2rlm2RJ5Ed0hp8ls+0jIr4YGHA/qPDPdicAqszE=;
	b=zZCWLesHXuqpGIo4HBknpIM7VyK0YuGA55TsBnR0qYzNiHeUg0vk+WBoWJ2BE3gqNc4B
	 G+PcePV6hnJsBPhbCxeRDYU0wV6pTDHniIS+KKp5Xz4Ni0twjO9fCUDNxjbqwmBb6hn5N
	 hp07IsnBJNCaWYgKKTcIDsmvAfXT1Hf2uSQwjuKThIysfL8gZ7AD78ikKPBmPCos9eyX5
	 vAXmvzKMtGuZIDbdKDfIBoNIptqfMToRGOCh0uaDVgRlrqsYehzlpS3recqTjXpklBaZY
	 7kg7f0NdAueqArWVhoEtX+nKGjJ6Y2capt6L2oWUAmjsyRTgG+iImeOflPa6PeyQV/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZgziZwD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DB5606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZgziZwD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08B7C1F00937
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310845;
	bh=XaWA2rlm2RJ5Ed0hp8ls+0jIr4YGHA/qPDPdicAqszE=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=oZgziZwDZpSBXlyY6i/zqa5+9pOg6/CUNm/9q0tHZP75ZLqQzi46HZOQGYcxH35va
	 Ve7g/FSOWNNGj3AUGjeyImY6j1S7qWdG2PofPweWXIPAjNBGXviAcC0IgQjSPTQWsv
	 rjfLyJsEQssp89mrOYhyBXoAfF9Jl3UKDBp/MpRks+VN947CXH/EKT0hO9yyWteaql
	 1LuDdnrT4LxRPuicDl6BkYdjPbnl80W4dU0E4KnKjMAX5LwLN/4IzA5Z0WLXQQkxws
	 r4/6lvbErixcDqcmOHogafWouv/ZvIrMwYPIwqPr7LQ6bmqI8ZkxUm4pWPFlumcXYh
	 V7vYC+QT2ktyA==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso142968061fa.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:14:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHCVlgtpCL3vrPj/r/gstHxbs/Cp13NiOvXicJzbMr9aEyONuYrnxrELeSuzH4ZEIgS1pnHxJRv0PBA3ns=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KE9tqBifzJ5P3PuVC9n2Zznp4kbhT8XHPKUtIPNZa2Ckg7Yk5
	JX8pRsCeRtxURa++37rW6NBFyQY3/363J6kpfmn0azKEo3O1hpJ4fY8TTP5xkbPvkmfqgtTpO0A
	I9lKep/r3D22W7Z/Sh7Mf4WESYjiN1GU=
X-Received: by 2002:a05:651c:2214:b0:3ac:4854:9701 with SMTP id
 38308e7fff4ca-3ae7f9da09dmr123673631fa.13.1796310843414; Thu, 03 Dec 2026
 07:14:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-4@gmail.com>
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-4@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 00:13:49 +0900
X-Gmail-Original-Message-ID: <CAGb2v66W29xPZaktoiTCnRoMU1JA0B1L962Z+4zoqjUViY0yHw@mail.gmail.com>
X-Gm-Features: Aa3M54qet7BYshPoCHeXQPd0203JW05TY8e3c57X4jfHbztj1QRGp-ZJjgZPosk
Message-ID: <CAGb2v66W29xPZaktoiTCnRoMU1JA0B1L962Z+4zoqjUViY0yHw@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Jun Yan <jerrysteve1101@gmail.com>, Lukas Schmid <lukas.schmid@netcube.li>, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, Norman Herms <dockseed@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 5:36=E2=80=AFAM Enzo Adriano
<enzo.adriano.code@gmail.com> wrote:
>
> From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
>
> Add the device tree for the Radxa Cubie A7Z, an Allwinner A733
> board with LPDDR4, a microSD slot and a 40-pin header.
>
> Enable the UART0 console, AXP318W PMIC on R-I2C0, MMC0, RTC and
> green user LED, and describe the board regulators and pin bank supplies.
>
> The device tree is based on Enzo Adriano's Cubie A7S board description
> and has been tested on A7Z v1.11 hardware.
>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> [enzo: use regulator-ps-output to satisfy the DT schema unit-suffix check=
]
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---
> Changes since the DT series v5:
> - Bring in the standalone Cubie A7Z v2 patch. Rename the PS supply
>   node to regulator-ps-output because the -ps suffix is matched as
>   a picosecond unit by the DT schema. The regulator properties and
>   connections are unchanged. The hardware report is in the cover.
>
> Link: https://lore.kernel.org/r/20261125131435.33190-1-vinicius.eduardo.p=
edrosa@gmail.com
>
>  arch/arm64/boot/dts/allwinner/Makefile        |   1 +
>  .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 349 ++++++++++++++++++
>  2 files changed, 350 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.d=
ts
>
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index 9d1e740ff19e..62fab1d727d0 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -70,3 +70,4 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-h728-x96qpro+.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-avaota-a1.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-orangepi-4a.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7s.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7z.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/ar=
ch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
> new file mode 100644
> index 000000000000..049e6b67c23a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
> @@ -0,0 +1,349 @@

A couple more.

> +&mmc0 {
> +       bus-width =3D <4>;
> +       cap-mmc-highspeed;
> +       cap-sd-highspeed;
> +       /* v1.11 has an external 10k pull-up on PF6, v1.10 does not. */
> +       cd-gpios =3D <&pio 5 6 (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>;

Add /* PF6 */ comment after this for easy reading.

> +       disable-wp;
> +       vmmc-supply =3D <&reg_swout2>;
> +       status =3D "okay";
> +};

[...]

> +                       reg_bldo4: bldo4 {
> +                               regulator-name =3D "vcc18-codec";
> +                               regulator-min-microvolt =3D <1800000>;
> +                               regulator-max-microvolt =3D <1800000>;
> +                       };

This is unused. vcc18-codec leads nowhere. Drop all the properties
andthe label and just keep an empty node here.
> +                       };
> +
> +                       reg_bldo5: bldo5 {
> +                               regulator-name =3D "vcc-pg";
> +                               regulator-min-microvolt =3D <1800000>;
> +                               regulator-max-microvolt =3D <1800000>;
> +                       };
> +
> +                       reg_cldo1: cldo1 {

If there is no reference to it, drop the label. Generally don't add
unused labels.


ChenYu
