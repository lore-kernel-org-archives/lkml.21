Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432109;
	b=tfGCMqXMbtqyjZ0QuYnnkZmR7lXOaxZk28d3aIqJPGPVl3amRyGJhRHWNCHd9CCwhclG
	 6trQDQRaHen6WotL4XLyyNhxC3IPmwzWaQouKJfI9X9oU2idx8qPtQkSnpFQxprD9gXwD
	 NYszoLwz7+SutZFPawDTvoA8gu7h0MgjU7deXsh+bCnv5rR+Dv4BusMKoE4s2A/VfIqmc
	 G6bwgynhhUuXukwmRo0s5FHIyB9Hb5JK8T6vmojSn/GEm4r0mji5MIN5xBBFZyXD/6ZR3
	 Org3Jza2sxbqpV8ucbosnxTjoGjaFm3oezXNTG+b3cLFfj4kmjmwaNrS6bPRz8nwZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432109;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3LLKgo4zmlJD23Lxe1RLE+HWqoISxGPhcGbubKTwDBc=;
	b=02u/bb53T15VWY5Hv9uDgs38cnbZ27WxAzI1LbPuYlGPKvwG6odv13C2ggILfnfkD0eG
	 GzVUsYlHE7wksn2AwnOtzTRw47D7NzEznh8QDcl2ip/gjl4Yn1TNGT/XfbZc0Et6iRs69
	 8b7+pUgNBOjzVr+lriK0xC1DSkbNCYWTvbQr/bvd5h0SvBtIiheT0AGqznOqHQeUO5kQ8
	 KYAamgtA75O/hGul+u94rug2vCh/2ZplK95bbzGsS/+sMTCh/ddQr1O4zILdsvvAv6v1A
	 gRpnAvl6urKWuFkhpO+I7+4jj3H4SfxcjTzRig8w8xsVMpYB4iR63cUwwf0ScZU6jlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/0CdmPQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFA3606A320;
	Wed, 16 Dec 2026 14:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/0CdmPQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC4FC1F00936;
	Wed, 16 Dec 2026 14:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432109;
	bh=3LLKgo4zmlJD23Lxe1RLE+HWqoISxGPhcGbubKTwDBc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=C/0CdmPQ1k3kZB75fW64ctuviNgvY+2hMfaZSO90oKQ/G9O30lLd/jqRM+NtrVTEp
	 cCNcM8L/OFuYbLDDWeohLVHadt6vQ//sGT1wslYZfrIYZiN8TBCRcUF9CCUx1ooQjA
	 VAb5fkVDe74jwl+WL/8B1iuk7k/v0jgLVKOTQKy2TvPD01Swv7PJDyyXQyjqGYyV/a
	 6rPE5qXkB48NSOq+9d5R3qrRIWjDnIkl1wuviKwL1nd7AZ4IeuPXsodFHpDY8bCkl1
	 rOzpeTJjBcydr9YiQQK7rVkUqB2uRu6EoYQHHiyRxBoy5TLGFF0wzK9KxdZ34Xal0q
	 Zfd/nP9ykkYlg==
Date: Wed, 16 Dec 2026 06:41:47 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Bastian Germann <bage@debian.org>
Cc: Paolo Abeni <pabeni@redhat.com>, netdev-bot+sashiko@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, linux@armlinux.org.uk, olteanv@gmail.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3] net: mdio: handle broken-turn-around for
 non-PHY MDIO devices
Message-ID: <20261216064147.0614733b@kernel.org>
In-Reply-To: <ca0d561e-7de8-4b6d-8713-6f68d4ed7343@debian.org>
References: <20261121193655.225520-1-bage@debian.org>
	<179561837388.3135.1742234801401474384@kernel.org>
	<31b55f18-483f-4bc1-a4cf-a4294bc646d0@redhat.com>
	<ca0d561e-7de8-4b6d-8713-6f68d4ed7343@debian.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 00:15:53 +0100 Bastian Germann wrote:
> >> - [Medium] Regression for PHYs registered through the exported helper
> >> =C2=A0=C2=A0 of_mdiobus_phy_device_register() /=E2=80=A6 =20
> >
> > This looks like a real regression that we should avoid, or at least
> > explicitly mention in the commit message.  =20
>=20
> Actually, this is less of a regression than the auto-scan path. The only=
=20
> PHY affected by this is nxp-tja11xx -- and only for port 1 which is a=20
> child port of port 0. Port 1 is not directly connected to the bus, so=20
> the broken-turn-around is not of interest for this usage, which is=20
> confirmed by the only in-tree imx6qp-prtwd3.dts referencing that PHY.

I don't see a v4 / repost of this so FWIW I think Paolo expected=20
a repost with an updated commit message here.
