Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276496;
	b=I+RpWaesI8vIF9T30Ju1zn8phSr0ST7gL9k6ED95z20i/R1QGPv95I7LLyzsOQGlkZLi
	 vwhzLm+KbJUPFmPKXRm37NWuj9QN8bkS/QuUkowsnnPmMnzxoRVRwOg9b+LUr+HNz+HEo
	 hyqbURRfkrIbnApK/oyGh8ZtnKMqDQeUmL7Q5p++kgd3fq+lkFiLrKPGaN/oYIMyKYh57
	 eL1GX5TE1V9OtUHGDMt9njFCKm/r2+IEd7T+s/gcbN1vDp3QzqpBMPxTPjBN9Q4brNiNU
	 DHVUa3lHdCcZvNmHDy1bVjFZrpJl97avnDjDr5Pq4KMt7cLKxTIdB1WeZ9m9wsZ/tVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276496;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CqRxQCMa3YMMN9F8weaoflVdwFZRL2hyuoRltax+O9A=;
	b=crVdlqUUiICXLD8vkvllrrY1F5wHg3WgnzxeCis4gNHHstLMhsNCjctZl3TdC2MZkBXC
	 d1aq2XKZ2KJ5rrFBw5LIM/q5fwgU94wHT8r2CSfR5mV5WnoHTHUBCSY1IApoeeb2MviDQ
	 Ikj7icg9L4L3mI0Cw4w5J0FXggYCRTtPIy698xT4EgIlWuQGWTdtq6MRY8fro17s6jQHf
	 TNCEahCNCE/TQigfU6lkoGVwg3p3L/ydZ/syMnQD9txedpyj0x+yYxhgRCTyvVuf24NEY
	 hXf5fJJFewzGm3sKqj18r3S+28igN1U+15kZKUgnhILEs7s8xKze09qbXfJv+ybsUgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPpK70rL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7B7606A31A;
	Sat, 26 Dec 2026 09:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPpK70rL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6CC1F000D9;
	Sat, 26 Dec 2026 09:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798276495;
	bh=CqRxQCMa3YMMN9F8weaoflVdwFZRL2hyuoRltax+O9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JPpK70rLCqJ0a0Wh+ot3RzvrBkTYXiZW0BZeYEa3ldWgEG7MSRqny5I7xEGF1C1Ta
	 fdDkmUHGAhBxSezlgArmYU8fBOeU41QqDh1U01DmM73zlf37fOp1olRDSBZVKI5yrp
	 EykfDeZcHpBFFnIzPSFHq+h1iNoQiA/+wzUYtkS0lDy2pMgfUGTyVx2wlECj4HDoVe
	 rp9cnCJYAGka8mt5nHSdN0U9Z3mlTv4/EViAd0bZtUgfgY6Jw4RxZ2F2npSsjeeRxe
	 aE4LR0qe6XihXq2O8k3tM6W7vIqOUvo94LrSz0F+nCVw8wyiAJNUI5ISumtU41EPxD
	 5XJLXFXEhJpdg==
Date: Sat, 26 Dec 2026 10:14:52 +0100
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
Subject: Re: [PATCH v2 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
Message-ID: <ay-FjKKCMPSlu-5G@lore-qca>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
 <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-2-1ee107d895d8@gmail.com>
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
	protocol="application/pgp-signature"; boundary="fR42qCXUSlmaNlRB"
Content-Disposition: inline
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-2-1ee107d895d8@gmail.com>

--fR42qCXUSlmaNlRB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> During a WoWLAN suspend the TX worker keeps running and takes the chip
> back from the firmware. Every MCU command in mt7615_resume() then times
> out after 20 s, and the resume hangs. Park the worker across suspend, as
> the mt7615 PCIe driver does.
>=20
> Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/n=
et/wireless/mediatek/mt76/mt7615/sdio.c
> index 51cfd5951cc5..c4806723892f 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
> @@ -201,20 +201,21 @@ static int mt7663s_suspend(struct device *dev)
>  	struct mt7615_dev *mdev =3D sdio_get_drvdata(func);
>  	int err;
> =20
> +	/* The TX worker would take the chip back from the firmware. */
> +	mt76_worker_disable(&mdev->mt76.tx_worker);
> +
>  	if (!test_bit(MT76_STATE_SUSPEND, &mdev->mphy.state) &&
>  	    mt7615_firmware_offload(mdev)) {
> -		int err;
> -
>  		err =3D mt76_connac_mcu_set_hif_suspend(&mdev->mt76, true, true);
>  		if (err < 0)
> -			return err;
> +			goto restore_tx_worker;
>  	}
> =20
>  	sdio_set_host_pm_flags(func, MMC_PM_KEEP_POWER);
> =20
>  	err =3D mt7615_mcu_set_fw_ctrl(mdev);
>  	if (err)
> -		return err;
> +		goto restore_tx_worker;
> =20
>  	mt76_worker_disable(&mdev->mt76.sdio.txrx_worker);
>  	mt76_worker_disable(&mdev->mt76.sdio.status_worker);
> @@ -226,6 +227,11 @@ static int mt7663s_suspend(struct device *dev)
>  	mt76_tx_status_check(&mdev->mt76, true);
> =20
>  	return 0;
> +
> +restore_tx_worker:
> +	mt76_worker_enable(&mdev->mt76.tx_worker);
> +
> +	return err;
>  }
> =20
>  static int mt7663s_resume(struct device *dev)
> @@ -234,6 +240,7 @@ static int mt7663s_resume(struct device *dev)
>  	struct mt7615_dev *mdev =3D sdio_get_drvdata(func);
>  	int err;
> =20
> +	mt76_worker_enable(&mdev->mt76.tx_worker);
>  	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
>  	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
>  	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
>=20
> --=20
> 2.56.1
>=20

--fR42qCXUSlmaNlRB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCay+FjAAKCRA6cBh0uS2t
rCJGAQCcB++JzhGPpuTmH2i4DZkM7i5oMxIdanBOkFOZpHX0HQD/dHn1h09f0wK6
niSs2pdwzo0Dj9JpZWe/+5vV5pM18Qo=
=HtiU
-----END PGP SIGNATURE-----

--fR42qCXUSlmaNlRB--
