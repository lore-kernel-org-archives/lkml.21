Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860390;
	b=zOJAlbrX5fVp5p4Yas9h8FMCJMSKX3nqMdnNWHakKk11NLzI94NnXS/HrnWYzS9msDuo
	 Z7+UZ0xXVxhpba4Epp0/+PMTf6YFsEU6aHh0+M4PuuOR9N98WeVhLLunQIRXi2kvUJbvF
	 AGAF4J0xf3yMOAbj4hUdrrk2yAYXo54A062W56cMaFxV0yirVRSmP4HzDsLEqaogBUSCE
	 lmNK5n3pU4e+UfEcIqrnWq31XqWdrtDhgeqoxvnZ5awj8R3UJXp6A4zKMVtJ/z1XyRDnu
	 oCPN/+1d8s+2ll/FmtbN5gyJ3p/lomBl0hqr4SMEvvb/HSZyU23Z5G9A4RN6hVKKbmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860390;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=TLqNAaYyHpqf4trz03C2pDehMk7tOl11U49oxpniJKU=;
	b=ziBNsVOCIvB85cuZlzLpRwSdSbB+tA62Zc/8Xo1Zl6cmwYAtnE9MSCGOg6drVxuhWdgJ
	 LYNN9HE4BXqt296pwSRjB2EQkD/479O1Pl5Ccp4uPtbxP4WLEn+F3ruy3JBsFen+uqcJP
	 BzFv/lA9l2TLdLnns5yVguVKPM2RO5NsbU9+Dr/D2jM2TmuhedQUKs/OWbo8nUUl78jbc
	 J14+c2/iZcvdaseaKSiuZJCPSckfUdzc/zgV37lEwdJHmYMY3FYJlLunMNY1HB+mSyrV0
	 qOCn4RHa1PUka4cTkW+uz/tWxMcerO332TyMpCcj5gAEF38S/Prti+WMQ7Eqpowj42Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=aUevHAQH;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7E7606A31A;
	Wed,  9 Dec 2026 23:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=aUevHAQH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796860387;
	bh=TLqNAaYyHpqf4trz03C2pDehMk7tOl11U49oxpniJKU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aUevHAQHprNbf3u7DjmE/i/BPGu/lTVFcvvfnh4Z7lu21qG56QlNl9CLh4BeYnqDY
	 FocQ11fot6C8kZLGlu0OWEEempShIUv0a1z0PeOaHuwKiK0DAwGneXuk2Wi26bj7cS
	 doNVGhvaOx2Yn3pU5S1Cx25VXUt9wvUEjCGJ8/lHFVTPg9QM4Beco8RSgXSpYZQvIM
	 wrs09rNVfv5Gsy1JNLeY3g9jDxtxmpPPcBLemBTGq6FNVZDN7jOfBckvnYyc2CBlGw
	 6ziCdQpO8aba7gtJ2QHdGhJ72MQfWIo38Ly5FQakBCghEsGmxGadKGbw+P+sFXi7tr
	 9ejfxtTjP0GCA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 162C16017F;
	Thu, 10 Dec 2026 07:53:07 +0800 (AWST)
Message-ID: <ca14fd8f6d98f609f61e155aaf4b9fb944bdf3db.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2] ARM: dts: aspeed: msx4: describe the I2C5 mux tree
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Ender Hsieh <andhsieh@nvidia.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
 <billy_tsai@aspeedtech.com>,  Marc Olberding <molberding@nvidia.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 10:23:06 +1030
In-Reply-To: <20260904093412.2188620-1-andhsieh@nvidia.com>
References: <20260904093412.2188620-1-andhsieh@nvidia.com>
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

On Fri, 2026-09-04 at 18:34 +0900, Ender Hsieh wrote:
> The MSX4 carries four PCA9548 8-channel muxes on I2C5, and a PCA9546
> 4-channel mux behind channels 1 and 5 of the mux at 0x70 and channels 3
> and 7 of the mux at 0x73. None of that is described here, so the muxes
> are created from userspace and their channels are numbered in the order
> userspace happens to create them.
>=20
> That makes a channel's bus number a function of discovery order rather
> than of where the channel sits in the topology, so anything that wants
> to identify a device by its position has nothing stable to key on.
>=20
> Describe the tree and give every channel an alias so the numbering comes
> from the description instead. The aliases reproduce the numbers the
> current userspace instantiation produces, so existing configuration
> keeps working.

What happened to that being unstable?

>=20
> The four PCA9546 all answer at 0x72, and two of them sit behind
> different PCA9548 on the same parent bus, so both can be exposed at once
> if their parents are left selected. i2c-mux-idle-disconnect prevents
> that.
>=20
> I2C5 is shared with the host, which configures the voltage regulators
> on it during POST, and a mux inside the CPLD decides which side reaches
> the segment. The BMC is handed the bus once POST completes, so the muxes
> described here do not necessarily answer when the kernel first probes
> them, and the platform binds them once the CPLD reports the buses ready.

This should rather be done with new_device. See the related concerns
around drier binding:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3Dfcbfaffee51a452cc8efcbaa3b88ec4595678424

That has been reverted for now, but I expect the concerns to stand:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3Da287f97d4256b5f5527f5b5a54f8ada55e1482c7

Andrew
