Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798330929;
	b=hutXe7jEXhLV3QVjl+QrcEJuHXAQFCv8BU4Yetp5uK0jpy0nTAomhsDjC7lKyCkOUSwE
	 9Cn84uyxUu6rQbzF1HmhuOIBcftKqNHMq7UTmQpXS9BLX42WRjgraAapEEy0IO53ZMoqN
	 GtjiU0yKI+0vcnGTcTF+CMVKTxk4V4GdZPD/paw1gliNcd7iMuS4C0E8r+pQMe7yQz4uD
	 106HVwrUQ1jByvshW5qLMNBuEWRNZKnXs1fl04xm3nZFihixc78xPw4e3JqogfyFjDrcj
	 5Ga8LdRG5nmoZWdGo5z/GRTFPvsHJ9+swcT0DJR4Y2JyqKYtDezMmhXb5yu1UOeLhjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798330929;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=Un0+YNE8qF6KJka+dg+jrqVsIRjKD1OmedxtnopE4Hg=;
	b=GEkyuw2VlsowUzMWgHIqSz1hZoDcKD9L5K3cM9wZd1EA6qQO+iHQ4si5KcYcQQbVPJ/G
	 JaROuUFlmrbd1djtVOiLQMEs1HWse92mgvuwkdqks3i5WnOlDUOqNvBimi+LwqBd9FMQ4
	 AewYXfcjxURgK/QM01tjJqGAfT0nTdNwwHBuufslTGkTJDuVDwO7YjG0SmNMDq8saimb4
	 WQI9b//xuQ8I5T1sg/So8SBS4TC5qecOhgwGJGvbXMgpUFMVWCqegGpZZNFr0W2cIWqA4
	 KpS3+7saZrdlWZt1tpXH3R2gC7fXhiBVNneNc4sFOjKTAdEOE7VM5gUJqBGj+7jIo6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=H8dXAOE8;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B833C606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B833C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=H8dXAOE8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=Un0+YNE8qF6KJka+dg+jrqVsIRjKD1OmedxtnopE4Hg=; b=H8dXAOE8DCPLj99OZb/P+bhzG2
	0RN8P8tBaF8FBdGsl2biVyQpNn5sSBjncMIredNnD+BTBF0Ig8z5ApfkONB1a5jeX/0mfGxz7XzWv
	UzWRAr0dD82bEWSkBFkMwK3vQueHqVzle6UTi5AuyoNdUqbkOiOQUSgZITZOP/4iYzpc8JMWC0n4G
	hfErAr8iBrxdcieBNS1GrrUbUOOxVm1uaWMbtanuhUTPNnEeXu/ge5hN3Cwl04PCR8F0Iw0dlvE0e
	H6bHOt9wNkVkZRa+EImw0IPTGBgMQd8i9okUxVgLrES8ZWGbYbcosepfV51kPEGrKessXS/b4DPuH
	v1yRjM1Q==;
From: Heiko Stuebner <heiko@sntech.de>
To: Alexey Charkov <alchark@flipper.net>, Ruiqi Liu <Pnut@vip.qq.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Shengfei Xu <xsf@rock-chips.com>, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject:
 Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
Date: Sun, 27 Dec 2026 01:22:01 +0100
Message-ID: <qCppsU-BS-m11u2Jwd8xcA@sntech.de>
In-Reply-To: <tencent_C5B28AC4048E1A843560193A07E6CB5C0009@qq.com>
References:
 <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
 <CAKTNdwFirR5pg5RkJaEw48GWRxaSBZ6HaknD2jBW2UkpMTdtmw@mail.gmail.com>
 <tencent_C5B28AC4048E1A843560193A07E6CB5C0009@qq.com>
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

Am Samstag, 26. Dezember 2026, 06:32:24 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Ruiqi Liu:
> On Sat, Dec 26, 2026 at 08:39:31AM +0400, Alexey Charkov wrote:
> > Agreed: before the affected boards get fixed, applying this change
> > would make them unusable, so my series (or some variant of it) must
> > land first, and backporting should probably be skipped (the
> > alternative is trying to make sure that DT and three different
> > subsystem changes land as one block, which is fragile)
>=20
> Hi Alexey,
>=20
> Agreed completely -- let's hold the RK806 fix until your RK3576 HDMI
> supplies series lands, and drop Cc: stable@vger.kernel.org.
>=20
> > FWIW, this PMIC fix is exactly what I did locally, but note that more
> > rk8xx variants are affected the same way, not only rk806.
>=20
> Thanks for the pointer. I audited all 8 variants in
> drivers/regulator/rk808-regulator.c and found two more affected:
>=20
> - RK816 (4/10 rails, Fixes: 5eb068da74a0): all 4 DCDCs
>   (rk816_buck1_2_ops_ranges, rk816_buck4_ops_ranges, and dcdc3) use
>   regulator_is_enabled_regmap() on volatile write-masked
>   RK816_DCDC_EN_REG1. Note that dcdc3 currently shares rk808_switch_ops
>   with non-write-masked RK808/RK818 switches, so it needs a dedicated
>   rk816_switch_ops (which can also wire rk816_set_suspend_{enable,
>   disable} using the already-defined rk816_suspend_bits[RK816_ID_DCDC3]
>   instead of rk808_set_suspend_*).
>=20
> - RK801 (7/7 rails, Fixes: 3e10bbd9c8a6): rk801_buck_ops,
>   rk801_reg_ops, and rk801_switch_ops all use
>   regulator_is_enabled_regmap() with ENABLE_MASK() on
>   RK801_POWER_EN0_REG / RK801_POWER_EN1_REG.
>=20
> (RK809/RK817 already use rk8xx_is_enabled_wmsk_regmap() everywhere;
> RK808/RK818 are non-write-masked and RK805 uses single-bit enable_mask
> with enable_val =3D 0, so they are unaffected for is_enabled. Separately,
> drivers/mfd/rk8xx-i2c.c also omits RK801_POWER_EN0/1 and
> RK816_LDO_EN_REG1/2 from volatile_reg.)
>=20
> I only have RK806 hardware for testing (no RK801/RK816 boards), though
> neither RK801 nor RK816 currently has any in-tree DT users. Mark and
> Alexey, how would you prefer to proceed:
>=20
> 1. Send RK801 and RK816 as separate compile-tested-only patches now
>    (or let Alexey send them if already queued), and resend RK806 v2
>    (without Cc: stable, with Sebastian's Reviewed-by) once the RK3576
>    HDMI supplies series is merged; or

3. I guess just put all 3 into one patch (rk801, rk808, rk816)
and mention that rk808 was tested on hardware, while the others were
fixed according to their manual?


Heiko


