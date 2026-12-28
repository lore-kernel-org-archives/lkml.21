Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451363;
	b=kHHQt16uv+zwSH/eaeA8KTTMWi3spQ+7zH0LnXaKeNcdSMHmNGJlStoslBeJC+R9N/FQ
	 Xw+gFLAk0U3dYRxdBp/x153k+5f4ta/F3EkvkiRU2HvT4Cn+7jo/uz4sdAgTS7eoW2Xax
	 n7DBRwvfEt4y9ReOv88pC024h2jzHej10k58xGBbpcos+f372G2Bf++syiUGbFOq3uOvf
	 zsIoEyMD+0/Va3YDjCZdehoAjnRXLavNp8ueZ1jjX9H1tquncjp1DPn71vKJpnSgM5Ob7
	 uhoiS3xcbc2yBAC4axX9MP4RVaCaEEe7O03ZgeSCzvdMDqI8ell8Ps1sJ4WltHGnloQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9mBvtMhQqSsM7jPInjvjtlWY25hGArLwu9UBYG2J3Hk=;
	b=YKuzE7uazkvRSRRTSV0jkj7hXHutZN4iOlLYvirPT8qv3Go+MdDyGasVqXRijP5dbWd0
	 3EfVwe7QOWOOod3kWFx2h4whuJNz0kAS+CDdOMchSABQIkEa7kKWW2JFMr6xqtdGrqSXQ
	 8Po7xsqslTGRbyiQ5mUlAPZjL4Ax32+ahrmQlnHxfgaW/H3xYj/YYjcCOq9GH3TAYuIxD
	 B1KPUBGe0zDkKjUuogjxRJNvXIFtOdR02MG2TdfFfgOUJ34TvHpxVBMwCZWdF4ipFqzPj
	 fJLZWZLuoQsNU4425mkbxRCQf24NR52z/8XWbk74El7mfsnVEudNVkss39JLOuTyf9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="G3C79p/7";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA64E606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA64E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=G3C79p/7
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3246440f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798451361; x=1799056161; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mBvtMhQqSsM7jPInjvjtlWY25hGArLwu9UBYG2J3Hk=;
        b=G3C79p/7Dm3Hhl5W7U0/9onlkMAqhogN90q9npMMGn55ZzoDAuGUGZJjlazkLYqiBw
         lHEz5ZakcSoXem6007ti8mPy2Z73dwH8J32ILnJPAdj+1tO7HQiokt8DDqoAQBPWyz96
         X4KSWNF9TJHMMdsx79+gvKYuRAX9M5XSkAaQN8uIDwMbw6wbZCJzLPhwzNad7EwF/Kag
         UOfK2devoEMPVaIudV/AgapW2QhC6FxuI91e6V4coWerQ5GgCLem+16YObKtJdE9fgqp
         J45GRRKTlaxfkUnw0Oq1gDnNYlv482k1dKmHr+LLZ5U4+F2j1jBlaLdgbWsaNtCUw4cl
         uUcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451361; x=1799056161;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mBvtMhQqSsM7jPInjvjtlWY25hGArLwu9UBYG2J3Hk=;
        b=LD1iaa1EFSgmEEVDSfwX0PCcervVDfz7sxN+oJ05vIq4nbZja+2sUmo2GzoHRcjxbI
         tIQcJQxjdjREEAJDcVoQ9TB4dy6ci9hagN0UR5Wdb91gsnbfFx2aY8QMchPTXNQdn5uL
         Z7eiBShKd9Ndu7nwwWNH89SZg6LYuX/WFzj7INI9GfYv8gDy8q0Rx7Y6se0zJrmSv9nu
         oWCxuy9dvhFJgRx8shBZOpM2snnHqNDWmCA9Hd0dy943UMnAnhMu9nbhTxpbjRuqczyR
         swIqBcZ5WCtsMyd+oCqn8Uu1bAJnXTIg5n1wcUSvEwGtzn2rNgaRJxuKB8gf92ePDWbH
         p/eQ==
X-Forwarded-Encrypted: i=1; AL+hErGGJClMzKi8OjolgqbZcai09/stSCJ/7DNzvtidu1FsaPhj1x7MIp7AQrk9Dve4qWEwYeNKS+4dG9aDQx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG976CrO0MrtjoRRxs2HV4T+ZaTy8CC+rn6Pv9Lije/rptMIhn7
	VRKwS//Bx0TvtdKZxsqp+tCXhcroT6Ja3qo4HMGGnGFHTv2Vx7sekb1YSNFWElOhAxvOq7Vw9pw
	2nFpL
X-Gm-Gg: AZFdTZcT++mqwYYaYMAyoCfow+a7QrXkPLmeNmMcxulaeI6z8FeAH1r04BXz9S20OPk
	hpUoPKpN6U0m7vrAw4hwPQqhKAwzTMcStg2eDuaENZ5/k7xlxBBf+HmGKIc5JtC8QmrONrHbxFy
	rVP+PGuS1HScu+QR2SaUCz7IPlrSPNghmtnz2p7UtdG9/nz5QYkHOAFW988RaYca1WMdP3iCTYg
	oYV9/ZkmdroMrYHQmqTkbeAfiTUjQ8eRyBQ/u7gzUl+pRi0hxxfNSFlRuBf8rY4TZOlVbErkenD
	rhBl0dWjCp+lj84obSKr2GAP6BzfVrYpzfdV/ljKeAkkA7Jc7sdHpJEvahgTDbLi+bD3GqIC2/0
	d4MzFOY2WdjrBWAKOACZHdv55INDWOawfAxriiM4cjt/ydObdmSCcuynhBnezMWQbF2WWD/YNFP
	boBx6+4Yw3s5EnDOITZIjiwNBZeBx4QbRWLJTijjwQ0un1xFImqw4bQpk5BCZEllWJak5Dmycjy
	+qGbhAWuorf/RrgUdpWFHZsH2HDAzM8n+iDqq1Hg+OVWQUh5ejqq2WKTJgPZ/eUDA5u7AUX1Zj/
	qapifnGQfNnkpVrAbR1QlI1It9UcmPWLDnehjZJV2PehR+KZXdcQ+QTh
X-Received: by 2002:a05:6000:26cb:b0:4f1:57c9:5b5d with SMTP id ffacd0b85a97d-4f157c95ea8mr17112040f8f.17.1798451361101;
        Mon, 28 Dec 2026 01:49:21 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm51318398f8f.6.2026.12.28.01.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:49:20 -0800 (PST)
Date: Mon, 28 Dec 2026 10:49:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Xingjian Du <xingjian.du97@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] regulator: isl6271a: add DT support, mask readback,
 keep slew rate
Message-ID: <azIvzIXPh10geTJc@monoceros>
References: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
 <20261227-b4-series-2-isl6271a-v1-2-5854436b4ab5@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ah2sgiaifftcg7pa"
Content-Disposition: inline
In-Reply-To: <20261227-b4-series-2-isl6271a-v1-2-5854436b4ab5@gmail.com>


--ah2sgiaifftcg7pa
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] regulator: isl6271a: add DT support, mask readback,
 keep slew rate
MIME-Version: 1.0

Hello,

On Sun, Dec 27, 2026 at 11:38:53PM -0500, Xingjian Du wrote:
> diff --git a/drivers/regulator/isl6271a-regulator.c b/drivers/regulator/i=
sl6271a-regulator.c
> index 819324033..efcf82e3e 100644
> --- a/drivers/regulator/isl6271a-regulator.c
> +++ b/drivers/regulator/isl6271a-regulator.c
> @@ -8,6 +8,7 @@
>   */
> =20
>  #include <linux/kernel.h>
> +#include <linux/mod_devicetable.h>

Please don't add this header. The subsystem header (here linux/i2c.h)
already gives you of_device_id with less build dependencies.

Best regards
Uwe

--ah2sgiaifftcg7pa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyMJoACgkQj4D7WH0S
/k5zxAf/bK/TpKLkTDU2OPx9ulzkBWMbJqm7zM/Vuv8l+rQ3HGz4OjgCqfpVVI6S
Gvbh2XNyqWdQJy0GtDj4HkiPiRU/dir9VBQqOKHmpR8a8YjmaSC1K9FKiJWxEk9B
L+mdM1gMyNI4wwQA33vbVnyjY4PLl4k99SNRIVoeCvN33t15ZtTl3zXoIPx4upca
RDdFegXkCY6mdfMfWIcbq7+Fst2J7/44O4uB8AQlIzUdy00MdVHGz8HWlJ54glCc
YjiY4MV2VCD5Ee4EoeNLrYRLo7w2NW26bxcEDiYWNVYG+s5HIwL1ZXG4sAQD9tbr
bJB8rTRi016ebzYi+oZBwaQ4CqxCjg==
=BeQr
-----END PGP SIGNATURE-----

--ah2sgiaifftcg7pa--
