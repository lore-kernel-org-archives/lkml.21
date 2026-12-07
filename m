Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653723;
	b=5IR50g6raryvlZ7gINhQVlhZnaA0UWEHFEOxmo4dTmMjjW68xvVF3L6Cm/bxWgUv2MXy
	 SSSsZXoYsZ8gNnhnyOahHyYow1wnbPgYPLUwmWrKNZmHq55PiPGpUZb9dwhn2fElUxvWU
	 qRGrvzYhssLO5Z0xt982eDCXPo7ugen6Uuu1Fag7zdeY3gtMu5wbCoyRWVuhnCHm4QWB+
	 t+OJfxP24WM5qTGK1sRQ6E0ShDiORxlAbQR7HNsKaqwkz66BxRHLDrfFiB0fD4Cp3iR2A
	 a1InMNLsNo++H8i+hL8X4GlsuNO4egl83MRCdbduEk3p3nB6BzUeOGA0YlgB6Lw0dmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653723;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GDm1q5Z51/dNkrfZ5qj8ut2FB7jz5AGIdlAMgw73mYo=;
	b=cJiErhiKDhQy5dLVgtyDBVqAervZb/Y3dmHc9YbxGzlp8TAv4Yxphm2uQRBQi5AIljwv
	 Sa106IwnoGWjOlyBzwWwTt+3V7yF8FWOO84m78LLzdSly6PYGTauxnYSXIH0zCuHUu0DK
	 TVGG5kdmvE6LK1szGApnGPLXkDqzvgjBixzkTooev0+2VutAUEVpyKi4zjtfbEMQvCINa
	 f2oJsKJ78RdiAbT6YOSUFkeZ9Ptn+Hqv7QK7IqswrQkxBt52dOQ02aNnjMe94NA3jh3yM
	 0wY7+SK21jD/Y1LZdyEb4Vin5JVRyMcf8QQhUHw7lpTgipOy6ns8BCUXaomV3ycN7FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9edK227;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2311B606A31F;
	Mon,  7 Dec 2026 14:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9edK227
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689401F00A1A;
	Mon,  7 Dec 2026 14:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653722;
	bh=GDm1q5Z51/dNkrfZ5qj8ut2FB7jz5AGIdlAMgw73mYo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b9edK227NSiySHz2i2lbnHw8ogB3LtK+YWeqo4Kclh+vdZHab4CjcVaj20JNFj3ev
	 vrC3BnEV/NC4x7oVB/hYr3sjSZbfTyxEZTz8zDXWQdCi5lVLL/Yuppy3qyABzdPTgM
	 JepaY0ZINJRdIVvUCcBbAOKsclQ7GwFINxzOKDVAPyLUiMOAkJa+o6zUcluqna8AUZ
	 Mmr8LXMXEgUDFA0cNZOB7Omkji2qi5POgLaLEh6gthgLpEnLEmiwzYZ05RCltaFwbB
	 JhBaz90DcK9IbFAVVjcAsVzwQnZWRQmxfP93Dl9Lz4sSCCyQsGrHks2rQ6wQfjvn4U
	 Spjk4ksJkxvvg==
Date: Mon, 7 Dec 2026 15:28:40 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Chris Scott <gilroyscott1970@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for
 mailbox messages
Message-ID: <axbCmHNww0OnHbaB@lore-desk>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
 <20261207120955.88611-4-gilroyscott1970@gmail.com>
 <axazK1i6rGKqvSIs@lore-desk>
 <20261207141843.99971-1-gilroyscott1970@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7uA0XEgDT94IB/gL"
Content-Disposition: inline
In-Reply-To: <20261207141843.99971-1-gilroyscott1970@gmail.com>

--7uA0XEgDT94IB/gL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi Lorenzo,
>=20
> Thanks for the review.
>=20
> > why do you need to use __airoha_npu_send_msg() here? I do not think you=
 are
> > waiting for a reply. I think you can just use airoha_npu_send_msg(). Am=
 I
> > missiing something?
>=20
> airoha_npu_ppe_stats_setup() does use the reply: right after the send it
> does devm_ioremap() of ppe_data->stats_info.npu_stats_addr, and that
> address is filled in by the NPU in its response. With
> airoha_npu_send_msg() the reply is not copied back, so npu_stats_addr
> would stay 0 and we would ioremap address 0. It is the only SET caller
> that reads the response, so I kept it on __airoha_npu_send_msg() and
> left airoha_npu_send_msg() without a copy-back for all the others.

ack, right. Thx for pointing this out.

>=20
> > can you just move it in the for loop above? Maybe you need to move even
> > dma_set_mask_and_coherent() but I guess that's fine.
>=20
> Sure, will do in v2: dma_set_mask_and_coherent() moves before the first
> cores loop and the mailbox buffer is allocated there. The DMA pool is
> already attached at that point (airoha_npu_reserve_mem_region() runs
> before it), so the buffers still come from the pool.
>=20
> I will wait for the other reviews before sending v2.

ack.

Regards,
Lorenzo

>=20
> Regards,
> Chris

--7uA0XEgDT94IB/gL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxbCmAAKCRA6cBh0uS2t
rL/AAQCmIMonSTDqRMuTxUohMLuBYHTWsCw3aNVb8bJYNTXIbwD+JLBB15z/8sY/
feOeJbKH7mJvWUJ7jXG45NAK+qLGVgo=
=a/Wm
-----END PGP SIGNATURE-----

--7uA0XEgDT94IB/gL--
