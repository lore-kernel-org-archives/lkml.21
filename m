Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796907736;
	b=sSx4lnbG9JJiR8gcAoPba3BI5WTT3A7IauvbU9RIlipFfT+uK7bBoXsU39U0MCHQURN/
	 Wga8/V2iJlcs/zOev3x4qNDXGP2tOKGJBYFrxJgwjSswjfmSIWHtW1Wr5KPykxCIw6a9k
	 kNDtPwjGyzYYYpICfS9ekHTQ7V5kQKi9lQwpLiGlNbIQ0humF49N9L8yzlUEHWpPv/IR3
	 GB5ZC4mcmNrJDxdJB0Esce/zmQ1IeokE8eF4BWVskbRHK30s6y+4WbwRu7f6TJSBN7hBB
	 vMf1VER5FRxYBMw+IeqOol5iOWTe7SL8+u7/McoGgSzvU9q6wYb2fxE0D5KBrg4ywIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907736;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=HP+HsrgDAtRxSipq6COyAroEEsu8PLnYLHcmRVALQQg=;
	b=Z09Ywp4u/EG8Rh268b9wo5LFuObZ+7++Xou5Frv2a2fukm7NGiUb03V+uEyZAzQUZgEz
	 aWgvheoG87AZi8krqH3aTPNrQwaEGUos1xol8hYcTMJadVM9WzGALuJPycSS1eykJblJo
	 joLTQr06Yxqq8YI3kr9VxGAgGilqo/ATYWAh+iJoIg//W7P8qa0tNLJyQ2Rc9ZSX7/4fA
	 DJ9SPZSX2dHElbNo9fvs9f5IJdxOJ1Nf4ZOURzgZBIaGwH5lhCgRydawVPaYeznSlPLqv
	 AE6Kl0ciJLKp1PzBcWfXwzr0kx4ccGelGgb1AKJ4Nfmk83mzphd/6uFW1d/Td86sj1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FEHjvnHs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7983E606A31D;
	Thu, 10 Dec 2026 13:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7983E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FEHjvnHs
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 726F4205C5D;
	Thu, 10 Dec 2026 14:02:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796907732;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HP+HsrgDAtRxSipq6COyAroEEsu8PLnYLHcmRVALQQg=;
	b=FEHjvnHsF5klOplp4abg3cMrK+K3QcUAmxjlZSHZvp1ZFH0xTPWidEDjlyGL8+pyDPxet5
	5NfDdTRN7oImEG47lSkMB+fDE0+R8VuLNDEbGKSYoq1XEyC0/SDJuP8fpLVCeeoVyXg2Qy
	JVuMB5mdGv6qRuolgriv0UipesCbRnh2cG3VIN6BQ+tPnS+ivVhC7e970cozGMtJkdDIsy
	igaoMQnpJEC6Imr5DcMDZZaKlakbd9FatOq5M8BwFjo4Y6RA6h9kyfDfWzpSErh5CIshnX
	e2oanNG12fa99MXtUOFQvNFDOCztbDcH2silgk1RQR99sFAWvx72XTa9o5+isg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796907732;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HP+HsrgDAtRxSipq6COyAroEEsu8PLnYLHcmRVALQQg=;
	b=CIKHYArIhN8uWjFNR5VGHZ89dJctg2nGpzWZt1Czo/gYUNv3S5ZMDIyUfXqQWwIe/PZHFD
	3x9ancAdH3ZaUsLqSnHoYTmheF3QKcJ2c0plkZ4UnGoILpsvTe9ay9svsyi04ZP5BEo8Ht
	vyQqAUBgZkKEy/EqcLpaXF91y299MSdo3aDiptAwXjArZ897gWMSW/3t5uTYB/D2bGUI+W
	NgtY3QDYF7rZHSM2WiaVcKCkg4TGQvEqpwxjxtfBB/6IW01RJ/5GNtr42RagnDWsMTjNdD
	fOdPUF+TCblOsZuWtJhH6ZNd/kIgqlB35reg1LPxzf0jJcVXof6zQCJ4AT3Hrg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796907732; a=rsa-sha256;
	cv=none;
	b=MDKOEt+mSCL3lunVA8Dr1DiluStcJlS56UQqKsOoKB+vGUCPypEau4G46CRdi+VDewt+x0
	AzslPtjXErl/uUnUHGNUa48d31kkZfzf85CvjcaUJnqG1aEnQqJRI0BtcfRS+7IllzHyiA
	hw0FJeiZDeTgspM1Iv3vCqOMOBOsRgiHXVwTHVy5q48Z2OcUbN/0qbwMW0sksl7f6Jd3n6
	GDKkCK2PyrsHQtfqvTTSBivYm3RQQAGF6xAgDgxoo6ZyVfYwLQvvuPeve88gLXKQ7TNruw
	nK2OaBkRV5k1JbENm8/ixEkSSt9LRQNrF3Jvqf7/U6GtAwaFR6h2Cj/LP+DTPg==
Message-ID: <c6ff9d655a384d2d8d0a1932fbf45306656f4f8f.camel@pengutronix.de>
Subject: Re: [PATCH net-next v13 2/3] net: cortina: Add CS7542 CPU network
 datapath
From: Philipp Zabel <p.zabel@pengutronix.de>
To: filipp.dunsky@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,  Conor Dooley
 <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Hans Ulli Kroll <ulli.kroll@googlemail.com>, Russell King	
 <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Willem de Bruijn
 <willemb@google.com>, 	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 14:02:12 +0100
In-Reply-To: <20261210-b4-cs7542-ethernet-v13-2-025bff965171@gmail.com>
References: <20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com>
	 <20261210-b4-cs7542-ethernet-v13-2-025bff965171@gmail.com>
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

On Do, 2026-12-10 at 14:05 +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
>=20
> Add the Cortina CS7542 three-GMAC engine with phylink, per-port RX NAPI
> and a shared coherent TX ring. The forwarding engine directs traffic to
> the CPU by ingress port. The queue manager requires a no-map 64 MiB DDR
> reservation at 0x1c000000 for the supported memory layout.
>=20
> Copy RX data from DMA buffers belonging to each port's queue-manager
> pool. Validate the complete buffer list before changing ownership. An
> invalid descriptor stops that RX ring until rebind resets the engine.
> TX supports scatter-gather and reaps completions from NAPI and a timer.
>=20
> Accept RX PAUSE for full-duplex fixed links with an asymmetric partner.
> Let phylink handle carrier, including fixed links with a link GPIO.
> Leave generated TX PAUSE disabled because the MACs share the five-byte
> source prefix. The FE's CPU route permits independent netdev addresses.
>=20
> The driver needs the CS7542 global reset provider from global-controls
> v7 and exclusive control of the engine resets, including the DMA reset
> shared by LSO and SSP. Depend on the reset framework and allow compiler
> coverage on other architectures via COMPILE_TEST.
>=20
> Recheck the XRAM write pointer before completing NAPI at the old tail.
> Refill the QM address FIFO in bounded batches under one lock acquisition,
> with an immediate retry on budget exhaustion and a delayed retry only
> for FIFO backpressure. Keep hardware interrupt coalescing disabled.
>=20
> Link: https://patch.msgid.link/179689732872.3148.17122942525698617707@ker=
nel.org
> Link: https://patch.msgid.link/sashiko-outbox-260827@kernel.org
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/net/ethernet/cortina/Kconfig         |   15 +
>  drivers/net/ethernet/cortina/Makefile        |    3 +
>  drivers/net/ethernet/cortina/cs752x_fe.c     |  475 ++++++
>  drivers/net/ethernet/cortina/cs752x_ne.c     | 2097 ++++++++++++++++++++=
++++++
>  drivers/net/ethernet/cortina/cs752x_ne.h     |   13 +
>  drivers/net/ethernet/cortina/cs752x_sch_tm.c |  690 +++++++++
>  6 files changed, 3293 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/cortina/Kconfig b/drivers/net/ethernet/=
cortina/Kconfig
> index aaf9e294b70b..3b7e9f636be9 100644
> --- a/drivers/net/ethernet/cortina/Kconfig
> +++ b/drivers/net/ethernet/cortina/Kconfig
> @@ -20,4 +20,19 @@ config GEMINI_ETHERNET
>  	help
>  	  This driver supports StorLink SL351x (Gemini) dual Gigabit Ethernet.
> =20
> +config CS7542_ETHERNET
> +	tristate "Cortina CS7542 network engine"
> +	depends on ARCH_CORTINA_ACCESS || COMPILE_TEST
> +	depends on OF && OF_RESERVED_MEM && HAS_IOMEM && HAS_DMA
> +	depends on RESET_CONTROLLER

This is not a reset controller driver, please drop the dependency.

regards
Philipp
