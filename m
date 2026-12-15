Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353658;
	b=AXsSI6aBzLeFHV0UAV2VG0iCLjDpCB2cQEgSyqHziQ8gpDTmynNaHPPyQAZgE7Mgh39i
	 q0hlqkQ2i20VZvyfQSlAjBRd4U+5L+Ukpv8BzOySJUlbQ/xLdIuU60/sY+hknBoCEdwwT
	 3pB2M+aLqCd9jm+tEWEQ7chV3PNNvS0JXJDj1VatXGrN6qt0K7Rhlr9PBCFbto7+edPO6
	 t5v7VkBtOJEOtSmekDhQ6UFlfeC68NC1xQcHvoqiYbkIKNr/TNS61TAtoBn1WXuQn+A1C
	 KXbhXds/TixmeCJZZCzMBrbFGODy5q9WSxSRmv0c0C/SxlYRubJtl2CcmJgiZV8pStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353658;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uvBHz4Scpa7NJ9gqYCfZP6SaqJ4WJiXNULPDy7sQc58=;
	b=BHKwd1KrrrvX2Gyp4M4vxNWdb6M7X2Hr0HUwIJOC9WGWWnqsjkbfIAGKYHA7uv/k7Vu5
	 x3uwc1WuQU3onjR4FqwI2BCyN2HdW5zaGHy8vsYbnI2YxTG91Wat2l8i6fHFk4FwOJjVZ
	 0hIaR44rBBvtuuBSfiO5AUa2AkTuEsIcRl4yT4uk/p60srNVwMsG6aa3FihX/kWqnDki0
	 3EE0v4Qi2goeFitU49YD+do0czJmDv4rZ6m5fJCn70SpjqrHiReEum3dy6cdnnp215oY+
	 DGazCWmOBMmF7uQEl1MFcRN1t7G2TrdeLQGytssA19DntRdRbqE6VA+0hqaH1BrCK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoL3daKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637C0606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoL3daKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AD821F01564;
	Tue, 15 Dec 2026 16:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353658;
	bh=uvBHz4Scpa7NJ9gqYCfZP6SaqJ4WJiXNULPDy7sQc58=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aoL3daKqvWkBr8qh0R38J/LYUdbWaCO6h/TKvsr4figak4xMH1WATJ3qlkfXHr2og
	 o1GhqlwPxr+SA7qZQopKNoolgVGLIWyw0OEzWye+L22O/IjasgRJalJz336IKiiNm3
	 2Kp+RZyRw/z14+pycC9O15WdKjGIRmZ4cUiL6SfOP5wR58WJEyL2F6vvTOLIJoKDc0
	 aq6QxvqYwFCVHxf2hifBmrcaDlYg3dVXYYI4AIn0mCr/JH/IE7nIkTdXBVlLoOHAWU
	 7/zeGoRLnZuivTCnsh/AjOxuZ4NZuGD/JSMglEF2MDgR6Y3sQfOaxd66fQtb1PRAkM
	 IFEMRujBSZExQ==
Date: Tue, 15 Dec 2026 17:54:15 +0100
From: Maxime Ripard <mripard@kernel.org>
To: andre@nadox.se
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
Message-ID: <ayFwANyYfKsZjL6X@houat>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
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
	protocol="application/pgp-signature"; boundary="t2ojvzvr4xnb34lc"
Content-Disposition: inline
In-Reply-To: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>


--t2ojvzvr4xnb34lc
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 12:09:50PM +0100, Andr=E9 Jerleke via B4 Relay wrot=
e:
> From: Andr=E9 Jerleke <andre@nadox.se>
>=20
> If "max bpc" changes, connectors_changed gets set, and that always
> causes a full modeset. i915 and amdgpu compare the old and the new state
> and skip modesets that aren't needed, but they only clear mode_changed,
> so it doesn't help in this case.

Then it might be what we need to fix.

> KWin changes "max bpc" from 12 to 10 when it starts. The internal panel
> of my ThinkPad X1 Carbon Gen 6 (i915) only supports 8 bits per color, so
> the output stays the same. Still, the panel turns off for about a
> second, right before the login screen shows up.
>=20
> Set mode_changed instead, like drm_atomic_helper_connector_hdmi_check()
> already does if the output bpc changes.

That's not the same thing though. max_bpc is the upper limit userspace
sets. output_bpc is the actual value used.

As far as I'm concerned, the connector did change but the mode didn't
necessarily. So it's not really where it should be fixed imo, if it even
needs to be fixed.

Maxime

--t2ojvzvr4xnb34lc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayFwsgAKCRAnX84Zoj2+
dv7pAYDLBuYIRiSIuZfpNtNvJdS44SpUu2QyXD4WgEBYYhReVJy6EgGUD9gtcU/1
LtKn1/8BgItVh7aASx8UPaPRMN/d+AQIgKqLZDhAUxtWp0CDxzBp//fk8aFHLI4B
5zsQAQsUmQ==
=+16X
-----END PGP SIGNATURE-----

--t2ojvzvr4xnb34lc--
