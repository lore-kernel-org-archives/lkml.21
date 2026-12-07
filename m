Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669888;
	b=GQ9+skOm0zRew0+eoTAio4ikjMcbEjpx6GPl/W/K9ACAxk10t9ERy4W3eWUSGiamdcD/
	 9zvDw1ET7R8siPlib5WFIZp8Dg3I9yZ9W8RBDohyBQCuaIYdJ/IudwdESovLLuxyFK+v/
	 bL21SzZ5H4nqmQeBKOIky+pomsneNPtLxfVCzTUO8jQwhCCrLGdkQHpkPPVScnJQk7yBp
	 RJXcAwaIkNz039QKzsD3KWVFCRBSA36WZ6eYvNaQ1kMwSWvCa/Ahe6EvMMh/1vnEh60O9
	 FX38GhdKQytwKanxam6XCc0i3Sxj8dgGbjdceIEVhEwps16TW9AjYarVHHpTNkSXjnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669888;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5Pl1iRTKvPmmB+a0/nZfOgyI/nhCuUHb2Z4ZkjkTdkE=;
	b=zsziTXih6EiMJGeUJoAkdb6JJXFr9i1LEJQTc2bGJXRnhmYc91fuE/qRumkhiKO9bHXv
	 AEn4ANgOdr11KkGsy45Pt3ml/NdZoseIdKABwUdkXvJ03zITzxfO8qk6G+f3HDl2CCarw
	 4WVg+RIQ/8VFNhu5jrYXpIvcfrYaaA8NBRBGVIItwA5y6hCgbGRLuwNvqM6o2B48k2WWV
	 mTu1z8sU/GMhallLQOKtvYMupLvHi59HLMw68i2DBo9/6A9GnNYcDDMUDynaZ9otfrwUh
	 WuSupB95u/gtBQAcDjpTaPjJzXkdF0oj9ykKSmDSktAtjXVOIoqAoA67/GMvk6Uom3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcX89M1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE3B606A31D;
	Mon,  7 Dec 2026 18:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcX89M1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72AC41F0093B;
	Mon,  7 Dec 2026 18:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669887;
	bh=5Pl1iRTKvPmmB+a0/nZfOgyI/nhCuUHb2Z4ZkjkTdkE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PcX89M1bPBKOAM31BZ6y7ByAOm5a16kw9AVZHOymUDS4cpBScviMR26N+nEVeTc8n
	 RlBZDpshXNw7Ti0ux57RWp3tFIHsk9j1Eb+yoziIlvFgt3RVojjdYxTdd9GC5jSigD
	 IoxfiBTen9FBzug2XCcC3LGYEmcREfl2lOkwvB1xcUrCVGeoGco2apvuzBDzzZrIK2
	 +//o21ibNU0mbMbDQG8HXoV15BT33S+xhAho32zzYtjpCqDKHrjFxt4MM7HW+zClpc
	 un4cd10goKaJVmIW+Gaj288M+gYnjAAErbnh8hJQVssQU6bizBssY2VNTw4QWghYtd
	 g91/M0Eg+cJ/w==
Date: Mon, 7 Dec 2026 18:58:02 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH 1/4] dt-bindings: interrupt-controller:
 thead,c900-aclint-mswi: Add T-HEAD TH1520
Message-ID: <20261207-underfeed-raft-1e066d7cce32@spud>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
 <20261207-th1520-aclint-v1-1-44c738580a61@iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="Ov6IakgiGAWO1RyF"
Content-Disposition: inline
In-Reply-To: <20261207-th1520-aclint-v1-1-44c738580a61@iscas.ac.cn>

--Ov6IakgiGAWO1RyF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Ov6IakgiGAWO1RyF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcBugAKCRB4tDGHoIJi
0hTxAQDYNnM0zO9A5h4mOloGPDiqPpC3LYifGElEsTSL04P5CQEA7HAfgipMhBEg
IlU/h8RxrLRk58Jy9kpYyUWptyUs6wY=
=aqWt
-----END PGP SIGNATURE-----

--Ov6IakgiGAWO1RyF--
