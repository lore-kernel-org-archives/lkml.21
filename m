Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618781;
	b=tZXzKooizErpVCeNJRIiJYwzi3+eHQh+4fEyzDeRs0WEte/F3FTTXZGJ7gllRZ4rC7CM
	 9zNeCIFoc34AsWhDUBDPN0+w38LZWIAdUDTfKMAYdfaNGZw8ijL5XJmpbeyPyhPBwscgr
	 4yn4T8Kgit2C7lIsx/yAjwEtUnxr3vIGsSZb1MisMtn50a5b4uBaXktz64RHhPlmw+SGZ
	 NRSykuW9vAo2aVCKFD+G1BwkOTA839/3Rzo0Vo02zcqzJ/kXYnNGqn0hPEAKZ/4+ztu0d
	 67bwBLAwiASHk1fKi2RmveK6dh1xK3Xe0uYZwXS8HpwWnNv7FpHLZnSwqiK7oLyR2gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618781;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5W2xYtpIHJSqWgfI5MH9D/CHPxgaemnvpHHux9uvDs8=;
	b=XUIhbWQ/YPkAWVaR+7gS1Hvz9fstdlshJa9pPFSRUCf9D4sqImUuqMuD23qCfu+0ZH7f
	 1LbhupOW22U7IbMg/X+ZuXkjsO+MCnu01vT0xLXXWRIxOOUrKIARwKqETKu1DKdo1iGCb
	 YCZzlKGMkXahVF4IW2tnjB8d22DwrMyKX2CLUUrg2Ex49KapRGeKRIhJG5JVS5VjoF0Ua
	 WZIX0q+IUU7I0/QjxF8xoqP06G7WSh4acHXjQ2QzuULo3rikdFa16C6T3LyAhnrZyG3wl
	 FtXb+IHvvCWRuKskTeaMyvRs7zSMQ3Zfm0DMwCspMw5lPjWy+Gbf6j/FJeuM7wtizWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTtzNgh1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76737606A336;
	Fri, 18 Dec 2026 18:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTtzNgh1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8905A1F000DA;
	Fri, 18 Dec 2026 18:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618781;
	bh=5W2xYtpIHJSqWgfI5MH9D/CHPxgaemnvpHHux9uvDs8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FTtzNgh1lsJYC20HWL1ikL3dbSnExqY5AHohwsmjk+Ovxd5AT+hboClW6OgidLK/r
	 SKzu2hStEuylaI/OAbkVLCzJFhBr37/c0AtXf/VwvbhDhD45WAwX2rnz38eUYlVml/
	 fPIODsmzAC4WtAr8yZUHszuzo2/Khm4dJ7kfX+i5PJ+RLu2bCR2Ofae3oeZdGcbC5+
	 HpXdHvtBqYvlVndskzMlngWxx76QUvcsjbOR5QJ0IJp+xaTDjk5LnCq2soXJoZMhel
	 3IEyrjkqdPpBEhH5MIsje+b2DYsYZcA4uP1fdlxJk7ZDn2zK/e3DsePiuz+I2lmpj1
	 XIvESO7vreoFg==
Date: Fri, 18 Dec 2026 18:32:56 +0000
From: Conor Dooley <conor@kernel.org>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer
 AX11000 v1 based on BCM4908
Message-ID: <20261218-deceit-charter-950cdc8161f0@spud>
References: <20261218154217.559880-1-kudzo51@gmail.com>
 <20261218154217.559880-2-kudzo51@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ZymxZoLrBlstM99f"
Content-Disposition: inline
In-Reply-To: <20261218154217.559880-2-kudzo51@gmail.com>

--ZymxZoLrBlstM99f
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--ZymxZoLrBlstM99f
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV8WAAKCRB4tDGHoIJi
0vMCAP0X89vuCW22twEFcnOaslNNN/8s/16pEKCwLXgtAcA5RQD+OqzcxbPKBsj9
9G2rq6lK/3L3MX4NA3H06mu9yeFhogc=
=YahA
-----END PGP SIGNATURE-----

--ZymxZoLrBlstM99f--
