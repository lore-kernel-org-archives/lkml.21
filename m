Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994001;
	b=ASv8TIRa36LE07QBjwUDbp8d2bdkOTXT9jhnKWwzWfTsc6ZaqNp+8PzcegQ/1yQZePje
	 gfDMeKN7ZadsQG3ryY0f8Sdn4lIRiMf+LnicmlLGP5YZC+n1pvMiSRO122CQJ6lsjNU4y
	 58oeT7tDzGfKR+vo5xYBNQbXqOoxqMhJiXYRZfwg62SyBWcRjA/wQe11TfN6zoXHWNaQl
	 WAEi4nVeBdh+fEYbGI6YqUnwpBEG/K4JIsaSXLYOItBgDECLU1NO0XSX6K3Lymf65bRql
	 fwC5cRvWd+OZaJg8g4g42r39x1BU5+RV3KmnEVrI16jxVyAG4KjXwNrLoexsWRDL+rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994001;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=aVL4qs2RPX7Hy4jzjgACqxBWCbWEDEXj1N4QFSFH/lo=;
	b=BfANkPh6lLBno/HvnF0BzxQ/BKlX/Twp1T8jONhCFam4Og7hPL+VAFj+ckGLbk5OxFxT
	 CR6cGPvFo9YbaPDyvG/jK0bBtDgcqZuTajeXirakJdFW8PQKLcvDWD2fxac+rxnmYNWDe
	 U+PWq3KFbe3i6hi3i0u7tmTu1o9fGeFMIVec/olNFeAdNajxPdjXX7oXfF2RlTr3q2DSr
	 P1P6B6UKrjm207SkHprDDTI0mX2Q4r0e4URjf0P4ufKHlUr8c5LqHCoyGZtqancA1xlo8
	 yySlVxatFtPl8TIF/Y6Llfp3VJV1XBwZRJ0av17+EvPNcKRwaJ21EJSd2jabBMOR+Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gq01Hqze;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD849606A338;
	Fri, 11 Dec 2026 13:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD849606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gq01Hqze
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E82D72020F7;
	Fri, 11 Dec 2026 13:59:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796993998;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aVL4qs2RPX7Hy4jzjgACqxBWCbWEDEXj1N4QFSFH/lo=;
	b=gq01HqzedEX9t/YW1/Ihs2771Gtfw8dBj4Nya0uXqRpCDQ1auMDjZ60sCh5/H8GG39Z+83
	ne+c6phNtk6b0OhlfsSpR7cJ3sP2fVANUuFbnU3/BR7Fu8cVprE5NBxsVbWOp1ijsQ3eAj
	PfqIKRPxkj4N8XPqMBkRUAZvbvcivHKfNG8Zg5tzbzIshGZ/J3n2zky+yVYIHto7BdyD0i
	4a8oJ1wJ6Hl8ah1OlMY5mzvd/OnYWKhKeHfomhhf76NgH7XKHiSeRMk1sX8ARCpxDyxNcZ
	tfZOm/KZ8XbQRHvE5/EZSNvGld/ZoK5nSZwoHwspW+T/mtn9aSR4JSX9O3UTSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796993998;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aVL4qs2RPX7Hy4jzjgACqxBWCbWEDEXj1N4QFSFH/lo=;
	b=Vd8ZwRITBSMyGE+wJVAnWulqWX8ORNJ41/S+t8YapS8mgAi9ePaAGTitdsuTOqF8DcBxZ5
	I72opBQKfq4Q7ti1cXB8EGF9JCKvvz6y6ICo3YI2vFACTR2CmhvU8ZveDhCHiA2ioTDPim
	0LrTJ22MtouF+4uDw9qyhzPah0LbEDX1ug/MhJtL13ef3rT2zU8DfLuCh/VejDezN+5PFt
	Loseodq4ytsFozS9hdjiADVNz1StZODzutrSwtrRMabsFHj0DCnlchcA8qr5TuN35cn3ma
	HEttH0fX8MkKM3ju0p/69vmZKjsUtyuO8sdxjBccILRa5AMbbPZ+Jh165QIq8w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796993998; a=rsa-sha256;
	cv=none;
	b=YdhlvWU0unRIRFmSWzRkTyGDSY2LCVWhXeCJxHFI4ZXSqBmnFhdLQPKrBaW+eecYAzQEHo
	7mb92YZG94X4+m8ePH8DYJr9YsemmRY4mE5k6b9l+G6ByBi1W6Fl75KwjmtAR7+9OUxUQk
	4Uze7AxGetC6fm23X7hE/Zzp95zOgF7HJfT9fx7w1Fys9DZXY+utj8hSWbg7PsuPyGy7EM
	sOAxqpzEeXUyWtT/XcPqgj8i9iiB3MxXTo2XNtUNpPtlvpo4Uj1Xw6v/UPDjznoyobBD7w
	UpEN9oq4VCmJ2w/gYdzu/BOm5QCvPxz4ABy2NNhwnRO6VcI3kn92oK60L3qIrw==
Message-ID: <f0b61712f852200a534141affb9e19c9b4414889.camel@pengutronix.de>
Subject: Re: [PATCH 1/2] dt-bindings: reset: add Metanoia MT2824
From: Philipp Zabel <p.zabel@pengutronix.de>
To: =?ISO-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Randolph Sheng-Kai
 =?UTF-8?Q?Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?=
	 <randolph@andestech.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 13:59:58 +0100
In-Reply-To: <20261209-mt2824-reset-v1-1-7cf101ce9e1b@bootlin.com>
References: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
	 <20261209-mt2824-reset-v1-1-7cf101ce9e1b@bootlin.com>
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

On Mi, 2026-12-09 at 16:28 +0100, Beno=C3=AEt Monin wrote:
> Document the reset block found in the Metanoia MT2824 SoC.
>=20
> Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
> ---
>  .../bindings/reset/metanoia,mt2824-reset.yaml      | 40 ++++++++++++++++=
++++++
>  1 file changed, 40 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/reset/metanoia,mt2824-rese=
t.yaml b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.yaml
> new file mode 100644
> index 000000000000..a1cbc0829927
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.yaml
> @@ -0,0 +1,40 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/reset/metanoia,mt2824-reset.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Metanoia Reset Controller
> +
> +maintainers:
> +  - Jun Chang <jun.chang@metanoia-comm.com>
> +
> +description: |
> +  The Metanoia MT2824 reset controller provides two reset functions:
> +  a system reset request, used to reboot the SoC, and the individual
> +  reset lines of the on-chip controllers.
> +
> +properties:
> +  compatible:
> +    const: metanoia,mt2824-reset

This depends on [1]

[1] https://lore.kernel.org/all/20261106-mt2824-v1-1-86087eaf5af4@bootlin.c=
om/

regards
Philipp
