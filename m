Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863065;
	b=rgozfnwlVJHKGoE1kjnZ+4UVfBsdhPdNwsNWfq56BRPl3GJQap5GOv1T1yMOoEjoCg0L
	 tOhd/DPff2qJ+UzFCJ69+idDSFVaaxlOmTh/cJm/OarkmlaDJh/j182uvQOuTBgx0rFO3
	 CfVzIhbOdYzbnMQBgzAQuNPGM8r+IpPjCtZtZgCApbV3ub9vZcfbtre9LyN22KdeaBoT0
	 7Nzp6qAgUJIJF+n7/jtEiSCFKq5cMCD3x7MYwZBZlSIYHa9OyBpvlwa9RUgYiM8lleQ5j
	 rgemRrRWri6uAgIJyb0f/8hzSyTuVwNQNY71iOj2ZbjSViN69VE+hxIuAOVYxAQnXYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863065;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=JLsW0n3A0EKEFS8FCTMpeYrEn06a7kbAK0P6mF/SFjk=;
	b=qBpm5GVEIwhJj4KxLi0Kuo2xl4m0ZPaUK65EsD4iDtUXr5Eixa9y4PVIUpSB9QCU0Zi8
	 nhbd6B+SzNWqsGxl7/D/BdqjjdHy/9BGCtXGwH/3qms9x56ZgBCCzHC5Yo0feX+7xqyW5
	 tNILo3LGmGitO1dNrO1EdexVoWC7cxxkaiFY8JQ8eADjV3aRh9TUeZoXwwWmrLxvcFZ7Y
	 3Uo2/fKdeOfoMTsa/0P1D7BN3UKQjGodqevjonz6mGpLr0DUw181gRzC04XFya35TIhwO
	 W2WO7fLCHlSq7b486pEmCktjuo7CePQAzNNYGXQGNiO2HPeciUs4jyU6dFFKS4GOt9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GpKdQz4E;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2311F606A31A;
	Thu, 10 Dec 2026 00:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2311F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GpKdQz4E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796863062;
	bh=JLsW0n3A0EKEFS8FCTMpeYrEn06a7kbAK0P6mF/SFjk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GpKdQz4EB9zKtn9WWgakPacdHOwIbOgoGlg5okfdKkzCkrjoKcTbBVaqPvH0kIaKB
	 zUtH7OqiE/Yvhqdtw+fCJ2gwc7w0Mu97guiKP/Za4vHk5oVflBpzR0YDz6VzYv7+NY
	 x3gWSwYVti/LMYJS63ZOiRq4xrxqJEe9xYKsEIqNgA1EmNw3u08FN/Dh7GjzrNGW+k
	 zRfG176JL9+SKpO4NuPdDhaHmpLRTM2CzISJoG+8QPmWz7mWLZK6WodnpDKi2U1TF3
	 VhTkg36a35vbsY/gLrETkTkBOurJ/o0jBIGCkWz1jYM0hn6zw0aClAFtEmZnKvyhk9
	 yv05mtaJvfyIQ==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 70CF56017F;
	Thu, 10 Dec 2026 08:37:41 +0800 (AWST)
Message-ID: <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
Subject: Re: [PATCH] ARM: dts: aspeed: sanmiguel: Remove HSC nodes
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Potin Lai <potin.lai.pt@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Patrick Williams <patrick@stwcx.xyz>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, Cosmo Chou
	 <cosmo.chou@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>, Mik Lin
	 <Mik.Lin@quantatw.com>, Potin Lai <potin.lai@quantatw.com>
Date: Thu, 10 Dec 2026 11:07:41 +1030
In-Reply-To: <20260730-upstream-sanmiguel-remove-hsc-nodes-v1-1-f0308eb8a00c@gmail.com>
References: 
	<20260730-upstream-sanmiguel-remove-hsc-nodes-v1-1-f0308eb8a00c@gmail.com>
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

On Thu, 2026-07-30 at 21:11 +0800, Potin Lai wrote:
> Remove Hot-Swap Controller (HSC) power monitor nodes from the DTS.
>=20
> Due to design requirements, the HSC driver probing is moved to userspace.

Can you please elaborate on these design requirements?

> Removing these nodes from the device tree prevents kernel-level automatic
> driver probing and allows userspace to handle HSC device instantiation.
>=20
> Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
> ---
> =C2=A0.../dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts=C2=A0=C2=A0 | 44 -=
---------------------
> =C2=A01 file changed, 44 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts b=
/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> index 3cc6e772cc8c..98f224d2c091 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> @@ -442,50 +442,6 @@ &i2c8 {
> =C2=A0&i2c9 {
> =C2=A0	status =3D "okay";
> =C2=A0
> -	pdb_mps_hsc1: power-monitor@10 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x10>;
> -	};
> -
> -	pdb_ti_hsc1: power-monitor@11 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x11>;
> -		shunt-resistor-micro-ohms =3D <1000>;
> -	};
> -
> -	pdb_mps_hsc2: power-monitor@12 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x12>;
> -	};
> -
> -	pdb_ti_hsc2: power-monitor@13 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x13>;
> -		shunt-resistor-micro-ohms =3D <321>;
> -	};
> -
> -	pdb_mps_hsc3: power-monitor@14 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x14>;
> -	};
> -
> -	pdb_ti_hsc3: power-monitor@15 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x15>;
> -		shunt-resistor-micro-ohms =3D <321>;
> -	};
> -
> -	pdb_mps_hsc4: power-monitor@16 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x16>;
> -	};
> -
> -	pdb_ti_hsc4: power-monitor@17 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x17>;
> -		shunt-resistor-micro-ohms =3D <500>;
> -	};
> -
> =C2=A0	pdb_ioexp_20: gpio@20 {
> =C2=A0		compatible =3D "nxp,pca9555";
> =C2=A0		reg =3D <0x20>;
>=20
> ---
> base-commit: c2b9fc3f7091157518a3ac2282a0a8bc797c227a
> change-id: 20260730-upstream-sanmiguel-remove-hsc-nodes-b99c93ec0d9b
>=20
> Best regards,
> --=C2=A0=20
> Potin Lai <potin.lai.pt@gmail.com>
