Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711974;
	b=WzhIvr2CVqdCA4nZ1QidB0YoURc2tInhcxBf6cC4tb2/MjmDiBNTwAHEfDOdQr5zfzi8
	 esdCLKrPdXGJMbcz+bWvNCPLryiVofxSPZWjYWQkiI2edLdZMjvmEMsbnblfljW0vY0/3
	 rlpfoEYY+AyTmtV9/+IUwY0+iI4EgOLWGoWyTSDOP3QMu9ZNr0VWaqA7K8GzFA/ih8SZc
	 TgAqk5VytTVxlLxavecYWY4ZWKUllUEd/ab43L+hAZNErgxNNmOTkc/dC46pDJ2+wcM/P
	 zY7L3Y3/WweZdJUYJQKgp3ox7YzC8muZnzCn2tdoo5k7ZioMi1jC36Gbm1C2GlTQUHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711974;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=LlsnH8TQJLCGJCY0CflembJWqRC3AHAfXDQlNjLqIJE=;
	b=WQBNxHxX/S5+yqeHKojEVG44th6pzd8+UZ841vjJRJaqoyEf5gjTkgu08CgJd7S1B3a+
	 N1d28hdWguLcC99KN0BzdoGXx5oKZs27WCbqOaw1quFgWRI97xIPlw2Bp+lfSFsCaCU1c
	 v9b4G3nmHbiHg6rjFkxz/jJpEPpjDNiyRzHKLNoPQAFtF39GdUiAQM+OBH/MBqocm89wD
	 ZFaDxLgE//hQIQXa4ccboiTl7Ub+bgt0s+gGf+rhjWrG2McZ3/w9ghSJwWCTj7/j8s+fo
	 EYb1WlS0QxR21d5boulzrAfpYXmhcrXS4CsQ5QxckrxRJhth3qStbgFtTjsWVTpS1hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TI+7jNZD;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC5A606A31D;
	Tue,  8 Dec 2026 06:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TI+7jNZD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796711971;
	bh=LlsnH8TQJLCGJCY0CflembJWqRC3AHAfXDQlNjLqIJE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TI+7jNZDbLOCp5SNSOJsAhYgCnRQp5yBqV02SnZkI8VUuqEv7j1ad1B/d9JjvVGXK
	 iR8vCPMBxrWBzVls4qu/d9LtitjgKCbhn21/YHIKxDoJZtqTJiGPY48qKhkq9aqfjR
	 I57w0Lr529bQ28/9Ql3+RW2dqW6RYrC815COBjGQ7HiHocz4LPHYrclqE3o5/29iCA
	 GeQoDPFrzVU9zEzsOZhNDOM4Rvhfy8zn1wsv7ba/+m2k0Z2rrjs32TIQcBZYN0ItSP
	 NWEv57nlWwb16jLIc/sYddlVkeHJplX8fAXNKT5bVKySGls3dYcr+dNoEUqTJb53n4
	 9QCDErTdvsF7g==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 43D0B601B3;
	Tue,  8 Dec 2026 14:39:31 +0800 (AWST)
Message-ID: <5b169db1022efa4e93f9f299b2ec6e85ed853ccb.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 16/16] ARM: dts: aspeed: anacapa: Rename
 FM_CPU0_PWRGD to host0-ready
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com
Date: Tue, 08 Dec 2026 17:09:30 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-16-26ee3cf9d9d0@gmail.com>
References: 
	<20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-16-26ee3cf9d9d0@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-10-29 at 21:38 +0800, Colin Huang wrote:
> phosphor-state-manager uses the "host0-ready" GPIO line to determine
> whether the host is running. The current "FM_CPU0_PWRGD" line name is
> not recognized for this purpose.
>=20
> Rename the GPIO line to "host0-ready" so that phosphor-state-manager
> can correctly determine the host state.

Why must this be solved in the devicetree? Can software not do a
mapping between the platform line name and the properties it provides?

Andrew

>=20
> Signed-off-by: Colin Huang <u8813345@gmail.com>
> ---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi=C2=A0=
 | 2 +-
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi | 2 =
+-
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi | 2 =
+-
> =C2=A03 files changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dts=
i b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> index 698308049c38..3685d47fb6f0 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> @@ -250,7 +250,7 @@ &sgpiom0 {
> =C2=A0	/* P0-P7 line 240-255 */
> =C2=A0	"CPU0_SLP_S5_N_R", "NFC_VEN",
> =C2=A0	"CPU0_SLP_S3_N_R", "",
> -	"FM_CPU0_PWRGD", "",
> +	"host0-ready", "",
> =C2=A0	"PWRGD_RMC", "",
> =C2=A0	"FM_RST_CPU0_RESET_N", "RBB_CPLD_RISCV_RST",
> =C2=A0	"FM_PWRGD_CPU0_PWROK", "LBB_CPLD_RISCV_RST",
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dt=
si b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> index 7745802d3640..6a526a7de2a3 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> @@ -1084,7 +1084,7 @@ &sgpiom0 {
> =C2=A0	/* P0-P7 line 240-255 */
> =C2=A0	"CPU0_SLP_S5_N_R", "NFC_VEN",
> =C2=A0	"CPU0_SLP_S3_N_R", "",
> -	"FM_CPU0_PWRGD", "",
> +	"host0-ready", "",
> =C2=A0	"PWRGD_RMC", "",
> =C2=A0	"FM_RST_CPU0_RESET_N", "",
> =C2=A0	"FM_PWRGD_CPU0_PWROK", "",
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dt=
si b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> index 766aa26b6cea..f14985883291 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> @@ -458,7 +458,7 @@ &sgpiom0 {
> =C2=A0	/* P0-P7 line 240-255 */
> =C2=A0	"CPU0_SLP_S5_N_R", "NFC_VEN",
> =C2=A0	"CPU0_SLP_S3_N_R", "",
> -	"FM_CPU0_PWRGD", "",
> +	"host0-ready", "",
> =C2=A0	"PWRGD_RMC", "",
> =C2=A0	"FM_RST_CPU0_RESET_N", "RBB_CPLD_RISCV_RST",
> =C2=A0	"FM_PWRGD_CPU0_PWROK", "LBB_CPLD_RISCV_RST",
