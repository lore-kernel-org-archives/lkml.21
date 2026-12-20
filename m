Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774240;
	b=dCPMvCCvhjch7L7+TQaWxNREI1Q/Ha7y+XtKDNDB6DCqyKGWIw990/ZjJJCKvIxcmf0C
	 mDG5bvhbcjxMIGeMk2hwQXD/iyhLY4V+nw7tyd0dTqIp5x/Nq5Dr95s4usx5yTcinzwB1
	 MgogF6N7qj2kBgavbM0AGtgW3i6nDKcsNenFA5dRiiGdNOiGcodjXDpoeMZ5mam3tGKo8
	 1KzFKdhxkrD0UYGHTmcXbf7kgvafR9/YMAd7cssUu3qYK1fODEapyVj2nc2SLdedtmQGi
	 o/wG6f2OzBQaPvKY7N1NwfuRQCjuVWZc9J5rOOJZ3g5JCTPz7a6heUo5RG5MAhn0Rog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774240;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9cH+hvydHKXKfJI2SDZUNaEFq5RvQyBGQO+ulJwQ+9g=;
	b=jR6kwgXBAcugfJM/Xp3/suZEFj2qwWDGd/CnTpfjzDLlqW0pWCoDERcE/tLCPWIpnSB3
	 53Y8DjYLP8HFO8y1b13sMclHtuHHuro7yty9wX97h4nAVSdx57r/+CALf36SnVv4kVzyf
	 UTG6ZM7wXQud/QJvKGmI+C/d7/aKEzn+vN5iFQFriG+SFCQOwT1LAMrPgrun5qtRFpNn2
	 qKtE7bjKmjDCPjoRGgL+sZJUVnD0R05/3oUgVzyRfhUaxb0N1UJjPw2N7Ywu60oeAgeFN
	 6NQGpBVu4/aOSR1AwNi+Nc+vPk8cFsynDv+C1OcW8wx9UXDOzJf2rw9oVUomnAavRaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+zzwy1k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFDB606A33F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+zzwy1k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196301F000E4
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774240;
	bh=9cH+hvydHKXKfJI2SDZUNaEFq5RvQyBGQO+ulJwQ+9g=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=c+zzwy1kL8rFq3uJIwyXIhnPR4PtY5Swn6r9kjkbl5119U+4LUXOI6/+kr4MvBC0O
	 ceUAZKKF7k/SifGMQB32/Ej8P3QFD230ozw/aN5X2lGkNDl5wZbX1L0PRNycKrt/vg
	 vqDxre9XjYD1XLwC8iz3W3i6Bcf8hyeSjMinHkkI2uJMqqq/YglQfc35vD/UmKvfqt
	 Xwfn2+PZZKqDeVdk5kGe85umBhoX3C75GNGAkZT4IDFxE55d+w4Tr/RmPhWF41S11t
	 gLXGFSxY3a5QieknH+zF3qyyLEawwC4zwF+xIOfVB4TC4OeBlybtXK7MMyPazp0bgE
	 MEWiBZzeDIs0A==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3bec6810a57so5403661fa.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:44:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqZRtNy90tiDwj6kIi8yTf4JpYyczryPHRrJUdNY9K8br46Dkoap33L1j3XVydVK86hU9/FF9b3mvNaKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ8Salpp3QJdL1OqLso0ZLIx5b3Px5F7Yb6dvKABc32q6qEq2q
	gmIMPzSqoukKbJmrHkOpOuQYfLuhMC81XSFunllQfShyYojCV9FWNRApDaN4i5O/bUOQRtEKYuu
	c9omB1jDLSMKaIhESLFKhdxPwJo1SWsc=
X-Received: by 2002:a2e:be23:0:b0:3bd:b2ea:c545 with SMTP id
 38308e7fff4ca-3be6f6d184emr10548241fa.1.1797774238278; Sun, 20 Dec 2026
 05:43:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214221138.17409-1-paulojjj@gmail.com>
In-Reply-To: <20261214221138.17409-1-paulojjj@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 21:43:45 +0800
X-Gmail-Original-Message-ID: <CAGb2v67-d+2k11nQyZtAuozQfg_pzPOX+w5nvCRQxLFkn0hb8g@mail.gmail.com>
X-Gm-Features: Aa3M54ojLEe_cstC3vuZJWDTzNOD-dhkqJbMX2NtLJAEkQdUXRO_lu7o9TFZQO8
Message-ID: <CAGb2v67-d+2k11nQyZtAuozQfg_pzPOX+w5nvCRQxLFkn0hb8g@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: allwinner: sun60i-a733: Add watchdog node
To: =?UTF-8?Q?Paulo_Jos=C3=A9_Rolim_Braga_Filho?= <paulojjj@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, 
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 6:11=E2=80=AFAM Paulo Jos=C3=A9 Rolim Braga Filho
<paulojjj@gmail.com> wrote:
>
> Add the watchdog at 0x02050000. The address and interrupt (SPI 106) come
> from the vendor BSP device tree. The vendor driver programs this block
> with the same register layout as the A523 watchdog (control 0x0c, config
> 0x10, mode 0x14, key 0x16aa), so the A523 compatible is the fallback.
>
> Tested on a Radxa Cubie A7A: systemd's runtime watchdog drives it, the
> board keeps running while the watchdog is pinged with a 10 s timeout,
> and it resets 9-10 s after the pings stop.
>
> Signed-off-by: Paulo Jos=C3=A9 Rolim Braga Filho <paulojjj@gmail.com>
> Assisted-by: Claude:claude-opus-5-5 [Claude Code]
> ---
> The compatible was added to the binding by Nguyen Minh Tien's patch,
> applied by Guenter Roeck for the watchdog tree:
> https://lore.kernel.org/r/20261129162118.4157045-1-tien.nguyenminh@embedd=
edlinux.blog
> Without it, dtbs_check reports the compatible as undocumented; with it
> applied locally, dtbs_check shows no warning for this node.
>
> The same node (address, interrupt, clocks) is in the A733 dtsi of
> Alastair's U-Boot series, so Cc'ing him in case he planned to post it.
>
> Tested on v7.4-rc6 + sunxi/for-next (c9700803), with the A733 series
> this board needs. Patch based on sunxi/dt-for-7.5.

Applied locally on sunxi/dt-for-7.6. This branch will be rebased after
v7.5-rc1 is out.

>  arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/=
boot/dts/allwinner/sun60i-a733.dtsi
> index e22223797..1bb30bd6d 100644
> --- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> @@ -214,6 +214,15 @@ ccu: clock-controller@2002000 {
>                         #reset-cells =3D <1>;
>                 };
>
> +               wdt: watchdog@2050000 {
> +                       compatible =3D "allwinner,sun60i-a733-wdt",
> +                                    "allwinner,sun55i-a523-wdt";
> +                       reg =3D <0x02050000 0x20>;
> +                       interrupts =3D <GIC_SPI 106 IRQ_TYPE_LEVEL_HIGH 0=
>;
> +                       clocks =3D <&hosc>, <&rtc CLK_OSC32K>;
> +                       clock-names =3D "hosc", "losc";
> +               };
> +
>                 uart0: serial@2500000 {
>                         compatible =3D "allwinner,sun60i-a733-uart",
>                                      "snps,dw-apb-uart";
>
> base-commit: 2f8e02bf2c902f1cd995dbd770c6c13ee8e65349
> --
> 2.54.1
>
