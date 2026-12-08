Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734384;
	b=XKMwSx2OVEB5TUBX+i5no6akHU9h8tTR12jQifYICgjQApbWlU62CkTDvt5SHlzMkPlE
	 YTpWVHCuuHKaac/jt1wt+jQuRMwGZgQhGAPJy1yC+qG0KmehBxhhI3RYxwtYsnxj4YTVY
	 xR19JHeM7htDF1RhbfNHotSGpo1a6O3g3DnSBp/qwrfmlKiWcX0kQiC6KNmGpOce3kzlk
	 uZbM/sDoGV8dVz+U6BcNkvdg7ejLVn7rFMAF1bReAVAM+sObeFJs1xymfi9Z9Msd57rsS
	 y4ZpNV1AJbGQcIOt+HfSXOHWSF5tEqlJ9TEMxf4XyecduIbIJsqPWVRxtcATijDT4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734384;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=SbwNt9G6h9suOc8J3mZt+9FSvnli0/yQjL0RkmtjC0k=;
	b=IGZnX0rEy1ksSOIVes7upE2UnGBMvbgBA4CBEnBv8voMlULDtM35Us9ENWhVQ0ZvLwaB
	 JMrejd+dovetoAWQyjiQW0G++o381nelLpJ/gQobHGMK9Y3aKFvSx6A+3J4g7g8f25wqz
	 o+bjFUexI7NizmT3H2Ol+ybWwQLplObMSz/MmyNgq3vuU0Okj7FKRlO8UJ2ysTs098Vkj
	 pH6yBqOcMlgC2+qkClVi5p3GraG9hZARBFBQRP6PMABG03O75zt6I/1ab2cBqoECSJ7I7
	 Dmo0/rCKs5iY6hALBAueCyThzew2+goYBi/gSVz/36zFnhIUu7BMfBedq5rHpCjYypA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=vpcUfUky;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355AC606A31D;
	Tue,  8 Dec 2026 12:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 355AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=vpcUfUky
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=SbwNt9G6h9suOc8J3mZt+9FSvnli0/yQjL0RkmtjC0k=; b=vpcUfUkylt4yWyVd/CW2QpFDt/
	9BykKS6d2Fbz9w2v+28522N7VsrgaGpjXQQAuu8mTRdtRPpv+qfFKrKIvXG2lxTVr55KR4v+/Y4nA
	44i8hwrKVqLVM2B0yw0J1MslrJ2VsXYxZv1+kCZWzIwm0jBHN7HutZ7RcGCL2LDZ9ueZM44eR3cef
	bVkpwGADWUZW16560DVf3bAcsLYOXV0Ug77Ef4s/TyhaFoZVEI/Ag3to4CH8J5hXc/9PXEhQMU+kK
	qxW5FFusTgZ5kQKJn928yNv3ANYcndo5DQhTPbunzE621rT805hgvPx6SASjT4GZvwreOehmEr6xp
	nZAEWjAg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Chiyuki Akatsuki <thesnowfield@sakurapi.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Damon Ding <damon.ding@rock-chips.com>,
 Yuanpai Zhang <ssp97@sakurapi.org>,
 dri-devel <dri-devel@lists.freedesktop.org>,
 devicetree <devicetree@vger.kernel.org>,
 linux-rockchip <linux-rockchip@lists.infradead.org>,
 linux-arm-kernel <linux-arm-kernel@lists.infradead.org>,
 linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
Date: Tue, 08 Dec 2026 13:52:44 +0100
Message-ID: <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
In-Reply-To: <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com>
References:
 <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
 <1a2507ef625.222204e0226351.605676303231942560@sakurapi.org>
 <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Dienstag, 8. Dezember 2026, 03:40:18 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Chaoyi Chen:
> Hi,
>=20
> On 12/7/2026 8:33 PM, Chiyuki Akatsuki wrote:
> > Hi Chaoyi,
> >=20
> > Thanks for the review.
> >=20
> > 1280x800 is came from the VOP chapter in the RK3308 TRM-Part2 (Revision=
 1.1, Aug. 2018),
> > although other sections of the datasheet/TRM mention 1080p.
> >=20
> > Since there seems to be an inconsistency in the documentation,
> > could you confirm whether the RK3308 VOP hardware actually supports up =
to 1920x1080?
> >=20
> > If 1920x1080 is the actual the limit, I will update to 1920x1080 in v2.
> >=20
>=20
> It seems there are two chip variants: RK3308/RK3308B
>=20
> The two seem to differ in terms of maximum resolution, but
> unfortunately I can no longer find the records.

Looking through a lot of the RK3308-variant-datasheets the internet
all of the rk3308-variants - including the RK3308b (and b-s, h1, h1-s,
h2, j, k) list a resolution of 1080p for the VOP.

So it does seem 1080p is the correct value here ;-)


Heiko


