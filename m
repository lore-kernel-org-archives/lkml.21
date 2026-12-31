Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798703537;
	b=onCLww9Y3RHGWfrmZCshFpLrzm56lLJROSMoTZZq1x/OKfdcZweI+L2MQBtXa1JN8yk6
	 xe3hg15Xf+TDii0AXwcOPMJRMkhZFFunmMo6grOUHL+OWVk7YEjed7mwW2L7p+9o9H2gl
	 0fEVVPnipchT/2z7z0jvsh5jAfR3av37JAxtwvo/dfoandQ+ykJKaMvijpTsMTim991Cb
	 W3abQ3+GlRGlGN+CkOgGKYZ1vNODuRNml0+I6ncIkVIMMbfwaNWoYO4XovIWsRt3PKa3H
	 a/rz2yJouZgCT1qVk9escA+20Rc7UMby8171WL2c34YXjAxTqBFWFKC3LcCv0CTe/fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703537;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-ZohoMailClient;
	bh=ftK6R9ItPN8Fcf+n1RzcdryyfSKNkbOCdlA6br6P6/Y=;
	b=Z2Y04Byw5n5oSWAIz5G+YCXdzNtdfJ/a+/cvcQwsEvq2yJpEbhcBVo31UkMOhx0W6P3U
	 ovU0C0Q7hAdatJ0AV0iicPtiqpxtUFyiUWPH/80lDZP2GEOMsg1NqESmcmRMAaffoC2Qq
	 nga8OPq3Ovu4w/vWBVGNSvFOap0syPy0J+QSLTOVMe6BxyJxWE2hkN3+BTcf9+tZ8Wa/5
	 a5xpRnm1Z0xu8H7kifu/V5eeS2mRt+gHIZZ/E7ZajPbiiQjk7hxBwbhr9/UR9Yd4Jaqwy
	 88oHHHE0/sDzH0u6FaneA9Vf26rY3V0SohtJOnea3wd1BRR0KgR1cjIom4MLYCmReVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pigmoral.tech;
	spf=pass smtp.mailfrom=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=dSAWWodR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3833D606A31F;
	Thu, 31 Dec 2026 07:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3833D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=dSAWWodR
ARC-Seal: i=1; a=rsa-sha256; t=1798703507; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GY9E6fkv0oMHAkUgGAEaYR/TFpz0imSS9s37pYsfBwh+uGgJ1Vo0+NE8DSB+XJjM0wcRHoEjSqeYRXdXnZI6FjorBpoMMI45OqhTY+tIDeNSLAA95HgCFQ1RIvsztUaRz0tVO/90VfnxQ2Ky/NeqXp1BzeOHdxnLkoxQF/Ow4G0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798703507; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ftK6R9ItPN8Fcf+n1RzcdryyfSKNkbOCdlA6br6P6/Y=; 
	b=MXXhN9+1FQ/HNkXz32HYf4O2i8l05pvfaOW1yn1VpWFjNsDSFDym18f3hXlzu+pfVhyn+r1S9sOAN+KD3l2l2Y1jKstujEGwd+yKSHPZMA9oUdZgdAW8Xku+MxvVVGhyQe/JzIr0s6aAlxasBFibifmMpRbYheQokQ7a5IK6Y+Q=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=dSAWWodRF3uWwOTQTXK1CiqAG1Ni2A9fGK8d9z+dP66+KNa91lYZQoXNTESCxA/Oraac5Uy5m6UGLnqKG4VSRCU/FOt+kwguAeITGpcMn1yPcqmrttA5Er5jj+/uQm0mNd4fmV0w5o9dvzcB7w/aVZ1/QbhqnPDJ1mjwW5YRS3c=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=ftK6R9ItPN8Fcf+n1RzcdryyfSKNkbOCdlA6br6P6/Y=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798703503931275.16401341409755;
	Wed, 30 Dec 2026 23:51:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 15:51:32 +0800
Message-Id: <DNYR693RYDJX.D2SM7SYKWM8U@pigmoral.tech>
To: "Iker Pedrosa" <ipedrosa@redhat.com>, "Vinod Koul" <vkoul@kernel.org>,
 "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan Sadhasivam"
 <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan"
 <dlan@kernel.org>, "Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>
Cc: "Inochi Amaoto" <inochiama@gmail.com>, "Junzhong Pan"
 <junzhong.pan@spacemit.com>, "Chunyan Zhang"
 <chunyan.zhang@linux.spacemit.com>, <linux-phy@lists.infradead.org>,
 <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>, "linux-riscv"
 <linux-riscv-bounces@lists.infradead.org>
Subject: Re: [PATCH 5/5] riscv: dts: spacemit: k3-pico-itx: enable USB-C
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
X-Mailer: aerc 0.22.1
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
In-Reply-To: <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
X-ZohoMailClient: External

Hi Iker,

Thanks for your work.

On Mon Dec 28, 2026 at 10:23 PM CST, Iker Pedrosa wrote:
> Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
> controller drives the orientation mux autonomously through its DIR pin
> on GPIO86, so no orientation graph is needed. Until the CC controller
> gets a driver the port is limited to peripheral mode at high speed.
>
> Mux GPIO86 to its usb30 drd dir function. The group sets no
> drive-strength on purpose: the pad is an input, and setting
> drive-strength makes the pinctrl driver rewrite the bank-wide IO power
> domain register (pins 76-98), which the pcie0 perst and clkreq pads in
> the same bank require at 1.8 V.
>
> Tested on the board: the port enumerates on a host PC as a high-speed
> mass storage gadget (0525:a4a5).
>
> Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> ---
>  arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
>  arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
>  2 files changed, 32 insertions(+)
>
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/bo=
ot/dts/spacemit/k3-pico-itx.dts
> index 18d299b0f7fb..3a072090ae88 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> +++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> @@ -375,6 +375,25 @@ &usb2_phy {
>  	status =3D "okay";
>  };
> =20
> +&usb3a {
> +	phys =3D <&usb3a_u2phy>, <&usb3a_u3phy>;
> +	phy-names =3D "usb2-phy", "usb3-phy";
> +	maximum-speed =3D "high-speed";

I tested your series with the above line removed, and the port works at
SuperSpeed:

/:  Bus 008.Port 001: Dev 001, Class=3Droot_hub, Driver=3Dxhci_hcd/1p, 1000=
0M
    |__ Port 001: Dev 004, If 0, Class=3DVendor Specific Class, Driver=3Dus=
bfs, 5000M

I also observed a transfer rate of around 140 MiB/s using adb pull.

Do we really need the maximum-speed restriction here?

Best regards,
Junhui Liu

> +	dr_mode =3D "peripheral";
> +	status =3D "okay";
> +};
> +
> +&usb3a_u2phy {
> +	status =3D "okay";
> +};
> +
> +&usb3a_u3phy {
> +	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&usb30_drd_dir_0_cfg>;
> +	status =3D "okay";
> +};
> +
>  &usb3b {
>  	phys =3D <&usb3b_u2phy>;
>  	phy-names =3D "usb2-phy";
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/bo=
ot/dts/spacemit/k3-pinctrl.dtsi
> index 94b9d6698265..81dd3702bed1 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> @@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
>  			power-source =3D <1800>;
>  		};
>  	};
> +
> +	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
> +		usb30-drd-dir-0-pins {
> +			/*
> +			 * Input pad: no drive-strength on purpose, setting
> +			 * it would rewrite the bank-wide IO power domain
> +			 * (pins 76-98) that pcie0 keeps at 1.8 V.
> +			 */
> +			pinmux =3D <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
> +
> +			bias-pull-down;
> +		};
> +	};
>  };

