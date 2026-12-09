Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821300;
	b=o2fE6pckeEJQ09ISbzx7c79zUQ+pZz+5DtT68bbvzmd51ZKtDHRZc1sW1eHHTU5DMWTB
	 EY7HjJ2Lb8vntULDZp3OL1OOuENc9av8UQIlyMSPjxx9zKSHDJIFVqdOHKHB7m5l0rz2U
	 fC4njKu8y60ePackH7toUM6Kx9oszhmBH2O3GtALVH+PMgfuyRV/VCmJrUDyB9BVrZkwe
	 cWxHoL61P3CErsaByjGpYZz6J30JNaPczvC31SMCvEtpF5AMI4+E4ND+zEPgaztO+97q9
	 pEPIWZA1Y3uYY0qcWBY7tbCrUJoxQgU5bmaImRhYOltxQplgtEiNhsH88xcQKfhGKbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821300;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=FBjm/aGEMOseseIUNMPT2KvVmpukeeDYjdXIn8DA0MU=;
	b=L2Guyn+u3ddRNrEwhS0v4CtrzY1Tg3/LJAesorQBoppZHMX6iuEisw8VZVza+C7HTlJZ
	 AdpW/WGTVxp3BJj087GvHLxS0wRLlcSnlv/PlXXgDIE6q22od9dvOk35W8Rq8CGSdoJOS
	 gImwyG+L6e8Ed36PXlx6puKMWU/XvmxgK0NX8RBhhTepCi6cfVkoYPw711co8vTmcJ5K+
	 JqLikMROzmZloKk96Uyr9t54LaGp9Oyf/bx4zcPQgh8GsKHcVuaMSxB51BkkDxDolUCY7
	 xKr+rX8jPQUjM/mHMROPlRfbhixnQ4zJN8jYyd1fZSmQjDwahechf3jDDct7VHmnqUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bmJSn14M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D273A606A32D;
	Wed,  9 Dec 2026 13:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D273A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bmJSn14M
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 93FF42016CA;
	Wed, 09 Dec 2026 14:01:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796821296;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FBjm/aGEMOseseIUNMPT2KvVmpukeeDYjdXIn8DA0MU=;
	b=bmJSn14M8IVcP2/RWS3ryTFHgctyKYUjVK1ZSolotKbYO81Bv5ezIwb3CAaKC741JMhYJO
	en/0sXz9KkqqXyXypVCX5ICwHfHvkXTVMLQi8TO0HqwVZzZrLzZpi2PooSpnOgRtNqan0N
	bI9HZy2kCNXeX6uGZM7k2skLBB86aUFVhLOZTzaZqwEdFlyoVg6pdrL3vokn8GgF8xRiw4
	tnhTVjV9Qr8+9VnBy6BxAG+5zakWrJbvvvNW01OG12ZsQDNNd//DGamFzdAnJ3Q8QeTlfi
	pnvIgrDxRjl8ShRC+XXw5pVtfyaaaHXxls5R8lPeas35U7nienJdxRyRy+Vhlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796821296;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FBjm/aGEMOseseIUNMPT2KvVmpukeeDYjdXIn8DA0MU=;
	b=dbx2imXKNJqzwoe49eprE//yN9UdYlCfmludsT7zaw7+jTo19QuW/KUxwr0z19eiawOg0i
	/3h/b59GHYiVC45qiBytDt4G8XUbC11mF21sy9UsB2j4C2KtfJAcyAJ37S8yhTnXBpbO7b
	aoOtRl1oXS9P/MEaKp2f9ySHCjFX6RNCtduaGPuSexZjn8GF4Zb4sVmdb98eOVft4FgXB3
	E763xRHV36VVrMrB6l30kGcbSepJPE5Rg3Tl6CEZ+7hRq4pETyR1xG6SxdMnzh1bta/yhp
	Mr+0AjEfZ7AZflXcY6znY4jwjVnFXLT84k5VPh/uwhzihUG1dq2KBklwvFHRrw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796821296; a=rsa-sha256;
	cv=none;
	b=ge8zoH6Jvxv+1slanoFHu7FgKjjWw626b7N3yoGnR8UZYjib/AtMVHUnO/iSVFv5ovPOLc
	WIISbaf+I4hxYU5lvD1swGRWhRjTdYWwP76D55zFBDmxo0hsAVkrn5kY+gyYuSEn2axy3P
	9fu7U/yo4DDzm1wYcD4sipZzhDthMaWlAIZR2gm2WOlnOOj/bM11kOSvv25pxg3bQ3B9fG
	QwrI17z9WeYf/QulSRr1EKCPtjJ1mzOuR31VGABApnsyeJ+p6NXJ/24GDZis0aMAxf28pK
	/lzbCXlJQ9G7HaNw8EDlynPwgcGEZt8pMSgx1Ak5g50SmRAYPoCn3zZ+I/isqg==
Message-ID: <a85347c73c0d023cfa1c0d0140e79a84ae9d69df.camel@pengutronix.de>
Subject: Re: [PATCH net-next v12 2/3] net: cortina: Add CS7542 CPU network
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
Date: Wed, 09 Dec 2026 14:01:36 +0100
In-Reply-To: <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com>
References: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
	 <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com>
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

On Mi, 2026-12-09 at 13:40 +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
>=20
> This commit adds the Cortina CS7542 three-GMAC network engine driver with
> phylink, per-port NAPI RX, and a shared coherent TX ring.
>=20
> The RX path bounds XRAM descriptors to their configured slices, keeps
> the DMA buffers in their assigned pools and uses ordinary pages for
> jumbo payload. Serialize the interrupt latch and mask per port. After
> releasing NAPI, only the most recent poll may rearm the interrupt or
> retry a descriptor still owned by the device.
>=20
> The transmit path maps buffers before taking the shared lock and
> frees completed SKBs after dropping it. Let phylink resolve RX-only
> PAUSE for fixed links with an asymmetric partner.
>=20
> The driver requires DMA mappings and the shared reset framework.
>=20
> Link: https://lore.kernel.org/all/sashiko-outbox-251080@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-257300@kernel.org/
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/net/ethernet/cortina/Kconfig         |   14 +
>  drivers/net/ethernet/cortina/Makefile        |    3 +
>  drivers/net/ethernet/cortina/cs752x_fe.c     |  475 ++++++
>  drivers/net/ethernet/cortina/cs752x_ne.c     | 2080 ++++++++++++++++++++=
++++++
>  drivers/net/ethernet/cortina/cs752x_ne.h     |   13 +
>  drivers/net/ethernet/cortina/cs752x_sch_tm.c |  689 +++++++++
>  6 files changed, 3274 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/cortina/Kconfig b/drivers/net/ethernet/=
cortina/Kconfig
> index aaf9e294b70b..11ffc84f2324 100644
> --- a/drivers/net/ethernet/cortina/Kconfig
> +++ b/drivers/net/ethernet/cortina/Kconfig
> @@ -20,4 +20,18 @@ config GEMINI_ETHERNET
>  	help
>  	  This driver supports StorLink SL351x (Gemini) dual Gigabit Ethernet.
> =20
> +config CS7542_ETHERNET
> +	tristate "Cortina CS7542 network engine"
> +	depends on OF && OF_RESERVED_MEM && HAS_IOMEM && HAS_DMA
> +	depends on RESET_CONTROLLER

What is going on here?

regards
Philipp
