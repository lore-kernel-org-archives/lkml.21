Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121372;
	b=MCvKG9tGrNVmbiWcRP+/d6XAER+YhDMPyhRgau5TbPRSQAGeUp/q0MQxsqUl8HI/D//R
	 +WkRJ0wVhGclapz+D6YVj7yPI89X5oecqS4ks5jMBusna7UqgqCO+g3q84IFsjDAr8KtU
	 Wa1jfeOIZco0o57toHC6LZ9VfyWX4J4DCd1iX8d0WWELnCDzZ5ruPh3y8FlnTvrX2x4nL
	 iIANkfn/9Tx8npZubAbNQhJynDoLwMgK9juRmYX4I8yygSvLLDLHe313YIHKOelxvopTd
	 JXxKHU2qfcwg6VP0PV/7bxzrXuqTCO7VuJJRm84cTk7RZBmg8XbxEgnJnpnE46F6plg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121372;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=gLlLKY0lctnNPe8JnN2ZcNv15lipRSJETZh6cjAeQoI=;
	b=GtfBidzLVpirjMa7XuqfltwOzd1MVs4vXYIyVKTKtiI8UoYGUncZkMltHf/HJRV9FjEt
	 yE+iI/7ZEEfweZ9T34acf4ZT3J666Guey982FWUwGegMOfYM/unroynY89qlnY27cMh9b
	 /59rucWogQL+4q76QKtVNKr3BLJE4QOqCD6eQpbw3J3U0PHetXZRfkE7CJDd0zFhJiAci
	 Zp8ZVOUwN2Ab+dm5FlS0KZyOfi98NVqSnKbElRcbeU/IgVo9Tb+fU+aYFJ/oFYN4VWc1y
	 dqrvveeb/RY9M++gwn/Nog4nf4NoRGkprSmmrzzx7SZxMTYkbXQlt5CoJIX6ZaZlICA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AjqyhNYI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B326606A31D;
	Sun, 13 Dec 2026 00:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B326606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AjqyhNYI
ARC-Seal: i=1; a=rsa-sha256; t=1797121311; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=g9vnI3O0AbGC8qdUKC+ExrVJeQ1NPb32fXk61wRv4wZyofPZCRL0Xr0xjgeZtLepuHTaWl53CuoY8WK5hyclZVfrtvg63ZZB45Jjcv8bFb4zV/18rWoE3SEApmA9hB3emjBWZkglpMNiI+KGRVbRYIsKwe+3l8tf48eYw1+sbaY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797121311; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=gLlLKY0lctnNPe8JnN2ZcNv15lipRSJETZh6cjAeQoI=; 
	b=iWpZzld7YbBwfOf97S2LYATKGR+txR3qCRCVFQxL3mnXGi/lyzpd33y+HowbDkyiDbzRU49tLmZmABbjiIuKMopHNvk0P7T1iO6BUywV7vLE1EA2RYQmfOZMpGDnb0VSC8HOSks7inOfvy2nYAVknDvf1fCcQO5OoQYlM3/03Zc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=AjqyhNYILQNi2jh9j61ZPgqpfOt6fntgGQtIcBlapxnlJu3wcRo4gxxstfTjiVIw9buytGc15Azb5yJ6I8jwwMTfcFXzbr24EOLl70F9ICNxvlN1TOs/qiT4HKwdxu5g6xF6vUBJdpjIxSffjHcwsqKc9SYktltM5aiuIiKNeWw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=gLlLKY0lctnNPe8JnN2ZcNv15lipRSJETZh6cjAeQoI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797121309269457.8409863969191;
	Sat, 12 Dec 2026 16:21:49 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 08C5DDBA308; Sat, 12 Dec 2026 19:17:45 +0100 (CET)
Date: Sat, 12 Dec 2026 19:17:45 +0100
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
	Sashiko <sashiko-bot@kernel.org>, Igor Paunovic <royalnet026@gmail.com>
Subject: Re: [PATCH v12 06/23] drm/bridge: synopsys: dw-dp: Fix AUX transfer
 timeout race condition
Message-ID: <ax2PbRnvYodoIVPL@saturn>
References: <20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com>
 <20261114-synopsys-dw-dp-improvements-v12-6-d42d3dc5bdd4@collabora.com>
 <20261122150948.GA2881876@killaraus.ideasonboard.com>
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
	protocol="application/pgp-signature"; boundary="ubtekdfs443ub2au"
Content-Disposition: inline
In-Reply-To: <20261122150948.GA2881876@killaraus.ideasonboard.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/295.760.39
X-ZohoMailClient: External


--ubtekdfs443ub2au
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v12 06/23] drm/bridge: synopsys: dw-dp: Fix AUX transfer
 timeout race condition
MIME-Version: 1.0

Hi,

On Sun, Nov 22, 2026 at 05:09:48PM +0200, Laurent Pinchart wrote:
> On Sat, Nov 14, 2026 at 06:00:39AM +0100, Sebastian Reichel wrote:
> > The DP AUX transfer method uses a completion triggered by an interrupt,
> > which can timeout. If the function runs into the timeout and the
> > interrupt fires afterwards, the following DP aux transfer completion
> > would trigger immediately without waiting for the interrupt. This in
> > turn means the next one would also be broken and so on.
> >=20
> > Fix this potential issue by re-initializing the completion directly
> > before sending the AUX command.
> >=20
> > As this is racy (the interrupt might arrive between the completion
> > re-init and the new command being programmed), also reset the AUX
> > controller on timeouts and synchronize pending interrupts to guarantee
> > that there are no pending AUX transfers when the dw_dp_aux_transfer()
> > returns.
> >=20
> > Due to lack of a sink, which generates AUX timeouts, this change is
> > effectively untested.
> >=20
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Fixes: 86eecc3a9c2e ("drm/bridge: synopsys: Add DW DPTX Controller supp=
ort library")
> > Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
> > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/dw-dp.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >=20
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/=
bridge/synopsys/dw-dp.c
> > index 7351b70bdac9..df0b98cbbaab 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > @@ -1465,6 +1465,8 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_a=
ux *aux,
> >  	if (WARN_ON(msg->size > 16))
> >  		return -E2BIG;
> > =20
> > +	reinit_completion(&dp->complete);
> > +
> >  	switch (msg->request & ~DP_AUX_I2C_MOT) {
> >  	case DP_AUX_NATIVE_WRITE:
> >  	case DP_AUX_I2C_WRITE:
> > @@ -1491,6 +1493,12 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_=
aux *aux,
> >  	status =3D wait_for_completion_timeout(&dp->complete, timeout);
> >  	if (!status) {
> >  		dev_err(dp->dev, "timeout waiting for AUX reply\n");
> > +		regmap_update_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL,
> > +				   AUX_RESET, FIELD_PREP(AUX_RESET, 1));
>=20
> As this is just one bit, I'd find
>=20
> 		regmap_update_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL,
> 				   AUX_RESET, AUX_RESET);
>=20
> more readable. Same below with s/AUX_RESET);/);0/. Up to you.
>=20
> > +		usleep_range(10, 20);
>=20
> fsleep() uses udelay() for delays up to 10=B5s included. Is there a
> particular reason to sleep ?
>=20
> Please also document somewhere (the commit message is fine) where the
> value of the delay comes from.
>=20
> > +		regmap_update_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL,
> > +				   AUX_RESET, FIELD_PREP(AUX_RESET, 0));
> > +		synchronize_irq(dp->irq);
> >  		return -ETIMEDOUT;
> >  	}

Thanks, I will take these comments over in v13. FWIW the sleep time
is taken over from the existing full-reset function.

Greetings,

-- Sebastian

--ubtekdfs443ub2au
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsdj8gACgkQ2O7X88g7
+ppW5g/9Hdo3Wty2FsSxSDtn3TFaFbIqvPQ/b6ZOC6qd/Q162j33yiRj4LhMkejK
6LTfqJwtkLIBqhYK7gTeEi0UQIXNwTObGC+ESUxU+7lpkkxsGH0Yfbv83HbS/FGD
+oFrWJEtARD07ph+gHzb/iXlYZSRS0o9vzE5gaNeNUuvdbqA6ju+rczg7gIvkmy1
QfM+64PuBkqVVHIlL+i/C+HsMQgDyZLGNRpVElqDuQkfGr+JkFsG5kDsCsLuWOG4
MaE4wPy96JnQA80uocYfZZn8USsho9fhrB9e9l240YGbY8zrfVBqwVd749Cpr4DY
5XE+BWcAKX2WweSiF6O4HPIbuW36iLs9fjGd50axZZLdHIfCW/5VemCgH2xk/hiT
dljScegjNjKTBfRWvHCJokHZsADE4rZw231nhoGrum3zQQ3aOGL9B8WoKoqr4WEv
WAyFw6jnccEU9sSr+lCxbjarq2tMpwaITTDKChRHuHKafGfWwqYGiij0WUxLdQJZ
hv2/ZBQsLjEB5cRP+eY2pT3HRejCelMWyKBgOUVKE8tmaqsLHLnpxTjfnQhLKyoe
RqK8iYEK6WSCHdwz7CrychcSfgtOhHHCBOvtbuvo8Qtdk3OIQMG+y9bj6Y2tOjj6
8QSCLDlfbfxBUR1STfo6fWqIdiF32DUoI8/zVYxcqWVp9dSQfpA=
=CKBc
-----END PGP SIGNATURE-----

--ubtekdfs443ub2au--
