Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116860;
	b=e24L4DGDRBNJA4FeetnKAgyCs7NiEwIVJurgIwaPVw/o9V4MQzrkQkcEPFvrW2nX8ql4
	 84AE4zx/XY9xBvAG7qZhxwgMT25pyIgxQ1vN1vZFCGDMwhHbDMfFL1a3ZylEDWS869YuM
	 wqfx/CpADEBWxRszAJUbRKxbcgYtIiWRhwgP3qlX8Cc5BB5CUNRsEvaSwcrO7I4p4OGdM
	 1k0xaKKlwgaLp+9pCEVAm7+hNrOh9PrtWS0Tw9huPV0zt2FKkXIeJ613w4SXTjDjp/a9m
	 kfJHow1ppVee8PNMuIaV+TMQAWsWnYp7pe2xV6+iWNsT/cEX0gLwlLANiSH+AiHthuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116860;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SXyc+BNzzAoS/0ZrckRZlMtg1Jabj5uXc7Pgl4QyWSk=;
	b=UK4H30h1ygc6AcAOjZSDEvZVeSxsw6B1K/76FxLxagLFeEHvrL0jJZO3dw+ZOrW0YFR6
	 oeHq0bvu9iPeQABHsUCDGtFJRM7TzeIlKekv1kIIsafFdUWNC9p526gEi48brUdgvjq7Y
	 tLnFRi8HjepfWHQYSvGI6aQGqElTgJJSUj5mk4dmXhVZv0wFV2pRWIK4AD2wYNQ8A2VUf
	 isgXu4zS9A783jpjF2qecT/ZlrHXvdeMBHwQrxj0VKcZ/e/55sT9Pn00ZmLtb1Iw30LVp
	 YyLAu383htkCQq/g/RTP6ASGRr2kLbPQrh9EBkI/cDsyrQSu9f+6oySqS3FkiH4fBuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwYUOpFJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B11A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwYUOpFJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D79CD1F00893;
	Tue,  1 Dec 2026 09:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116859;
	bh=SXyc+BNzzAoS/0ZrckRZlMtg1Jabj5uXc7Pgl4QyWSk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lwYUOpFJaerQhw9ls3zVcr8G/ct9p5t0qqDS7nXJ2xhhgrikFoJ3I47Fvbe40xVqJ
	 mCBnenHEb570syPkA2WyzMrpWUVJBsJAkaqvuZLOaF4SLY7qZEGqW5y7/Drj0g56Kp
	 EIgporHe+YR77RL5tEbaIpTM3rudkEsqOAFwHASSY/xkkCwIa6tJmhKTLY5HVB9xwT
	 wJBkOwX1aHPVhJGISZQAoG6r0McpIvLC5G4ANT5EsLgWGiCHAMt5b5t9GPa0fLIE/e
	 /mVQGtSc7+QFNx+fSpNpmcqxSZGs81k+4v0DB7nNSEm7XYojZRwGGXZNIdDSP7k7on
	 kCmslpOVzsuYg==
Date: Tue, 1 Dec 2026 10:20:55 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Louis Chauvet <louis.chauvet@bootlin.com>, Haneen Mohammed <hamohammed.sa@gmail.com>, 
	Melissa Wen <melissa.srw@gmail.com>, Daniel Stone <daniels@collabora.com>, 
	Harry Wentland <harry.wentland@amd.com>, Jocelyn Falempe <jfalempe@redhat.com>, 
	Jonas =?utf-8?B?w4VkYWhs?= <jadahl@redhat.com>, Michel =?utf-8?Q?D=C3=A4nzer?= <mdaenzer@redhat.com>, 
	Pekka Paalanen <pekka.paalanen@collabora.com>, Sebastian Wick <sebastian.wick@redhat.com>, 
	Simon Ser <contact@emersion.fr>, Victoria Brekenfeld <victoria@system76.com>, 
	Xaver Hugl <xaver.hugl@kde.org>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 2/9] drm/atomic: Add
 drm_atomic_implements_create_state() helper
Message-ID: <aw6Q_1SF3g-4RUW7@houat>
References: <20261120-drm-reset-state-flag-v12-0-42d63d7417fc@kernel.org>
 <20261120-drm-reset-state-flag-v12-2-42d63d7417fc@kernel.org>
 <557272d8-5e3d-4fef-b9f6-51ee54307841@suse.de>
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
	protocol="application/pgp-signature"; boundary="gfrwvjjsnzz3fywc"
Content-Disposition: inline
In-Reply-To: <557272d8-5e3d-4fef-b9f6-51ee54307841@suse.de>


--gfrwvjjsnzz3fywc
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v12 2/9] drm/atomic: Add
 drm_atomic_implements_create_state() helper
MIME-Version: 1.0

Hi Thomas,

Thanks for reviewing this

On Tue, Dec 01, 2026 at 09:54:25AM +0100, Thomas Zimmermann wrote:
> Am 20.11.26 um 14:10 schrieb Maxime Ripard:
> > The atomic reset path will need to create pristine default states from
> > scratch for every plane, CRTC, and connector. This requires all of them
> > to implement the atomic_create_state hook.
> >=20
> > Introduce a drm_atomic_implements_create_state() helper that iterates
> > over all planes, CRTCs, and connectors and returns whether they all
> > provide the hook. Color operations are excluded since they always use
> > drm_atomic_helper_colorop_create_state() directly.
> >=20
> > This will be used both as a precondition before filling a commit with
> > default states, and to report the device capability to userspace.
> >=20
> > Reviewed-by: Daniel Stone <daniels@collabora.com>
> > Signed-off-by: Maxime Ripard <mripard@kernel.org>
>=20
> Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
>=20
> But I have a question below.
>=20
> > ---
> >   drivers/gpu/drm/drm_atomic.c | 49 +++++++++++++++++++++++++++++++++++=
+++++++++
> >   include/drm/drm_atomic.h     |  2 ++
> >   2 files changed, 51 insertions(+)
> >=20
> > diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
> > index 81591173265d..7a77051096c9 100644
> > --- a/drivers/gpu/drm/drm_atomic.c
> > +++ b/drivers/gpu/drm/drm_atomic.c
> > @@ -1598,10 +1598,59 @@ drm_atomic_get_new_bridge_state(const struct dr=
m_atomic_commit *state,
> >   	return drm_priv_to_bridge_state(obj_state);
> >   }
> >   EXPORT_SYMBOL(drm_atomic_get_new_bridge_state);
> > +/**
> > + * drm_atomic_implements_create_state - check if a device supports cre=
ating pristine states
> > + * @dev: DRM device
> > + *
> > + * Check whether every plane, CRTC, and connector in @dev implements t=
he
> > + * &drm_plane_funcs.atomic_create_state, &drm_crtc_funcs.atomic_create=
_state,
> > + * and &drm_connector_funcs.atomic_create_state hooks respectively. Th=
ese hooks
> > + * are required to create default states from scratch rather than dupl=
icating
> > + * the current state.
> > + *
> > + * Color operations are not checked because they always use
> > + * drm_atomic_helper_colorop_create_state() and do not have a per-driv=
er hook.
> > + *
> > + * Returns:
> > + * True if all objects implement atomic_create_state, false otherwise.
> > + */
> > +bool drm_atomic_implements_create_state(struct drm_device *dev)
> > +{
> > +	struct drm_connector_list_iter conn_iter;
> > +	struct drm_connector *connector;
> > +	struct drm_plane *plane;
> > +	struct drm_crtc *crtc;
> > +
> > +	/*
> > +	 * colorops don't have an atomic_create_state hook but
> > +	 * drm_atomic_helper_colorop_create_state()
> > +	 */
> > +
> > +	drm_for_each_plane(plane, dev)
> > +		if (!plane->funcs->atomic_create_state)
> > +			return false;
> > +
> > +	drm_for_each_crtc(crtc, dev)
> > +		if (!crtc->funcs->atomic_create_state)
> > +			return false;
> > +
> > +	drm_connector_list_iter_begin(dev, &conn_iter);
> > +	drm_for_each_connector_iter(connector, &conn_iter) {
> > +		if (!connector->funcs->atomic_create_state) {
> > +			drm_connector_list_iter_end(&conn_iter);
> > +			return false;
> > +		}
> > +	}
> > +	drm_connector_list_iter_end(&conn_iter);
> > +
> > +	return true;
> > +}
> > +EXPORT_SYMBOL(drm_atomic_implements_create_state);
>=20
> After all the work you've done to convert driver, is this helper really
> necessary?=A0 I'd think that almost all drivers now use create_state.=A0 =
Then
> ATOMIC_RESET would only test for atomic modesetting being supported.

i915 doesn't use create_state yet (see [1]), and we might have other
drivers I missed in the same situation. We'll still need it for some
time I think :/

Maxime

1: https://lore.kernel.org/r/20261124-drm-i915-conversion-state-readout-v1-=
0-b7132f72644d@kernel.org

--gfrwvjjsnzz3fywc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaw6RYgAKCRAnX84Zoj2+
diDZAX9Uxz+K375/lBTTpmWH2YMeTloKI9CE0/zkz1lpiv/1DmREae5jMlauw/p4
y+Uxso4BfjF/A/l3pCaxyqXAex87h16DCDwkkvKZRXDXJcZ85HBN/L2YCc02F3aa
4tsng8B4ig==
=6wHs
-----END PGP SIGNATURE-----

--gfrwvjjsnzz3fywc--
