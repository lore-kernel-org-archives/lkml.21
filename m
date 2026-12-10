Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890626;
	b=qq+rAS+9kccQR+vF/guB5FwIoBZqYNHBlcpXnnyj+pwI6VPb/ZsNIcsBPrMahQ9t5KvF
	 tGOxAM7SIgYcLqrjuRlL5QY5SMlaY3/8z3as5VjqzHfDIxv1Cfs8my6ZXuxyiApFBS22Q
	 amcmnPqhSsHaz7V1bYMjzVd6y6ZOiQ0PQ/4eFoTZl2MEaT+vXyodGaBP8t8qQ3PECHv0Q
	 u7+rPiR1jA697uSmDUoFCN9Exz/ZIkQvdlUnc8s3ZRlwk0nDg9SoMGCxwkROA/xYpm2dn
	 QvV1X9Gt6Drow4jC3qsPDTVxWruCoIhyTqYR/akwwmu7kIYTnw3fBySfj6xG+SwAhew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890626;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/n8C/ebra5jPo9H/bCj2gMVyM2OeQ+Xi7LPSrXe68VA=;
	b=3kqqFihBqpe3JbK3zW/JNjm78nMhzEwbKgvyNOmlNVuZyt1J2Mm/gCpQvEOF31uem2nQ
	 GO3Cs3IipPNgAr1KDdPYUXCN6Ryuyahazism+jSb8Nv5ezCtC4EZfZ06F8+68oTRXOxN0
	 dVZjmx5mAc8Ly56DVu+7a4A0qlFo7DBp/89ROUBm8KexkKgBqkArF5vwhHWfidTxzZMoQ
	 2R2DwTyls6FbQfWdtcxH7iB2751bpGUrnJK0vvEqKNwGvOMNgiPEhYnA6x7S2gi3Xfu7R
	 YMjTNU9gDUFE4bQOwiP0JP8K1t3bbeS2AqtbAUHAVakmaAd077OrOEzBD9sUEsC4gsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJDpf7Nv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FD1606A31D;
	Thu, 10 Dec 2026 08:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJDpf7Nv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 184551F00A07;
	Thu, 10 Dec 2026 08:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890626;
	bh=/n8C/ebra5jPo9H/bCj2gMVyM2OeQ+Xi7LPSrXe68VA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lJDpf7Nvi0rneXndmhlsvIB8fPdIuqL/gblTbobffnZ+tRp3W9gFfqTxFdDDJN3PT
	 qgjKmR1NqFAtKudsROenvpaxytg7Ezsck69wlFebIFYXD5S2Fba8HIyDr9bJ2q9oa7
	 ldkCeAxf4qQwh0wEY8o4iT2eTROPoJhmD3Hu3YOtVR9ZpF/AXPmE35vTeB2rHUOVRG
	 HrOxqX8AJHwzLIYXgclWuGNsOvaCYOXWEvMBajU5EZOzQfHGssVo4E6gFo7tYsXUgU
	 G1KgtbI+YgLm3jv62kpStm/8wcFNMy//wAEAtUrMyfcs/R+A3dsY+sLCSgYMfVoOBE
	 rNoS+SfZ59m+Q==
Date: Thu, 10 Dec 2026 09:17:04 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH mt76-fixes v1 7/9] wifi: mt76: mt76x2u: don't calibrate
 the channel being scanned
Message-ID: <axpgAHlSpA9yld2O@lore-desk>
References: <20261210001619.110708-1-rosenp@gmail.com>
 <20261210001619.110708-8-rosenp@gmail.com>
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
	protocol="application/pgp-signature"; boundary="naTSiO8xlwabGJ7t"
Content-Disposition: inline
In-Reply-To: <20261210001619.110708-8-rosenp@gmail.com>

--naTSiO8xlwabGJ7t
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
> calibration while scanning. The calibration work runs every second
> regardless, finds channel_cal_done clear and calibrates the scan
> channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
> calibrations, about 1.15 s on an MT7612U, on a channel that the scan
> leaves again shortly after. A single-channel off-channel scan took 2.8 s
> instead of 1.5 s because of it.
>=20
> Skip the calibration work while scanning. mt76x02_sw_scan_complete()
> queues it again once the scan is done.
>=20
> Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/driver=
s/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
> index b63dd7f3ee80..b11a11f817d1 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
> @@ -47,9 +47,15 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
> =20
>  	mutex_lock(&dev->mt76.mutex);
> =20
> -	mt76x2u_phy_channel_calibrate(dev, false);
> -	mt76x2_phy_tssi_compensate(dev);
> -	mt76x2_phy_update_channel_gain(dev);
> +	/* Don't calibrate the channel being scanned: it is left again
> +	 * shortly, and the calibration stops the MAC for over a second.
> +	 * mt76x02_sw_scan_complete() queues this work again.
> +	 */
> +	if (!test_bit(MT76_SCANNING, &dev->mphy.state)) {
> +		mt76x2u_phy_channel_calibrate(dev, false);
> +		mt76x2_phy_tssi_compensate(dev);
> +		mt76x2_phy_update_channel_gain(dev);
> +	}
> =20
>  	mutex_unlock(&dev->mt76.mutex);
> =20
> --=20
> 2.56.1
>=20

--naTSiO8xlwabGJ7t
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxpgAAAKCRA6cBh0uS2t
rB8rAQCiRPDPtXIf9vS9n/ukczbGCeEGiyxCmL04tUKp441p3QD+IhsJkciTYKPy
aj22xnpGVr8PjnAChFbNmH+Go34OtgY=
=evKv
-----END PGP SIGNATURE-----

--naTSiO8xlwabGJ7t--
