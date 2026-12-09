Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830171;
	b=dEUuVKE+YSdahkSbZitlZwaVaoE5gJDTHwvcoeIHaVDe8O8AowXq160dpG8EwXjto66H
	 9HSFgbNA2IYm9BefThqSrm85BFkFxxaIRyiD7C2GPpXXo2vo++rpWaiLniGWeaR5YfqjD
	 vv7llf8k+UZRxISN8K85g+FWUyNqOhzDyaXNpwrBKCZO+0EOm0QbyEnGHJ6gFrJv1ZFXc
	 wemKoETap+XziwmNuAFtuCC8995GoGZSUY96kHq8NuSYpfbhDqSAqN3UjAzvDAHKceV4U
	 gLtIhFDCflOKdCHNOcPu1hC0x2BaeFr9bLGg6atLv4qb9KMSxMPjE+3PGm5kyuTwu4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8TQi+3NeCim2dYre28QNpnUVFSgZ4/NC1w8uugnKxGo=;
	b=cBTmYSgLsBSZvyIe3qjPyTHSTtF+WcT/xhIq3/HV8n6bpVK5gY942m+kAtgECvrUuvIy
	 GisWe1JK9YVYHu6+DMbuUzm2lMp6O6tNiew6cORxBMn8rTDjq927FfrzS7Mt0ca6gcwHl
	 tsdfMUeea9XAi5QehTsmDehE75nMRFariOqUPczfL51tYP5jv2YF7VNDRqchZMQyLuifw
	 NKYocHxrbcxUwGS/jDsTUjKHmvP4NRkiwBAPaItzPUQCJKfkkp8Z8vzqF4M4iEeIHpEU3
	 Zd8KRwvsA1A0sgPsYLg400Q/WPhlerjjnRlzVCkIv+1rTuqVfFq3m7kiwx7M5kHAGUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kxt3iWiO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1A760A380B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kxt3iWiO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 981D31F00A1B;
	Wed,  9 Dec 2026 15:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830171;
	bh=8TQi+3NeCim2dYre28QNpnUVFSgZ4/NC1w8uugnKxGo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Kxt3iWiO4rlXwl/c1Y5SF6v2pzNf2uszVBaGOERxh8W4cXZ0Lo2gObsD8V4qTKERW
	 bpHZAzLCcdCK66O5BzO9gxI+wpmS/c8H7lobXde9zV9rYco63jJOu8MXdV2bOmm3QU
	 1+FFXNaRFm77ChtqMyubYPMpTebHZMWowAsIHaNq0NkTjqqggnkAN1KR1wYSTLWKWt
	 b4Prc56Nu9vggJ9u2r0h6BnFnIkzAWJ8j5rvHX6Dj/9hc7bbbtJeO5KgGyMgaEdaSS
	 whmdvjgt5rDF1srwAxJdqSQWQplot1sskC6lKkqIBeJyksrN44rCa/taUzIuF56dxc
	 hVOMDTv5uvhEw==
Date: Wed, 9 Dec 2026 16:29:28 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	Leonhard Hesse <leonhard.hesse@bshg.com>, =?utf-8?B?TcOgeGlt?= Pedraza Padilla <maximpedraza@gmail.com>, 
	David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 6/6] drm/panel: synaptics-r63353: Support hw state
 readout
Message-ID: <axly1SB9AOMERduQ@houat>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-7-dario.binacchi@amarulasolutions.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
	protocol="application/pgp-signature"; boundary="nod2x3kletgbti4k"
Content-Disposition: inline
In-Reply-To: <20261202103901.577431-7-dario.binacchi@amarulasolutions.com>


--nod2x3kletgbti4k
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH v2 6/6] drm/panel: synaptics-r63353: Support hw state
 readout
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 11:38:54AM +0100, Dario Binacchi wrote:
>  static int r63353_panel_probe(struct mipi_dsi_device *dsi)
> @@ -261,7 +291,8 @@ static int r63353_panel_probe(struct mipi_dsi_device =
*dsi)
>  	if (IS_ERR(panel->avdd))
>  		return PTR_ERR(panel->avdd);
> =20
> -	panel->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	/* The line is driven when the panel is powered on */
> +	panel->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_ASIS);
>  	if (IS_ERR(panel->reset_gpio)) {
>  		dev_err(dev, "failed to get RESET GPIO\n");
>  		return PTR_ERR(panel->reset_gpio);

I'm a bit confused here. It was starting as 0, asserting the reset GPIO
to 1 in power_on, and 0 in power_off.

Given that it's a logical state, not the physical one, I'd expect it a
low reset GPIO to not interfere with SRO, but also I wonder how the
device can possibly work if it's reset all the time after being powered
on.

I think someone forgot to set the GPIO polarity flags in the DT and the
reset GPIO should have been active low all this time.

Maxime

--nod2x3kletgbti4k
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxlz1wAKCRAnX84Zoj2+
duOuAX9R1K8GFSgRHee+S5gSeKGPF8AML+0gKHpIDkyLsFsNQEu7YfsW8WV/ujsB
EcaCt2cBfRfpcL9Cn7vw4XueoXaC+7oNnVtGYTKKVV8kw3Tf2ENzPd1NnNgNPf5U
+mwYaniY0w==
=/VJE
-----END PGP SIGNATURE-----

--nod2x3kletgbti4k--
