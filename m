Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413038;
	b=dWHQiIfpKsz5SErDdOoQ8etr9o/W545vz6tJwuneeCDXkrEMMcTOcLV5s9uzAIdWGNE7
	 hdoyCRFoh70ICLDa8Lf6cQCmcmw6LXtf5FEYhdySIfAGD1/s5yK/+7RGMweh2fSwMAydm
	 iffqs65eTbDNZcNLPHUS9v+iO6V+fdD3kVZuRQiW/0Z+4kNMGjIheQY58qK7vCDarbdf9
	 ++h1ijFhd27/lJ93yc0HBQWqdiUsZ8L4pFY8jkh6lxpHq9SdtcboUan1QWsRUrfmUkT3F
	 9Ov2okKSuvDbCgVpxPm4pthwn4VM9XRc2iB0EVDNCDa3ChU2tXdACN3m8qKGLQ2iV5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413038;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S5jWd7VRZreDf2yvU4A8Z175nRcCVQDqkUGGObnQk2c=;
	b=azkAuKK6a80IesBZ2KQRNzROtvaq8oCRhX7W4OGdHYPN/Vm11PUTA4jP+aCIS7D6WfIb
	 xnomeQnXGgNOvdlYTRLZ9AVMCdzwgHfhh6GsihYqK7ZdxDrJ1abYYkG444dR0PX505NED
	 A6RxPZ2oQ4/SKqUrBSGcBi0MLJ2zK8GhZwSiAKTBrMGjmr0WidychkZ5bc543sIpXq7BT
	 s/Ru0N+zKpQHtQgW5z7uLT6tKHCoOqas2Q393qn/eQl+mdM8iZgbbk5lInT80jOBmJV/7
	 1959C/1vS5WjQ/DrrGgl3HKMsgDkL+TSBXs79O8nw5/HZ1wtjiBK/6hjZPfSL34D3Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpJ0GYvT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C51A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpJ0GYvT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CF0F1F00936;
	Wed, 16 Dec 2026 09:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413037;
	bh=S5jWd7VRZreDf2yvU4A8Z175nRcCVQDqkUGGObnQk2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YpJ0GYvT9cvWw1rYLl73TQDJ8XGpNTbjebYyldbb37k8a9zjLVvA8/hQfrtTGEfE8
	 NbCOfsrjP9ppxjpiD7IWA27ATiBVXyAaSkhvUPLhSP3L8RR9rcy4wSgnBUDnOahSpV
	 DZDopxshc0+OQqrSt6TjGUJaeMoleHgVUDIUIgZ2okBP+Txwf4FfS+2PcXIrF4rT8I
	 mIguQUyp9qjleaT8fKz9lebpHB9H9WWo6QUx2p500JSODa4ymPhlqqvtUfQXLOkyl4
	 yhjaDU3vUNPQvA9RGS6Uev4Yu51LAT3Zt2ID8p0BwwQAoao9pVSvfQAIU2F5Pqwchk
	 lWB9U0UiTnJhA==
Date: Wed, 16 Dec 2026 10:23:54 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Michel =?utf-8?Q?D=C3=A4nzer?= <michel.daenzer@mailbox.org>
Cc: andre@nadox.se, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
Message-ID: <ayJXwuBhgGSQHWFi@houat>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat>
 <a9f7a0ba-b1b4-450f-8001-205a3259751f@mailbox.org>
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
	protocol="application/pgp-signature"; boundary="6gvjggili7tdw5mm"
Content-Disposition: inline
In-Reply-To: <a9f7a0ba-b1b4-450f-8001-205a3259751f@mailbox.org>


--6gvjggili7tdw5mm
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 10:10:09AM +0100, Michel D=E4nzer wrote:
> On 12/15/26 17:54, Maxime Ripard wrote:
> > On Tue, Dec 15, 2026 at 12:09:50PM +0100, Andr=E9 Jerleke via B4 Relay =
wrote:
> >> From: Andr=E9 Jerleke <andre@nadox.se>
> >>
> >> If "max bpc" changes, connectors_changed gets set, and that always
> >> causes a full modeset. i915 and amdgpu compare the old and the new sta=
te
> >> and skip modesets that aren't needed, but they only clear mode_changed,
> >> so it doesn't help in this case.
> >=20
> > Then it might be what we need to fix.
> >=20
> >> KWin changes "max bpc" from 12 to 10 when it starts. The internal panel
> >> of my ThinkPad X1 Carbon Gen 6 (i915) only supports 8 bits per color, =
so
> >> the output stays the same. Still, the panel turns off for about a
> >> second, right before the login screen shows up.
> >>
> >> Set mode_changed instead, like drm_atomic_helper_connector_hdmi_check()
> >> already does if the output bpc changes.
> >=20
> > That's not the same thing though. max_bpc is the upper limit userspace
> > sets. output_bpc is the actual value used.
>=20
> If max_bpc is larger than the current output_bpc both before and after
> the commit, as in the scenario described in the patch, can the max_bpc
> value change itself actually affect anything?

Generally speaking, it would make sense to me, but the actual output_bpc
being picked by a driver is not tracked anywhere generic so we can't
check it at the framework level. We need to call into the drivers to
tell.

drm_atomic_helper_connector_hdmi_check() would somewhat solve it, but
it's only for HDMI, and fairly recent so we have a majority of drivers
that do not use it.

Maxime

--6gvjggili7tdw5mm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayJYqgAKCRAnX84Zoj2+
dq0pAYDlh7h2E3T5w9PU2O3RKvFnxkARzwuH4lW+s1/I+iTW7DumxfB+PhQnJDif
G9qW0OsBgJ0SFKwCd7/qk3s2UKbQ1o9RrzTIQ422+J0zFv1UcthJ/74im7NBLjW4
CUUkM2MCZw==
=Ufgc
-----END PGP SIGNATURE-----

--6gvjggili7tdw5mm--
