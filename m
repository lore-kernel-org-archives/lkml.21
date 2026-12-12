Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121371;
	b=lGk5ETRQv6KXev6pUfciNMM0dfhSbtH8OMQhVMbBrLvS3Bdng/M/Q1ktcyerNdbXUQNL
	 pfPCzVyM5okJC78G1wtGtWAKKMCF9tZUprv0/LdJ1xdnCs1vPRansAzp7//tTjK5/mnwL
	 SmdECSKc3WwbujWEyo+6CsdHA7uuA1KzFvZSTLV/kExks4ae3yi2mvAMuyH/3VffI2rMR
	 pBAcFx7d89iq9Fu9SAojt2+MoqiSx39AgQZwvWCShMdvz+XAP6tkupVXq1hfty6b5CeZS
	 dN/ywZ9GhHXGj8R9uxMJN30UbcCLUpLzjT5cTyjyUMHG+zo8YQFgnF/qHf+w6xxDuNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121371;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=99qZqhbian81ZVaAXfpRvA7NpiYrE5O9EG9w8NA6Gck=;
	b=uBD5pXhWt+S0zZlNDKuQBp5+EPs3fZNnJLQWzSr+OijLpmNTHAbttJ/3tNWyhJ9Jgel4
	 /UWlebBwlZHrJL01Htr3+GOBtM7DmRx34/S7x6Fhxp2q6xq5dkwCmhrP2HbT4d7fFKjue
	 ZmozEvXE0vxcAwr6nrcik4ijfhpQqdp8ry8D2BGum2TZFE1EjxSi1ozH4PpJW3bYVQbdS
	 aGEaDljoFPLJtutT4qaLB3gy8mQaziefYVUU2Ch+7fYhvEOSCAw/e3D5pVDF+fWPrXiNo
	 TINnefLwBcqgy7FveY8F50BddxT4uWcLZtzQWlzKAwUsZnvscSGm+GEmkbUjYM9fHIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=aqRcn5Ez;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA80606A334;
	Sun, 13 Dec 2026 00:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA80606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=aqRcn5Ez
ARC-Seal: i=1; a=rsa-sha256; t=1797121311; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PDsiaA/fEI5NDMiPNUa+zvRi+aN0oOkOHtID2YO1QI7TdbCG2Xz4/pJvVUKCOEKmllI2dMDTI7yLrqe2Nq5srOwqVJIHfuHzmOeeijbUzdtyGRHlPqKWR+42jZQxg8ZsFMIIoTEU3Bj5z0cNJa8UUW3bhR33HUa6keckdNgwDPE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797121311; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=99qZqhbian81ZVaAXfpRvA7NpiYrE5O9EG9w8NA6Gck=; 
	b=gBnD2TIqsT4f1aELKvpTPlPYwjA7oPTgwQlNa4r4+La8x3tg+4QfX++WEHMA/5FZFXeVH3Jlk6uyA0WdQOl9z0YoJf064otTiwaC7M2dy0ZOOZXryt4utHxYLXVhq/DT0zX81Cv4BMEmgLVXo3+mb12N0mkFgPQAnvovk5WvhKE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=aqRcn5EzQIZ/vKBXzU1mIBOTFCioPiyVgNACWq5HrmGhvEeWu6cm6OfPgW5Xu6HbLrkglJDRZP5eR7yhqYGP0nl1jJHM7+H/KEVhU+uIJ7m/heR5c5S9HRK1d9lWKENBwuRAOE0dSOC7Ic/Ih7J4Bn4V1hwxB85I9T6ZoX/LGZ0=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=99qZqhbian81ZVaAXfpRvA7NpiYrE5O9EG9w8NA6Gck=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797121308742292.430739688116;
	Sat, 12 Dec 2026 16:21:48 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id D5AECDBA309; Sat, 12 Dec 2026 19:22:55 +0100 (CET)
Date: Sat, 12 Dec 2026 19:22:55 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sandy Huang <hjc@rock-chips.com>, 
	Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, Jonas Karlman <jonas@kwiboo.se>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	kernel@collabora.com, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v12 16/23] drm/rockchip: dw_dp: Add system PM support
Message-ID: <ax2P0PS8Jhbr-vey@saturn>
References: <20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com>
 <20261114-synopsys-dw-dp-improvements-v12-16-d42d3dc5bdd4@collabora.com>
 <20261122151518.GB2881876@killaraus.ideasonboard.com>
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
	protocol="application/pgp-signature"; boundary="4e5nf6lxujkjyte6"
Content-Disposition: inline
In-Reply-To: <20261122151518.GB2881876@killaraus.ideasonboard.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.98.2
X-ZohoMailClient: External


--4e5nf6lxujkjyte6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v12 16/23] drm/rockchip: dw_dp: Add system PM support
MIME-Version: 1.0

Hi,

On Sun, Nov 22, 2026 at 05:15:18PM +0200, Laurent Pinchart wrote:
> On Sat, Nov 14, 2026 at 06:00:49AM +0100, Sebastian Reichel wrote:
> > Explicitly suspend the DP controller when the system goes to sleep and
> > more importantly resume it properly after system sleep exit to recover
> > USB-C HPD register state, which is lost when the system goes to sleep.
>=20
> When the system goes to sleep, the display controller should shut down
> the whole pipeline in an orderly manner, and restart it when the system
> wakes up. This should call dw_dp_link_disable() and
> dw_dp_bridge_atomic_enable() respectively, which should in turn (with
> patch 14/23 applied) runtime-suspend and resume the device. Why is there
> a need for this patch ?

dw_dp_link_disable() does not runtime PM disable. It does runtime PM
_autosuspend_. So if the system suspends within 500ms afterwards the
DP controller is still RPM resumed.

Greetings,

-- Sebastian

> > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> > ---
> >  drivers/gpu/drm/rockchip/dw_dp-rockchip.c | 1 +
> >  1 file changed, 1 insertion(+)
> >=20
> > diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/dr=
m/rockchip/dw_dp-rockchip.c
> > index 99d948a7c51f..4cfb40494379 100644
> > --- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> > +++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> > @@ -269,6 +269,7 @@ static int dw_dp_rockchip_runtime_resume(struct dev=
ice *dev)
> > =20
> >  static const struct dev_pm_ops dw_dp_pm_ops =3D {
> >  	RUNTIME_PM_OPS(dw_dp_rockchip_runtime_suspend, dw_dp_rockchip_runtime=
_resume, NULL)
> > +	LATE_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_r=
esume)
> >  };
> > =20
> >  static const struct rockchip_dw_dp_plat_data rk3588_dp_plat_data =3D {
>=20
> --=20
> Regards,
>=20
> Laurent Pinchart

--4e5nf6lxujkjyte6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsdkP8ACgkQ2O7X88g7
+pqDmg/+KjAApjWjtxdQ/PlFG7RC8pspeWAQL2NqrA59pvfS/Ni4GGMI3N1llKwR
d7/dcHf4y7zshLPtwowbFxIEu2HYxrERdp2wSpFfMT5hT//b30keJZF2sl8OWD3Y
B/ntxEZuf3pjfO7nO0a+Tx2L7nPpoel9L8re5JPoUN6DWhsNEnnQgDC6xxC2OvNo
BF7L9HJpQSjeKIoitcF+3dGmhlVrl2BKoEVMoLUDu5A1/DxIHVG9aZXNo2A97qdL
0eCaaNoWJAxvkttyZHinlJWqv5CKFNhoapucBFvtXoZXHjccN1j0RGwYLfr1pNlu
/pYC13KdHH7QPQ3/nRKjSw/B5FCTwlCGCgp1cCfxsIpNoHmBsq93b/B2cD3IMTXc
uQ/hzAFwpQa86Mu8eiKOKrollF6HGR7TJTCXOtpkrxRxfTA2OPqUbfC4A1cNUYC2
Fvmag0oZ9tEaDZwOOAgbySZK34HaBzqXA+STToP67pOjFFSoyTfQ/MBDF0N3cBnA
M+DgGkfrOJw5py51FRn3MfhhkjD4gsW+GFxtMEwrcccwHeKoN4S/bzVpF7KySiqa
XguC5XTjRCQQtpCY5KuADwAi7T39K+fzCy4ts2W2UhaJOBYND6Dx/KFVVqnkgrPh
ZUrcvu+ts2m/Eot8ks2PzViqkso4u4Oc5PN/L2tWdeWbf3vUHXM=
=LQQx
-----END PGP SIGNATURE-----

--4e5nf6lxujkjyte6--
