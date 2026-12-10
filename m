Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890529;
	b=aM9fBFiDoSLOeg5MVc2euz5W78YySBvNvmZNytmCOOZhDP55+9s2B7CTVdGNve/WdRc0
	 1SICcPR2RvRBbfrLXeKks/ZUNN2EO0G2qmz68F/PhcqPvKejbnQaoF4rHLSXzUPw/c1am
	 6YsdwhruMVVu2d8iyQgyUbf1PVYfK4CXG/WbzKcReFRVcBBv3Tdc/pqiVuNElAiLzlk55
	 yM9Th6wMGIvJnkLNTEXmnRLWEq1Yd/3xuBaPdCcxFFMTk6BGLied6lYM6xppWuEBueixU
	 mX99VmymDX7q3SQBDEBfcCCKULuukSeGmBHV3THmoYN1K/ResawZgvQdq6SOXJCeClA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890529;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dZGEPuyakvWDe7wMZ938t9DbcI9w8MMSYRQeQ04hjks=;
	b=U6rzWmiM9LTjBkYokpQn73jydCX9nKwflrqObwKQ8LnAkwdCH2s+Wc6wi616gt0XEiqw
	 N0p6k+TkyX4G69KFrauLFNbTvkHzk4mWgs26IJ1jXiTkXJ1nVhLEGrsBWJ96Mb8HK+HeA
	 n05nBwjDFL3RFv4RJ+dZyEZlS859x5I/ih4mx0+rJj1HLvsMe7cYgRlXzODqiB7sJg6Gr
	 Sq1HHeJBoF78xFZvyce6oYmx6AWMeGe4aRNtbZrhYXoOpRxf9bzV1yXLCol34q3j5jJd+
	 1a36BcA48xRrlySs0zOdSup5wLQSGjlg/VbIF6Ne635814ZpdV2IKYrI8V9xCO43xDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzJa5M1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173D5606A31A;
	Thu, 10 Dec 2026 08:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzJa5M1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260411F0092B;
	Thu, 10 Dec 2026 08:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890528;
	bh=dZGEPuyakvWDe7wMZ938t9DbcI9w8MMSYRQeQ04hjks=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XzJa5M1hvbCOqUeKNKYw07XHtyXZKf5JOHLMcBqFEnSY0IWTQDOj0wxnhOmBRIGQR
	 Qq+7PXZBJ7Dd2Fm2WNzvriIwfFUScp6xgeyaNiVrOBoGTi/tV+SCv0Y2Ml+EoXM2S/
	 N+0d8Lv0/j40tieoqGJA/NjEjWNimmjT1j43Ctcz+7lL0/loy2n3msTUlUg4IQR5cb
	 zekyEIqHj+C01+WKbkk/lDerSzO2DYkfzpOpfxWGeQf4OA3FhedwtKiAI6et40K2B/
	 lHJA58kK8UazZiFucq+pP6NSAWQKfVV19DkFhbZSS0zEv7dFor3r5HwBLclY4ImSxZ
	 h/4MHFpgIzyCg==
Date: Thu, 10 Dec 2026 09:15:26 +0100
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
Subject: Re: [PATCH mt76-fixes v1 1/9] wifi: mt76: mt76x02: keep frames with
 a bad FCS away from the station
Message-ID: <axpfntEUnHoayqIA@lore-desk>
References: <20261210001619.110708-1-rosenp@gmail.com>
 <20261210001619.110708-2-rosenp@gmail.com>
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
	protocol="application/pgp-signature"; boundary="keKqiefmRF5hxnrL"
Content-Disposition: inline
In-Reply-To: <20261210001619.110708-2-rosenp@gmail.com>

--keKqiefmRF5hxnrL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Frames with a bad FCS are only received while a monitor interface asks
> for them (FIF_FCSFAIL). mt76x02_mac_process_rx() flags them with
> RX_FLAG_FAILED_FCS_CRC, but it still assigns them to the station of
> their WCID and marks them for block ack reordering. mt76 reorders them
> before mac80211 sees the flag, so a sequence number from a corrupted
> frame moves the reorder window and makes the good frames after it look
> old.
>=20
> Don't look up the station for frames with a bad FCS, and don't mark
> frames without a station for reordering.
>=20
> On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
> interface with "flags fcsfail" made the AP lose 3.3% of the pings from
> the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
> are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
> 3.3% of the UDP packets were lost, and none with this, while the monitor
> still received about 3000 frames with the bad-FCS flag in every run.
>=20
> Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
> Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  .../net/wireless/mediatek/mt76/mt76x02_mac.c    | 17 +++++++++++++----
>  1 file changed, 13 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/n=
et/wireless/mediatek/mt76/mt76x02_mac.c
> index 158aa356b710..2a9b51c8e251 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
> @@ -809,9 +809,17 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, =
struct sk_buff *skb,
>  		status->flag |=3D RX_FLAG_IV_STRIPPED;
>  	}
> =20
> -	wcid =3D FIELD_GET(MT_RXWI_CTL_WCID, ctl);
> -	sta =3D mt76x02_rx_get_sta(&dev->mt76, wcid);
> -	status->wcid =3D mt76x02_rx_get_sta_wcid(sta, unicast);
> +	/*
> +	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
> +	 * interfaces. Keep them away from the station and its block ack
> +	 * reordering: a sequence number from a corrupted frame moves the
> +	 * reorder window and makes the good frames after it look old.
> +	 */
> +	if (!(rxinfo & MT_RXINFO_CRCERR)) {
> +		wcid =3D FIELD_GET(MT_RXWI_CTL_WCID, ctl);
> +		sta =3D mt76x02_rx_get_sta(&dev->mt76, wcid);
> +		status->wcid =3D mt76x02_rx_get_sta_wcid(sta, unicast);
> +	}
> =20
>  	len =3D FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
>  	pn_len =3D FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
> @@ -847,7 +855,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, s=
truct sk_buff *skb,
> =20
>  	mt76x02_remove_hdr_pad(skb, pad_len);
> =20
> -	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
> +	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
> +	    status->wcid)
>  		status->aggr =3D true;
> =20
>  	if (rxinfo & MT_RXINFO_AMPDU) {
> --=20
> 2.56.1
>=20

--keKqiefmRF5hxnrL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxpfngAKCRA6cBh0uS2t
rOj7AQCeXc01LbzIuCUcQUsQ7syRISpIrQ8m7BEJMTqFnzPpWAD9Fru4WAZKVk7H
nBQ1x+jEdgj5NfW4dLQn6awVXuu7Fgk=
=2pgD
-----END PGP SIGNATURE-----

--keKqiefmRF5hxnrL--
