Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711661;
	b=QkigN3xUY8wjCoDXKdG9o8HbpTtPQYchkA6LNpcDft9rK3aEL1Kbgnj4anqaeh00E3Cc
	 4ubhMT4Lc5XhIrUinM6EdjQwAoKDudiZ9r6cp5HtIbu9jyMImqrnc2UQSIa57xrTMb3Gt
	 WFkG57OLCp/wWbhGz1hfGHSlupybQL/es6Rrk3gNUH8U7yXmSB9sxrUOuJoXJececgxHo
	 SvJA4vJaUJM8soqyzwyBz8TF14r+NoQYdp55Dv+SD9PcV0Lu4zL2trJQgqAA1g7RzRqvH
	 Hx+BVhy90hai0gbe416DiwSx1PxnsmHqoPZwS8TCi+EMz58GxP7VUbm2pZnjRELWhUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711661;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=v5riitbomrNesP2/6wuaZDsGShryCfN0vCOsa23Iahg=;
	b=ilKKKNYRZr+orbq9pyhP0dgyhdqU2YaLap3hMjV4+/a7OpPOz6Av8ebk/TAjlaexyG8P
	 iN66cy9XtZT5ODjOizGZluBnPQixdra1rw4vr0OoMd3npCgW1UqPgHoYnY0+kEfa1aG6S
	 lxYc01L9jVT+iEGFm4F24Ufs3sVrHdyShdByH7LpSs4e223wyHvw75J6wukRcu9bRW3+P
	 2qBNTjqbN7wOEkSUZD2KyoHFU0x1ERCMgpAn8BmBab5B8o02AMDd5pPMRhWDK9uDPhECy
	 O3tHI475Ub5ukf3+7LONQROtzgBuD8bjYnd+dKEdpAdBXEQZYNNdBdVmWa9vFJTkSiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CG0++QMl;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77684606A31D;
	Tue,  8 Dec 2026 06:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77684606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CG0++QMl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796711658;
	bh=v5riitbomrNesP2/6wuaZDsGShryCfN0vCOsa23Iahg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CG0++QMlBxAH6j8P3/KiHgJXw7Xc+43mpDIZfBFumZDna1TXX4THhfEpV6ZXbj1CD
	 je90UWDH2qRvEEzv9k6aVCRKJUkFVQizVo8sVC+eul5mJjFeW/ys4Sm/SJJAhboDAS
	 0vmOZAMnAq85SwstPJvImqIGvnwnLg/5o6T4U7Qzmz1g9J943mTu1819nwEdOmFj+z
	 YftvIjGQ8hnAb0eIQ1te/ChJMOIWgfn10LisDM7sbJMBcJHAUgDnKgT04cLh0GCzPQ
	 VemYBPUSFCDvHyFV7xge4g2K39cO4+SsDdYhDyI7ZSK+/0mNpA8uYPSyZDiDgyEWXQ
	 Za91Pv7HJj+EA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 7E2F0601B3;
	Tue,  8 Dec 2026 14:34:17 +0800 (AWST)
Message-ID: <4bfc55e55aaa4bfc231cd544e85f49ed2f11a58d.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 13/16] ARM: dts: aspeed: anacapa: Remove LTC4287
 power monitors
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com, Carl Lee <carl.lee@amd.com>
Date: Tue, 08 Dec 2026 17:04:16 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-13-26ee3cf9d9d0@gmail.com>
References: 
	<20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-13-26ee3cf9d9d0@gmail.com>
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
> From: Carl Lee <carl.lee@amd.com>
>=20
> The LTC4287 power-monitor nodes in the Anacapa DTS overlap I2C
> addresses used by other devices on the same buses.

This needs elaboration. Why were they added to the devicetree then? Is
this another problem of variation between hardware revisions?=20

Andrew

>=20
> Keeping these nodes may cause incorrect probing/binding attempts.
> Remove them to avoid address conflicts.
>=20
> Signed-off-by: Carl Lee <carl.lee@amd.com>
> ---
> =C2=A0.../aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi=C2=A0=C2=A0 | 42 -=
-----------
> ----------
> =C2=A01 file changed, 42 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt2.dtsi b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt2.dtsi
> index f546a7b5786a..5c0d874fa24a 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> @@ -83,30 +83,6 @@ gpio@24 {
> =C2=A0					"RPDB_FAN7_PRSNT_N_R",
> "RPDB_FAN8_PRSNT_N_R",
> =C2=A0					"", "";
> =C2=A0			};
> -
> -			power-monitor@42 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x42>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@43 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x43>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@44 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x44>;
> -				shunt-resistor-micro-ohms =3D <250>;
> -			};
> -
> -			power-monitor@45 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x45>;
> -				shunt-resistor-micro-ohms =3D <250>;
> -			};
> =C2=A0		};
> =C2=A0
> =C2=A0		i2c@1 {
> @@ -177,24 +153,6 @@ gpio@24 {
> =C2=A0					"","",
> =C2=A0					"","";
> =C2=A0			};
> -
> -			power-monitor@40 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x40>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@41 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x41>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@45 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x45>;
> -				shunt-resistor-micro-ohms =3D <250>;
> -			};
> =C2=A0		};
> =C2=A0	};
> =C2=A0};
