Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270292;
	b=BSSc7wAQe80AsU/BKstnujY96mCWChIPKLnEniVkJmM8gkXhNZGvlnEFhOzDz0E6rc6M
	 F68jWTAnvHBGZhP2++Vg/uotDWO7q2HPWXXC4kyWi7vK4STRaxpB+QOIU1jOcwSpMn1bH
	 DU/H9f8F2dlpGvQ3+NpIykWo8Z3oMtwtrS8h+FrlI4NVgo89D9wLugXRIsd+gi0ggP4RK
	 SwvuvdxJkMOAkQ/06xFZTHicYQ6nl1FE6+4yL6ptud47nAetFrVDcBqvK4hF3SSOFB9Lt
	 rtiB1pAn4/5qoOW74GGQBhbypYmmljbVSvREyBYpg+HIPEp+jyNHJZYB3eHk9r2hqAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=HF/w+uM+JRl2kvFQep3muwkqh0sMfVwfBA/Y0Yo0srw=;
	b=CtMyU+Y8v4UFDLLIXceXDYwzDc0elqbMRRrvhh5EIS4ZLReY14lhZxgDC3LRJAELu8gW
	 XCmCZHBJoaRYvYEHmQT25Rp5o46j8MPU8re2gis6HqdFwurFG6mTvPY23rT2gZ2mPljxX
	 JAU4Sg+wbNMkVwzcMeOXjtiKyrRVqlI9x7P3WA77DNBhZmpmxY8KCQ6S6ni/LjTW5Qd1i
	 2QWHs5Ccuebj5vPl2LQ4LCtmVJBe4/0s3KtpcFUbWwkQ+QhEpeRQPkHWylGqZEKHVcvUd
	 Y8IDUdjttqztwbBB0kqLseQyTaUTTrBQm44+pa9Ojk2Nw9AaKFy1AtI5b0Hb9MO5PdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xxK6A1Wd;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06974606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06974606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xxK6A1Wd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efce28383aso2398643f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270290; x=1798875090; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HF/w+uM+JRl2kvFQep3muwkqh0sMfVwfBA/Y0Yo0srw=;
        b=xxK6A1WdvxDnzDiaOM5jN071+cd7j4AMcOcwN8MESVSOkjslzrurH8tKMj0/EVsFpz
         uBb2W6Pelg+nHDsC4B/7JA/XBKgBYV4olhPx6D3r2cfgkPsXGyuvDnJR2AMl1FkAdgWq
         c9uSK/xpwgYxPDKZDtkuZqBpvcYamLnZaqqPECHfF3qWjwSBg2RFpzBkihZAfAdD3slv
         eJBvRO7eWS0Fto4EYuiOq8P651D2C33XnxDNP7dCXHO7KjyR7xqmx+Ysn/sdmwAZiq73
         5B5HJs/sBsPOHE7yrPvRiJ3pgR3sgjyEAGNDhoDvFPpQ7kM45HEz0j/pjv43wnpOMUaN
         wVfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270290; x=1798875090;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HF/w+uM+JRl2kvFQep3muwkqh0sMfVwfBA/Y0Yo0srw=;
        b=daXcA1AIvlPvO+Ab9m8ywwNO7oVO/Lpfg08qKdgNIumYVmjC0rD3DXGPwtQib/1tHj
         YwgrS6ZPvo8Q2lbLLEOOyEFjpSEsope0fWN7UYUo6NgFc1twUKm7V5RBA0NLanz3e3Qa
         fRDEH/E3TaXFYk1o/58k3u5nWyrt6w2B0tdWgzg1gKDIvCPm9QL60JQZ4oFupf0MEGci
         FtdI9cFNSBGncd7gFIEb9QuzVjFnKjUeZAyA9T5vg+q/sDgHJ1UJyR+/FjvylVBQf0W7
         26jgq759ZRxDP6PmxsVa+wrDfq3Q5uk3t+YIFkh9vMaIiwh8guX6zTQUWxh1F545jkpi
         SXEQ==
X-Forwarded-Encrypted: i=1; AL+hErF+yb9022plp6khOHTuKA4+aB6B+osCw+/lY06OSulFkWpGXSOxnjDHUqZMdRMiwJ8OI7j2IAEqiJxoqLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAmxv8rp1DdfYxDUA0aGp3t70U4+5PBxvynADwNJWE2y/NpWuL
	gd8mLcLeP4gaHPgkO4uwtSHfxsjN2QZe4jqT0IXa8UH77ivhp+7zXELVwOkOhDSNGNRS+DiT3gT
	qp1IR
X-Gm-Gg: AZFdTZf6JxQvxD5CXB+xFcNSgtj9hkOkTIxBaVt0GLGO5nJtPJT6tjWWQzTRPlwfvYD
	FHOO9cOuRskOyYBpW8EvcQP9Rb3udclbp3h7diYI+kDxgGm1Fal0Mz40IlaJbUoANDN3xmu06pL
	ZpQYwUrkp05NQvIHWcSWKGJwadsW6up3JmYZ4f5FgzwuLRIO768kWwj0A3eHD6/YZM8sPOQ9J+k
	gnAnFLo5cQCq1IvBri/wARAKpH1sb8+wdwd5KnQOOkbw6dhTn1XGx48clZ9p5Se0SNKVv4+HS59
	72HY5QRcCo3NwsIH+dO2/vz5Vdup0Q/rtKOLmXfT2QXHghsHh7/0UTPY8p7NoX5kv1ZlXlW7Vbt
	k8c1X45HDRk0uiHgHU65yTgdxx2MB+imrcqDmgvppluR0/u2eNIqVg3xXFq2NTZf08j44y1OmPi
	4XdcXLxJBgigQVRem0CQMAsGpGpu5xyOT6DQNoRIAcDQWVlTfri4V6hzxizzQsyJov0k58ThKWT
	xvwPVzSPS4koPak77Y792xnnb+ZJF94vPg6JqTXbs6mUFnZimmuUsZ9fMBYl8Ao3vvNPTXI9D3B
	zcsUD6k+87JQjkHmqVh1b0yJaxS3hrwZR3j1Zqrtx0QRWy2522jJCRg=
X-Received: by 2002:a5d:64c8:0:b0:4f1:580e:4517 with SMTP id ffacd0b85a97d-4f1580e47f1mr6349714f8f.11.1798270290362;
        Fri, 25 Dec 2026 23:31:30 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm21759083f8f.36.2026.12.25.23.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:31:29 -0800 (PST)
Message-ID: <a5187baae012826e93ce998fe01f6ab03e67d6a0.camel@linaro.org>
Subject: Re: [PATCH v2 2/6] power: supply: max17042_battery: Report
 cycle_count in full cycles
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:32:18 +0000
In-Reply-To: <20261224-b4-max17042-v2-2-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-2-56e1d576995b@enser.io>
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

On Thu, 2026-12-24 at 03:28 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> The Cycles register (0x17) counts in percent of a full cycle: one full
> charge plus one full discharge adds 100 (1 % per LSB in the MAX17042
> and MAX17047 datasheets). The driver reports the raw register, but the
> cycle_count ABI is in whole cycles, so userspace reads a count 100
> times too high.
>=20
> On a Samsung Galaxy Tab S7+ (MAX77705 gauge, handled as a MAX17047),
> the register rose from 30 to 89 between 2026-11-02 and 2026-11-05, one
> LSB for every 2 % the state of charge moved. Over the same time, the
> gauge's own current, integrated, came to about 0.65 cycles of the
> 9385 mAh design capacity.
>=20
> Report the register divided by 100. A pack with less than one full
> cycle reads 0. The MAX77759's gauge counts its Cycles register the
> same way.
>=20
> Fixes: 086ef502c202 ("power_supply: MAX17042: Support additional properti=
es")
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 3 ++-
> =C2=A01 file changed, 2 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
