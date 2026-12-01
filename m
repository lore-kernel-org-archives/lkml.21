Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144812;
	b=zgAnMYNiGHwiWYZGFJ8dvU9jNrMkZrPkwr5/tPM7ODkqm3lZVXq0UL6IDuIa4DD/ja2y
	 ZfDo/7BJVNv4fgULKLz5ynAB9D7q0ErYqU3LKRYv4TOU8YKYHA9TCeFMx9+d7Vg0XOGnB
	 CW8TdKNrst3uc2H2r66VUN4OIOlINtwPLVwsOlMZYVb9MllLoBbx2pPuwpjrRO60wExrL
	 4CG2M/gIc9dTv+fMDfivdOLSNhPEvW3Tt9maqLKvl9D8Ecv0iHtnXeca1CkeIFYI7MqZu
	 N7Fb2Bo2STHpIuET6d+lwPyElkaETeQN/FGV/03a+/d0sgioklcA51vz4TiCSXRPrAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144812;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=vTfgbRWqkt8hJ6iqraEuUzSI/21JhKFdwVWAknRgC0s=;
	b=rUg41lj/8i/iYwgGfjsVTEKTi0N0i7y+k2toolehJlInWPt0J0i1ZjMVaY9x01hCgWmA
	 KgRgUYGoHxmOu71K1Gxs7XQCTYCS3KWzFVHYRMMoSVam8Ci+aMLlX1/n7ONq2VnRMHXcQ
	 +tiKwU6M47N2cvElprmUKSrviazOkj3Tdb7D0pPceoYNi66BkC2vy54rYdVwnkfZf/BUo
	 XEbpf8TR5AdifXN2w8rZrRQueqnJiQ9mvzJIGE5HnzqO0cVuTlnBlqEPkn7etWTEJ6Sm7
	 W8EcHKNIO7s4+7/Pm3WrY4+JsQjEe9q5MAfo7pbWFEXg4pvzgOC+Kso4BZOjhhkLtyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=IX3UDdF1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5A1606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5A1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=IX3UDdF1
ARC-Seal: i=1; a=rsa-sha256; t=1796144747; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=M2K1U6ILz+A+RLUALSeoDWsBQHHahBbDvLteVBfmvhUx2VOddvIqKzzDUeVb2yKGvC1kPj/xkopYleBV5Z782bwpkd0s3fxX7mjAqTeAWxNAlFNaVuMcF7zsD/gVp8gNd8fl6tZtlrBUAhCf8CRtyqk/mZ046WnzkrwviQiZR18=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796144747; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vTfgbRWqkt8hJ6iqraEuUzSI/21JhKFdwVWAknRgC0s=; 
	b=igj8rxKsm07t+oz/rxlm+ygxlejmN2zB3w7r5Wz4SYWvwpqUw6gmj1PFK+VIpkofZeB6gXS5QRujPdYK3eGKNT7STf07En2BRJJgXUN4RhNiPu9WDLWYHQgSWBSyhGM8KiBL1EKGGT1l32QQur6bhfSpNtFMDY7Kp8Ds4eCaL1U=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=IX3UDdF1V0pmmUtkC1H5Xz1MLh5r3DOuW62rGc1nT+3nW79ptryOOUFj+qdfegfrmE2lcOkqzy3rIlsx7/XLXOQXPWDrPJXGEnFin10srsJTsP+R9gUGEFzVISy58tZO33S63/U4ju9LvPk1Y8WZbS1DgDOlkCt1fADFuAQ+thI=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=vTfgbRWqkt8hJ6iqraEuUzSI/21JhKFdwVWAknRgC0s=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796144745128436.71351516719756;
	Tue, 1 Dec 2026 09:05:45 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 69568180A29; Tue, 01 Dec 2026 18:05:38 +0100 (CET)
Date: Tue, 1 Dec 2026 18:05:38 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Sandy Huang <hjc@rock-chips.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Andy Yan <andyshrk@163.com>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, kernel test robot <lkp@intel.com>, 
	Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v1] drm/bridge: analogix_dp: Drop the redundant plat_data
 NULL checks
Message-ID: <aw7-PobITQMuKLPw@venus>
References: <20261130094346.1776736-1-damon.ding@rock-chips.com>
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
	protocol="application/pgp-signature"; boundary="cgvrkrilvousveck"
Content-Disposition: inline
In-Reply-To: <20261130094346.1776736-1-damon.ding@rock-chips.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.118.59
X-ZohoMailClient: External


--cgvrkrilvousveck
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1] drm/bridge: analogix_dp: Drop the redundant plat_data
 NULL checks
MIME-Version: 1.0

Hi,

On Mon, Nov 30, 2026 at 05:43:46PM +0800, Damon Ding wrote:
> The &analogix_dp_device.plat_data is always set by analogix_dp_probe(),
> which rejects a NULL pointer, and both platform drivers pass a pointer
> to an embedded struct member. The checks are therefore redundant.
>=20
> Reported-by: kernel test robot <lkp@intel.com>
> Reported-by: Dan Carpenter <error27@gmail.com>
> Closes: https://lore.kernel.org/r/20261127191930.YPrJQfCE-lkp@intel.com/
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
> ---

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  .../gpu/drm/bridge/analogix/analogix_dp_reg.c  | 18 +++++++++---------
>  1 file changed, 9 insertions(+), 9 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c b/drivers/=
gpu/drm/bridge/analogix/analogix_dp_reg.c
> index c1344a3f013a..ea74c37ddd88 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
> @@ -71,7 +71,7 @@ void analogix_dp_init_analog_param(struct analogix_dp_d=
evice *dp)
>  	reg =3D SEL_24M | TX_DVDD_BIT_1_0625V;
>  	writel(reg, dp->reg_base + ANALOGIX_DP_ANALOG_CTL_2);
> =20
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
>  		reg =3D REF_CLK_24M;
>  		if (dp->plat_data->dev_type =3D=3D RK3288_DP)
>  			reg ^=3D REF_CLK_MASK;
> @@ -122,7 +122,7 @@ void analogix_dp_reset(struct analogix_dp_device *dp)
>  	analogix_dp_stop_video(dp);
>  	analogix_dp_enable_video_mute(dp, 0);
> =20
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  		reg =3D RK_VID_CAP_FUNC_EN_N | RK_VID_FIFO_FUNC_EN_N |
>  			SW_FUNC_EN_N;
>  	else
> @@ -232,7 +232,7 @@ void analogix_dp_set_pll_power_down(struct analogix_d=
p_device *dp, bool enable)
>  	u32 mask =3D DP_PLL_PD;
>  	u32 pd_addr =3D ANALOGIX_DP_PLL_CTL;
> =20
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
>  		pd_addr =3D ANALOGIX_DP_PD;
>  		mask =3D RK_PLL_PD;
>  	}
> @@ -253,12 +253,12 @@ void analogix_dp_set_analog_power_down(struct analo=
gix_dp_device *dp,
>  	u32 phy_pd_addr =3D ANALOGIX_DP_PHY_PD;
>  	u32 mask;
> =20
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  		phy_pd_addr =3D ANALOGIX_DP_PD;
> =20
>  	switch (block) {
>  	case AUX_BLOCK:
> -		if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +		if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  			mask =3D RK_AUX_PD;
>  		else
>  			mask =3D AUX_PD;
> @@ -316,7 +316,7 @@ void analogix_dp_set_analog_power_down(struct analogi=
x_dp_device *dp,
>  		 * to power off everything instead of DP_PHY_PD in
>  		 * Rockchip
>  		 */
> -		if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +		if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  			mask =3D DP_INC_BG;
>  		else
>  			mask =3D DP_PHY_PD;
> @@ -328,7 +328,7 @@ void analogix_dp_set_analog_power_down(struct analogi=
x_dp_device *dp,
>  			reg &=3D ~mask;
> =20
>  		writel(reg, dp->reg_base + phy_pd_addr);
> -		if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +		if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  			usleep_range(10, 15);
>  		break;
>  	case POWER_ALL:
> @@ -464,7 +464,7 @@ void analogix_dp_init_aux(struct analogix_dp_device *=
dp)
>  	analogix_dp_reset_aux(dp);
> =20
>  	/* AUX_BIT_PERIOD_EXPECTED_DELAY doesn't apply to Rockchip IP */
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  		reg =3D 0;
>  	else
>  		reg =3D AUX_BIT_PERIOD_EXPECTED_DELAY(3);
> @@ -836,7 +836,7 @@ void analogix_dp_config_video_slave_mode(struct analo=
gix_dp_device *dp)
>  	u32 reg;
> =20
>  	reg =3D readl(dp->reg_base + ANALOGIX_DP_FUNC_EN_1);
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
>  		reg &=3D ~(RK_VID_CAP_FUNC_EN_N | RK_VID_FIFO_FUNC_EN_N);
>  	} else {
>  		reg &=3D ~(MASTER_VID_FUNC_EN_N | SLAVE_VID_FUNC_EN_N);
> --=20
> 2.34.1
>=20

--cgvrkrilvousveck
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsO/loACgkQ2O7X88g7
+po59g/7BdcwyVELGA+z/mhXKEDAj0cZ8EE/qLwHpSC0p0082YXDwSKJslq7SDZg
9kouN9JYV0eK7qcawTHhqG0SxhW+md9LieOPwTnmxkZ2IRGnQjRlUkMFnumpUCvH
6FPeGoSTYTdmREilBvhtWga7+S1kyPV83ycKMGebmCXylB5B7NIUFlyNIsyi0sPY
85nxh7NbWVzXpouh8OdBmAqoulZJ0FosbrawJnkbu1XpiJgF+soIRD3j8cGnjJtI
e8f925n2HZD8a8LHvXKiFE2OE1LDRHg8iEmORTaGJHK6mWmM0AZVJIf8I0JTt4+A
QouMqSBeydOU0F69G8Hfkc+cY7Mzr1qxo0yg1d4a67ACBabb3WE0WC8M/pIBBFNs
iB0s8F2MELGjnpo1H7WuJ514VIRMv871eoiuqRRXk3ZEIpRmpOPNn5AoYhyYajJa
mceEPSzNsxFSQOOTTA6ZRkgsDnNHIPW4wzJrcuwEPQXqSJQIDmSI3696x/UPpE2N
W4rFdn4qI2r8aBLgbIrl5Q/f7V3c0//g0ovbHIzgNfRNRj1I8ciwfQpsTuWozr2K
47eKcNK7lwGrovy5R/jvJzTNBVMIgj5l+47J6Q0qovI5Hy7YsuKW99q6ImDaiDUw
5/qop7/rZXdQ/+9pUJxmjWU5D254O7YRE7kJzUV/J4tYJAF+TR8=
=KYjl
-----END PGP SIGNATURE-----

--cgvrkrilvousveck--
