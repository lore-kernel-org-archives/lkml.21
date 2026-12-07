Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674665;
	b=yCqIp9A6wVo3yN4kRdKyJAyARrYA1058s/JeetJzjvNs3xIC2CICA/fDkaZsMoaiGQcs
	 noB9MgJt9Wjq5RCqMd1DEVq+TLVuQ4udV5fLlSDjfwGuNSRv/AkXiMFF0rVTXOime+GjS
	 CoB7Ehb+437buQQ3RRVlV4J1UK1e162RIxTxMGhFM1LuZFNDazL7sThr1dmD5OskqQzo2
	 W9aaeevZFydhvVwMmuhDNRxU52Dutr7iW5rQ1oCDHKb3KtvGOPLYHeK/EAjZSEI/mfC/A
	 TzmxcYx4hr72Ue0vWBb3E5q1t7VpNutPFj08tbAOV+aZoghRvEVtBcfNG0LtEqWnhSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+3j/up2yA+9aPVlHg51/VG0Ih1F6mYtX+jnxmfz+a1M=;
	b=PKvjjMLTg/Oph25bGfDUp/8l20tJwC9ZeSTtzIvHJ123N/Rzw3d2PJ/muWvd780awsNO
	 +8pM2dYkAzlVDrC+t3EvkT/sKkyhxZEs4rvimAbsjGK+jDW8S4gwISCoGtI9BR5boGAoc
	 TZCwCehn8Zx9X+mrpmNtqTneoLbtPgq+pe/fwEWthCKZCVDq/o8OkSlGCuNe2JrfCt8GC
	 iQAkPRKZEXrRCH28weP83wzN7/RBI0NjaO6QrLsnUOVAOb0F3ctOP02HU/4iWULgywlM9
	 LHl9S1VYPbeQM9Y0r2gBP2y/tAKwLu/uQTmyUp0wA9iC355Bg/jBnl4WOB7yGv1GZgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1BCB0iM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EDC606A330;
	Mon,  7 Dec 2026 20:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1BCB0iM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41DDE1F00936;
	Mon,  7 Dec 2026 20:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674665;
	bh=+3j/up2yA+9aPVlHg51/VG0Ih1F6mYtX+jnxmfz+a1M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I1BCB0iM7V+UVutdVZYwiMHr73/E/dwJ57x3R2EnbeUHfjKlmrzwGilvKfFkA5N4K
	 wgwLgPGhlGpJbVLl4DPP3MeU2XoxX1dXn0dZVLaGj69eZvv7k/AwOTp3JXb0RbkoZ5
	 yyZzJ4tgylNQvpR9IoFs3hdNQnq+iNYUZP4t+gC1q9YnyK7JTOGsav6gYINFDciuGD
	 oDz5jXKoI19xVNJc5eNjiLe+aDzjIgnl3RASyWInY/hNuN5ZpBzr4vuC+ZvPP6bmEZ
	 i7tywmdipd7afZwjx/q+nzfYtW0pRjkcJlasrqnxuuQafeK2RyMLWLX5wxMnMlpOcD
	 xj/wE3VphnbkA==
Date: Mon, 7 Dec 2026 20:17:39 +0000
From: Conor Dooley <conor@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Message-ID: <20261207-mystified-vagrancy-be5d5e57ec1b@spud>
References: <20261206193528.136838-1-wafgo01@gmail.com>
 <20261206193528.136838-2-wafgo01@gmail.com>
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
	protocol="application/pgp-signature"; boundary="gHbOrN9hkmeWqBgZ"
Content-Disposition: inline
In-Reply-To: <20261206193528.136838-2-wafgo01@gmail.com>

--gHbOrN9hkmeWqBgZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 06, 2026 at 08:35:25PM +0100, Wadim Mueller wrote:
> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
>=20
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Docume=
ntation/devicetree/bindings/mfd/brcm,twd.yaml
> index e5136a37b0a3..793b1949d41f 100644
> --- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
> +++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
> @@ -19,6 +19,7 @@ properties:
>    compatible:
>      items:
>        - enum:
> +          - brcm,bcm47622-twd
>            - brcm,bcm4908-twd
>            - brcm,bcm7038-twd
>        - const: simple-mfd
> @@ -35,6 +36,9 @@ properties:
>    "#size-cells":
>      const: 1
> =20
> +  reboot:
> +    $ref: /schemas/power/reset/syscon-reboot.yaml

If only this device has the reboot, then the schema should conditionally
only allow it for this device.

> +
>  patternProperties:
>    '^timer@[a-f0-9]+$':
>      $ref: /schemas/timer/brcm,bcmbca-timer.yaml
> --=20
> 2.56.1
>=20

--gHbOrN9hkmeWqBgZ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcUYwAKCRB4tDGHoIJi
0tnnAPwKOd4QRBiD9V9pJPScu4rd34fgNezmEM2Msu9oA7OKCQD8DTJ2pQ7jJhnv
aBCnOsjcw79V3/iW13ILrV2US9m6AAk=
=Q/V2
-----END PGP SIGNATURE-----

--gHbOrN9hkmeWqBgZ--
