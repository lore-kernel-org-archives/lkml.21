Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113472;
	b=1I6bvGqdekeeQty3S2Xym3tjDd3zCrakM+VxKHDs0ITV8r9MpSiYP1g82peHHyAoqHTZ
	 sD3vLrRQPoq05eOw4d/Ju1thgMKTdh2uulMsDrP1VTC1R5dwa0mADqgavHr5nj80+UHdQ
	 Sr31nzCeeJhv9JMyAYsP0dSHG1SQizWd2qnylIY2iGoYom9wL6jkf7KJx1Do06eZYy6xX
	 xvogB37RG9diEhcWZub75tULvGRm753jO+dfxek1JCpegw5QfrEFCs906tPZAo5HSoOfn
	 6ymoeKlhcOJDmd+yE/IaUClA54wHwrOGT6mRJ5XmjZNoLbTnFAgYb7DDIgUvtp0jL/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113472;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PCpFKz4mwt48V/j676uAWgThwYphFcUf6896Z6QyubE=;
	b=P9zz7yvC+RFtK3es5BZCdEVT2m8b8xJoIIgYvyeXx7D8UUageZ3r6++0jyasrA2mVnnV
	 V/6+GuEJZIq131m79IdTAIPXo5EeZoBbnDzwwoj6yxhS72xTBmdLSjyuqkIjE/igNTgI4
	 5HDLdg1p2GoimpHrf34a2VERuxoNonpPwo768fMDiLJuURzDrsIc6ROCi2+VNh3iCMfrk
	 xfeg5G8rf5AkFBAYJdNcAd0O8HJ1H1faktegySxn+y+nYWhNI95C2ZScUSgO8kCFNFdQ/
	 phvY+srlLvPcyqpqyuKk/r0+wLGS7K2JvQgU85eVaPsESJ6PVEfsGNcPm0LlQovEKNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vAFuTSJC;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF82606A31A;
	Sat, 12 Dec 2026 22:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vAFuTSJC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797113469; x=1797372669;
	bh=PCpFKz4mwt48V/j676uAWgThwYphFcUf6896Z6QyubE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vAFuTSJC8OLsZuMUqIa73IkAPE/y9H+P8BpRaZxvRsM6Jtj3t/ivGI4T0Nf/yxSlX
	 zyiG8XiudEfZWiwUXNbsu03mL2zgXiaOebJWBBSd6mZDlUhntKbxawCBqynK85XOlH
	 p4TqZHO8aRXHiKLehrGyaYtfJAXXZNFwM0WYmoClzgMXibHkNrfTaHxPgkFwDueLbj
	 hoPxjHt7IEK5kgz4k4Xpmx4QUBq5/8v8IPC0+Vqbosk9EfxADeEY3RRxxxak3h4yTm
	 HMpLpQTqPHvRolroBQ91DJpzfG1k6gjcfrjUXPa4Fg+6UwEXOdckuLmsIcddoITeTE
	 dFiRWyH4NDNsg==
Date: Sat, 12 Dec 2026 22:11:03 +0000
To: Daniel Thompson <danielt@kernel.org>, Lee Jones <lee@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
Subject: Re: [PATCH v3 0/2] backlight: add ktd3137 support
Message-ID: <UNTB3Q6pvBXvfJUGUQGnQ_6mu1Eb29Y8s1XkgbF1AdTCakgnqjqEqnFZNqujxvtCDfbNfUCwCxrY7ZiBo3QGULydQ6YS9eOTaYO8_DLWAWo=@protonmail.com>
In-Reply-To: <20261117-6768-ktd3137-v3-0-b4fd957e3b00@protonmail.com>
References: <20261117-6768-ktd3137-v3-0-b4fd957e3b00@protonmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 4a46581a17abcadf27647dad30d801847038e368
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, November 17th, 2026 at 7:41 PM, Roman Vivchar via B4 Relay <dev=
null+rva333.protonmail.com@kernel.org> wrote:

> This patch series adds support for Kinetic KTD3137 backlight IC. It
> supports linear brightness range from 0 to 2047.
>=20
> While the chip supports PWM and MSB modes, they weren't included, since
> MSB mode supports only 8-bit brightness range, and PWM is not enabled on
> this board. I have checked other Xiaomi vendor kernels, and their
> configuration appear to be the same as on my board. I'm not aware if any
> device uses PWM mode with this chip.
>=20
> This series was developed and tested on the Xiaomi Redmi Note 9 board.

Hi Daniel, Lee,

Gentle ping on this series. It has R-b tag for dt-bindings and addressed
comments from v1 and v2.

Thanks,
Roman
