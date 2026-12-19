Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682168;
	b=skc97bFA7Fum0m4GpalL2Pf88WBD7THbzFjr2RSpTqWhSIDAvFD61t0TCNLgtQTkzD+x
	 8nk48uzoHUwqjGjYa2NPo0nAbxyKiFWLeWGq5jxnBPqW8DQ19dUKiva0tVQt3I3yz52Lp
	 K2++afEMP5BWOQ0IMS1pB8KgZ/8DN7y+aarzc9iGFpEhURiWupJgHs8rHbrc7TTA+s8Kc
	 OT1xCcw1nuEbkf1cH5YHUSBwhyHgp+Ron2KolVMkEZ8TAOh02vCNr70LjenLxW2Wkr112
	 mpD5boQXiT+rEfv/ut0f1agqQ59ye7oYuFOE1X9gKQ2K70AUxBIUQwVXazp2A/AMGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682168;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qcYVLNvmNmzpU7lArnFczuT8j8h1pVRzRUbSSFCUC1w=;
	b=xveW3po3UspT/ENJEHJTwCdZwfu9tnJhcfRqZTK907LfUWE6TJOhVD8Kjid03BGlsjiL
	 Nx3da87g137utRLk5Ig7wRKqgE4nwVcoIRvqMBEgxzqAFSmEQNAW9zFMoEz/HKXAGzlgC
	 4HLN3mH0/2WdoVAlKBTYiNzrxWyH4ShWJi04ONHPWkiV6aG8z02TNGLluRMdK6tXv+gog
	 oLV5TDaxWCsrYj1R24vOZkBPbN1HVudoL/2Of/3hO0aP355q6ZA/wf+jdqMRfgyer0Nte
	 VBsvS21KVUMlH20jQtA72zAInrPdkrMZThDGZF7Ptv+9u4/0AHOwHQcdh/RIfFgvXYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJw9aaEk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAF4606A32F;
	Sat, 19 Dec 2026 12:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJw9aaEk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9033C1F000D9;
	Sat, 19 Dec 2026 12:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797682168;
	bh=qcYVLNvmNmzpU7lArnFczuT8j8h1pVRzRUbSSFCUC1w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YJw9aaEkEExF94WeLISHIZmaF7NPNcqVoBvPv/9Ec0HDknJZoOlpkz8GqNrphuGhe
	 l8FA12bSe91wuLXm1AKOepFcJKX0qa+BRIfTZeA6aEMP6Onr0ndqV7/wz8fuUVR7PZ
	 n1pkbOSmfaK7MYUG4+Ysb9D0T0m8IvnA2Bdd4dhqu8dItXF++6dOFkSBLg5u4U7oGM
	 AfMRkmMuwL0Gmcw/HTTZx007/5Mg9+vokBtFSGj7vHZ+osNJZg/PASV6lgZE1sfuro
	 /ZWqppZ28AwwnC5Bouw9eF1jMdTZrJrM0lpU7VOuXxuLgSxptBvCTV4W/ydIuTwGDL
	 sb4yzIO0xUacw==
Date: Sat, 19 Dec 2026 13:09:25 +0100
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
Subject: Re: [PATCH 3/4] wifi: mt76: mt7615: keep the rate and stats works
 off a suspended chip
Message-ID: <ayZz9bgASf9vcxqi@lore-desk>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
 <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-3-096e614051a9@gmail.com>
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
	protocol="application/pgp-signature"; boundary="pEJc3H0NL1q2syYd"
Content-Disposition: inline
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-3-096e614051a9@gmail.com>

--pEJc3H0NL1q2syYd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The firmware doesn't answer MCU commands during a WoWLAN suspend, but the
> rate work and the SDIO stat worker can still send some. Each waits 20 s
> with the driver mutex held, which blocks the resume. Skip both while
> suspended, and clear the flag if the suspend or the resume fails, so that
> they don't stay off.
>=20
> Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
> ---
>  drivers/net/wireless/mediatek/mt76/mt7615/main.c    |  4 ++++
>  .../net/wireless/mediatek/mt76/mt7615/usb_sdio.c    | 21 +++++++++++++++=
++----
>  2 files changed, 21 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/n=
et/wireless/mediatek/mt76/mt7615/main.c
> index f526e86021b2..f6b92022937c 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
> @@ -1288,6 +1288,9 @@ static int mt7615_suspend(struct ieee80211_hw *hw,
>  	if (!mt7615_dev_running(dev))
>  		err =3D mt76_connac_mcu_set_hif_suspend(&dev->mt76, true, true);
> =20
> +	if (err < 0)
> +		clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);

this can occur just if (!mt7615_dev_running()), right? Please add it in that
block

> +
>  	mt7615_mutex_release(dev);
> =20
>  	return err;
> @@ -1319,6 +1322,7 @@ static int mt7615_resume(struct ieee80211_hw *hw)
> =20
>  		err =3D mt76_connac_mcu_set_hif_suspend(&dev->mt76, false, true);
>  		if (err < 0) {
> +			clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
>  			mt7615_mutex_release(dev);
>  			return err;
>  		}
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c b/drive=
rs/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
> index 9525d8062b44..2a838eb30dcb 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
> @@ -128,6 +128,11 @@ static int mt7663_usb_sdio_set_rates(struct mt7615_d=
ev *dev,
>  	return 0;
>  }
> =20
> +static bool mt7663_usb_sdio_suspended(struct mt7615_dev *dev)
> +{
> +	return test_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
> +}
> +
>  static void mt7663_usb_sdio_rate_work(struct work_struct *work)
>  {
>  	struct mt7615_wtbl_rate_desc *wrd, *wrd_next;
> @@ -145,9 +150,13 @@ static void mt7663_usb_sdio_rate_work(struct work_st=
ruct *work)
>  	list_for_each_entry_safe(wrd, wrd_next, &wrd_list, node) {
>  		list_del(&wrd->node);
> =20
> -		mt7615_mutex_acquire(dev);
> -		mt7663_usb_sdio_set_rates(dev, wrd);
> -		mt7615_mutex_release(dev);
> +		/* MT76_STATE_SUSPEND changes under the mutex: check it again. */
> +		if (!mt7663_usb_sdio_suspended(dev)) {

I guess it is enough to check it inside mt7615_mutex_acquire() critical sec=
tion
since MT76_STATE_SUSPEND is set holding the mutex.

> +			mt7615_mutex_acquire(dev);
> +			if (!mt7663_usb_sdio_suspended(dev))
> +				mt7663_usb_sdio_set_rates(dev, wrd);
> +			mt7615_mutex_release(dev);
> +		}
> =20
>  		kfree(wrd);
>  	}
> @@ -157,8 +166,12 @@ bool mt7663_usb_sdio_tx_status_data(struct mt76_dev =
*mdev, u8 *update)
>  {
>  	struct mt7615_dev *dev =3D container_of(mdev, struct mt7615_dev, mt76);
> =20
> +	if (mt7663_usb_sdio_suspended(dev))
> +		return false;

same here.

Regards,
Lorenzo

> +
>  	mt7615_mutex_acquire(dev);
> -	mt7615_mac_sta_poll(dev);
> +	if (!mt7663_usb_sdio_suspended(dev))
> +		mt7615_mac_sta_poll(dev);
>  	mt7615_mutex_release(dev);
> =20
>  	return false;
>=20
> --=20
> 2.56.1
>=20

--pEJc3H0NL1q2syYd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZz9QAKCRA6cBh0uS2t
rBLaAQCaC1SnAzDXdIkjGf8HNB2QW836qL3wwLz2E6YEeH9VKgEA9BuNqsMhEgoD
PS65DOwsrYZNM0EP6uQFsIctpMLo6ww=
=k0q5
-----END PGP SIGNATURE-----

--pEJc3H0NL1q2syYd--
