Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728050;
	b=oC9YVH+pRQL6MZzl3KXJmbsJ2AGOdXdwwUmXlijZbJAuL71kt5SQSU+x4K8kLwFfVApW
	 buRuiK0Wd3/p1wTCeM9C6thSAuleBtyCDbnvF/IrpVVy6xsMGzhMX4VZPujwx+PDaZDKq
	 NMVxL4dkn9c92CeFX5JK/vcmVUsQaD/EzbduCp/FSGC3LzCFKBuMhpLYVvHH6MXMslAnm
	 n709Cr5wRpSSNLuSL9WdhGOLkHM9AslJKBqVGBFJAcJl9CPSltph3udEkiRZ+lNcfq5g3
	 lXQ44xm1/VG/WfiKDceSA0/o6zkvYPSDFVrA6oXKFrrsEwTgVBtpqCcNcFAdYlb0dUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728050;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WuZ5OZh0IaN2hNvOSfYykGSZZ4W9aiKaKJaaeXzxB+8=;
	b=x1vHXiaNLLywxG+flYQfbBgbTu02B3KaVNelSOMUTFWEvWrMCF/Zxh0R1pfgtbtvWWBB
	 C4+/yh6oGVUSrQqM0g/7ZVqo1B+1OXJo9Fwx6NI7FQei4+igvALduZZeKJdgTEteO+ir9
	 jp4scaF3xzcK861RSo2/npa6ujAJuvlnU9wrA4VXWzNQMxKhHQ9pFpa7WngcuuxoNrOC6
	 DUeqvwwfINUo8hljoBs2JnW3HkUIZh+Z/KwzCcRQekCKQHYm7o0G3iMXWU2/AIgKPZVF9
	 kdoQhAaGBDxLL0YnxcwAKkgNRrZROzJeNbNrrmMjMmw7UeUnGxGqTijwipUIDaMsb6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyCzFOx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8A0606A33D;
	Sun, 20 Dec 2026 00:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyCzFOx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E5C1F000D9;
	Sun, 20 Dec 2026 00:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728049;
	bh=WuZ5OZh0IaN2hNvOSfYykGSZZ4W9aiKaKJaaeXzxB+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GyCzFOx2majTkVX96WT1BXS5m8AW3QJPFX1zPAuUxE77reBCuXrBFnCjpXdyTRSNe
	 bkI5Fs2sp6mZF/+USEg8EtprhWWLsz/4V9mm67vra5kqnHZmRfHhe3WBqfb2klWSV+
	 pfjsL43F0ywpI8yAReLz2WKTB2BZ3B7ziMQL7Ze1YRMXwZ6w3w8Sybdd8QuRKhHVGl
	 36IOJZh8TtbKhw4jC9Bag/uOLw6yVub7klqour4BEak6cfB8H1aVlnG01Zdn/yGI2j
	 szQY8EgLSljUFODnSWo5zX2hvoy9YkwPoNIXlb1CguwiqZ4kPznIm1Vp2bVcrr4H9o
	 CetH3gP58c81w==
Date: Sun, 20 Dec 2026 00:54:05 +0000
From: Conor Dooley <conor@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <20261220-impose-yam-f3a8ffb9b3d7@spud>
References: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
 <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
 <20261218-elephant-scribing-a7eee8b9452a@spud>
 <010001a28e417cef-9165a227-d00c-4988-b409-6b262f9c0844-000000@email.amazonses.com>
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
	protocol="application/pgp-signature"; boundary="rt3eQNL5gGPzpsWM"
Content-Disposition: inline
In-Reply-To: <010001a28e417cef-9165a227-d00c-4988-b409-6b262f9c0844-000000@email.amazonses.com>

--rt3eQNL5gGPzpsWM
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:23:06PM +0000, Arthur Saylor wrote:
> On Fri, Dec 18, 2026 at 06:27:20PM +0000, Conor Dooley wrote:
> > Maybe just use "nuli"?
>=20
> Hi Conor,
>=20
> Thanks for looking into this and discussing it with Geert. I really
> appreciate it.
>=20
> As a Chinese developer, I'm fairly confident that the "NL" in "NLnet"
> comes from the Pinyin initials of "=E5=8A=AA=E5=8A=9B" (Nu Li). Using the=
 Pinyin
> initials of an online handle is quite common in Chinese online
> communities, although I haven't been able to confirm the origin of this
> particular name directly.
>=20
> My only hesitation about using "nuli" is that I haven't come across it
> being used as a name for the project itself.
>=20
> "NLnet" may well have started as an informal name chosen by the project
> organizer based on their online handle. It has, however, been in use
> since 2023, across multiple generations of the hardware [1].
>=20
> Both ImmortalWrt and iStoreOS, two downstream OpenWrt projects with
> large user bases in China, have also adopted the name. ImmortalWrt
> already uses "nlnet,xiguapi-v3" for board-specific network
> configuration [2].
>=20
> Given the existing downstream usage, would it make sense to keep the
> "nlnet" prefix and clarify the description in vendor-prefixes.yaml
> along these lines?
>=20
>   "^nlnet,.*":
>     description: NLnet (XiGuaPi hardware project)

Uh, you know what, sure. Go for it.

Please note this stuff in the commit message though about where the name
comes from.

Cheers Arthur,
Conor.

>=20
> We could also include the Chinese name in the description if that's
> what Geert had in mind.
>=20
> I'm open to other suggestions, of course.
>=20
> Thanks,
> Arthur
>=20
> [1] https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6d2=
9aabd02922
> [2] https://github.com/immortalwrt/immortalwrt/blob/78eb1c4aeb24ef3f48676=
a682255beb7fa31bc8b/target/linux/rockchip/armv8/base-files/etc/board.d/02_n=
etwork#L114-L118

--rt3eQNL5gGPzpsWM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaycnKgAKCRB4tDGHoIJi
0sETAQDPlW/aXkMijZWC1nqBpcMRa4uQDKDdsMtssB1c9+A0DwEAxQV7rJgclhoi
msDQM7nSCI5GQW02uRDEsq8M/2RPLwM=
=MAld
-----END PGP SIGNATURE-----

--rt3eQNL5gGPzpsWM--
