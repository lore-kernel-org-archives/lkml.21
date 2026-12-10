Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921595;
	b=NOj4Ecz1YeypgTlcU0x3rJfbd/fU0vdVFLEUrbHm1ywrDZfEbEoxwf5rpXIjsdUUOFcD
	 Tc9Ein5AOjpZGcMYcGxIPqLXJYue51cOcP7RGtpAzoM3fcZWdGASeZNpJl59yA2jHZ+gT
	 rndI1bIG2GMxGdmX2z7cTel0PDNUgF6ZUdUMRBcR6/83yMpne7o/+yfigRBZXoAcE0R69
	 gVoWJPu4YSrjx5v6TDF1w9uDQK0njEouY9JjSlvvplyg4sP+z7uJqCvZgLrF6bdZ8h+yx
	 AKkf8p8ZgVvDP+rCBEtBAM9KmUvDD9lm4PuuTI7maSdyCJenSwe+aW7rN9Visb8fWDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921595;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=4aBlBBBbuUpqY2ujqoRX9R5kU1G5MysxrxYGweCylnk=;
	b=jNC6nZN1zu3LNWFvx2jP3uHDe8N8ziLs3z8sw5i9i+E+8YI4jlFDQswpSsM4wcOkRA8d
	 FZmDiCxZMPixh8RCxsA14gmL/y3fFVJAVfK1kiQVtXj5hykcSKkeYbBDelnx1C7Dk5fM7
	 LIJkAQzLiOARBNUkV6JJEy+mAwQjXMEh93mtfe9/62D1JAxKxjPKsSLdBbkIgvKMIpwrg
	 D1SWVPpwT5fOHyUm4w+9YY1334x2wcNeD387OJ281tMM7GS9IUydviix0gmlSZDcSty6V
	 nLtk4yPnmH/Qeq23CqDN8S3DHv4zUh/8Crjdnw+WuqUY7hWJ5VBrLXIbpFuEjGBvt+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="a/jExzFP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51893606A31D;
	Thu, 10 Dec 2026 16:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51893606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a/jExzFP
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DFD0C20216D;
	Thu, 10 Dec 2026 17:53:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796921587;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4aBlBBBbuUpqY2ujqoRX9R5kU1G5MysxrxYGweCylnk=;
	b=a/jExzFPwLbNfW/uaugQTVyPVSXzCQVx3UvgqBjAJo/lllKSZ0UUg2buUlCfm5fT/DColb
	Op/zW+WQY8EIXSkHeoSmSeZKUYAnOKD69cZ19LH7AGksMbcRCAuYZ0g48HWhOVwKovZ3Zk
	p3yH99q9Jm5aiqH7Q/lFK4lq/PpWZudrCAxPbjX/8O6TJqxnMflWIO4Fd0XuJB1qstiBkB
	onJfePzn8HyaK0PiGy9EVS7AXaZTBZw8JHvbgYdSBnjSQ43J6/+8Zf1olq+GggIgxaucoJ
	MgZ+II2HdbhTW4XBkV7JiQG97iCREttJZNNnhOopoKuCxq6sMvCPzOfV/8RYFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796921587;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4aBlBBBbuUpqY2ujqoRX9R5kU1G5MysxrxYGweCylnk=;
	b=cDBuEpqDVbByT85YsjRsOxPRUfvspEP+XPjxOARkgt7TrFL42grdZLBTuv7dAAxVBsk3QX
	S63KMH/cyrBsZM1UEzmhbq0ac8ygCxwejtW/THPNMEuLpy/IsXIZAsxTIn0uSx6n80Px7p
	UP7CjCMsS8qKy6npQ6OEtiCN5IfC80Z+LNXo6y3iTdVbDRjOt+KUxIjDnQSQj7TWfHmTQc
	5x+Q8QWFT53bk9X9+qIontHFZSEuTxIz3zZSmvSkPpPmXGA/9Q8VAYY4vDW8mcQtkmUGrP
	Laq2g3Hbxo3AhxO0H0tAO9RAo9JPts4Ph9ScP7kCOEjrGwu/QBEaKZv3hVJ7qg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796921587; a=rsa-sha256;
	cv=none;
	b=WJAytqW82VNGUjKEf3rVPhIroctYWtua1Mr6nbplI0kh58fJJc2d+gI3EGZogTYy3Vx6W8
	nGQ08pRvcJaYMWWWxrYGllgufj1NiKR+oS4hIWRV/UB2Iut/HiNktmQXNF778Vt0y33rwA
	XFTAcUKBeiQRK4khMtjVodoTGqBL3p7e8g0qlfkDJVIxnHHpHHLNku4Taoov8ja4T/IgyD
	A6FfK/xSOpBCCccegn5ko7ZBylK9E+bPohBsCPmno/mkHrXMNuhnZVx0sR/cq5Ee0FO2Er
	lt/YLdK6QGx/CRwOZeUoCfi+Xe9XDjviLMJICxmEUXRtK0JZejWm8mE5UMz96g==
Message-ID: <7f59002383e686509974449e2f64e4f6703d9182.camel@pengutronix.de>
Subject: Re: [PATCH RFC net-next v2 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
From: Philipp Zabel <p.zabel@pengutronix.de>
To: dormancygrace@gmail.com, Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit	
 <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "David S.
 Miller"	 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski	 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Daniel Golle	
 <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, SkyLake Huang	
 <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn	
 <willemb@google.com>, Simon Horman <horms@kernel.org>, "Chester A. Unal"	
 <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi
	 <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, =?UTF-8?Q?Ar=C4=B1n=C3=A7_=C3=9CNAL?=	
 <arinc.unal@arinc9.com>, Landen Chao <Landen.Chao@mediatek.com>, Sean Wang	
 <sean.wang@mediatek.com>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org
Date: Thu, 10 Dec 2026 17:53:07 +0100
In-Reply-To: <20261210-mt7620-dsa-rfc-draft-20261208-v2-8-18fc0c79bd05@gmail.com>
References: 
	<20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
	 <20261210-mt7620-dsa-rfc-draft-20261208-v2-8-18fc0c79bd05@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Do, 2026-12-10 at 16:27 +0000, Gleb Pesin via B4 Relay wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
>=20
> MT7620 contains a memory mapped member of the MT7530 family with five
> 10/100 PHYs. It reuses the existing bridge, FDB, STP, flooding and
> mirroring operations and differs in the following points:
>=20
> - indirect PHY access and receive length registers at other offsets,
> - no in-band CPU tag: the mtk-oob tag protocol is used and the CPU
>   port carries plain 802.1Q tags,
> - a 16-entry VLAN table addressed through a VID mapping, with entry
>   zero reserved for VLAN-unaware bridging,
> - packed 16/32-bit MIB counters that are extended in software; the
>   gigabit CPU port is sampled every 20 ms and the user ports every
>   tenth tick,
> - a link interrupt handled by the switch and delivered to the PHYs as
>   a MAC interrupt; it is requested after the MDIO bus is registered
>   and masked before unwinding,
> - a shortest receive length mode of 1518 bytes whose VLAN allowance
>   does not cover S-tags, so room for two VLAN headers is reserved when
>   the mode is selected, without going beyond the 2 KB frame limit,
> - fixed MAC configuration that follows the embedded PHY status,
> - no EEE, no traffic control offload, no external port 5.
>=20
> The hooks that only MT7620 needs are added here: VID mapping, per-port
> link interrupt control, interrupt teardown, software counter storage,
> the VLAN receive allowance and a named reset. Errors from VLAN table
> commands are reported for tables with a VID mapping only; the existing
> switches behave as before.
>=20
> The register differences were checked against the MT7620 Programming
> Guide, section 2.20.
>=20
> Link: https://github.com/openwrt/openwrt/pull/24493
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  drivers/net/dsa/Kconfig       |   3 +-
>  drivers/net/dsa/mt7530-mmio.c |   5 +-
>  drivers/net/dsa/mt7530.c      | 557 ++++++++++++++++++++++++++++++++++++=
++++--
>  drivers/net/dsa/mt7530.h      |  41 ++++
>  4 files changed, 590 insertions(+), 16 deletions(-)
>=20
[...]
> diff --git a/drivers/net/dsa/mt7530-mmio.c b/drivers/net/dsa/mt7530-mmio.=
c
> index 5d467be2a32c..773867448dc1 100644
> --- a/drivers/net/dsa/mt7530-mmio.c
> +++ b/drivers/net/dsa/mt7530-mmio.c
> @@ -13,6 +13,8 @@ static const struct of_device_id mt7988_of_match[] =3D =
{
>  	{ .compatible =3D "airoha,an7583-switch", .data =3D &mt753x_table[ID_AN=
7583], },
>  	{ .compatible =3D "airoha,en7581-switch", .data =3D &mt753x_table[ID_EN=
7581], },
>  	{ .compatible =3D "econet,en7528-switch", .data =3D &mt753x_table[ID_EN=
7528], },
> +	{ .compatible =3D "mediatek,mt7620-switch",
> +	  .data =3D &mt753x_table[ID_MT7620] },
>  	{ .compatible =3D "mediatek,mt7988-switch", .data =3D &mt753x_table[ID_=
MT7988], },
>  	{ /* sentinel */ }
>  };
> @@ -44,7 +46,8 @@ mt7988_probe(struct platform_device *pdev)
>  	if (ret)
>  		return ret;
> =20
> -	priv->rstc =3D devm_reset_control_get(&pdev->dev, NULL);
> +	priv->rstc =3D devm_reset_control_get(&pdev->dev,
> +					    priv->info->reset_name);

Please switch to devm_reset_control_get_exclusive() while you're at it.

>  	if (IS_ERR(priv->rstc)) {
>  		dev_err(&pdev->dev, "Couldn't get our reset line\n");
>  		return PTR_ERR(priv->rstc);
> diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
> index 4fab10e89f0f..39830a9e0a47 100644
> --- a/drivers/net/dsa/mt7530.c
> +++ b/drivers/net/dsa/mt7530.c
[...]
> @@ -3296,6 +3652,118 @@ static const struct phylink_pcs_ops mt7530_pcs_op=
s =3D {
>  	.pcs_an_restart =3D mt7530_pcs_an_restart,
>  };
> =20
> +static int mt7620_setup(struct dsa_switch *ds)
> +{
> +	struct mt7530_priv *priv =3D ds->priv;
> +	int ret, port;
> +
> +	if (!dsa_is_cpu_port(ds, 6) || dsa_is_user_port(ds, 5))
> +		return -EINVAL;
> +
> +	priv->sysc =3D syscon_regmap_lookup_by_phandle(priv->dev->of_node,
> +						     "mediatek,sysc");
> +	if (IS_ERR(priv->sysc))
> +		return PTR_ERR(priv->sysc);
> +	priv->rst_ephy =3D devm_reset_control_get_exclusive(priv->dev, "ephy");

It looks like rst_ephy is not used anywhere outside mt7620_setup(), so
this could be a local variable.

> +	if (IS_ERR(priv->rst_ephy))
> +		return PTR_ERR(priv->rst_ephy);
> +	priv->irq =3D of_irq_get(priv->dev->of_node, 0);
> +	if (priv->irq <=3D 0)
> +		return priv->irq ?: -EINVAL;
> +
[...]
> +
> +	ret =3D reset_control_reset(priv->rst_ephy);
> +	if (ret)
> +		return ret;

Is this a self-clearing reset? If not, calling assert + deassert would
be more appropriate.

regards
Philipp
