Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432954;
	b=dGnnTFA9Vd/zt5ANFLZCTxbhmuPTJKg6+yy1yjDzVrPBJ+C9QEnVwdbM1ea58oH2EFEd
	 +gxZigJXQAfmecb4L0cY10qUZ/41bV7Ks1xfY1gv/8IMvGulMNkvPDzopc5OUsvCdD4an
	 kzxdTDSBhSPM/ZvpG3exv8ihP63QLXqCtyumWCEusdmxWP0QhY0L9Av8dkXihciBMc3bu
	 TiWx4VHw6mbThsV8K0cjFoDP5gSZzWSE6/r42xSPBm3zAjbqNiZ/Vf4IYCIiqV1dgNsMc
	 0nb5tRNNewDtiXFymBSvjAsIsPJ40Bu7ruVLT9ORdZGXb9E/iVywYqbhtzYZT+EAi3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432954;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=OtvdCWeYsgkTelahEAAXawcPX5Q5Si4JK7XioNp6/EM=;
	b=UVOX8KFj7fvQO01FpWr9UPcj0DUMgOKgPJyy+rzlM9TtYeKexHOYEB/4xtxxSrFkc/zz
	 kklvI00uqU0+/nJU/kXGn5Hmh3t9uhpWsxIer6HH7OjXXd0Y7+SV2ZojIYopl1OydxNRQ
	 kOJ6I6GWow0hACvwOMR46xVeYi2agz+/f315ZTA754J+CVHvxxYeZdVXkoPi88BcpsU1t
	 6KEyQxk8mX6Y6QT8SlE7GSlQR/NRyOOiJ7C0Liq6hgbLXLKHc9NPS+eFC9XaRcLhSp2gV
	 9TaluIa978bxaFlUyj6/zwI79XeHJnNSFcLTY5hycDI6ptPHtvXmtGXiH4dYHSX13sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKNPfmIT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143F4606A31D;
	Wed, 16 Dec 2026 14:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKNPfmIT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78B461F01565;
	Wed, 16 Dec 2026 14:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432953;
	bh=OtvdCWeYsgkTelahEAAXawcPX5Q5Si4JK7XioNp6/EM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eKNPfmIToogzJG+8nPg8l4wEnx/IpkTXhhHqObSVWcmd1TpnZ4jCGZpTjq9xY3IGG
	 mveBGgBlOUeeNDi1G67F3AdyY5PmoroWtoYpxz5UZDS1zheYDwy6D6TyniifU1eMMl
	 hCz7C7Z2tGd/4uxWMhFrmPnm9av6huk2t4MJrDGugpxB0MiUrdFz4fdoLBomR1b7du
	 lyMihA6O2cTrP04dVihSjK/ZOtnTyK0mpJ/2j8sVY9v3HhVStuxhf5je367IDoQ9Q4
	 jyw2W91P2Fb6DhpKQSpJ6y53KWFS17axMgmBerSoMfbgLP6Njjf+h8b7CW4h4rSV7J
	 i7VbiQ0lJAhkQ==
Date: Wed, 16 Dec 2026 14:55:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Jon Mason <jdmason@kudzu.us>,
	NTB Mailing List <linux-ntb@googlegroups.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Vinod Koul <vkoul@kernel.org>
Subject: Re: linux-next: manual merge of the ntb tree with the dmaengine tree
Message-ID: <7f6feed3-108e-40c8-a069-6dacc42d1b8c@sirena.org.uk>
References: <ayKmPbBY9DxfRRx1@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="X1JyPpJ1CCbVkMRl"
Content-Disposition: inline
In-Reply-To: <ayKmPbBY9DxfRRx1@sirena.org.uk>
X-Cookie: Auction:


--X1JyPpJ1CCbVkMRl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 02:54:57PM +0000, Mark Brown wrote:
> Hi all,
>=20
> Today's linux-next merge of the ntb tree got a conflict in:
>=20
>   drivers/ntb/ntb_transport.c
>=20
> between commit:
>=20
>   33be173da1099 ("dmaengine: change dmaengine_get_unmap_data() first arg =
to dma_chan")
>=20
> from the dmaengine tree and commit:
>=20
>   451041fcfc4be ("ntb: use dmaengine_get_dma_device() instead of chan->de=
vice->dev")
>=20
> from the ntb tree.

Sorry, meant to add a note that this is two updates of the same
dmaengine_get_unmap_data() which is a bit fun and probably ought to be
highlighted.

>=20
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
>=20
> diff --combined drivers/ntb/ntb_transport.c
> index e1cb55890d72b,b336dfc96c1f5..0000000000000
> --- a/drivers/ntb/ntb_transport.c
> +++ b/drivers/ntb/ntb_transport.c
> @@@ -1519,6 -1519,7 +1519,7 @@@ static int ntb_async_rx_submit(struct n
>   	struct ntb_transport_qp *qp =3D entry->qp;
>   	struct dma_chan *chan =3D qp->rx_dma_chan;
>   	struct dma_device *device;
> + 	struct device *dma_dev;
>   	size_t pay_off, buff_off, len;
>   	struct dmaengine_unmap_data *unmap;
>   	dma_cookie_t cookie;
> @@@ -1526,39 -1527,39 +1527,39 @@@
>  =20
>   	len =3D entry->len;
>   	device =3D chan->device;
> + 	dma_dev =3D dmaengine_get_dma_device(chan);
>   	pay_off =3D (size_t)offset & ~PAGE_MASK;
>   	buff_off =3D (size_t)buf & ~PAGE_MASK;
>  =20
>   	if (!is_dma_copy_aligned(device, pay_off, buff_off, len))
>   		goto err;
>  =20
>  -	unmap =3D dmaengine_get_unmap_data(dma_dev, 2, GFP_NOWAIT);
>  +	unmap =3D dmaengine_get_unmap_data(chan, 2, GFP_NOWAIT);
>   	if (!unmap)
>   		goto err;
>  =20
>   	unmap->len =3D len;
> - 	unmap->addr[0] =3D dma_map_phys(device->dev, virt_to_phys(offset),
> + 	unmap->addr[0] =3D dma_map_phys(dma_dev, virt_to_phys(offset),
>   				      len, DMA_TO_DEVICE, 0);
> - 	if (dma_mapping_error(device->dev, unmap->addr[0]))
> + 	if (dma_mapping_error(dma_dev, unmap->addr[0]))
>   		goto err_get_unmap;
>  =20
>   	unmap->to_cnt =3D 1;
>  =20
> - 	unmap->addr[1] =3D dma_map_phys(device->dev, virt_to_phys(buf),
> + 	unmap->addr[1] =3D dma_map_phys(dma_dev, virt_to_phys(buf),
>   				      len, DMA_FROM_DEVICE, 0);
> - 	if (dma_mapping_error(device->dev, unmap->addr[1]))
> + 	if (dma_mapping_error(dma_dev, unmap->addr[1]))
>   		goto err_get_unmap;
>  =20
>   	unmap->from_cnt =3D 1;
>  =20
> - 	txd =3D device->device_prep_dma_memcpy(chan, unmap->addr[1],
> - 					     unmap->addr[0], len,
> - 					     DMA_PREP_INTERRUPT);
> + 	txd =3D dmaengine_prep_dma_memcpy(chan, unmap->addr[1],
> + 					unmap->addr[0], len,
> + 					DMA_PREP_INTERRUPT);
>   	if (!txd)
>   		goto err_get_unmap;
>  =20
> - 	txd->callback_result =3D ntb_rx_copy_callback;
> - 	txd->callback_param =3D entry;
> + 	dmaengine_desc_set_callback(txd, NULL, ntb_rx_copy_callback, entry);
>   	dma_set_unmap(txd, unmap);
>  =20
>   	cookie =3D dmaengine_submit(txd);
> @@@ -1856,6 -1857,7 +1857,7 @@@ static int ntb_async_tx_submit(struct n
>   {
>   	struct dma_async_tx_descriptor *txd;
>   	struct dma_chan *chan =3D qp->tx_dma_chan;
> + 	struct device *dma_dev =3D dmaengine_get_dma_device(chan);
>   	struct dma_device *device;
>   	size_t len =3D entry->len;
>   	void *buf =3D entry->buf;
> @@@ -1872,25 -1874,24 +1874,24 @@@
>   	if (!is_dma_copy_aligned(device, buff_off, dest_off, len))
>   		goto err;
>  =20
>  -	unmap =3D dmaengine_get_unmap_data(dma_dev, 1, GFP_NOWAIT);
>  +	unmap =3D dmaengine_get_unmap_data(chan, 1, GFP_NOWAIT);
>   	if (!unmap)
>   		goto err;
>  =20
>   	unmap->len =3D len;
> - 	unmap->addr[0] =3D dma_map_phys(device->dev, virt_to_phys(buf),
> + 	unmap->addr[0] =3D dma_map_phys(dma_dev, virt_to_phys(buf),
>   				      len, DMA_TO_DEVICE, 0);
> - 	if (dma_mapping_error(device->dev, unmap->addr[0]))
> + 	if (dma_mapping_error(dma_dev, unmap->addr[0]))
>   		goto err_get_unmap;
>  =20
>   	unmap->to_cnt =3D 1;
>  =20
> - 	txd =3D device->device_prep_dma_memcpy(chan, dest, unmap->addr[0], len,
> - 					     DMA_PREP_INTERRUPT);
> + 	txd =3D dmaengine_prep_dma_memcpy(chan, dest, unmap->addr[0], len,
> + 					DMA_PREP_INTERRUPT);
>   	if (!txd)
>   		goto err_get_unmap;
>  =20
> - 	txd->callback_result =3D ntb_tx_copy_callback;
> - 	txd->callback_param =3D entry;
> + 	dmaengine_desc_set_callback(txd, NULL, ntb_tx_copy_callback, entry);
>   	dma_set_unmap(txd, unmap);
>  =20
>   	cookie =3D dmaengine_submit(txd);
> @@@ -2026,6 -2027,7 +2027,7 @@@ ntb_transport_create_queue(void *data,=20
>   	struct ntb_transport_qp *qp;
>   	u64 qp_bit;
>   	unsigned int free_queue;
> + 	struct device *tx_dev;
>   	dma_cap_mask_t dma_mask;
>   	int node;
>   	int i;
> @@@ -2089,11 -2091,12 +2091,12 @@@
>  =20
>   	qp->tx_mw_dma_addr =3D 0;
>   	if (qp->tx_dma_chan) {
> + 		tx_dev =3D dmaengine_get_dma_device(qp->tx_dma_chan);
>   		qp->tx_mw_dma_addr =3D
> - 			dma_map_resource(qp->tx_dma_chan->device->dev,
> + 			dma_map_resource(tx_dev,
>   					 qp->tx_mw_phys, qp->tx_mw_size,
>   					 DMA_FROM_DEVICE, 0);
> - 		if (dma_mapping_error(qp->tx_dma_chan->device->dev,
> + 		if (dma_mapping_error(tx_dev,
>   				      qp->tx_mw_dma_addr)) {
>   			qp->tx_mw_dma_addr =3D 0;
>   			goto err1;
> @@@ -2142,7 -2145,7 +2145,7 @@@ err1
>   	while ((entry =3D ntb_list_rm(&qp->ntb_rx_q_lock, &qp->rx_free_q)))
>   		kfree(entry);
>   	if (qp->tx_mw_dma_addr)
> - 		dma_unmap_resource(qp->tx_dma_chan->device->dev,
> + 		dma_unmap_resource(tx_dev,
>   				   qp->tx_mw_dma_addr, qp->tx_mw_size,
>   				   DMA_FROM_DEVICE, 0);
>   	if (qp->tx_dma_chan)
> @@@ -2192,7 -2195,7 +2195,7 @@@ void ntb_transport_free_queue(struct nt
>   		dma_sync_wait(chan, qp->last_cookie);
>   		dmaengine_terminate_all(chan);
>  =20
> - 		dma_unmap_resource(chan->device->dev,
> + 		dma_unmap_resource(dmaengine_get_dma_device(chan),
>   				   qp->tx_mw_dma_addr, qp->tx_mw_size,
>   				   DMA_FROM_DEVICE, 0);
>  =20



--X1JyPpJ1CCbVkMRl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsipnQACgkQJNaLcl1U
h9Ax+gf9Ee9DEkTO8mj1gCXWwciI0fyPObAo/D9/4ZIqV2/uV6LBLteO5uPlIGNF
ddBbZYpX5AJWAUKG/VjAFAqB5MzLCxpynkllutNHsoUv46ZYK205Rgq4BpuvTNhC
KZhb5ZwQUHdFgNoouckChjogV/gHtMIunXyQbXyfBL84eXP5rkQyGaQXtuxrQ/Xu
tbMPgA6YANG0Z/DCtT9HWj+wfeZGRYBc4dfm6jrnVVC3ZJdI8aGLO1yWQ9PuB/x8
3No2fbkO6yE5Ns3XkBjqMvMQRvy2mY7Epdm8/2pHIwZ6I/Ek4WI0vwjkEeswRi0F
Rv+RZorJyrBNsXnVu0CCsht/6ePmoA==
=/vPI
-----END PGP SIGNATURE-----

--X1JyPpJ1CCbVkMRl--
