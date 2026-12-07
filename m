Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625596;
	b=EY80ccNo/g9ou7T6K8u21JjpOXObuNQ2Yu+BGBdHHxdW0UFJSl+SUIkKdNDNx/+R7zem
	 FGwR3pXIu28leNQ3cbclJ0g6CcA8ZT+9QDy2+FFUrrL1eTrhGY8tCY/PTQvvuGda1hoNT
	 fBvcj1nM4N2Jssl/VTii+XRHZNd05rBwE+Hk6NtRA47MI5pDM7TAU4JsT3lvxbitdtcow
	 dMgHK/qJDp4lW8lS3JGSiU1CtmQkQMvHebD/rojZc2uwsQUgZ1pew9qEEhmchw79K6usA
	 p51ltFdj1TvbCHHosCnAtxrGtVGL+n9BjGxHMjsKDVEqAM/6hOWYYQAT/oHkxf1xpTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625596;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=s0QO2HJoKVAofbnNKl1L2dTntQH9QGoGSXyrzA8yRiI=;
	b=VqnX+b0Uh6kkUUkNr9UNoGQBYPE3kKD5zhDLrbLdwWeqARAk2/ODMlg2d5eCenEDkka4
	 gj+UP7cCK63oWXOGJC6m7jMBrg4iIiNJxiCfp3WOjPAA2If9185mpuI3OBGWeQX6lazQq
	 hcG99DGV7xVIXByeyjrcR+Iv5HoqeCXED+IWUJq+P7Y+gf4Qpe/PINwu4hDVPIQdnsksu
	 lIbKPBQ6w1TapoSIlfbeY7P6IjgGx1I/ir9lhaStNW+K+YVw6wl3fsAEmYbrv6yTsgn6E
	 r9JxhF2uMziKEEa8whfXyELOUnazta+Uy4JQwTxmUIi5MnqJUViFEnHJ0IPaMqyccLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eahH1A9d;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA8A606A31D;
	Mon,  7 Dec 2026 06:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eahH1A9d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796625593;
	bh=s0QO2HJoKVAofbnNKl1L2dTntQH9QGoGSXyrzA8yRiI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eahH1A9dpF1r/Wo+HCRFZflz6g1AeH5/krGj9gGTwh73vpvJS2nLidzjJu4TuJU9O
	 jLg/Pd7z8VEje/1moj38AGx1588ePciRSrNa7xT/48Oc0nBoOqb7JOEJMiJjZtJsuS
	 RZAgB7AbfkKdePKH8w2cfkgdpQrrnB8EsW1SpLrzXh6qERwJpbtV8G0BkvHvDjDGj5
	 PXkRqMIqk1QEM1rY9eOxSiKuCER9Dmfz6AzhW9U8MHKeX722FhEf4tE1AeJ47z1lEj
	 oqJ7oRJj+74EJF7s+phJdwKdHWosuJ+bJG4fr+QT56/Q+V0k3NlHcOyeE9vObYXf5q
	 SIn5Qnwn/EqYg==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 0027960349;
	Mon,  7 Dec 2026 14:39:52 +0800 (AWST)
Message-ID: <35fd977cd009eca0541c077dda6fa7414513b574.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2 2/5] ARM: dts: aspeed: ventura2: Add ADS1015 ADC
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Kyle Hsieh <kylehsieh1995@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 17:09:52 +1030
In-Reply-To: <20261111-ventura2-dts-update-v2-2-bce5b5dafc1f@gmail.com>
References: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
	 <20261111-ventura2-dts-update-v2-2-bce5b5dafc1f@gmail.com>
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

On Wed, 2026-11-11 at 14:14 +0800, Kyle Hsieh wrote:
> Ventura2 has a TI ADS1015 4-channel 12-bit ADC at address 0x48 on I2C
> bus 10.

Please don't describe the details that are provided by the patch
itself. The commit message is to explain why you're making the change,
not what the change is.

>=20
> Describe the ADC so it is instantiated by the ti-ads1015 driver.

Please don't discuss drivers in devicetree patches.

This commit message doesn't explain why this ADC is necessary in the
system. Please fix.

Andrew

>=20
> Signed-off-by: Kyle Hsieh <kylehsieh1995@gmail.com>
> ---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts | 7
> +++++++
> =C2=A01 file changed, 7 insertions(+)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-
> ventura2.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-
> ventura2.dts
> index 50e652cc37a1..21c40dd4bb84 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> @@ -2405,6 +2405,13 @@ power-monitor@44 {
> =C2=A0		shunt-resistor-micro-ohms =3D <500>;
> =C2=A0	};
> =C2=A0
> +	adc@48 {
> +		compatible =3D "ti,ads1015";
> +		reg =3D <0x48>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +	};
> +
> =C2=A0	gpio@64 {
> =C2=A0		compatible =3D "nxp,pca9555";
> =C2=A0		reg =3D <0x64>;
