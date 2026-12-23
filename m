Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067444;
	b=fg9rLDHkad1gS7Zda6t4kNqDtJWJe9sqItfg7ChiIm5S+1gmk7E8l0X9pLOfPfHG73qj
	 8aBDv9FVhSrAX9wIEMTZ9Lyz04NA7q4LYNvTQzUAN8/tQHdA/1evezPSeMSz+S/SEPSTX
	 fH3BwlmuZlRLr8A5jAit9i+SdXpgLBGt3tXKJgDRnh9CwcgrVl+0EeoSMAOf+QozaWiw6
	 EBsj92kUmP7szk258EHnTdrsVSD9r1WUhXlXMRfPfoLopha727WeScN1OctxzjHSciBH7
	 xQzcXRQ05i6c4ANUmsrKnLOXJ8zvFRMfXtiCKcgpbhGo1WuY0PwS+pxTKBW7QIoKM8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067444;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z3PfBVfrdX+P0EQXJv0md9pdkI/V/FfccxkI/TQg1sQ=;
	b=EmDBpjiVuN7yM7c1GNTwE7gQLp8YB7+ZHQysU9+EUOIshqG7VKuEChNz+1huqqOMJS7Z
	 QNzpYDQERv1u3TWF2pyRv9dd/bkkMp0qELq2eNDKPVWs6saxkEUJV6vFhI+NGjvSRGaMc
	 BoquMOLCs2fQAqTY7J9RUcZ0olSkARw8oKdGoy6B87BxaUUnwlX31NCEB2Tzlk3/Zp5/4
	 mGFbf6u4OmMl7HQazmr3Y6QQgJnjwQaaIPO1eSwL+aHgevNKb/0z92wLQdts6QuJXYZCM
	 qUasq0K2fTpE7OSO4sXOsdoWJkOEzDaUEAV7UySzMbJLIKtvphek+DHVHG7mIMd+jRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Polvs79Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC58606A31A;
	Wed, 23 Dec 2026 23:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Polvs79Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDBC71F000D9;
	Wed, 23 Dec 2026 23:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067444;
	bh=Z3PfBVfrdX+P0EQXJv0md9pdkI/V/FfccxkI/TQg1sQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Polvs79YyGxGrh0+gnN/EduI4xb92Y6qfWF1GbElmR0HRZYa0N2oz+nLBf8myPARn
	 SISXp8EUXqDM6v/LWXjEITIaebLb2aObgxRwuEH6mfUYIQMI+qRgcB6Tdm6UgVmxdX
	 lGm/XvaWxqX1MIG1b62/2WhyQZqYs5rurXl3JZT5MguomgB/lVA/w603fR9dyjzBrV
	 N7KrXjE9fjVZB3PMKUnj2+OJeuQNeFLPQnDhPgp25gFY7nfmRUrDL3PGXimuoXI0ez
	 pEQCLP7MaY4atJxfGb8fFD7UO+Dkcv/R23zzy8cRSoLHmdPZsf6DQsi68943cSrPxM
	 zgHzEbrwryKzg==
Date: Wed, 23 Dec 2026 23:10:39 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: reset: amlogic,meson-reset: Add SC2
Message-ID: <20261223-overdress-reversing-6701b201f514@spud>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
 <20261222-sc2-reset-v2-1-e9f9bf2457d6@gmail.com>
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
	protocol="application/pgp-signature"; boundary="FNeItIoKHObGmppT"
Content-Disposition: inline
In-Reply-To: <20261222-sc2-reset-v2-1-e9f9bf2457d6@gmail.com>

--FNeItIoKHObGmppT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--FNeItIoKHObGmppT
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxU7wAKCRB4tDGHoIJi
0voKAQCH7iDc+YSTvDvZfeaChbzBp/j4k+6yGlsKMpGubqXY5AEAyw2RQYuKvaYi
yNrcmb2B5lUq0iemdD+tcca0PLOQlw8=
=SJcw
-----END PGP SIGNATURE-----

--FNeItIoKHObGmppT--
