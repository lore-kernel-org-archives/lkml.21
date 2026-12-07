Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625487;
	b=zIUyfAFoLBYp1NCjo/tcDxKf3jhmZoX/rycwT5U5eFUUHwuB3cHtltUu8N7yyPPcDfkc
	 OZP1DXE1meQVWZmfnxHRKDOQk/4zEBAOWDXjU9sYHjl4vf2NB3KMQEBqWvLr5H4Kj8S5V
	 9Qoxjp1h6jMzG61lpuA0dcWuubgKvpHmN078S/zfGAgd1gZxpf2T5De7OUZIVCQy57zak
	 AoeNK8LkesDCd6sKDDDP5hCIrqY3esNEyH5f6b0sz8CkC9WK7N8LMYsR55TbgMPIcqC+q
	 3zq6yojLgsz4Ww87NiTr14VLO3jnwQHU/jg9SNix7fMXmuqIyITP5I1iPAEnKz35V/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625487;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=qfJwCxbllJm3a9a4CoznBP2yzvjcX3ZhwMg5dZzDdoU=;
	b=fv2bqdQ2cEfZecv/axIxbaw0WbxrNaW58GE2yKLA+S0WYGsjhs21hLDWXWRnGUWJ+AFq
	 NnpAhL+qBfNe1l6H4A8xi5XT3a/2RUXWOF8sRiVCq77siSUB7ZOeZEZla1u2KtEFnGq21
	 zjKOpuhQOBUu/VNUdoryECyZiVnCiQgMbwtcgq102BxpeH1k6ekEXFQ7mklLYFP3BIdnF
	 n0dkldCDQ8NKAGiMU+tIblLztSD6jX0Ce3ZjpI61imGIizqYnVjBaIpFHmq6MdrJpptkl
	 bjhJDmncLn8abbPv6pp5WrmYZaAElIP2yAIY7BmSy05F2iXLVpFZ79PdpWN8yMdGCSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ui6C97Dx;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62F6606A31F;
	Mon,  7 Dec 2026 06:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ui6C97Dx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796625484;
	bh=qfJwCxbllJm3a9a4CoznBP2yzvjcX3ZhwMg5dZzDdoU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ui6C97DxciT77AG/bj9wkC7NStttxM8SGpo2lJwDh29GWUwoYCegD7jaFS8IuX95P
	 Khtmrp84gFf1B57+qUNmqwN9X7Irkga/1pmMNRllDBnQIm7TaK/hgaUIQ36WURBVsf
	 enShl85PLuP4wqF6jUXnUQQxpzVgN7U29PYS5SgfZ3oQykoykSz8z9/gy+Gw7HSbNx
	 uCztBHVs/ht1z/USZjrfXfDra/zgdRL9FDTPs2BxSS+9duSo0D2eeZN2CZUia6Scu8
	 M5z0h/IHb181e7qhGkysudk9rthS3AjFO1kXzELqMRcx6ARZ3RiYDt1HNVBZIN0qlU
	 gmOgQWJJK+U0A==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 5ED8C60349;
	Mon,  7 Dec 2026 14:38:04 +0800 (AWST)
Message-ID: <06aea385832944faf0966e5f1c57185d0f46bb5e.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2 1/5] ARM: dts: aspeed: ventura2: Add LTC2305 ADCs
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Kyle Hsieh <kylehsieh1995@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 17:08:04 +1030
In-Reply-To: <20261111-ventura2-dts-update-v2-1-bce5b5dafc1f@gmail.com>
References: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
	 <20261111-ventura2-dts-update-v2-1-bce5b5dafc1f@gmail.com>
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

Hi Kyle,

On Wed, 2026-11-11 at 14:14 +0800, Kyle Hsieh wrote:
> Ventura2 has three LTC2305 2-channel 12-bit ADCs: one behind channel 2
> of the PCA9548 mux on I2C bus 0, and two on I2C bus 3 at addresses
> 0x08 and 0x09.=C2=A0
>=20

In the future we could do without this detail, as that's what's
described by the devicetree now.

> The bus 3 ADCs read the valve voltages.

This helps explain the motivation for the patch. Thanks.

>=20
> Describe the ADCs and expose the bus 3 channels through iio-hwmon so
> the voltages are reported as hwmon sensors.

That's a Linux-specific detail. Please keep descriptions to the
hardware.

I will remove this when applying it.

Andrew

>=20
> The ADCs use their internal 4.096V reference, so no vref-supply is
> described.
>=20
> Signed-off-by: Kyle Hsieh <kylehsieh1995@gmail.com>
> ---
> =C2=A0.../dts/aspeed/aspeed-bmc-facebook-ventura2.dts=C2=A0=C2=A0=C2=A0=
=C2=A0 | 21 ++++++++++++++++++++-
> =C2=A01 file changed, 20 insertions(+), 1 deletion(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts b/=
arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> index f3dbdece3076..50e652cc37a1 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> @@ -190,7 +190,8 @@ iio-hwmon {
> =C2=A0		io-channels =3D
> =C2=A0			<&adc0 0>, <&adc0 1>, <&adc0 2>, <&adc0 3>,
> =C2=A0			<&adc0 4>, <&adc0 5>, <&adc0 6>, <&adc0 7>,
> -			<&adc1 2>;
> +			<&adc1 2>,
> +			<&adc_op_fb1 0>, <&adc_op_fb1 1>, <&adc_op_fb2 0>;
> =C2=A0	};
> =C2=A0
> =C2=A0	leds {
> @@ -392,6 +393,12 @@ i2c0mux0ch2: i2c@2 {
> =C2=A0			reg =3D <2>;
> =C2=A0			#address-cells =3D <1>;
> =C2=A0			#size-cells =3D <0>;
> +
> +			adc@8 {
> +				compatible =3D "lltc,ltc2305";
> +				reg =3D <0x08>;
> +				#io-channel-cells =3D <1>;
> +			};
> =C2=A0		};
> =C2=A0
> =C2=A0		i2c0mux0ch3: i2c@3 {
> @@ -583,6 +590,18 @@ &i2c3 {
> =C2=A0
> =C2=A0	status =3D "okay";
> =C2=A0
> +	adc_op_fb1: adc@8 {
> +		compatible =3D "lltc,ltc2305";
> +		reg =3D <0x08>;
> +		#io-channel-cells =3D <1>;
> +	};
> +
> +	adc_op_fb2: adc@9 {
> +		compatible =3D "lltc,ltc2305";
> +		reg =3D <0x09>;
> +		#io-channel-cells =3D <1>;
> +	};
> +
> =C2=A0	dac@c {
> =C2=A0		compatible =3D "adi,ad5612";
> =C2=A0		reg =3D <0x0c>;
