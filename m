Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796443;
	b=Uczeo9BWsnQYiRo/fjZb3j4xHbGBArJHTsGDwPhQyIL/5mChFJOZdmRS0GhxqRb3kQx1
	 W6umRfk4XIaUykX4sgkwGOoMGrPDYKDPp62wAw8twpha/H3TM4HdQ/jS3Wjviq4EJ1GG8
	 evQNSAIyHlTfGXtgZjir7bPZi38fOd6iv8frdV/UEBaTuD0x2sZtdy2Bfr5aInnNXhQ6t
	 VRdeS8GIDDTTMXfMPkmVNISpaIR/pTJbUUvjVf4UXmp+B7PJD64up8SctGpivEojqfr1W
	 T94B1UkLhbhj0+dXmQPjoJ6PgIHpOnfS3zimxiUwPeGUOJiHcovtr1E86z3IjBQFbFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796443;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=rlSAQRF1I9iyRwAtQxaEP+xiRj9gFZXv/aDmQfa3uDY=;
	b=2Afi8b5t1m+Mi389kp/fhi+MjraKrwQbR+xekivVFXLETwHVJsIzn5C0oXLLxJpRceWe
	 69U8PtU8pwOOn2/WeKpn47+s/5lo/d6elofDKDHV9DNDzU6J6h6ngShGy077zToYV33dk
	 lT5zvGQNZzLMwfxf3WPWJxMFoFtnqomgUr+pAY/XZeMqI7koInhqLvycQQmVmz1QcVzv8
	 oN0qXbjkSjuOOHs1TsrXROR6USTaBlFVsBPnqIgwEVDIa9deDgesnF05ff7K6uNRi9lNS
	 ykNpW8YHWCnqK8Me2gSnTFNP088lHZTAGvcxHugsjb9wKyu0CanSCjW7bS+kOiRjTvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=OdWpYAH3;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332B3606A320;
	Wed,  9 Dec 2026 06:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332B3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=OdWpYAH3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796796434;
	bh=rlSAQRF1I9iyRwAtQxaEP+xiRj9gFZXv/aDmQfa3uDY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OdWpYAH3WEGaMoMvG9cwQ1PoBrma5ob+YWrndJDqANeJgh3j+00+HGeGbta8Zp92T
	 /HUSr7yZfVR11dQSvOiWdZlkbBM3QXcMY9qBMfgDD1kaStMGbOo5Xf+foCleHd/Uqo
	 kz3zQRPQCTzOAPAIk3V6o4yEv/HbEkblTjvzY8xMlaQsIkGESAVowQhGd+gdobHSSq
	 ox6R4nzBJhhcUge95frzOR4vlWEAvzmW6s70KPMk6EfouORJ3EEe8nHynW8dxiror2
	 Qy1zMXj5gPfQBjnZl8Wsg0z4IsYKGZvoHutjDqfuEMOHx/iwXLzm573IV8xpPYUnLe
	 6tYeuBV7feDoA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id B9F876151A;
	Wed,  9 Dec 2026 14:07:13 +0800 (AWST)
Message-ID: <9fe2ff47493be9b2f15f3d9f1bd8e6afb116d58e.camel@codeconstruct.com.au>
Subject: Re: [PATCH v3 0/4] ARM: dts: aspeed: bletchley: Cleanups and second
 source devices
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Cosmo Chou <chou.cosmo@gmail.com>, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, joel@jms.id.au
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	cosmo.chou@quantatw.com
Date: Wed, 09 Dec 2026 16:37:12 +1030
In-Reply-To: <20260930111813.52396-1-chou.cosmo@gmail.com>
References: <20260930111813.52396-1-chou.cosmo@gmail.com>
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

On Wed, 2026-09-30 at 19:18 +0800, Cosmo Chou wrote:
> This series resolves dt-check-style warnings, sorts I2C nodes,
> and adds second-source RTC/LED support for the Bletchley.
>=20
> Changes in v3:
> - memory@80000000: keep "device_type" first, per dts-coding-style.rst.
> - Link to v2: https://lore.kernel.org/all/20260729114312.3947300-1-chou.c=
osmo@gmail.com/
>=20
> Changes in v2:
> - Added patches to sort I2C nodes and fix DTS coding style issues.
> - Carried over the second-source RTC and LED patches from v1.
> - Link to v1: https://lore.kernel.org/all/20260714120816.1504058-1-chou.c=
osmo@gmail.com/
>=20
> Cosmo Chou (4):
> =C2=A0 ARM: dts: aspeed: bletchley: Sort i2c device nodes by address
> =C2=A0 ARM: dts: aspeed: bletchley: Fix style warnings
> =C2=A0 ARM: dts: aspeed: bletchley: Add second source PCA9532 LED control=
lers
> =C2=A0 ARM: dts: aspeed: bletchley: Add second source ISL1208 RTC
>=20
> =C2=A0.../aspeed/aspeed-bmc-facebook-bletchley.dts=C2=A0 | 1315 +++++++++=
++------
> =C2=A01 file changed, 902 insertions(+), 413 deletions(-)

I've applied these after resolving some minor conflicts from other patches.

Please check.

Andrew
