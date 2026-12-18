Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621240;
	b=vTV8mHtzWEcVeTfpZf7klfJ4V8mkYXMioaaLMNzIVnSZVM3T8zqho6Dd2NWvECm5rElZ
	 Fh+zSdPiHUE/zgR1kBuI7UEkRw8ZoYOb+Zisihs/6QkwqTwDmOALkT0FzUJfG/0W2ucWJ
	 M1HKR2V0Z00Ga9KpmxWYmTEuQjmucaVvffOokghRYQonvcWRj5nggZrFfXHywfgbSnMe1
	 QBASGSV0tVF0UrMLsiJ8Sec6yPD0r5xqwRk9z7DOMCDXxMQ8uBqYVIl94NdT4w/CU9J82
	 rZlo0Bt/IE/+vfMUeTFQGPxWMdiNns6vlx2lFxzDzSBq5qhNzhtZgrqMafbncbxkcyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
	b=WZOlt6Q/6IAyKZvOaDj7uII3lRVIU5VFYg4JXticGT0PG4F4ZtEkIEDfDBqw51MviWOp
	 tRZTItWsR86NkZvfgD5pCMdC0hvCEJ8FwngQP3y3e1vmK+ZhT/ABCTAqNbQCWBF4rjEI9
	 5/TBiGZtO9/zw+1S7jNHu3H4qhS8TES5PNTsFZBZgAf7AQlG/aTUPaBJPFMd4wShoZgCU
	 sf4HY3PT7aaBkjpATG4YzKMNCZiL4ECkyP7Sx0A2y2D8uvezdif//HCSY0B0mtDShfsI8
	 kQvm1PuYA2NzX6tk9nasRMdarOTVWi802p4QMr/W/y7Up4YSAQx6HnMOFGSfa62wV5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHEyUXan;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2791F606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2791F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHEyUXan
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-680b930cf8aso2184591d50.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:13:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621239; cv=none;
        d=google.com; s=arc-20260327;
        b=AT4m8C5XH4QrX8BsWZ0rY/JRxLt7u7gi73SrWCougT0S1eKJEKYkw8AVciiVx4JWN/
         Fb9ID0RMF/+virISgTCyttp6T8D+acJkBmvJD8ql08CN5unPDP95IU1SiHfUdpgQ4MCC
         P5hXsCSObut+1ZtfTWu5NNsMxO6P9J6jvWF7y9F7hNGOCsMHkxeyY12WgCViOPixvWi/
         Alr/wJ1Xxq4xtg27+woDO6cqVvEPCHK8tvu80XD8o+Wa0k1pDRLYECg8sIAF5AFQd3vh
         SVmTrMrsBEaxd5TlLPdASNyJmAp0QkN9qLm8mEKMVd5k2huEgaQf5cTUGRSYMhQ5W7PH
         33Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        fh=V+TtHAktkBCf5Cq+uZL+VaFY2jCNLytl18NGQL0u4nM=;
        b=brAibWTG6CU5q3DDFH3MzkKZoVUMwv6FoYhpFUYoCCmTi0+/DMiICbz7CJYxwCmNnF
         ZYrPUSKlscd8AVZQpMXrPMfgPLlc1xSPc1qpaWqQGv+08XH01LpbDNVmt2Yn2SOcIGCy
         M96WiQ3tg8L1cMxiIMUs85QTgAU2C4TnfaBO1eZOZPD+7oUnQnRZm0zbcSSBhhxM86Zr
         v2TqdOZgucIENdDgFIRrSIVRCfSHFWZP+vrsLdMQWHL7FMe7OEVK/DZFM4WVbXEa6oW6
         4f87GMXxiBwpkhxsjXB/LGDlycI+L3Pimqsmo1w/kj6X1O2aBO2eMplA3UM+LE0YDUn3
         a4gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621239; x=1798226039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        b=EHEyUXanj2OqNVIjKMeOvp3xGGqB6Iy0IAuPunpWhII8wvYR8NIQGBn9Xt3R2uAn9w
         k21pYaVxXqh5YmkzJjZQrglKyAdmtzZ5dYVkvnSNUFbHiLgeWSaqKuGsb/IdfKk0cgJq
         XP1baiHJeHZ6IUifckiypN5GnTL8je3kHDLnswyhC5wtZ26IsOHD4L80N1U3IWIaI1kS
         8mqw83jhqFIqTcK9oMABOMEXnBRZhiovVEctOGyoDU6eBLjKnRYX/A1gR95I2D3Wpfzg
         fM5TycccEMR+RsdU8ZXkHOLK0ct2cCrSCZYLpir5YLFxwa0+FaPZVcatq1Ujo7YI0VDV
         R0cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621239; x=1798226039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        b=hRAv/wB2YLu55dCwArvTucDIX8TDWSduHJ4o66p+U6qEOJJBSVAocIneGc29oktyED
         t4XzrJU0O1nWnB2bx8h/uCHu4HpNjOPfhzCwQqtY0wJiogYudYRO4L9dFwEcEfiKXYs4
         V1NvpWZIYPXOYA2e117fPejQtNYTT9uMqgsMgo7aVkbRd3C0i8WDBSKqKRpbf2Obh4KH
         hVR7Imxg55Vl9Rud/fnYaxB/UGCOG18LtQVv/1iNzYwZ7aWFxLSPOM3HDNLdpkJetl9B
         6bdH2FVcjyPChGA7G32bztO/VaoIRF41kUlTV8+IihD5jkMfPa0SQlWig76psOTfgDeV
         vqVA==
X-Forwarded-Encrypted: i=1; AL+hErEiSr4lKEECXcufjQK0H8I6ZcW2893b5v0SeXEqIA1K45F7QjPZb2oH1z1aw2VqI1V8sPEBjornNghym1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg8XUlIP2bldPu2o5i5rWdyw0MZwgKijRLwrtSK/fifsevhkcJ
	xAlkqeY/wKdnqTJUHllRwjr0ZMcNw9cvfntnRm3kIRmj5IREY99soELQzGtCMQMlKap+B7dMVV1
	OxQUlc2rW2z0gXXKd02y/yKmuBJjIlis=
X-Gm-Gg: AZFdTZddwEo7bHKCKyHxSXXkhTR9k7MZSB5yssiR3k4Lz4kk9ze9tvIxiH4m1n7n7gU
	7aL2EqlAJKqE0GbWpmQWg/oxVF3PP+qkVsMTEkjM87SBWPtxjPqFVPa8P2Ut+TXXOFVDhMKa3Ks
	AcuaNZR3M4vPho6OseJxca5PDf5kSgpf/AFEKJJ+KVgSU/sb4fntn4N2OSkmPrKJWzF3AuUxgPx
	layHOoqytU+4afRO8j4XolTOOlILHRiiebNhFZPJVhY+IsFRecDzZk6wCqmRBbpp8VzFKaigwQ/
	ppJDa6e77uN/n/65NXRqTwn08JxD2+V6bayM5XzoX+F26bJPEXLVItz4lyiK/rGohJYA5dWpQVm
	kjLgg3EaPv74hvZFpDrV0OUcaBfjytYxG0RyVxhVZZIk7m4LEIx1AhTZS99bC/XhJFXoajPYwnu
	phAL7IyAJnc+lqbA==
X-Received: by 2002:a05:690e:150b:b0:67d:c309:5416 with SMTP id
 956f58d0204a3-680cfa9e8b0mr1400966d50.105.1797621239142; Fri, 18 Dec 2026
 11:13:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-2-812e15abee9d@gmail.com> <ayVpQGGG2SibpSlD@monoceros>
In-Reply-To: <ayVpQGGG2SibpSlD@monoceros>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Fri, 18 Dec 2026 20:13:48 +0100
X-Gm-Features: Aa3M54qAyqu_KmxFY_yw1tlrqlOar8RCOwFBj51V-f_RHr5UNmAxcQpyOe1su3w
Message-ID: <CALcvxfGvYd6_zUNL71LNDF0EeVo+WJO0S=b=8K0bavN3Bfw7xg@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:18=E2=80=AFPM Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
> Please don't include <linux/mod_devicetable.h>. You only need
> of_device_id in your driver and <linux/i2c.h> already gives you that.
> So there is no need for a replacement.

Sorry about that, I will drop it in v4. v3 no longer parses the
devicetree itself, so <linux/of.h> went, and I added this one for
of_device_id.

Regards,
Michiel
