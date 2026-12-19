Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681389;
	b=I9royvEHSfYQpGVqgf+K6GjguysR7UhWYzwqPgd8cP7BUeDEU7mKIWYx+5b2cM+seq4V
	 UyLisUdVdEWb0QosCTT7CI+UvAajzrYTYlGOmNOUjQRb39gqL64zurTCGx/zZ+xz3TpjK
	 n5+HWzpU5dK+OFeuxHBCnV8XZBLCMFDOzaWzrnYeWdRRqGNIqlFy4AsC3KrP1oJgiu5Cj
	 S0+Z/VQ4ZqtwreVOixmshreYgcsWNidTDQtMhrCh0jN3OBdbfAWEDjZl8zS0m+eaNBoj9
	 gfIC+/f+OPyqI56AVPoGimX0FCJ+mxuuSv46i07tcQ00vDgT9dvvCALztrhnxXbtEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681389;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ga+VlM06mfK2bBRwQo8g/nLxc2vcqgxtt8uz5YgyNIw=;
	b=EUfQxEVjhA7oy9aFQgxsC1koqYFkENyiqce41LiXzJc3XAVFtadu/B2aTIOrtyw67wbN
	 Cdktx/CRiq7eHgajeJlJXijuxkJ2gmlMe3Oinr0bE+6zS/7jxfi48GNzoeECmmsg0JGw1
	 wRTByW7rN7Qt1RdoEMlZjrpbv0IRsz/M1rkG8NDOCtMom1R2j4EXe52T6yTh5nuJtaJMy
	 fAr5taIvTcMbfafWalNWQpIIXYLOslae/GxVW5fNVKadWvDuNGEWsnsdAak2fHePlkd/I
	 JJBC65opDAas+UlUBfCuutOiDACBvH+m36jyLM3XOec/6fuSzmvFPZk+g7ws2lnvCnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7QtqtVH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03017606A32F;
	Sat, 19 Dec 2026 11:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7QtqtVH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166021F000D9;
	Sat, 19 Dec 2026 11:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681388;
	bh=ga+VlM06mfK2bBRwQo8g/nLxc2vcqgxtt8uz5YgyNIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i7QtqtVHWTuzrm1nsEURwpLm8YMvrzmtfD8fAhexcKAsg1DubSumJUduHm6AOmfyA
	 vrqmETYrhTJlCnoyoTrcrRCdez4iSSmcC390pu9FCi3Bf23Di96iLUSLBMijywn7OY
	 XD90dBs+rY+o+W1bU1FDwe1IbfJGCgkHX7CbdQzCS7DpTdPbH5rDQAF7n4kXDv6DJu
	 Dw8jG+AdM8ZsIci9pU3q7DPzTj6t9NAkfCbOfxGWZYEIkANCQ22JE5QHlGRVKtMZSg
	 UuCxR/Wtp8E976i3XcuSbZzpHXhqWHwz7qU8X7CWvLoqEDTiEB5Q8wXslgjhROX+yV
	 OiaU7GjGz9BAg==
Date: Sat, 19 Dec 2026 12:56:26 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Deren Wu <deren.wu@mediatek.com>,
	Wang Zhao <wang.zhao@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/4] wifi: mt76: sdio: initialize the wait queue for all
 SDIO drivers
Message-ID: <ayZw6l4eeYvkXiaH@lore-desk>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
 <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-1-096e614051a9@gmail.com>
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
	protocol="application/pgp-signature"; boundary="pnr9RmP2SbQyf3Re"
Content-Disposition: inline
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-1-096e614051a9@gmail.com>

--pnr9RmP2SbQyf3Re
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt76s_txrx_worker() wakes up sdio->wait while the chip is suspended, but
> only mt7921 initializes that wait queue, so a WoWLAN suspend crashes
> mt7663s in __wake_up(). Initialize it in mt76s_init() instead.
>=20
> Fixes: ca74b9b907f9 ("mt76: mt7921s: add reset support")
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7921/init.c | 2 --
>  drivers/net/wireless/mediatek/mt76/sdio.c        | 2 ++
>  2 files changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/init.c b/drivers/n=
et/wireless/mediatek/mt76/mt7921/init.c
> index 2a33c8f2a156..0c3d2f13df7f 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
> @@ -219,8 +219,6 @@ int mt7921_register_device(struct mt792x_dev *dev)
>  	mutex_init(&dev->pm.mutex);
>  	init_waitqueue_head(&dev->pm.wait);
>  	init_waitqueue_head(&dev->wait);
> -	if (mt76_is_sdio(&dev->mt76))
> -		init_waitqueue_head(&dev->mt76.sdio.wait);
>  	spin_lock_init(&dev->pm.txq_lock);
>  	INIT_DELAYED_WORK(&dev->mphy.mac_work, mt792x_mac_work);
>  	INIT_DELAYED_WORK(&dev->phy.scan_work, mt7921_scan_work);
> diff --git a/drivers/net/wireless/mediatek/mt76/sdio.c b/drivers/net/wire=
less/mediatek/mt76/sdio.c
> index 3aab588eb87f..e37f1531ced0 100644
> --- a/drivers/net/wireless/mediatek/mt76/sdio.c
> +++ b/drivers/net/wireless/mediatek/mt76/sdio.c
> @@ -656,6 +656,8 @@ int mt76s_init(struct mt76_dev *dev, struct sdio_func=
 *func,
>  	u32 host_max_cap;
>  	int err;
> =20
> +	init_waitqueue_head(&sdio->wait);
> +
>  	err =3D mt76_worker_setup(dev->hw, &sdio->status_worker,
>  				mt76s_status_worker, "sdio-status");
>  	if (err)
>=20
> --=20
> 2.56.1
>=20

--pnr9RmP2SbQyf3Re
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZw6gAKCRA6cBh0uS2t
rL65AP4wrW/mCxfYRxXsvUdkEMYhvW1vZdo9m7UrY+bl21oSUwD+I/TAuns8Ro3N
VfuczpuUNTCkP5yjLW0B62A0YmkYjgA=
=I3fQ
-----END PGP SIGNATURE-----

--pnr9RmP2SbQyf3Re--
