Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829365;
	b=y8UmpFEv+scBZJpYnsbvNpQ0PYYUOHAUN/u/+PrxgBsE4r+qUk/5lSgKDZ29mEtlk4EJ
	 7Dxv9iHmOj8ckMDkpYDToUNFImZ33bfKJK78z4pAvPub5SFcd9UDwsO/KRcDsbiH9nK2Q
	 Zfo7FHr7dWbSp4I/lw4N+J74eC8T0qd4KEdwu4PszzVefBAeFtvN8bhLgY0PytoFZG5vS
	 yAIdkoOLbFGsuicQwN0DR1dale1f9tWioFYRK9KEQCkSChKvIEKB6FextOU3wioC3udav
	 I7DLlDZM3J/xGmHvbu8BCrpoDq56/K1w7/QoeDU0qAmYDNELOQWZtTbZASchXhtpWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829365;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3z1RdJKpZvvgw/d9ynsZ3fQ4tsDa6S5xkVrNYCh039U=;
	b=QvutUcBW3AWt14VKfla6rCbqVk6es7OoQe/k0KImNrfdkZssOctM76COobFP2ajM+MYv
	 X6PYye6M1ofWmMxamL2vV0mncHBqRCj5gv9gJ1doyRJ7h31VSEG7tKXee9yIey3fAbobJ
	 RJGVqj7xJ5IiNto6z9lFK3AzjK+Xd96kO9gk0HlnQpwjytE4IxBSg4V87lKrUzJ7KH0Bj
	 57V385Jvb6CJhvdLWQ6j9bUiNYK1VWpKAFA+GggGyzc+3r1jgcMuWNXSfJ5inQwctZ2aB
	 Cc60TgE6OnsPhPR9mDoS7inzjkSqa8SHep1Ewabg+4Q7mm5HVUkzh3W9CHE5GcP0CEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOfla5lt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F59C606A689
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOfla5lt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAA481F00A1B;
	Wed,  9 Dec 2026 15:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829365;
	bh=3z1RdJKpZvvgw/d9ynsZ3fQ4tsDa6S5xkVrNYCh039U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hOfla5lt0Bnj3Sd6pMNkbAIRxbEdJyCa4denE+AZerG4zCpmp+fA3kFYGFbzEeoTi
	 QQ+76jezVj5VlipS9RKkrdm0TQKE3/2tNyu3pKIpYKylgMjZIO97QMghyFCVAf1yLz
	 a0Kl7sL2S6zNhqRHs5BN1pMZi4rplPBKWRer2m8Hb3hnqHx5angEDYOXUJbHHfqeHJ
	 vBdvyLTRCKBU0Uyj5iELRJpTvrvesqHDyW6SJ/khL1mh63JqKKuDp8ht3qw5hpko0t
	 g+Lgz4JOQnFQGm5fTsWk414xJzAScqeElsGr80drjG/n1AuoM2wJpyhJaS74wQrviw
	 PdeP9mJLLz22w==
Date: Wed, 9 Dec 2026 16:16:01 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	Leonhard Hesse <leonhard.hesse@bshg.com>, =?utf-8?B?TcOgeGlt?= Pedraza Padilla <maximpedraza@gmail.com>, 
	David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 1/6] drm/panel: Add sro_enable_resources hook
Message-ID: <axlwUu4wWb7VESkd@houat>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-2-dario.binacchi@amarulasolutions.com>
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
	protocol="application/pgp-signature"; boundary="35sxvj6ltzbdfc5p"
Content-Disposition: inline
In-Reply-To: <20261202103901.577431-2-dario.binacchi@amarulasolutions.com>


--35sxvj6ltzbdfc5p
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH v2 1/6] drm/panel: Add sro_enable_resources hook
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 11:38:49AM +0100, Dario Binacchi wrote:
> When a panel is read out as active, the panel bridge prepares and
> enables it, so that its driver holds the resources it releases when
> the panel is unprepared. Doing so also resets and initializes a panel
> that is already displaying an image.
>=20
> Add the sro_enable_resources hook, for a panel driver to acquire its
> resources without touching the hardware. On success the panel is
> marked as prepared and enabled.
>=20
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>=20
> ---
>=20
> Changes in v2:
> - Rename the hook to sro_enable_resources
> - Call the hook from the panel bridge install state added by the
>   state readout series
>=20
>  drivers/gpu/drm/drm_panel.c |  8 ++++++++
>  include/drm/drm_panel.h     | 10 ++++++++++
>  2 files changed, 18 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> index ad521b6894ca..0286934de676 100644
> --- a/drivers/gpu/drm/drm_panel.c
> +++ b/drivers/gpu/drm/drm_panel.c
> @@ -360,6 +360,14 @@ panel_bridge_install_state(struct drm_bridge *bridge,
>  {
>  	struct drm_panel *panel =3D drm_bridge_to_panel(bridge);
> =20
> +	/* Take over the running panel without reprogramming it */
> +	if (panel->funcs && panel->funcs->sro_enable_resources &&
> +	    !panel->funcs->sro_enable_resources(panel)) {
> +		panel->prepared =3D true;
> +		panel->enabled =3D true;
> +		return;
> +	}
> +
>  	if (!panel->prepared)
>  		drm_panel_prepare(panel);

I assume this is based on my previous patch?

I think we should make this one standalone and merge it instead, the
other one will never be merged because it's obviously wrong, but this
one is what we should be doing.

> diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
> index d9059a9606fc..f64b4771a54a 100644
> --- a/include/drm/drm_panel.h
> +++ b/include/drm/drm_panel.h
> @@ -136,6 +136,16 @@ struct drm_panel_funcs {
>  	 * Allows panels to create panels-specific debugfs files.
>  	 */
>  	void (*debugfs_init)(struct drm_panel *panel, struct dentry *root);
> +
> +	/**
> +	 * @sro_enable_resources:
> +	 *
> +	 * Acquire the resources of a panel found enabled when the hardware
> +	 * state was read out, without touching the hardware.
> +	 *
> +	 * This function is optional.
> +	 */
> +	int (*sro_enable_resources)(struct drm_panel *panel);

It's a nit, but I'd rather stick with the atomic_sro prefix here.

Thanks
Maxime

--35sxvj6ltzbdfc5p
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxlwsQAKCRAnX84Zoj2+
dumnAX99tQfx/gDuBH3AWsF8HECVA33WLEwug2JJVef7wru6VfiItzFL6aUtCx/e
SlVKexkBgPII0u++tJm/OknF7zWuijEqu/ZFW//Z7FR7Ps9syqWrIWAZnpUM/UrQ
wQoW1XxvzA==
=JbQh
-----END PGP SIGNATURE-----

--35sxvj6ltzbdfc5p--
