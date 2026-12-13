Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121371;
	b=ANALHR0mUOZEyiAjLcPNIlaE9S/gD3VrmV/q1Sb214lAIKVKiQKqGfKNQ1H52F23aRE8
	 nm5AxcrwFgPTM9SEKdb0XuMCeA3IhjyTsGK0k8pEXi77rl5CQhFcaI/JujrvO6aivICB/
	 GVBBe7E5LS5lTF5UacAJ0Hziy6ur+O3ltufBt2bv3TVg9MbjbiUigmEgcZE82709EHOWd
	 cMyiiiNlImFAG5y1AtTyAiU2iO8KtrFd4hLa6XyMCrFt8RS0x95+pZi3l6/7TZ4fRLzH/
	 XRDKefPQYWnbGe9h+Vrd/tzjQpWfEmGH3e0Y3FW8r6DTEKV2OopvpNqD+/x30ynSQow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121371;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=4QWhmkoOYgAjdTGVK/FHJjLk6R2KGnOS8Mws6LDZIh0=;
	b=uaaxmA7pyIiuzU3dYk1RpzYNt8HhOoPt6T8iYi80EzumJdo/F8Z/5zQNto6vbqdTEfZZ
	 jTW/2+MLtByQI3t0xwCKARjREb6Mzh1gppALnvFAPUnCg3vvbpo9BN6ivY3Y8ttjfggvO
	 2n8MeXro4OHkfvDbdwYnUMwbWh4srQPq/0G17ntrfW0Lsc71vzF5+g4IHAG15OjNwvNOz
	 lsAGzPqaTHm2t1HE7zUYpJNEMhMiwkzZieB0CAGUIgC+VBoP6LmBKphIPeNPIewmJAWRG
	 TcC+H9tYh1mq47vo2U7oWfjsc46Eyxh+S5xtKqzgNPX1hsWylAlFyJPJ3SlAqXSXFsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=UpgaUQnh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DC4606A335;
	Sun, 13 Dec 2026 00:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DC4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=UpgaUQnh
ARC-Seal: i=1; a=rsa-sha256; t=1797121305; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=YfdZg9iCx1yaFxxg5ByXX1mK0/Yj8/ADsJfPg9C5hO51KePuP45GcQshDdmvUbY8TxVwwJmktJoccYzhA6HFs2oLMrvCWjPXeuUcXRYljhYuKb8ky8xMqJO6pLdvL/kUK7eop9PnD6/D/Ox82+zhUWSL/t+pLjJZnXUCxeIUaXk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797121305; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4QWhmkoOYgAjdTGVK/FHJjLk6R2KGnOS8Mws6LDZIh0=; 
	b=m27lXVLrDjHU2UO7XpQSNRp3oMCznmzbBlVW9Vt8f57CsXTSv2ZB8vjUFinMHuViJVY6Pnj0qvszHjDRHCT3p6b0/nPdfh3pso3nVGpuHI18Pvu4oJcaXd7LuxuP39TYMVAp/il8aQ5vLPvDaxAYoCPCIz5k/5m95gcbb0l+Rms=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=UpgaUQnh/bWcNPyb24yVa530yvlpcjDyPhMudNdCvsaea3Gj/P+yczCqnRSsMFClkCXvQeL7k9EA5UGByz4aSsqVvZfbda4mViVgWTm1DjiKULdCG6FaOlMgIbTBfSzq7j9kTXhby7n68rFluxemigMdUZ8X8yRu6EUzoZT2rS8=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=4QWhmkoOYgAjdTGVK/FHJjLk6R2KGnOS8Mws6LDZIh0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797121302824626.3629551019602;
	Sat, 12 Dec 2026 16:21:42 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 181CADBA30E; Sun, 13 Dec 2026 01:14:55 +0100 (CET)
Date: Sun, 13 Dec 2026 01:14:55 +0100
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
	kernel@collabora.com, linux-arm-kernel@lists.infradead.org, 
	Ricardo Pardini <ricardo@pardini.net>
Subject: Re: [PATCH v13 16/23] drm/rockchip: dw_dp: Add system PM support
Message-ID: <ax3iYr6409tLN7Eh@saturn>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-16-0570a9844237@collabora.com>
 <20261212234612.GC1693850@killaraus.ideasonboard.com>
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
	protocol="application/pgp-signature"; boundary="ah6rqut7pydvd3cz"
Content-Disposition: inline
In-Reply-To: <20261212234612.GC1693850@killaraus.ideasonboard.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.98.2
X-ZohoMailClient: External


--ah6rqut7pydvd3cz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v13 16/23] drm/rockchip: dw_dp: Add system PM support
MIME-Version: 1.0

Hi Laurent,

On Sun, Dec 13, 2026 at 08:46:12AM +0900, Laurent Pinchart wrote:
> On Sat, Dec 12, 2026 at 07:26:03PM +0100, Sebastian Reichel wrote:
> > Explicitly suspend the DP controller when the system goes to sleep and
> > more importantly resume it properly after system sleep exit to recover
> > USB-C HPD register state, which is lost when the system goes to sleep.
> >=20
> > Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro=
 (RK3588)
> > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
>=20
> Did you miss my review of v12 ? Most of my comments on patch 14/23 seem
> to also have been ignored.

I replied to them directly before sending v13.

I see now that those replies were not send out as I recently
switched laptops and the mails are in my outgoing queue due to some
config issues. I suppose this mail will arrive together with the
other responses, sorry about that.

Greetings,

-- Sebastian

>=20
> > ---
> >  drivers/gpu/drm/rockchip/dw_dp-rockchip.c | 1 +
> >  1 file changed, 1 insertion(+)
> >=20
> > diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/dr=
m/rockchip/dw_dp-rockchip.c
> > index 070d2a92e6c5..85f24128a614 100644
> > --- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> > +++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> > @@ -280,6 +280,7 @@ static int dw_dp_rockchip_runtime_resume(struct dev=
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

--ah6rqut7pydvd3cz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsd43oACgkQ2O7X88g7
+ppX0w//WNXf+T2KBQ0njHygoo0LigYqQjXjOYTDQmLXAT6Kv6xg5ISaCezbKgGg
w+wfx+NnL7XKLU9TU9DUXVYFggIKTb1a7bS3BzxuoXvZVF7Kpz63J0uUFopN7KD0
ZIHr4bHknZHupEoixAlqa3agUrMWLAv3akNvL/Yx9Wv+McCr0TAtR8ijH1bCcL80
DMH0wgxoBnJHabD93AsYmuv368chLzLSGiGou28a2+xKpxO2wC7I/Q7XCR+gGhbE
L5j7S/5wKLQaQbDTtucaaChI+DuBtHbe2LwnzW6mGLKm/DS38r9exrIaJ1a6J56Q
8o7YmXfEzyfP649KYCLL/wDiUGg3LfnQi/WKsWVetfo2I/MutyRsQp/ZNSHZAAnQ
q89o4CkUsabknh0sJsmUxGndl5Cy59bGbWx4CECC5UG9M1uJabLikNjxILi/mwZr
ivCsnFfPdH33VFygIs65mEQg+J+1lNEVDcdgL3SEahIOzpzhchvrNDbsBbuxmmsC
XXir6GHO9S53Lswn9Sr5rR5f0BSS2KvqrvndWoRNLzuVaI0R5XChMSkzJXKLEuzq
vzAsyOMA9cjiPsIAQW0U3A+Qpkgp15xvQcvphNxISSRf/dM2cPc9XQZLXQdl1E0y
HM5JQxvUCJ8RsBfPtHIooM1ewr+zqwhb/OsfHe77WYAJE/m/x+M=
=UqfO
-----END PGP SIGNATURE-----

--ah6rqut7pydvd3cz--
