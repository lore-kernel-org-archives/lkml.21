Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711886;
	b=y7Ybwo8DZPHOrV7mrKXSOoTYi6t3v/fLwE/RnyINjqpK3LLhs+3IbQzQob2cOsoMA2i3
	 ed0sCkzVz9maM+0Ar6gICaPZtvy8BkiIy6yyKP0QISx/FpuDCD5/iqrqZmA6Bcq0DLdg0
	 3HonsTD2tW3A6JcXCiCxyH9i+3D2MY7G0hW3ttZWB2xk9VhAYeicROXqeQyGy5sDJQ9nL
	 6aOU9cAKEVsbsoL9Y0MXN6v3pWVv1AGG+4UcYil3Vacyb0K2cQ0reRRmU3nd46/H1iN/s
	 S5dsTQzJrztHf4RRcE2LkV0eX8z/LUve3WqKK32mtiiK9iXuidZLfAiyr5pe91yRkdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711886;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=vP8hd0i/YGDNj/J2S648/nhGPB04eMULWMBfw3ZQaQw=;
	b=V4MIrzzCUTDJ4sF7H70zCHDSluYOJE8BDjATViZDsr97rcVlCgc/SVNuuEgLAU6RR2mX
	 nG/K1eQFRnsEZz3srbnnjbq7RxOMz2+dpsoFPRXqNlh6q73SczRXPVgiqulvrwebX3W3L
	 +ItbUYG6EtLI9jUbJMqMQNx3AwoRbWplOedadBqJM653puhQS1hDyRN0TRrOzPexelv89
	 0sWR2sSqT1tLuXttj0uC8wZxTfnFNOMcpMaAQa/HzufH+kQHGjbu+yiui7yJRxR5WFHlQ
	 g13dCvpHhJQ8DqwmNOVCHaTECwKFPd3sSmFFNZs+F0WJsocyHfQDy50xzKoegkyCXpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=dYS+GIed;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA78606A32D;
	Tue,  8 Dec 2026 06:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA78606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=dYS+GIed
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796711883;
	bh=vP8hd0i/YGDNj/J2S648/nhGPB04eMULWMBfw3ZQaQw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dYS+GIedAzVnH7hzSfHUOznb2NEDu4RM65tRP82Oe5WLIe72bQeWXrrlCbhNCemSv
	 m6H1zKxvyAyDmvLAYPxd6VDM5NbfR/mKzicWgeE600cJHIJuRMJaTw4HRtISWpBANu
	 kun9RJvy0UzntuVrPPtDPx4lJgkqEC3Mm9MhcapzLg0qZO+mbJkR79MEi0bugTCcLX
	 kXxmKEch2sExUtgsVZCk++lFhJOsiVkN8n+SFk/fCqGSmQD2rV4hUzmmkPjlas5jhf
	 G8cguYJN/PrTU5XG+cJeU5OZ+pnLzUgbUjsK1WEU6cbeMYiL6DSrOBzV3ANHsG0OKW
	 ETJao6y+0cWAw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 17659601B3;
	Tue,  8 Dec 2026 14:38:03 +0800 (AWST)
Message-ID: <f4105f747532589cb543a34c6c7284089e745231.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 14/16] ARM: dts: aspeed: anacapa: Update EDSFF power
 status signals
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com, Rex Fu <rex.fu.amd@gmail.com>
Date: Tue, 08 Dec 2026 17:08:02 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-14-26ee3cf9d9d0@gmail.com>
References: 
	<20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-14-26ee3cf9d9d0@gmail.com>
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
> From: Rex Fu <rex.fu.amd@gmail.com>
>=20
> The CPLD definition for the EDSFF power status signals has changed
> from PG to FLT.

What do "PG" and "FLT" mean here? What consumes the line names? How
does the migration between the CPLD definitions work there?

Andrew

>  Update the corresponding SGPIO line names to match
> the CPLD definition.
>=20
> Signed-off-by: Rex Fu <rex.fu.amd@gmail.com>
> ---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi=C2=A0=
 | 10
> +++++-----
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi |=C2=
=A0 6
> +++---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi | 10
> +++++-----
> =C2=A03 files changed, 13 insertions(+), 13 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> dvt.dtsi b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> dvt.dtsi
> index 3b3967b47980..698308049c38 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> @@ -162,7 +162,7 @@ &sgpiom0 {
> =C2=A0	"L_PRSNT_EDSFF1_N", "",
> =C2=A0	"R_PRSNT_EDSFF2_N", "",
> =C2=A0	"R_PRSNT_EDSFF3_N", "",
> -	"HPM_EDSFF_PG", "",
> +	"EDSFF_BOOT_FLT", "",
> =C2=A0	"", "",
> =C2=A0	"P12V_PWR_CABLE_PRSNT_L_R", "FM_BMC_READY_PLD",
> =C2=A0	"PRSNT_NFC_BOARD_R", "",
> @@ -208,10 +208,10 @@ &sgpiom0 {
> =C2=A0	"PDB_ALERT_R_N", "",
> =C2=A0
> =C2=A0	/* L0-L7 line 176-191 */
> -	"L_EDSFF0_PG", "",
> -	"L_EDSFF1_PG", "",
> -	"R_EDSFF2_PG", "",
> -	"R_EDSFF3_PG", "",
> +	"L_EDSFF0_FLT", "",
> +	"L_EDSFF1_FLT", "",
> +	"R_EDSFF2_FLT", "",
> +	"R_EDSFF3_FLT", "",
> =C2=A0	"HPM_CPLD_HEART_BIT", "",
> =C2=A0	"RBB_CPLD_HEART_BIT", "",
> =C2=A0	"LBB_CPLD_HEART_BIT", "",
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt1.dtsi b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt1.dtsi
> index e429f7be46db..f61cf5b3718c 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> @@ -968,7 +968,7 @@ &sgpiom0 {
> =C2=A0	"L_PRSNT_EDSFF1_N", "",
> =C2=A0	"R_PRSNT_EDSFF2_N", "",
> =C2=A0	"R_PRSNT_EDSFF3_N", "",
> -	"HPM_EDSFF_PG", "",
> +	"EDSFF_BOOT_FLT", "",
> =C2=A0	"PWRGD_CHEH_CPU0_FPGA", "",
> =C2=A0	"PWRGD_CHAD_CPU0_FPGA", "FM_BMC_READY_PLD",
> =C2=A0	"", "",
> @@ -1013,8 +1013,8 @@ &sgpiom0 {
> =C2=A0	"PDB_ALERT_R_N", "",
> =C2=A0
> =C2=A0	/* L0-L7 line 176-191 */
> -	"L_EDSFF0_PG", "", "L_EDSFF1_PG", "",
> -	"R_EDSFF2_PG", "", "R_EDSFF3_PG", "",
> +	"L_EDSFF0_FLT", "", "L_EDSFF1_FLT", "",
> +	"R_EDSFF2_FLT", "", "R_EDSFF3_FLT", "",
> =C2=A0	"CPU0_CORETYPE0", "", "CPU0_CORETYPE1", "",
> =C2=A0	"CPU0_CORETYPE2", "", "FM_BIOS_POST_CMPLT_R_N", "",
> =C2=A0
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt2.dtsi b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt2.dtsi
> index 5c0d874fa24a..766aa26b6cea 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> @@ -370,7 +370,7 @@ &sgpiom0 {
> =C2=A0	"L_PRSNT_EDSFF1_N", "",
> =C2=A0	"R_PRSNT_EDSFF2_N", "",
> =C2=A0	"R_PRSNT_EDSFF3_N", "",
> -	"HPM_EDSFF_PG", "",
> +	"EDSFF_BOOT_FLT", "",
> =C2=A0	"", "",
> =C2=A0	"", "FM_BMC_READY_PLD",
> =C2=A0	"PRSNT_NFC_BOARD_R", "",
> @@ -416,10 +416,10 @@ &sgpiom0 {
> =C2=A0	"PDB_ALERT_R_N", "",
> =C2=A0
> =C2=A0	/* L0-L7 line 176-191 */
> -	"L_EDSFF0_PG", "",
> -	"L_EDSFF1_PG", "",
> -	"R_EDSFF2_PG", "",
> -	"R_EDSFF3_PG", "",
> +	"L_EDSFF0_FLT", "",
> +	"L_EDSFF1_FLT", "",
> +	"R_EDSFF2_FLT", "",
> +	"R_EDSFF3_FLT", "",
> =C2=A0	"HPM_CPLD_HEART_BIT", "",
> =C2=A0	"RBB_CPLD_HEART_BIT", "",
> =C2=A0	"LBB_CPLD_HEART_BIT", "",
