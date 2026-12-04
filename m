Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393558;
	b=adgy8bR+sJt/g+vkSXgVSx3U6btBnBn4GHMuD09SsiMqrloHEbbYyCImyeS4pZgZ9+wE
	 4yko+8+7pQxvWDOR6hbaMGIT7abngJKPJTSFvkFJBOmlmILPemHjNNY12g7wZjw/WpMZ5
	 R/lfBSNP7cEgw8BTNaceXFUHFX22ryCTn1DsYtwU/+DtV7Zu3VY7lJbl4IiQ9PqlvihVH
	 XVpqWoG1OFBK8+otupN9741OCw81JlX7MbUd8037d0Wq0xT++ojV/y3ReY3rqOVddA3G+
	 9ImOdnd+Tm4QzN8wIDO4a6g7RzVo8xdF0Hyg7D19msbG2JRN2ZHPH7mrkiOyorQOOcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393558;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=/4cBRCGeKpvS71d0s6+2LWK6Pya0zQnrjTDOzd6htoI=;
	b=anF1Hyp2QYwIO6w17IEEOaZPUVwqhhAkJYY/j9IiUno41GMXCUKUtP448rB7jV9lO/ic
	 DfbHtdKShMTChDHg/HvR9PIXVEZGt4heh6c6v9N7RKYp1pnbkzdApgE51RD6zprfC5wsD
	 1NwBZvaYdgzEvz7Gaocr2Qj8pGKN5OlKt9CDOc7mYPO3154hhCQNw2IH6QA0FJUJBfJkc
	 jZwmJfisIMF3PH0mJwHu2XdPyUyfTbk0iibSUHBNh1wbi3PHXn5ZnB3yg2NCUJhGBNiex
	 xDYNVljPOhIdbXjdIB+TAm1EPl6g2Uif8ucAZ6yR9PLRcJsDvkaLCaSWiGDOiICoMqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Jaz6Y+ia;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E01606A32C;
	Fri,  4 Dec 2026 14:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E01606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Jaz6Y+ia
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 71B472023F4;
	Fri, 04 Dec 2026 15:12:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796393551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/4cBRCGeKpvS71d0s6+2LWK6Pya0zQnrjTDOzd6htoI=;
	b=Jaz6Y+iaoJgHdW9t8gXIotqsMmvxkTsRmW48Kr8gkWOc0S0A0Jc5deDEaDf33mZOtVi9VU
	jLW/fuMCTgUZ4hvbAPuvnnjBiHEc7M3EnhUcRIaZMtq2Fm7nkOWbuVPwRdcLtdK8wmHFGf
	9e6ukWqGcYtAmKHacgR7PZ+LcsSIHhME6GB+59xZN7TCFM+A4j3qkZ2tfKyfbcWUoEI9OV
	iCR06bhLQWzokDkZAcVkXrJRJU4B3nZdgGzjfQgi/x/BZFEcNUfcFLzEIysciDnVmb4DnH
	muHcpWaaAvIl9u756o8Pf/cujndDatASo5JsCjRDg1I5Qkc5xJzslbilLtkXlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796393551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/4cBRCGeKpvS71d0s6+2LWK6Pya0zQnrjTDOzd6htoI=;
	b=bPwW7sc4RBSKbteN/QATER5W+qkY3S38r63KyvRzYzkeQudrZixZrDmSYNfweT74tV/FKy
	2GLh7ntRAqiNshF3UTrlvbFMZPlWOmGKQixc+aWVrHr5JO2dfu1lmay2Dw4donf3d4iMRx
	9MNy61cJvvdYZbm9Q8yT2rlaXW8DVJA5Tdzn07yeD2o2y8gsOfUnbaVKUZ54KcNuDEpc7B
	MO/o+B5VqKQhATrtJ+zKP7rVZZi2j7vx0QEfW5er5DBDNZlvTci0Y9ndIBddDZ0OsM4Eh3
	FhlDpOhI4IeXFi6flQhRYK06Jfl9XFco76cjGRYrJfzflOIgWa9/NNdX0hIzhg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796393551; a=rsa-sha256;
	cv=none;
	b=WHecwsz9ZLY/6tFRtLYIFV6DNzFJ8we3lKIPWnEkhjvJDLZ/rCGcGI3y+jiz+Td8y68hsS
	KI6VpcK0fTY/fzWcWTkKHVjtZILUn4u73U+RftBdS12Fd6FQboaEiMxSrnj7TIy2DgZzb1
	dJHn97OEtm0/gKIL5jdFs/LQPQ6OMq/su3TB388meUKnywl3LWaZ0z05x1ZXZVpaFSkLXl
	5GxFy6GDLFop6Ivvngfyf3TrA6tpJHCw6ETcOd6MX2fhwPBYAPxXhbKDIhyqsC5iym5xnx
	4mHjgQxCu5OFB+FvxzykTpOnC7Uv4bRlvz7aZHXLFpfpQ8YhOvq4K7R4AkFrkg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
Message-ID: <379149174f8118ff0a85960727e26ed627338cc3.camel@pengutronix.de>
Subject: Re: [PATCH v8 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
From: Philipp Zabel <p.zabel@pengutronix.de>
To: filipp.dunsky@gmail.com, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger
	 <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 15:12:31 +0100
In-Reply-To: <20261204-b4-cs7542-nand-v8-3-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
	 <20261204-b4-cs7542-nand-v8-3-bb068644f71f@gmail.com>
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

On Fr, 2026-12-04 at 17:03 +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
>=20
> Add programmed-I/O support for the CS7542 NAND controller. Use the
> NAND operation parser to validate complete instructions and populate
> the native command, address and data registers. Transfer the requested
> bytes directly between the controller and the NAND core's buffer.
>=20
> Reset the controller at probe and program its default asynchronous bus
> timing. Keep the AXI clock rate fixed while the timing is in use.
> Poll the controller and the NAND R/B pin with distinct timeouts.
>=20
> Keep the existing 256-byte Hamming step and OOB layout used by Almond+.
> Disable the on-host Hamming and BCH engines for software ECC and for
> raw NAND operations. The initial driver supports one 8-bit target on
> either of the two hardware chip selects.
>=20
> The flash controller is fixed. An open MTD device pins its module, but
> sysfs unbind bypasses that reference and can release the live
> controller state. Suppress manual bind/unbind until the MTD devices
> can be detached safely.
>=20
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/mtd/nand/raw/Kconfig       |  11 +
>  drivers/mtd/nand/raw/Makefile      |   1 +
>  drivers/mtd/nand/raw/cs752x_nand.c | 756 +++++++++++++++++++++++++++++++=
++++++
>  3 files changed, 768 insertions(+)
>=20
[...]
> diff --git a/drivers/mtd/nand/raw/cs752x_nand.c b/drivers/mtd/nand/raw/cs=
752x_nand.c
> new file mode 100644
> index 000000000..690067b9b
> --- /dev/null
> +++ b/drivers/mtd/nand/raw/cs752x_nand.c
> @@ -0,0 +1,756 @@
[...]
> +static int cs752x_nand_probe(struct platform_device *pdev)
> +{
[...]
> +	reset =3D devm_reset_control_get_optional_exclusive(dev, NULL);

The dt-binding calls this reset "shared", but here we request exclusive
access, which is correct?

> +	if (IS_ERR(reset))
> +		return dev_err_probe(dev, PTR_ERR(reset), "flash reset\n");
> +
> +	if (reset) {
> +		err =3D reset_control_assert(reset);
> +		if (err)
> +			return dev_err_probe(dev, err, "assert flash reset\n");
> +
> +		udelay(2);
> +		err =3D reset_control_deassert(reset);
> +		if (err)
> +			return dev_err_probe(dev, err, "release flash reset\n");
> +	}

regards
Philipp
