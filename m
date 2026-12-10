Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863146;
	b=C6yCImX4LTAsJpvr98aTOjW7kH6wpyLbrwStVRFqVRfINtTTLVFy7sEWkkPRReA+iCj7
	 SYfBlji2LNYvQ+XVhZ8muWwLkEmOUjuxp9sq7tAyrm3oLPILAS6VaNoX8t7doTQG2jzEl
	 3JE31B23lZIBkeNodUF4SxJqAaQWaKWLN9kCWNjeEhVNkfNzOc2dLgEC2WOa2gSXnPxFq
	 BojNWKSzw+40GAE2uB+HIYC/I1tsBJsRMX+R9QEIYDQk/b0uQcTXk2ZIBBOJRA6SSwp/r
	 ixtp7YUcIkjbw8oAAksKOUcfUhh3ajWCLO2cJPiD2eRXt9bv/e8jqfyF/NjFJRRtVsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863146;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=QycNNjeADzeAQctU6VxP3RsOpDwQGxX4drR/Qb4fUzE=;
	b=3XUKfVfK/99ZG3m5MpfTgbsXdtpUP+RHF9xr3HLv/0AsUMl+yj4kR8LpHSVnHUXiUolG
	 YeHjJaI4swV0lBr+VX7ftFq0az32H1IR7mjmT1gXxykZKJAeWZNvPE7EbeRPUK7hqmgL4
	 Vn3GgRTE/2oQ29H1eweBqZUG8XsU10yIVoH47Hw1XoLa34br6GKoQBY5R2ahcTTqpcJWK
	 rgo8oxOWr9T5AndwJPiDiyStyI9FiRbW96kqWEtUJHrVhwkVrSKUYvN4FPjrvic9FSLvh
	 KtCg+P9l8cYfu8YfZgY7z46L3mv4U0XP1iCSdlE5VnSskCegEn0KRA1s10ocdt0g7Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=euGBOoyB;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E27606A31A;
	Thu, 10 Dec 2026 00:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=euGBOoyB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796863143;
	bh=QycNNjeADzeAQctU6VxP3RsOpDwQGxX4drR/Qb4fUzE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=euGBOoyBTKKKoR0OWaTPdHRCj5Dj5nURM9DHkEgLPgj3zC10EXXqYBfomzXye37N6
	 Ca11NKmnPSPiGMKfPiEM/QxByitbGpj5uOvqdcLewLVugOZk5zHIhAh8dV8sZj2Tvx
	 GhpXL81HQx0kp3xUZIzCXeja+ouj0bxiTL8DZDUqGexmPE8Uq65UG6Pwo3JEVgyTOT
	 h5Fd4y6o+pAxAsCsd+tYtUMZ49BR2JTqdI9jqGBhjHq+BiiAXBd/97dOEkHxD3ncrV
	 xmcs18i1QKdgoB1MMK1j3PcWsckeZ0F9aimoILLe9xlLkzlep/F57LL2iFspt3bc/z
	 DNPNiAwo/QpHg==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 6760D6017F;
	Thu, 10 Dec 2026 08:39:03 +0800 (AWST)
Message-ID: <b8bce7818a7e3fcdefb6eeb7045b4b256324dab8.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2] ARM: dts: aspeed: sanmiguel: Disable HSC nodes
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Potin Lai <potin.lai.pt@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Patrick Williams <patrick@stwcx.xyz>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, Cosmo Chou
	 <cosmo.chou@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>, Mik Lin
	 <Mik.Lin@quantatw.com>, Potin Lai <potin.lai@quantatw.com>
Date: Thu, 10 Dec 2026 11:09:03 +1030
In-Reply-To: <20260731-upstream-sanmiguel-remove-hsc-nodes-v2-1-6a954ea49ba8@gmail.com>
References: 
	<20260731-upstream-sanmiguel-remove-hsc-nodes-v2-1-6a954ea49ba8@gmail.com>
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

On Fri, 2026-07-31 at 21:33 +0800, Potin Lai wrote:
> Disable Hot-Swap Controller (HSC) power monitor nodes in the DTS.
>=20
> Due to design requirements, the HSC driver probing is moved to userspace.
> Disabling these nodes in the device tree prevents kernel-level automatic
> driver probing and allows userspace to handle HSC device instantiation.

Alright, but please see my request on v1 too.

Andrew

>=20
> Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
> ---
> Changes in v2:
> - Set the HSC nodes status disabled instead of removing.
> - Link to v1: https://patch.msgid.link/20260730-upstream-sanmiguel-remove=
-hsc-nodes-v1-1-f0308eb8a00c@gmail.com
>=20
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Joel Stanley <joel@jms.id.au>
> To: Andrew Jeffery <andrew@codeconstruct.com.au>
> Cc: devicetree@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-aspeed@lists.ozlabs.org
> Cc: linux-kernel@vger.kernel.org
> ---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts | 8 ++++=
++++
> =C2=A01 file changed, 8 insertions(+)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts b=
/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> index 3cc6e772cc8c..b4463533d2d2 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> @@ -445,45 +445,53 @@ &i2c9 {
> =C2=A0	pdb_mps_hsc1: power-monitor@10 {
> =C2=A0		compatible =3D "mps,mp5926";
> =C2=A0		reg =3D <0x10>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_ti_hsc1: power-monitor@11 {
> =C2=A0		compatible =3D "ti,lm5066i";
> =C2=A0		reg =3D <0x11>;
> =C2=A0		shunt-resistor-micro-ohms =3D <1000>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_mps_hsc2: power-monitor@12 {
> =C2=A0		compatible =3D "mps,mp5926";
> =C2=A0		reg =3D <0x12>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_ti_hsc2: power-monitor@13 {
> =C2=A0		compatible =3D "ti,lm5066i";
> =C2=A0		reg =3D <0x13>;
> =C2=A0		shunt-resistor-micro-ohms =3D <321>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_mps_hsc3: power-monitor@14 {
> =C2=A0		compatible =3D "mps,mp5926";
> =C2=A0		reg =3D <0x14>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_ti_hsc3: power-monitor@15 {
> =C2=A0		compatible =3D "ti,lm5066i";
> =C2=A0		reg =3D <0x15>;
> =C2=A0		shunt-resistor-micro-ohms =3D <321>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_mps_hsc4: power-monitor@16 {
> =C2=A0		compatible =3D "mps,mp5926";
> =C2=A0		reg =3D <0x16>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_ti_hsc4: power-monitor@17 {
> =C2=A0		compatible =3D "ti,lm5066i";
> =C2=A0		reg =3D <0x17>;
> =C2=A0		shunt-resistor-micro-ohms =3D <500>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_ioexp_20: gpio@20 {
>=20
> ---
> base-commit: c2b9fc3f7091157518a3ac2282a0a8bc797c227a
> change-id: 20260730-upstream-sanmiguel-remove-hsc-nodes-b99c93ec0d9b
>=20
> Best regards,
> --=C2=A0=20
> Potin Lai <potin.lai.pt@gmail.com>
