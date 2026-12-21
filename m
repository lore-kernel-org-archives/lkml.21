Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849163;
	b=ovJcBR6YKtlVDat4YbGjkLc5+06rL6sZOGg9Udo0A9WlzDB37PKUqWz0Axk9hzikvIzZ
	 f/dzZsoBfDkmI7HkDOs2+8CCYoFDV1Ujp2YdUrwwufgQB/fjic5B1wjQf+/3pZ+1hqvwL
	 rMawGII6nweRG44n3XAYLnotkQcpErlzYkyNpJj7sc0mc+SmLm90IBbX3aqSZhpcoJ9lZ
	 /0+BytZwLpG2+jHBkQhT2jEfOH/NKnA7SnoqDUVNt/0hxxKDXnOA0q27gjIhuTQwp9XCx
	 H9Vl3ZTyg4p5pMND8r1G9Z/y8aG/iocxu3/Cg9trZo8X2CJor7EUN9Z/pL7I9K3PJQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=6H5jYECRxUOOiBfh3ZTJUq0wDRS3NQT/LwAXdSgxF44=;
	b=CswAm47OZqYnyQTwLFKtIVZn0JC/13UfhhoXcLwhVQY/Kpu/amtHSmZdrGW37Je+YTBB
	 F0yU8MJYniDrwpKNzDTj9hGRe23tNjsR4E89V6ZMwbuw4Qi03ajudSxstJ21/3gohbdUn
	 nUTGOhOOeeOlw99QqVl1AAJ7M7JfJD0Lrm1ti7UhIKHXLm1Apx0dED7wVLeJgMnzu638x
	 9TeQWZXkbu8x/rg/ATP8iCKtrNuJfQJzRPbfC7d9aiMkETGU3+8/l6zrPGy+epH4EvSib
	 RHpcEO3g4BkDrlEZ7aJjF8VQX8TDu6j4v5LEgTpsXQEs5G5DZSqD+51jhrGAaGqC+Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ADmAyZKv;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009B3606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ADmAyZKv
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26233945e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797849161; x=1798453961; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6H5jYECRxUOOiBfh3ZTJUq0wDRS3NQT/LwAXdSgxF44=;
        b=ADmAyZKvtNtd3OcDwzM4oh0M8S3wcSBFuIt8nyI2QMT1Tu4E8csQIVZxnSBrf1pZg0
         mFCS1oFde48zUr1CuzipC0CLkT3eEjkmFm5FchXF0cV6nc78YEmhYqZj2DtRB/Th8G1v
         VRqtzf6rQb3q1GfSDmiWvTN+IDb2R5un7t0/oQo6GIrxbtcJaNlh9NI3BDyjNhK1pbAF
         lCBATGKi+Uxxuat9OywXN2p4NUU+yIo2PEpG2bMYHe7Vwp/GSPZQQZUT8+/cexVBU6MM
         iYWFXv+ReZh5kw2+Q1jHg3E7VHjcXeWY1E5UM7sb7SaQ4a4H/x7No+zVvjiarSJ5j4Fb
         vung==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849161; x=1798453961;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6H5jYECRxUOOiBfh3ZTJUq0wDRS3NQT/LwAXdSgxF44=;
        b=lZIP6IFEwozXJd3f+/jem6xmHgMe3S/HlrjSq2KZ2cRxCY8NHKudHAWisX4dEgBXYN
         7QL2fKPYzBOW2gj1Bx2sc50Xpn0blh2T2zJEjey4Sur+51qTPz7ItpQh1mkhVP/DRJr2
         ZJk3p5711uALYLnv00ijqY6vVCHTfz/0rK+wi8cxF32+Rcq8scMHhXTdTmw1E6iq+cRI
         k9B7gnOHxdYSfNERjdmfNNXePfIIabgLBuOx2m+ugVgbpUmFA0oBjl5QYMpksqGrQqni
         vqB41+XPEmeFlhbY4v4kSwW0rZ/McnxCc6Ke7d0uFy32Cl93d3aTkDA4WohUXfHLF+F7
         26HA==
X-Forwarded-Encrypted: i=1; AL+hErEMd807iRtJNeatNjW5/33kKJaFPnq1P3yZzfE6YU4VQgpbDbhRBVqfaMpbdNG2dF0JeLdTJYily3VEKco=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw1Jaz/I+EjswlDN7CrbXKLtdzxomKV5MLYXctp38vPCEUEFqg
	G7QhOkoSFyBqCRyj2XbjYLpwlQsfeDwaXytGkw3Qqm6Jtico8bsPQwMAq1Iq+cthLjw=
X-Gm-Gg: AZFdTZetHspf2rXqx8h0qWeRmatoKDClXYUY/3NoKqkyQ/Qsvv0ysv6oo2w8Obp3AWZ
	EnMJIKGicWpQyIQ/uwrVrDI4OTwKUSDC+j1uckgOwIreObq4KJIBlNT5FB0ScLpRs/+vhXvUwj0
	h6UN29HPhbPIG4clkE+uN6M5OPwR840lR36NV9U79eAnx5fb2zbcpsvVOupqC5zdJ8Ca0TRt8PM
	wyoOnjVgJnSdgqGwujW3yLFS2UHMRCIS78zeKDkM3W1J/Ilii+o4/+W4A/pE9wAAjc/Vz2/pQ5a
	rZNvEOQ80Lv9M7WL+SYPyO/CKuQXMSd9pRD6CFF/G/aLC0Z168ndaesgQmXxgiXLy4hRZGv0/JS
	MWvGd2aZWJEOc+7mCEkHDhp+IBu8ylc/IEvRhjTUnWduEKCluvIQU+ueB0Ac8PYL1z39pqzN43n
	s8M3cBsdvPqboMHAijoU+9hCAlgNaFUCa7dNhlRCGoTfDk1Nz+FHAoYCe9rWYS322yyTbFHp+7h
	uQzuw0t9qt8LqFC7Pgyth1MVtFUmH5JtxLixbAs1NWNqT+geNO3CKY2L50gpy75J09PxF48IbJE
	KC+ytU3iCg22OtvhJsC3kb/bhJIvFxoqZvSdWG6hE2UGJDwqbOKkmWY=
X-Received: by 2002:a05:600c:698c:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdb7873e21mr82235845e9.12.1797849161470;
        Mon, 21 Dec 2026 02:32:41 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36873absm183187185e9.0.2026.12.21.02.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:32:41 -0800 (PST)
Message-ID: <62ea66062d92e43b92db6f3c3c7fb1b2f4b442dc.camel@linaro.org>
Subject: Re: [PATCH 3/5] power: supply: max17042_battery: Report the Age
 register as state_of_health
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 10:33:27 +0000
In-Reply-To: <20261221-b4-max17042-v1-3-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-3-90ae61a26cc5@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Erik,

On Mon, 2026-12-21 at 07:48 +0000, Erik Peterson via B4 Relay wrote:
> @@ -392,6 +393,14 @@ static int max17042_get_property(struct power_supply=
 *psy,
> =C2=A0=09=09do_div(data64, chip->r_sns);
> =C2=A0=09=09val->intval =3D data64;
> =C2=A0=09=09break;
> +=09case POWER_SUPPLY_PROP_STATE_OF_HEALTH:
> +=09=09/* Age is a percentage, 1/256 % per LSB. */
> +=09=09ret =3D regmap_read(map, MAX17042_Age, &data);
> +=09=09if (ret < 0)
> +=09=09=09return ret;
> +
> +=09=09val->intval =3D data >> 8;
> +=09=09break;

Correct for MAX77759, too, but like sashiko also noted, this needs to be
clamped to [0...100]

Cheers,
Andre'
