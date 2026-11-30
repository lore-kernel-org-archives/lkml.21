Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031386;
	b=ZUgGe1jdHQ3V+XneYRdzx1O76syoQEnqaIQGte3ba00jirk4EKumIQzElJsoca1B5YDg
	 QE7zBZRcYWxIa8TUFz2BeRTJdaS0Mdq+M41L1hIZ1ax15xJh2FB7oGTrOb2EgAq7Y6Fm1
	 kAcjqF+SFjIpATVSdEUj+FIvlQYiE4HHxWCFgldQOWljE1UQmVAbisEo1zOZRglS2Syfr
	 +kdyo0ZSeHK6SEL6m//XSBatUyewmCPyUhMeZ2icmZDOP77FicMCSptxb/hXkGXVu0sIp
	 r2P74EqNk8d+p4JPKTr0lkPeVI4iGHYAqCsd2zKlomm0FYb7X+aAs/cltKmXJxXG26w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
	b=dF9rCu3gU/HaPqPRxvouEuCzv+PgBWGN8+Ea8Agtycesimtl4SJnnXe53gNj1bEyXZLe
	 u6ACkpIprbSd9FcOU7Wjxd3kD02MMkPEyw2/4nNxtPxzXN3r3M4TUCDxoP9oOkp9jnJ4F
	 Vyn3mPYwjJGMwDv1tS5/FamOYQr3X7yyRUXfVBiUV8iZxma+iOzOg84fpUO/aa+AeFi7x
	 QI8ud7gyZqtqmoa2hbTT4rsK53zZ17RYYZlaV0zvbv+eBUSdBjjztqKXV1NfaGelGyCLe
	 bnhv+XiHi9AKoK5ch7ElII9KLhDp97yM/4HXzaj3g49TdnIb87hwOa5+OHAogrRIxNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l9spRbXP;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B90606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B90606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l9spRbXP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so80008935e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031385; x=1796636185; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
        b=l9spRbXPZQqW7xYlyQhH/HoPFEwIjBhh3B6NoanF3Na5z/cQqN2F9nZ6vH0tmsF98i
         s+l1XzpQL7TgUFWndJ14FjXyGgXke4y53UpRUdXcvKjc6NbYBIuruAdc5VDgPyzLOXDU
         u5n4IRNFPoNOZ3JBND2eRl8mKKJYe2PSOLtnwdFhb5yyYBjZIm3bYEg3C9tasaHgLwXL
         1Ccjf063zzy7eYCg+BXPr355zFixwUqpuY7yHXoJgavtzp7NsWwUVmuNxHMXFWyQ5JJD
         Isj02VxFaGf4pQdnpB7+Ypn/snGQzPL10izcIiIJJzSjmtu7Rn95MlmBoKkd9LYurVtG
         3vPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031385; x=1796636185;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
        b=qtJvMcbWeIyUzcigwTBMGNJMBT9yQUBoYQJFuQYv7WXizQVyAKDb5Kv+7551ld4duo
         nxRFc5CNONzpFwwGkZC/npP6677e8ZFm4emW1EcL0qfsxAXalVz1zJMvAWYxIVvAtfo1
         ID8cfcggIZ/xH1r8pMW4nhyj8DciMFpA9SuFcg77a2ewa+7QoTaXv+9pO4q4QfVQ8HSw
         vAgVYqVOelIWrMFwI88sImISN6ekZDDnJT/SJkI6zN3lPI2euOpwQBYxdV9rrMgWycLV
         2f2f3SWmLaPz61ynnSFNDNo6izze5TlnbPSnzZ2ld88SmMK16ZfcWBStYqnQ5Av4r2ZE
         w87g==
X-Forwarded-Encrypted: i=1; AL+hErGidg7Px+Oxf+aAMxwDdFY0LIH5Y9mXX7+xCT60eE9X9SNY/GWtUVSrRQ1xLhOD4di3tDRsQfVPWEsYciY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6bNm+U3Y+4X90MlgL8jtGS4f4dkYt3+yzVxm5RUDm1ZnAScyR
	GIV4wEq8Yi78Qs3qTSy3D6is4R0FaHpREH03h4Sv2rp+0GlPaL0yikckdU4ztsne5HA=
X-Gm-Gg: AZFdTZceFtajHsee3R4AFRWPDeZjy01QracVeGkZKoh3pPXlLDdGDPa/1V8labaM6Cx
	zd/GH8pHdkxwQFoaZRqEp+siERnD97q6qeqPt7Tw4NHXwJ5iRnhih74+w52Kn2HkYJCGuSJl5RG
	5gHm6Co1Djh9oz6ZK5Nm/kckjpo2swweIouI51Z3bETE5+c9KtSPEDQDWWdFXPSZQm457P2HekE
	YfFaEsCjeRFaCnpn1V1+Rp5x/UITVolnkBwB6D/H56totV3rxV5FUsWNyYU3B91l9lrIZWexLKP
	42Ex5BxaxLlmT3n7ghxuckXkIsC+phPDwk6m8dHFV8SBMdskhg/rlNxKv5uySx12ZnLy+xu/ViY
	dgkJgSKMkCPthwWqYG/xfrm7qlEf4LXBFqCuwDS8kW26qMS08CjfxCkWub7i9EBzNWOiNKPzBtP
	mTz4D7r4Yg4JXLXnAzRln79BN1fQaQ/64XS1rDBlNUnBvbbonXT8L7ogeDh3dQLxpZv5LCXSfkz
	Ban8dumFDA4i0AEEm1J1Sf334TRj34VGDwfJtkHAyzolAt889/vipn4CsqgiNjb6mwMsGW8bGCC
	hAzWFAMyKdNmXfFPEuDmdErmh2vZuTrGdQtr2F3HOvrEfPe6RPGlkobCllzoeCfVWbUL3VkBmiW
	kAh9Yp0Q0aMr2eYYmj1/mKy6p2RzSePPOXFcU
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr623049935e9.3.1796031384768;
        Mon, 30 Nov 2026 01:36:24 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb90660cb4sm901500475e9.2.2026.11.30.01.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:36:24 -0800 (PST)
Date: Mon, 30 Nov 2026 10:36:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Henrik Rydberg <rydberg@bitmath.org>, 
	Svyatoslav Ryhel <clamor95@gmail.com>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 2/2] Input: add Maxim MAX11936 touchscreen driver
Message-ID: <aw1DBJkxptRqqwJB@monoceros>
References: <20261129-upstream-touch-max11936-v1-0-6f98b121b56b@tsv-stahl-riesa.de>
 <20261129-upstream-touch-max11936-v1-2-6f98b121b56b@tsv-stahl-riesa.de>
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
	protocol="application/pgp-signature"; boundary="lgf5vtx7a63axtlk"
Content-Disposition: inline
In-Reply-To: <20261129-upstream-touch-max11936-v1-2-6f98b121b56b@tsv-stahl-riesa.de>


--lgf5vtx7a63axtlk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH RFC 2/2] Input: add Maxim MAX11936 touchscreen driver
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 07:54:49PM +0100, Patrick Fischer wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/spi/spi.h>

<linux/spi/spi.h> already provides spi_device_is and of_device_id
without the additional headers (and thus build dependencies) that
<linux/mod_devicetable.h> gives you. So please drop the latter.

Best regards
Uwe

--lgf5vtx7a63axtlk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNQ5QACgkQj4D7WH0S
/k4f2ggAgrYCiVrReBClzX9tXpyN/Z1+tT/fvYHL7HQWZLv7l/P6RWMjxgt7F8NJ
k6WiqxVTjM7xd9xKISGPsOfOgHcs7yvCosT+desh5mpes8TWqfRt1S36xwl67uKQ
ab68V0iP/bG9Va/qdsjbcKeINVyUbhUXYzeVBmgH8Fwr0gVLmeftekGsviqb20P4
qNW2iafXCeXZ4q+kEg1SAkKd74g1ANyLYW6P5mfIwLEltW+CelVBRTIH3u7Xcick
b4n4/8Gn0qxffet34jwmLWGnWcwKapqIe1VFwrxHifW/9RhgKPxZrdKCnpjcJ8Vy
7XbGYIDjOxstZMx97fD3DqKAlQbm8g==
=2snB
-----END PGP SIGNATURE-----

--lgf5vtx7a63axtlk--
