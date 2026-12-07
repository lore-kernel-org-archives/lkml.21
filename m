Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614673;
	b=tqR1zRuQJzGVmI4pXPNyqD/s7ZubbKttB61TjE9d/nQhBzKy9nJUEH0OFX58HGD3DLhq
	 UxmPv9yu8sQ2s7Md2MBmaxN6oNgTvAOt5LHJW3lHoVJ/ddRrIqwnnhczQnNzCuIjpuQ0H
	 AEy0Deeni3jaWjhxalebEu4d7kx7pCnFHfx9UOz/Vhd82gEF4pD1HFzwZcmGi026Gtz03
	 3Z97rpcqHAe58jD01/RNfTUqdwiJ/DuJGCUyOieLErkMwQjl2a+zAxHsRiQvG7jpXuKZn
	 Hyj72knhABRfhh1THwAEzOIh9X3p74btvNp7Jb42K8RWvLMATtAMLwNj3BnCdWBzqkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614673;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=/1vThSOx4XLVrcC/4wu8y2K0OZKAC5918Fc2SLC/Lf4=;
	b=3CQC3NCAotiTMQR4M8pELH+m8gcVu0Y1POXMzij7+gtltd75d4QfR1snbwPLUMtUf85a
	 4LsdNL7FgqspdaaYT7uSjKXbvShdXr6L3ICcSvTcuUfGmIMWLINmvZwPhzyUUZoROYCzb
	 vp1bJZIudSpcQIP1XoOnvNIYTkRyXTmXEUJbB9PBAvwi0Ee55JmEeZLKCqnIsG5WTTqbE
	 wa/N4zyeN5w9fk4juWLI34j4zlGw/T7RAwo9giHcpdItOCRsD8fJpTgJtozLUEPIxQ+Lz
	 55XJ4ERrIOcqSrFV4bLhsDyf2MyEt9kvBJxQyzGSeXuBbXK3lBkHFptlLFXB4KntpvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T3jtdmAN;
	arc=none smtp.remote-ip=95.215.58.89
Received: from mta1.migadu.com (out-89.mta1.migadu.com [95.215.58.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76B4606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T3jtdmAN
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jyrOPPFKqgdisOESOzBX5+EAJzh/6abyITbkjzlexOQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796614670; v=1; x=1797219470;
 b=T3jtdmANcFXnXZ5wnzXAt3iuo1pk+J7/BRfmcfZVQBMRh6gKU6WodJyA1AfdduWDjeg7uuMO
 mU9iIqijh6WmHfuxa5eGgO11N+ljOZGBANRkbuYMluI3FPX55yZlCgR9CLReJDSyK8zc9X94Rye
 Wxu1/HJMNez+h37Tuu1mJ8+k=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8da7a5fa0e80088d;
	Mon, 07 Dec 2026 03:37:50 +0000
X-Mizu-Trace-ID: 8da7a5fa0e80088d
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 03:37:50 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Siratul Islam" <siratul.islam@linux.dev>
Message-ID: <4cf19b4ea8390706deeca1182f6a2f4ee5f13006@linux.dev>
TLS-Required: No
Subject: Re: [PATCH 2/2] iio: proximity: Add driver for ST STHS34PF80
To: "Jonathan Cameron" <jic23@kernel.org>
Cc: "Donggeun Yoo" <donggeunyoo.kernel@gmail.com>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "David Lechner" <dlechner@baylibre.com>,
 "=?utf-8?B?TnVub1PDoQ==?=" <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261206221257.566c5d33@jic23-hlaptop>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
 <20261203005055.26666-3-donggeunyoo.kernel@gmail.com>
 <3D4803A8-74A3-400C-BD19-5F8EC604CDE8@linux.dev>
 <20261206221257.566c5d33@jic23-hlaptop>

December 7, 2026 at 4:12 AM, "Jonathan Cameron" <jic23@kernel.org> wrote:


>=20
>=20On Mon, 7 Dec 2026 02:01:16 +0600
> Siratul Islam <siratul.islam@linux.dev> wrote:
>=20
>=20>=20
>=20> On Dec 3, 2026, at 6:50 AM, Donggeun Yoo <donggeunyoo.kernel@gmail.=
com> wrote:
> >=20=20
...
>=20>  Assisted-by: LLM
> >  Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
> >  ---=20
>=20>  ...
> >  +
> >  + ret =3D regmap_read(regmap, STHS34PF80_REG_WHO_AM_I, &whoami);
> >  + if (ret)
> >  + return dev_err_probe(dev, ret, "Failed to read WHO_AM_I\n");
> >  +
> >  + if (whoami !=3D STHS34PF80_WHO_AM_I_VAL)
> >  + dev_info(dev, "Unknown WHO_AM_I: 0x%02x\n", whoami);=20
>=20>  How about say here something more conventional like unknown "devic=
e id"=20
>=20>  instead of naming the register? Users would have to look into data=
sheets=20
>=20>  to know what's "WHO_AM_I".
> >  This is also, I think, serious enough to at least deserve a "dev_war=
n" instead of "dev_info"#
> >=20
>=20Nope. dev_info() is the most this should print. If we are hitting thi=
s we
> mostly assume that is down to a new part that is fully compatible (up
> to the WHO_AM_I) and hence using a fallback compatible in DT.
>=20
>=20The print is just there in case that isn't the case.
Ah that makes sense. Thanks for pointing it out!
>=20
>=20Thanks,
>=20
>=20Jonathan
>=20
>=20>=20
>=20> +=20
>=20>  ...
> >  +
> >  +MODULE_AUTHOR("Donggeun Yoo <donggeunyoo.kernel@gmail.com>");
> >  +MODULE_DESCRIPTION("STMicroelectronics STHS34PF80 presence and moti=
on sensor driver");
> >  +MODULE_LICENSE("GPL");
> >  --=20
> >  2.53.0
> >=20=20
>=20>=20=20
>=20>  Best regards,
> >  Sirat
> >
>
Best regards,
Sirat
