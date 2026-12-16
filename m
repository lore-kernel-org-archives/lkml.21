Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428262;
	b=MV9HecoAIAFo+US7lxBQ3ws13RJEpMsrBIfqX/+SZ/nTXtX7pMAT1NjrxfPDUNPdvE3B
	 Ce+uusLTaGB1ul6iyneFxu2jvmBy9emTuHPwLS2Y+UXcOVifx/pLeqJ3nVrIjgbrKRDuA
	 DlpDhFBYeF82inE26HNpTWi5eoTfaK0Z+GFR6fiDw+Tzbyr+8aR9gQhLxftVvrLiTG/kE
	 dHa7yUEyPuagolsQkm5k2Az3+MoxNkW9IEskqCfHYnUTof+und1u6PkyokkhDB+jiF/KV
	 6IpGA7jjHnWRSERwfzRCJDGuDnIYak6sWDAgdQcbnYV8aWBwxJwI6ZR9sw6u9Tvss3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428262;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KRBuVGmhkMsRN+nPOwkm+gJw8P99zRGdvQ1KsZyddmM=;
	b=3vHTXh2nlRWjTKVEcQbz8tW4XaLO2oARtAa0YLXemulrbp2fT0Ntv6ONE+UZCsw6X0kc
	 llMmP4MkSOygpRyKy4HA/7FrNPvu1+p3WHOK8B7XPBtTOB0q5lEW3IJmmYZtOvCRQDSY5
	 QD79ObIJ/BOQkeDJqUNFmidwb/Z4niiRKG3MdIjmQi+NNMU95bM5FYwYzWwu76Qx+KBBt
	 T7jPtaL8mv+Ek10OxBCx1ZqoVFWQU4W4nNknsysNkWov8Co3obJF7E26EcbbCtctHKS5c
	 OTRftdKgXtkoVI6XmT2yA/lKmASxw5XJHNVxMZFjFed2SrvBgasU7BL+SlY0gueRG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEq1GEjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1FF606A336
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEq1GEjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC1D1F01562;
	Wed, 16 Dec 2026 13:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428262;
	bh=KRBuVGmhkMsRN+nPOwkm+gJw8P99zRGdvQ1KsZyddmM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VEq1GEjbw+MZdDgZSI8ce7Fyv6wCZ4OFIZkti97V9gMb36FUJjfuiUYoQgNVDfeRh
	 RLP6wg4AKXpvmoQwcc1uezz+OSW8YpsN4U9lkww4Ob+WjpkY3tFf/SPO7OMq+BgQw4
	 BXO/Sg6bMGFzw6wFryGBZnyu81dmxpDumCWFUBHWP7xZrBXVg/yvFQpSWAbbrRMr1d
	 BFqvvPaF0l29pDYr3dXOwmO665iR6pgSzCzgYQ/ndsaT5tYVqi3Y7u8RKyVC127FSg
	 moiRBK7S1jnlLXc1h/2IeAE+uz+aqNgOERjeSACNk0tlrzNwmbgK+7/RRDMhDu7Xmq
	 yi9W9fMWCpQzw==
Date: Wed, 16 Dec 2026 14:37:38 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: andre@nadox.se, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
Message-ID: <ayKTmVsDMMVlN7VK@houat>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat>
 <ayHVL1xZ4MGd1wvF@intel.com>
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
	protocol="application/pgp-signature"; boundary="m4wshyiq32ioqapa"
Content-Disposition: inline
In-Reply-To: <ayHVL1xZ4MGd1wvF@intel.com>


--m4wshyiq32ioqapa
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 02:02:55AM +0200, Ville Syrj=E4l=E4 wrote:
> On Tue, Dec 15, 2026 at 05:54:15PM +0100, Maxime Ripard wrote:
> > On Tue, Dec 15, 2026 at 12:09:50PM +0100, Andr=E9 Jerleke via B4 Relay =
wrote:
> > > From: Andr=E9 Jerleke <andre@nadox.se>
> > >=20
> > > If "max bpc" changes, connectors_changed gets set, and that always
> > > causes a full modeset. i915 and amdgpu compare the old and the new st=
ate
> > > and skip modesets that aren't needed, but they only clear mode_change=
d,
> > > so it doesn't help in this case.
> >=20
> > Then it might be what we need to fix.
>=20
> connectors_changed really was added just to differentiate routing
> changes from other updates. The naming wasn't great though which
> probably has lead to people misusing it for other things as well.
>=20
> The idea was that connectors_changed only gets flagged for things that
> really need a full modeset, while mode_changed (another bad name given
> how it gets used these days) gets flagged for things that nominally
> require a full modeset, but the driver may be able to optimize away.
>=20
> Having two flags that basically do the same thing doesn't make much
> real sense. So I'm thinking the cleanest thing would be to rename
> connectors_changed to routing_changed and only set it for routing
> changes in the core/helpers.

I definitely agree we need to rename that flag then, because it really
wasn't clear to me up until your message :)

> Or if people want to keep some kind of "some state changed on the
> connectors" flag for whatever reason then just add a separate
> routing_changed flag.
>=20
> Also I don't think drm_atomic_helper_check_modeset() should even
> be checking these properties itself, but rather it should leave
> them to the connector's .atomic_check() to figure out (just
> like we do for all other properties).

I'm not really sure we need to push it to the drivers either. We have
plenty of drivers and the majority will screw it up given the chance. I
don't dispute removing it from _check_modeset() though if you feel it's
necessary, but we'll need another helper that most drivers will use
without thinking about it.

Maxime

--m4wshyiq32ioqapa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayKUGAAKCRAnX84Zoj2+
duNYAX9WOAvkXi3qmWQ0mnL5804yJr9LOqJ6pSRuzDPIUtyjIyMRudoTepMmwk+R
LZEsaa0BgJX+I4IvUhUIdEFSoD7KYBEAxKUVCLKQsNl/aMyaobL7Tciyw5rTwSvp
5e2TNq0v6A==
=WSRa
-----END PGP SIGNATURE-----

--m4wshyiq32ioqapa--
