Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432897;
	b=IfRfWXfn9OYihDt8sfAdclzDlfxhkrhzmv/mc3V/sF1KgZUCPLW8MgwhDJWleSIXMpVN
	 LKyAs4Iizdg/LIjg6RSiWUIm1paKLaUtYwtn6g0BgbZe0EupFjZUdlJr/j6IA6WcA0Yy2
	 F0eCMmxoZNOv7R5qW9LzhZSWJphIXxvvdbh/3ItDhdmXl3HkHNwmInzKBYCa9CDLXtfCz
	 5V1dn+fA23i469wFyWqVeO6a8Nb7SrLlDG6NWJBLUf9Iv8AAZ8iIoLcSgPT2/BUN5Vc7d
	 azeVkbEVGDmv4LaZZKz8KtqYbCCz3RWhZ2CEnzgjd3Ive+dmpPyZQu1Me/OUdZK0UBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=wocDRyJcJYDbxuyJH8AFWBNRKTsxwSZvhrmwJc9Kw7k=;
	b=vSbMrR/c2YfkXrYdp7v5B/SAVxE/LtpW5nhvpAw7BNKf1p7TkQXn9+oUf46CI1eYM3mw
	 pWYfaHEYrwsR2KBFDglLzdFbXe3QqWUR4qwVLlawfUN5u5KRcWN49IQkAm6KriP0TVpQn
	 crFL+sg3WkMDGfg/ToxGERs4b2ztjnwBjPpI5qol1KL8NYMH66FLmRR/JRANjIAOQhgkT
	 DOOSo+F92PupwRVxUCObzYth/GVQgUasdEUnDlP9i3setd2iP67VGS6a1w8uMfIMcUD7n
	 caXcCJDHzfZLKa3Kp04Ok1EpAskLtj+yJ26zJneJlJTOz0dUUtqcOasv25lFBQF+TOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmumWE97;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586DF606A336;
	Wed, 16 Dec 2026 14:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmumWE97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CF6F1F00936;
	Wed, 16 Dec 2026 14:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432896;
	bh=wocDRyJcJYDbxuyJH8AFWBNRKTsxwSZvhrmwJc9Kw7k=;
	h=Date:From:To:Cc:Subject;
	b=LmumWE97b6nmKm4WNcUEIxEjBIbvRrAVzIKKPB4y+SknnyPfLtFn+yNgVW9swWuoA
	 FgS9F9UIPTVp8nN+Qr8SusBNDwMmIFoJgrBdAph4+boRjGyvIc3aqImhNPB52YaBuV
	 roH3uCXT5UyYmb/YUp+6SZkBJqzUBtHpFy/IKx8RqoXGz0sUgrj7ubUlfWZZKOlDH/
	 O69+nJgAOrwbdjWGNyMM+F1aRSHQWxgytzeA17hVr91RWPrmvWu6k1vLqubPMNWpih
	 1H9Dd8abTPSJiUuyNZ11ByCXKqz/UuqYVWLyqX7i6sEH7V3j/ZnVzgnOhUYnr3aORa
	 PkPuto3uytgeg==
Date: Wed, 16 Dec 2026 14:54:53 +0000
From: Mark Brown <broonie@kernel.org>
To: Jon Mason <jdmason@kudzu.us>,
	NTB Mailing List <linux-ntb@googlegroups.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Vinod Koul <vkoul@kernel.org>
Subject: linux-next: manual merge of the ntb tree with the dmaengine tree
Message-ID: <ayKmPbBY9DxfRRx1@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="hTknKgUM+YTEM8eL"
Content-Disposition: inline


--hTknKgUM+YTEM8eL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the ntb tree got a conflict in:

  drivers/ntb/ntb_transport.c

between commit:

  33be173da1099 ("dmaengine: change dmaengine_get_unmap_data() first arg to=
 dma_chan")

=66rom the dmaengine tree and commit:

  451041fcfc4be ("ntb: use dmaengine_get_dma_device() instead of chan->devi=
ce->dev")

=66rom the ntb tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/ntb/ntb_transport.c
index e1cb55890d72b,b336dfc96c1f5..0000000000000
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@@ -1519,6 -1519,7 +1519,7 @@@ static int ntb_async_rx_submit(struct n
  	struct ntb_transport_qp *qp =3D entry->qp;
  	struct dma_chan *chan =3D qp->rx_dma_chan;
  	struct dma_device *device;
+ 	struct device *dma_dev;
  	size_t pay_off, buff_off, len;
  	struct dmaengine_unmap_data *unmap;
  	dma_cookie_t cookie;
@@@ -1526,39 -1527,39 +1527,39 @@@
 =20
  	len =3D entry->len;
  	device =3D chan->device;
+ 	dma_dev =3D dmaengine_get_dma_device(chan);
  	pay_off =3D (size_t)offset & ~PAGE_MASK;
  	buff_off =3D (size_t)buf & ~PAGE_MASK;
 =20
  	if (!is_dma_copy_aligned(device, pay_off, buff_off, len))
  		goto err;
 =20
 -	unmap =3D dmaengine_get_unmap_data(dma_dev, 2, GFP_NOWAIT);
 +	unmap =3D dmaengine_get_unmap_data(chan, 2, GFP_NOWAIT);
  	if (!unmap)
  		goto err;
 =20
  	unmap->len =3D len;
- 	unmap->addr[0] =3D dma_map_phys(device->dev, virt_to_phys(offset),
+ 	unmap->addr[0] =3D dma_map_phys(dma_dev, virt_to_phys(offset),
  				      len, DMA_TO_DEVICE, 0);
- 	if (dma_mapping_error(device->dev, unmap->addr[0]))
+ 	if (dma_mapping_error(dma_dev, unmap->addr[0]))
  		goto err_get_unmap;
 =20
  	unmap->to_cnt =3D 1;
 =20
- 	unmap->addr[1] =3D dma_map_phys(device->dev, virt_to_phys(buf),
+ 	unmap->addr[1] =3D dma_map_phys(dma_dev, virt_to_phys(buf),
  				      len, DMA_FROM_DEVICE, 0);
- 	if (dma_mapping_error(device->dev, unmap->addr[1]))
+ 	if (dma_mapping_error(dma_dev, unmap->addr[1]))
  		goto err_get_unmap;
 =20
  	unmap->from_cnt =3D 1;
 =20
- 	txd =3D device->device_prep_dma_memcpy(chan, unmap->addr[1],
- 					     unmap->addr[0], len,
- 					     DMA_PREP_INTERRUPT);
+ 	txd =3D dmaengine_prep_dma_memcpy(chan, unmap->addr[1],
+ 					unmap->addr[0], len,
+ 					DMA_PREP_INTERRUPT);
  	if (!txd)
  		goto err_get_unmap;
 =20
- 	txd->callback_result =3D ntb_rx_copy_callback;
- 	txd->callback_param =3D entry;
+ 	dmaengine_desc_set_callback(txd, NULL, ntb_rx_copy_callback, entry);
  	dma_set_unmap(txd, unmap);
 =20
  	cookie =3D dmaengine_submit(txd);
@@@ -1856,6 -1857,7 +1857,7 @@@ static int ntb_async_tx_submit(struct n
  {
  	struct dma_async_tx_descriptor *txd;
  	struct dma_chan *chan =3D qp->tx_dma_chan;
+ 	struct device *dma_dev =3D dmaengine_get_dma_device(chan);
  	struct dma_device *device;
  	size_t len =3D entry->len;
  	void *buf =3D entry->buf;
@@@ -1872,25 -1874,24 +1874,24 @@@
  	if (!is_dma_copy_aligned(device, buff_off, dest_off, len))
  		goto err;
 =20
 -	unmap =3D dmaengine_get_unmap_data(dma_dev, 1, GFP_NOWAIT);
 +	unmap =3D dmaengine_get_unmap_data(chan, 1, GFP_NOWAIT);
  	if (!unmap)
  		goto err;
 =20
  	unmap->len =3D len;
- 	unmap->addr[0] =3D dma_map_phys(device->dev, virt_to_phys(buf),
+ 	unmap->addr[0] =3D dma_map_phys(dma_dev, virt_to_phys(buf),
  				      len, DMA_TO_DEVICE, 0);
- 	if (dma_mapping_error(device->dev, unmap->addr[0]))
+ 	if (dma_mapping_error(dma_dev, unmap->addr[0]))
  		goto err_get_unmap;
 =20
  	unmap->to_cnt =3D 1;
 =20
- 	txd =3D device->device_prep_dma_memcpy(chan, dest, unmap->addr[0], len,
- 					     DMA_PREP_INTERRUPT);
+ 	txd =3D dmaengine_prep_dma_memcpy(chan, dest, unmap->addr[0], len,
+ 					DMA_PREP_INTERRUPT);
  	if (!txd)
  		goto err_get_unmap;
 =20
- 	txd->callback_result =3D ntb_tx_copy_callback;
- 	txd->callback_param =3D entry;
+ 	dmaengine_desc_set_callback(txd, NULL, ntb_tx_copy_callback, entry);
  	dma_set_unmap(txd, unmap);
 =20
  	cookie =3D dmaengine_submit(txd);
@@@ -2026,6 -2027,7 +2027,7 @@@ ntb_transport_create_queue(void *data,=20
  	struct ntb_transport_qp *qp;
  	u64 qp_bit;
  	unsigned int free_queue;
+ 	struct device *tx_dev;
  	dma_cap_mask_t dma_mask;
  	int node;
  	int i;
@@@ -2089,11 -2091,12 +2091,12 @@@
 =20
  	qp->tx_mw_dma_addr =3D 0;
  	if (qp->tx_dma_chan) {
+ 		tx_dev =3D dmaengine_get_dma_device(qp->tx_dma_chan);
  		qp->tx_mw_dma_addr =3D
- 			dma_map_resource(qp->tx_dma_chan->device->dev,
+ 			dma_map_resource(tx_dev,
  					 qp->tx_mw_phys, qp->tx_mw_size,
  					 DMA_FROM_DEVICE, 0);
- 		if (dma_mapping_error(qp->tx_dma_chan->device->dev,
+ 		if (dma_mapping_error(tx_dev,
  				      qp->tx_mw_dma_addr)) {
  			qp->tx_mw_dma_addr =3D 0;
  			goto err1;
@@@ -2142,7 -2145,7 +2145,7 @@@ err1
  	while ((entry =3D ntb_list_rm(&qp->ntb_rx_q_lock, &qp->rx_free_q)))
  		kfree(entry);
  	if (qp->tx_mw_dma_addr)
- 		dma_unmap_resource(qp->tx_dma_chan->device->dev,
+ 		dma_unmap_resource(tx_dev,
  				   qp->tx_mw_dma_addr, qp->tx_mw_size,
  				   DMA_FROM_DEVICE, 0);
  	if (qp->tx_dma_chan)
@@@ -2192,7 -2195,7 +2195,7 @@@ void ntb_transport_free_queue(struct nt
  		dma_sync_wait(chan, qp->last_cookie);
  		dmaengine_terminate_all(chan);
 =20
- 		dma_unmap_resource(chan->device->dev,
+ 		dma_unmap_resource(dmaengine_get_dma_device(chan),
  				   qp->tx_mw_dma_addr, qp->tx_mw_size,
  				   DMA_FROM_DEVICE, 0);
 =20

--hTknKgUM+YTEM8eL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsipjwACgkQJNaLcl1U
h9DrWAf+PK5or+6iV3dVvVjQuQuGpKji41l6Ol9Hz+Gj8HrCWDS1RqCr6gT4Qm/r
Ic3gSuXvgnbDqTvvJyY3WNlUg//+LgHsdiucrGCgSrWkdFevP+Yhi3g3gKFgBhUM
T8nf9tXMJvocqKfVcMd412aMkQmXfVtmau5o5VI8xBZRwTRjgcFY7+TSaWEkKaPl
wYqIs4WWp5CG90xG+/hHMUu6xp/ph6y+ijamewZmedyLBSMXcAvXVhjw6Uj93f3m
TO5WPOxxZVmP0tpswQ7OtShBxS5xKJecuh6C4UOXs/FvY3Y6+xmVPuDLulQdNLCe
6YhVgkSfEzY9a3hzUby4YQESfu+vzQ==
=IkJz
-----END PGP SIGNATURE-----

--hTknKgUM+YTEM8eL--
