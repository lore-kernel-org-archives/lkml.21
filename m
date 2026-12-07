Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649475;
	b=01rKq0Cd1Iyi35G8FOQeeA6ooOn/rJ8xqvgp9uH6k8HqgGvfQY8NhMvrZXfgO//DiGWK
	 QZdTVK8CxfyviZ3sRvsQb/KZ2xOMu+2dgj2ikzyD24qCW/vfHNh4Y1rh4FTUwTbXuVOfG
	 orKYhEb8wCx26Shi/s+rzQ7rsh6tkQOLGmK9jukMVbIMxRPOVhyDI5w3gFadGEGtPO9wo
	 S/8a4+P+E0g5WNo6S1heEIhcEX0fTxwu/G6Wo53tZVojkZup7tIjZ/47kV3mfJb881O2k
	 N/ylobMji8fxw66nBoi/LL0kud6ieQjAtEYzlVBSurCqel4WUJt49KCjLSlmoSwUlag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649475;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k3GtvU4bjiblsJkle5VDMKQ04oIGxybf1AFXzq9PiSU=;
	b=dt5bvvzMuEQ23XnKWeYUJUD4sQFKp7+0NK913MbupmpLGM81k2hFegM64cVapV/zH9ut
	 Vi4CqoziOBfyA8L3zUYAogOWw9hfjeuHv9J0klOZ9YPxrjUb+slLc3ZMF7sE3qsiTXKXK
	 I03jPNqwC3IwQBh8P46k4FIwGu4w2EgwaO/3qoEy7Ul01V5LrZm2JG5MXAH2aNBcV8zqP
	 TS2WxWJ/DOUu4pCImZP82Yq7+06eBMotYcV4MKCmmNgZpm2zYYGYsFkeBtRr8nOsBfPI7
	 MmXsfVTbKgkGG19CL7lE59q5CVOMEr6NFIvYoy9ae/rWXY5cAN/sbm/pmvmbQL3WxIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHBDAL0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4747B606A31D;
	Mon,  7 Dec 2026 13:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHBDAL0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6DA1F00936;
	Mon,  7 Dec 2026 13:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649474;
	bh=k3GtvU4bjiblsJkle5VDMKQ04oIGxybf1AFXzq9PiSU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DHBDAL0S8XVidrhIZ3vUUhyCQrE0fwUnzPRvz7s4nbqo1rzy3beITYYIiUBkRH1v0
	 DPhBPjzexElEJBWHaOQBJCED8h/NM12h3xCGrhRIEOUtedWq0vnSpa33pa5p/xFLnv
	 bFPxFHF8uqsvzIrPzGqzTlkFuOMG7Y8r7I+6zF5xfbPRvjphj4++G0sdJAAKrouA5O
	 /KUjDYL9OXsuVniQ7OaUe9WZ4UQQs/BEk2XPKOOphv89VxC8Rkr1PjfANe3wav9xa8
	 1La+GjT8eG5bsCtI9rEvEe3qL4yd8hpoykjl1E+rlkjRNvp5Dc1kTz74Q9Uq67TOoo
	 kVjbZOYR9h87A==
Date: Mon, 7 Dec 2026 14:17:52 +0100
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
Subject: Re: [PATCH net-next 2/3] net: airoha: npu: attach a coherent pool in
 the NPU window
Message-ID: <axayAOuweCkokZRe@lore-desk>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
 <20261207120955.88611-3-gilroyscott1970@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Mm6ogmgICWzxPVjO"
Content-Disposition: inline
In-Reply-To: <20261207120955.88611-3-gilroyscott1970@gmail.com>

--Mm6ogmgICWzxPVjO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
> higher addresses alias the lower 1 GiB. The coherent buffers allocated
> on the NPU device are all shared with the NPU: since mt76 uses the NPU
> device as dma_dev, these are the NPU TX/RX descriptor rings, the HW-RRO
> ba_bitmap/addr_elem/msdu_pg/session buffers and the NPU TXD buffers.
> On a 2 GiB board nothing keeps them below 0xc0000000; they normally
> land there only because of early-boot allocation order. With low DRAM
> reserved away on W1700K the SoC hangs right after mt7996 firmware load.
>=20
> If the NPU node has an optional "dma" reserved-memory region, attach it
> as the device coherent pool so all of these come from the window. The
> next patch moves the mailbox buffers to coherent memory as well.
>=20
> Unlike a restricted-dma-pool this leaves streaming mappings alone.
> Packet buffers are passed through to the WiFi DMA engine: on W1700K
> with 96% of TX skbs and ~20% of RX page_pool buffers above 0xc0000000,
> host-path traffic and sha256 file round-trips stay intact, at the same
> throughput as without a pool, whereas a restricted-dma-pool (swiotlb
> bouncing) costs ~22% of host-path TX.
>=20
> A device coherent pool has no fallback once full; mt76 and the mailbox
> use ~10.7 MiB with MT7996, so the DT region should be 16 MiB.
>=20
> This patch was written with the help of Claude (Anthropic, claude-
> opus-5-5).
>=20
> Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
> Tested-by: Daniel Pawlik <pawlik.dan@gmail.com>
> Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/ethernet/airoha/airoha_npu.c | 27 +++++++++++++++++++++++-
>  1 file changed, 26 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index edec6b1118..00f4e30550 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -693,6 +693,31 @@ static const struct regmap_config regmap_config =3D {
>  	.disable_locking	=3D true,
>  };
> =20
> +static void airoha_npu_rmem_release(void *data)
> +{
> +	of_reserved_mem_device_release(data);
> +}
> +
> +static int airoha_npu_reserve_mem_region(struct device *dev,
> +					 struct resource *res)
> +{
> +	int err;
> +
> +	err =3D of_reserved_mem_region_to_resource(dev->of_node, 0, res);
> +	if (err)
> +		return err;
> +
> +	if (of_property_match_string(dev->of_node, "memory-region-names",
> +				     "dma") < 0)
> +		return 0;
> +
> +	err =3D of_reserved_mem_device_init_by_name(dev, dev->of_node, "dma");
> +	if (err)
> +		return err;
> +
> +	return devm_add_action_or_reset(dev, airoha_npu_rmem_release, dev);
> +}
> +
>  static int airoha_npu_probe(struct platform_device *pdev)
>  {
>  	struct device *dev =3D &pdev->dev;
> @@ -729,7 +754,7 @@ static int airoha_npu_probe(struct platform_device *p=
dev)
>  	if (IS_ERR(npu->regmap))
>  		return PTR_ERR(npu->regmap);
> =20
> -	err =3D of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
> +	err =3D airoha_npu_reserve_mem_region(dev, &res);
>  	if (err)
>  		return err;
> =20
> --=20
> 2.53.0
>=20

--Mm6ogmgICWzxPVjO
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxayAAAKCRA6cBh0uS2t
rIUBAP0dP7FrtkQwFn+ipx9MUVmxA3nLpMFATy0G4Td5JWK7UQD9H0mDvpLywgvo
3p71ioxNBWE9BXkp/n9f5fm6van2Zwo=
=C1E5
-----END PGP SIGNATURE-----

--Mm6ogmgICWzxPVjO--
