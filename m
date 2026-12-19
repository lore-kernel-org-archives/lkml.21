Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681481;
	b=xib7iSk0PCUOsFx2c7Q98LG2A78cgWOU9K3zRdvh5wSBW0nV43jxshl+IlaB0dyZT0de
	 L4mCusJMo7Vjt+CQGtlZ/hcRn5jTRU3IGntDTtxM4deISyKxVJG1D6FMBeW7ZGRmDz1mV
	 o0vjJZdgGRBbOgsgCoVPNIAPr7GV2IuyBeHEr/CfmL4I8dMVRAElRfb9K9KgjYwz5xVaf
	 d4hgcz9CgWrNlj2CmGByCD7CtnMlvwLbE+AcPye4fyT6Qc3hHBCyXqclSqgIoaRtRX+3a
	 fesnsQ8GPFU6c2B6CM7zsI8f289sGTdiOzKUcC8RfZLt0cuByZ4YUnsInNEoNiVnRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681481;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EQmc648uidwXDRo3v7pQEE3AYcJrkvKGz2uxuE+05b4=;
	b=ojNfRgoYv/pdCzGoefUeybDcFLzMXza84LbuBiIWcPGaM0AQ6j2jOwfHeOXI0VLRmHrl
	 EVnMLIrwqWLbIRURLjOAH6Fi2pZtSWoLk1SKRU3oikUwyVCnl8kmb8976w57lw2p7gxRk
	 cpy+hTmh9XXMCEnrn16r0gH/RMj8gDfeiw97BHyTuHWPLbFXqlNwDiYWQL6efbyYJHn4c
	 UcbJmplA3kiJRdRJqBYyaFm/vPxgmyAHv48tYynfZ0rSQpnWIeuyDfe6s/cEEP77fzkOm
	 Y7bEVejBZfA8Slpo3aVP3QyXSIXipZLsSsP79ubgx2t6K7qK71VAV5xntiYxS4IA2Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARXrxour;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2504606A32F;
	Sat, 19 Dec 2026 11:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARXrxour
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F901F000D9;
	Sat, 19 Dec 2026 11:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681481;
	bh=EQmc648uidwXDRo3v7pQEE3AYcJrkvKGz2uxuE+05b4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ARXrxournlgbVVAFtjrHq/GAuhKy3+Y3ILOUmIPst7PAV88abiUNN91KyTUmz6gF5
	 2ji1trbygC8LueZj+YtmfT/N4q8LK886dM0JxhjhVucPnridYGjoy/7cx7Xl95c8EK
	 csW/B/l7BMr+GjoQVK7u+fo34FU0awEq/EhfCuCo6ximd935gtqEBc/6uPXWEXlbBt
	 UR97rCVlW5iFF5eLLztSB+mRaooasI9pqB2GoKERCtv6e3QsYVGVspH3dhmNOlhCj0
	 HRC5ssCSklY1Z9QhkH464DQh8PlTZRAEnFe1iuqimM3IEWZ1T1bxLSHyhaZdIX0Dzb
	 Yc9RA1w+8njcA==
Date: Sat, 19 Dec 2026 12:57:59 +0100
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
Subject: Re: [PATCH 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
Message-ID: <ayZxR_p67epCvZUO@lore-desk>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
 <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-2-096e614051a9@gmail.com>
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
	protocol="application/pgp-signature"; boundary="JfyikwhWqINxrKqM"
Content-Disposition: inline
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-2-096e614051a9@gmail.com>

--JfyikwhWqINxrKqM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 18, Ryan Brue wrote:
> During a WoWLAN suspend the TX worker keeps running and takes the chip
> back from the firmware. Every MCU command in mt7615_resume() then times
> out after 20 s, and the resume hangs. Park the worker across suspend, as
> the mt7615 PCIe driver does.
>=20
> Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
> ---
>  drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/n=
et/wireless/mediatek/mt76/mt7615/sdio.c
> index 51cfd5951cc5..3b40c4be089b 100644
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
> @@ -239,6 +245,7 @@ static int mt7663s_resume(struct device *dev)
>  	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
> =20
>  	err =3D mt7615_mcu_set_drv_ctrl(mdev);
> +	mt76_worker_enable(&mdev->mt76.tx_worker);

why not before mt7615_mcu_set_drv_ctrl()?

Regards,
Lorenzo

>  	if (err)
>  		return err;
> =20
>=20
> --=20
> 2.56.1
>=20

--JfyikwhWqINxrKqM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZxRwAKCRA6cBh0uS2t
rNniAQCZVRQVBmBLWuRDwsfII3rhl0E2Lx77ZF09dY8UJfi9zwEAzqGTeYfjXjuY
hdOKglRY+WLxSeP0T7YVBRYDMpCjigk=
=hSjI
-----END PGP SIGNATURE-----

--JfyikwhWqINxrKqM--
