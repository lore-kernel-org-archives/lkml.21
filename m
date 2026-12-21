Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840658;
	b=ic+StLvVtvFG3sYcIaOlrh1iTYUTbcdI5y+OyhZzVEcxaQegKlojGmrM13ODM7qf9jfa
	 BUn1RLY+3LUzKd63/8+7xeyu0A4YNYFb8cc46Anpmnjo7yX5B7sYWjuaA+rl97IA0Fj7y
	 h1v8LY51o2psBNBhTmhzgfBeEExg5oW6hv1XQrR6HwpiQ9LkkzlWM3RjN3O7SmY4umOWB
	 zi8j2qGUQUUPSlBxFxSBFe9O9PTP1CUk1+5wUg1sSQBNvaVmM7hZIUc7XuNr68DQtvFZ+
	 XvglKihM2RiAwVX6VQp9OmBkWYige0Bb8G1gRkHqI3TjC7tr7VC8PouyBzwmBRPXecQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
	b=cYlzyCNKJDf/ipJM1/WuUaUKO1HtV4MxmY+66fehw9Pig2HF8BX4cSleT5e7dZwcoY7N
	 o2q2YjK8bbPAyjWvhB0KczpvVo/qQWMOGB3HgkJ1QLYQXR9vpwzOW014f2lTucY+qnZ/l
	 t6GpVttngH7JsyQp9UFvtzxPrjqSGNZOGR+y4D3WWLCSVxM06CH9nTys1f4jmqQ4OIJEi
	 E35EWclIQgupPfrEvQMvbbrwz/v5JNwo2jOKoCqaaKS/eLnpo+u0ExwnjumF9+h/ILm7x
	 9U4xojZ+vR/CjRtjjGV3nJ0F7JwnV0w+MdQD12FhwM7hVaNu9fyA1WWkCLkvXYThqrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gf4RGJAv;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0929C606A681
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0929C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gf4RGJAv
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso859872f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840656; x=1798445456; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
        b=gf4RGJAv9C9NRXssSaNSLr8BtT0fVgcbzhDXNJ76FIZYR5N22f2F7QZBL+MiOAFQyZ
         TExdqOHiaIn3udSto8SXO44T1KSf44fNVOUpRnpctMZVVsfnXceOtQbn2H6TxV8E9fin
         d89/eA7+bSuQBj1jPs8QORCP2KZM7pNJ+RYkdcmvJshq8Uzzu7DdHmu255gLay/zpXbZ
         63LukmkhKG8le+7b08cc73rHRQV6w1c/uW7aTXPe3ln1qZjr11ni5pUFgVQuBISLlJvd
         0P+AykEogl8cPzxKniWY65hgWAbBUevxycLKHveRF55IG1H5a9f6GL8Xm4m3ann/x4yF
         Qhbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840656; x=1798445456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
        b=jBJzJ5Em4erERn7UjFVF0vhH3WP7wSNkQAAxPS4NIqB0FeVQh3fowvFEHZswr4cKgy
         H+2F6+8kU65ZLx+gjFuArkEtmtkbSI2S932HW903AiLWwjBZa//9JRrhIPR2GSiEsyV3
         Kpneszxd+uTo6w8Xwfwja4cwpW2lhbbaFIsNwt3Aj8Rw/02E6LJh44jvb2+rfnAtaBSJ
         twbTMFGYlS1h1ALEacrJTIyZozerrhQINI5rphJkxGP24IfB58R4gt4ep4epvOaMwDHD
         sXXlEF9La6KrKDPCfFoQwcl4enBTK4+HH1zxyN9wuc5hGEDNnB4HGYLK5QWNCW+oDL1A
         Okzg==
X-Forwarded-Encrypted: i=1; AL+hErEsKvJEHgRQhNMsj95EttgfKB5jsuAlPCirjlUkiMu/ZkVDIpCvP4EHazQnX6qWNmtx7pyFqMBAZ9z24bM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7EMDgvTsWlPl90d4cH/t+c4HlR201I0qGK1PBeUxkP65F7Hcg
	tcfG+ytueZeKHFZSb8GrOEgpuVLtDhQL3tfflKLaURtye20Om3I67kiCJumQN6g+GPg=
X-Gm-Gg: AZFdTZdzxU5YmNrOAy7VnjzF9DPZBY6QvfOcePxWFbro9NTT5XON9uttUTyC0eqfUBg
	FZcrbupLLnJWpDXiqe5DXESxrhNk4cWLU4k/7v24239k65tZimQpi/zvQ+xODxC7JF2bXgBTyCk
	FVoCG8mW9AWjpKw02httxp9XR+UodnEsD4zSE5TOp3fG0zhEHq/HBjJCkeZaumBTRKVK7v9adOb
	OaLqCY1FzbKKN+JZ5jF6cpnims3ONDI2bzFchkY6MeTkFZLgQqS8AYhDC/wYf+q6WRbwjaeaffJ
	2WB5HIm2S4SqajvSK4MVChgrdm0+dENCdrFzYbDwO58UgHzAUaTyFjTX5AYK9qgp2wbn+mh/LRJ
	tg++W59uc4CvmH+sb7ot5h457XHdpe+oYVV4o645oiZUW0oJ1AnhD5aE2v5vOFbSb2itbNIsgQd
	XDZCSgrFQP3CdDotqvJv8NJK3jO76lwaIOSC6PF94wdzpydPtYJWZIds+ThLNXKJqfZKwuPSRg5
	xMa+obHH9JYNKoVqsShLPaaQP/temBp9mdRn1eTFNoadecA4NGSghD8DEXI08XCpL4KbwmDEEnM
	6Fk+AhueBtzdsbafI1m6wYqG84UWF14cZoW4hKu65S/QMXWBBjmgbz/gp/RP5d7bHMynGXqew4o
	OizIRGel/sE2hxHq2ZV2oTKUCk4JfcW7oqTbVw/8noMMnZhNSeUqM/oMpWXY=
X-Received: by 2002:adf:e011:0:10b0:4ee:6878:e2de with SMTP id ffacd0b85a97d-4eef349f648mr7277556f8f.5.1797840656115;
        Mon, 21 Dec 2026 00:10:56 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm15887079f8f.17.2026.12.21.00.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:10:55 -0800 (PST)
Date: Mon, 21 Dec 2026 09:10:53 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: lgirdwood@gmail.com, krzk+dt@kernel.org, lee@kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, broonie@kernel.org, 
	andre.draszik@linaro.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
Message-ID: <ayjeziTgMdfidFoG@monoceros>
References: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
 <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>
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
	protocol="application/pgp-signature"; boundary="72ochaaup7okub2b"
Content-Disposition: inline
In-Reply-To: <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>


--72ochaaup7okub2b
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 02:54:31PM +0000, Jiang Tianyou wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> is good enough to give you of_device_id and i2c_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe


--72ochaaup7okub2b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3wgACgkQj4D7WH0S
/k4aUQf+ICjWrqWIP4hbv/a6QwIUcWGbgfhlyWc9YjfFSI/zuN/7xc/obX8cJADQ
kOiHfrJBgstYpsotZC51rGjMPKyTi4XYozs/czO9sHVpVIPni6LxhQmQE9oA8v/4
gyiSgsI6QWGjaTSmK88/E/pavoZx0qGXp9vfmO6EofYcKNcmiG8Z3+b00cJQ1eva
dI7+lMb1jIQhajEBPpADdKyd9sNmSIY5JQj7vxgJ/6FQIHZuFgRJK9tWp8W6Cmus
909rewUmuBzMy9tVrmcAGPOpV8X796DVL6Jhdl5295EuapqLHywOhHmlOwyEe3Th
nblb0b49tMO+k/jWkjiq3dWYNrhuGg==
=wj7/
-----END PGP SIGNATURE-----

--72ochaaup7okub2b--
