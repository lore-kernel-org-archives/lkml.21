Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681911;
	b=OkcqHAMbqK38lK9we/MrnMmdJaIV8kMHX5ekQzASkCzOVQBLx2hAvl21RpdBeaPYljvF
	 OOnYOkk8DZ6Yc2wg9Gb6GcTkg/L1+l1COwL1LPb5ozztozwEn5K5GvyDDIfC9iCp3j8VG
	 Wjlbu5adDAtElylphAyEyPpYKhcnkcgFIGtrnmrPz7B3PmekTNYHihl+Cmh+Few3szmbm
	 aUUU7en8pAAtjSwhmJ/cgDDF/EA2wWAHFAB0BoMUkWGpnMtlSQCxrkmzmwojZ/gAbkSmR
	 p9ZSbd33yEQ42pRZT51F+EyTtqAXDzpDoyTj82vVYL80CikmoiJOhu3TaKSSMmzB8IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681911;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yVPnI5nDyOtZzGqwUXLuJUzDqAVS6fmva2KrtL8VL6c=;
	b=BcwCbp2L4Y4+0CNOyiBz/fE66AzpQZ3OaaQbJKNGRMDrEfItLmniG4rlPh+8KDN0cnl0
	 DCsUnrEt5AHwyl1+Ygq1k6XFFfWtTVPjzb2Et+PbW3OYHqLdtt7m+wln2nBsBJ1/htQnD
	 HmNpumHFWKu/2a8H4jUsPcL4vKTGjrhZ1D2bbpYDwyG3+FrtODR/hvlxQm4OyEzrm80A6
	 JL5prliK/wtq/A2xpEdYGkuydgZFdRq/2N7v2sCPURp5qBZ5PI4+eihtpB1RHsWbRVkxN
	 ZJTsyZxgnqWS7VfcK4XHLLP8VGIBb3UBvyGpZJ7WBCGCa/mnleLEB7cGhfG1KXviBiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FajCA4dH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF916606A32F;
	Sat, 19 Dec 2026 12:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FajCA4dH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02A91F000D9;
	Sat, 19 Dec 2026 12:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681911;
	bh=yVPnI5nDyOtZzGqwUXLuJUzDqAVS6fmva2KrtL8VL6c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FajCA4dHegnihxIt9UsV2J3ck8e1M5dqn0UkmkLSpZ5Tll/3LPP6MLYXGrLm6NfGm
	 C5WfIUVk6FVniFO6sQBXSbgh3/IiEQ6Hg8HJgIJUFKGzhNirvoMG++6hMvwGfrcxQX
	 sTNPISdXZ8c+mXo52MUFFrNWuVGNEHp8KQGH4miS627kUbc1HczkX6y1b3nNkQY7Yc
	 b+KvagcqOcVlj1Zrz8qclz5LL6o0G+R7OeAFBkX+H/FFzD7+0nDEXKlwMtXMbPm2Bh
	 uxREdn8WGEsjAcKsFB57NfMUadmj+QaQq4CCfbHvHbE/qTKt7xEuqM3SIhnIBEMesM
	 bpa6n7kt6qMqA==
Date: Sat, 19 Dec 2026 13:05:09 +0100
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
Subject: Re: [PATCH 4/4] wifi: mt76: mt7663s: re-enable the stat worker on
 resume
Message-ID: <ayZy9Tu-5w2Cd1CY@lore-desk>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
 <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-4-096e614051a9@gmail.com>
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
	protocol="application/pgp-signature"; boundary="LtkpPEIptphO9hW/"
Content-Disposition: inline
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-4-096e614051a9@gmail.com>

--LtkpPEIptphO9hW/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt7663s_suspend() parks the stat worker, but mt7663s_resume() never
> unparks it. After a resume TX status data is no longer processed, and the
> next suspend warns in kthread_park(). Unpark it, as mt7921s does.
>=20
> Fixes: 92184eae1d5a ("wifi: mt76: mt7921s: fix workqueue problem causes S=
TA association fail")
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>

Reviewed-by:  Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/n=
et/wireless/mediatek/mt76/mt7615/sdio.c
> index 3b40c4be089b..1423d00b1fdb 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
> @@ -243,6 +243,7 @@ static int mt7663s_resume(struct device *dev)
>  	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
>  	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
>  	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
> +	mt76_worker_enable(&mdev->mt76.sdio.stat_worker);
> =20
>  	err =3D mt7615_mcu_set_drv_ctrl(mdev);
>  	mt76_worker_enable(&mdev->mt76.tx_worker);
>=20
> --=20
> 2.56.1
>=20

--LtkpPEIptphO9hW/
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZy9QAKCRA6cBh0uS2t
rMNoAQDhTIAXvhqe041vVz3gE0f5L4smkAlMnAyBqPUJvIeI1AD/Ud1BELR9EtRF
GUxq0mNLDLf37ZOlc0R7OD13npw2KgU=
=+APx
-----END PGP SIGNATURE-----

--LtkpPEIptphO9hW/--
