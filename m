Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757155;
	b=fxg5+mxSSIyQ6M7IITt/pjzXaXjVnN+zn4ZW8M8QlhdZxxGy1/pI2MNbdeQSReK3R2VJ
	 MmhWpqUATHN8QJz+qpYH19jCEIpJVvxMTNY4JxGGLurMrrk3n9r8q9df/9QR/1GLxKIL1
	 XZiBW6vHwQok1KguFkWml1ipNVECng35I2d5FbI33v6xPcqzahAXYp8TwDjbctrg5aSSF
	 3kBJzA7R11lnbNXyFY3dgmH5705rgBDmKFnkz+ipgimfJiNn4LB9FLjBV3wm02dnYl8zS
	 bDu3wAwEJ/tjeJ6cK2krAT3m3jCvVDn4Dzqpag6jsC/62ybFQtobz7fRlAnCUgTUBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757155;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O9bEGsU+mRxl1x38nssTmsEQZhDu2WR2rwqxaPTfhHw=;
	b=CI5SFTizEJS1KUIAWid0IATb5SqUCH3g/3AyBDsCgsgJmZX3C2mbd5xy+JYKW8zaDjWg
	 W/eJzTESDarujbBsTtjCGpEpBDjeGZ2HLvDJhUVb+MId4QJVQI4iiEu6IDt/UzzYYH6Yg
	 QuZdu5Zon4LB7/0YuwB7OlHCIN9ZvAVLDWQgA/faiqRJiRTSZATUOl5cFK8jK9QiLdZAo
	 O6rd8UtwJGlEVZES/8T6xbx3vKEmwsXoXf9wY0mpo2/2PG8MIL1gUmh1oev+NH6b3zrHA
	 gg5wUJgTMf5dTCNeqFAU+yNEPYZ8ZLOINoiideP1lSyGgftmEXhEzsaxU4N5bFms0tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4OLxce8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9040B606A32D;
	Tue,  8 Dec 2026 19:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4OLxce8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6B51F0092B;
	Tue,  8 Dec 2026 19:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757155;
	bh=O9bEGsU+mRxl1x38nssTmsEQZhDu2WR2rwqxaPTfhHw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W4OLxce87+ZXKWrkfwUCbzdSpf08r7qgThbIFQw840Rx6Jc8FscCQVn9WowMXoEj3
	 FIdMAG00evhieQLEIOwFwbvCWRk0+UOXFn1a5pYgbNjnHoYbjCooy44/+TIlqXVe2Q
	 BGFjPS9q2QdbLo3pP0Q/hiJxsEyi/htqLjnMx5ldj9wFw05AG0xN6klWrj4VYCaDQM
	 u8sgmY51g08JZF5/aIJKbrg/L4T0vMuN8aDMMJbf7hQy9oYr5VVLZfSYWg+/BI9obx
	 H2fQVcG8FtfTqAxmZ3kawTYEr590slNLTOpCure5/TV2Ry2b2fTZ9Dw6QzZcwsnsb0
	 a9E42XuwdFIrA==
Date: Tue, 8 Dec 2026 19:12:31 +0000
From: Conor Dooley <conor@kernel.org>
To: Frank Obergfell <frank.obergfell@bytesatwork.ch>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: ti: Add byteENGINE K3-am625
Message-ID: <20261208-anthology-relocate-1d6e1298caf1@spud>
References: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
 <20261208135307.595603-2-frank.obergfell@bytesatwork.ch>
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
	protocol="application/pgp-signature"; boundary="UCLFuK5vkx4XjJHp"
Content-Disposition: inline
In-Reply-To: <20261208135307.595603-2-frank.obergfell@bytesatwork.ch>

--UCLFuK5vkx4XjJHp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--UCLFuK5vkx4XjJHp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhWnwAKCRB4tDGHoIJi
0sblAQDc8RA1YWIIiz5k8iBjpn2gq/uA3uDVkJu8lwQn3yj67QD9GSkQtDt5W8lf
NKs/oFuSdSd8ADTVsjEjoNsGeSP3GQ4=
=TIAh
-----END PGP SIGNATURE-----

--UCLFuK5vkx4XjJHp--
