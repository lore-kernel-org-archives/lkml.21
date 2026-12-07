Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673942;
	b=U8N36Pz757/8s2w1TLVbAw8nWByORVWjm6QSYmZwdnoryePLvEqBQs2cB5ksJB77Bl05
	 Hrk+VAmFJKNZozJKAHbmrhlO6QCFe6CwXYxoKx5i0zbRcRreRxu1Fi28wQHNaghZDEcPI
	 i6zfmmvL03jFMYyLKodjFcrMwa5yThylL44uB4PZtBf+5E3hPZg/IWDOvKA7DCrJTVAjC
	 5kMyH1ZSkZocyYO8NfK+xwND8DTHh77g91qqvzbHznzkQELSPEDwvlr11DBaZLgwYGUI/
	 c6gY0EnCRPTlQrz1mqnqx2/rjUMFkPnrCKdIgZrEB+/oupxcsraNLDbIZJdzAm230JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673942;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r4CeZO+sgFEKr+kPYYOGydBICFapfL16zcrO+12tXdQ=;
	b=K3MLPlpcU3eDVViIsdvG+j6FNzF3/Kj1wdcIP5ajDjsf9LemaWCt6yx0v0V9mmp3guP/
	 cUhO0fh2uaS30EM5nxpoxiW05K/D2z89ouX8TmC9+pwdS1FTtO2BgLnWeFuLW1eyTPLJs
	 yrovg4X5uPhY3lm0VMGbW6f8omfaSndf7XzYmQNCWThtl1UepC8Z5CB10V4gRaU+XStne
	 MV8Y0rBjlGTaVeasJc3+rI4UuZIzXawyB7qU8lO86ky2tC9bc7gkAnLrq54kpDbwOsCra
	 dI0HQBzCfor2TJQvmLGKU2Q+iaA1N4OGm9pD17BK5i07gd5PrbgTRdwUpVxUxuZ2L/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXGBDiIJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6A2606A686;
	Mon,  7 Dec 2026 20:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXGBDiIJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93CB41F00936;
	Mon,  7 Dec 2026 20:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673942;
	bh=r4CeZO+sgFEKr+kPYYOGydBICFapfL16zcrO+12tXdQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jXGBDiIJob+CljEq8gMQF6iRXIkYGSOSnIZnsyJF9sDIkZ+kiUg9UUEnFG/Q3NJZ2
	 6c6XX33mkW9o1r9S2ZZJkDOQPtCAzkl9ZDQHUJs2oOlg+0BL49Zm/e9IQxN+dJw+CW
	 QuMwtl2V/20jWQdLEHG3Y/Ylb0DKNDtuV4wRv+1JQzxUQ7jhNseytFCfXiDrtPiqns
	 vGJVrXPlwOV7bBH4byp+VElPfVPdT9bbvP/3EQitsGwWsOkXLb56HNE3/Rp9Io7UwC
	 i37Z6RCttE09AaDf3cdf1TFwmEgD/zblxm2KoqkFh5mM4yESRFGLGhT/jIjOxNjxDG
	 cXiZMd+6qiVzw==
Date: Mon, 7 Dec 2026 20:05:37 +0000
From: Conor Dooley <conor@kernel.org>
To: Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	devicetree@vger.kernel.org, rajeevny@qti.qualcomm.com,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: display: panel: add optional
 wled-supply
Message-ID: <20261207-proofs-gab-7566a7175472@spud>
References: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
 <20261207-wled-supply-series-v2-1-8bec8c11c578@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="QtkausCPB+KRKUGQ"
Content-Disposition: inline
In-Reply-To: <20261207-wled-supply-series-v2-1-8bec8c11c578@oss.qualcomm.com>

--QtkausCPB+KRKUGQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--QtkausCPB+KRKUGQ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcRkQAKCRB4tDGHoIJi
0qS5AQC4dzZABg5/LK/5iDOFu2Wmli4uGjPElxAjLAXYEmCGXQEA0lfjr+ngYqiL
Y6X72NculVhRaiXLpEUDDwiKYW33PAY=
=8xdH
-----END PGP SIGNATURE-----

--QtkausCPB+KRKUGQ--
