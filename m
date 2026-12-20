Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785284;
	b=r3U9Lp2wwd3QtgGGSqEA3QjOTNjexxSIrdmaaL1bKRzDHJeYrmwUE+tfhPtTgyKizzqX
	 Tu3DIA1aBFk1k5FIxz+BsGRlBWa8ZqCQZ3mhdBy1CnfnJeaZv5k+l+0oRwMrRGJ86SIww
	 wEf3S3xUR/PAYNLK33p80obdorZMblrUQWrzfYtu2Ao5g6bite2Ef2xQATADb8bfiWMXr
	 2wV9oPllXuBMMQ9msqwfTepfnlpdYsFRRp/Ohvi/jkbtSHhV+GXom3Qfowzn8C9IDjkSA
	 JqzNBQe1TMH6pG1WTho+ZPF6dov5AKmno1ck77DD13qHnpV2w6DE0nVFuhcFcyhG7FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vH1nYS1b4RvIm+gJfoT4g69yyUy3jdMBrDy2fk84GQs=;
	b=jWwy7YJ+tFkgOETRWvN5WOsbNI8b9i0xAAItl9TciuuK4sRHr3GTZr9yZLhhztJTBX/f
	 E9WoWBFCRs9vmSHp8q5ZN8QtZF5aNIIgSmT2S3wNOzmJ3wzfT0UsBudIjaVO855hRf3w4
	 5O1yNOTvKo13q24hw/yKyqiVe6nrFMbHJaDtZPszSB1l5VpNn7QO/cQiT67QGIphYlsP8
	 Qxup0jfwDPxY2b3a3z7ydCL5oYCr/QDj02aw+TMtRQAV2AIJ4fZvDY2buT7ypddsS8OxW
	 8JoM0sXdRE2xl8jwRVJ2/IUAX8SafX6qP5OKHvTeSq8JycvzmSTyrTSYjrbyAapb2aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OjOMENO7;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15824606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15824606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OjOMENO7
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd81927addso27321245e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797785282; x=1798390082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vH1nYS1b4RvIm+gJfoT4g69yyUy3jdMBrDy2fk84GQs=;
        b=OjOMENO7v4247y3Zz+KNFtH+j4EJqscck2UHOOFWLJ6UdUi/ewYiBwnsjVFdYwdqSU
         RIqoGMuuUKkJSYmWlADRlalwZok7weHZlvUYZwU+IBm4YjUGu3nNe0HSJk/Rv7zSUd4m
         VAEKFJ3hVTpUmaL3uz06uZBqL1lt4HF2GMxOjXaoc72FNpeR66E2cg3411thwr7Zi2Eq
         gxFmDK7ZOwSY4IHD3wtW2dXUGIsF9go26bWVGSUTFqv2evfqEkp/nD5lzUg4xwxacnqr
         GaQerOqY4yxbnjug889yn5+1niVxeSrAahUungMJ4xhptWbJPvZqVfllRQKgfMVN6DxB
         fJ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785282; x=1798390082;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vH1nYS1b4RvIm+gJfoT4g69yyUy3jdMBrDy2fk84GQs=;
        b=Sty9q1XeJ2Wq2m8a0P1a88g7dC5Z6Ow4kuU6i7hhJy+Vq6UmLGOhNCoKf2Tpj/xD3+
         x9hpM/e6tDM7FD2PAtToQ2wcbyn+Qoirgurn0j8lz41XdIp4ICzzFKJab4gGhUzBpwVZ
         Da9Se4hfOdYvK/o8253xFZtUna/IROt4EjU6UrTMelqzMitXBUKlSUJbjPfAhA9t+s/a
         OZqUmkuzh3QO+FLLrIv2mtjrYMz1ZsgXb+u3m8hPiQXiZ9SK8SQotiTJbPXsTFwlTL6J
         GQOJoZh+ZT1qF4nnxuoRyD84Ud9VuHREehJsJfnjPsp3W9Ih6xzZkvz3YSE2v7PfQfF9
         PXOA==
X-Forwarded-Encrypted: i=1; AL+hErEuY8qtgngAECyDeuA9pUj1C52je7/mGySl23ujjvug2I/4PGruMt9JfinDa/HJ4Sg82+eR8ZaIl2lUQZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV2oW8Ha4TnJrL9dD7IGtldPJNZhPRVbeuE2CXVav3YvfQjt83
	OLWlobJmh4KTIVTdrK+aYSSRFt9qZ5TDu1jfBQ+joIhPl4UA2sAAa90QMszUjZaniLtH8Pi/VQR
	gNqIoh4s=
X-Gm-Gg: AZFdTZe4+Ly0/gzjDSY8zsEAr4cfk8j15iVM5UeRiT8MM9lW/+ADZ6aAZ1bcIXODXuY
	ivhzFocGQ96lM1H5voJiQUTGsQSvQrBZPQyzHnFV8dn4mu0fvUIQUX46wMzSs22Bt3gyDieOvcb
	T8ynsXkubFumFlHuIqRPJfib22nGV2fbN8ZOYd1I0jxdQobFcr5zfYHD16lgVlKJaeKUtQVw/zX
	D8nEbQxwk/a33tMsr52fb8N5or3JAk27Rby7bdimo4RZUmKeSMiI5aqQ9AhyPrreR2b8JTA6YL0
	jmNfqiDkhB+WHt1uZOr1zxWUniK4MCXImaLj1//nfxQt/GscCV8kW+QKczcdCzP9c8jhvZlNMCi
	Rk8s08jCv9hQ+8co8hE68Ov2SCZFlydjusxl8r1ICxxt3tmHdJ26k5SKAFAbkNhMbHbRs8ID5Z2
	qTPQm+sE9LnbVcd4Z4wxn3NaAuS/NkVLg7u5ga8CN7luucpYwCGnBy3mk0FyPhJVwjm5y7Ap+m2
	YCtCaV/oPsln6CuijbBNzduECFJvfezpqPm5dF7wdPzGQQafmFzu/UdMBp0trC+1UT2Ilb+bFn+
	VkguQEWgD40DXM6/CKmYsThR9rEoa/+cOep/nfJN1S02YfvYtexewOwNcuzF
X-Received: by 2002:a05:600c:6212:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdb2571d42mr74269835e9.29.1797785282085;
        Sun, 20 Dec 2026 08:48:02 -0800 (PST)
Received: from [192.168.0.167] ([64.43.38.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm140406605e9.15.2026.12.20.08.48.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:48:01 -0800 (PST)
Message-ID: <3dbe9e50-7d17-46d3-a915-282cb114c27d@linaro.org>
Date: Sun, 20 Dec 2026 16:48:00 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: qcom: camss: depend on COMMON_CLK
To: Sasha Levin <sashal@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207002900.2387449-1-sashal@kernel.org>
 <20261219160157.4153481-1-sashal@kernel.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261219160157.4153481-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 16:01, Sasha Levin wrote:
> Ping?
> 

I'll generate a supplementary PR to linux-media to pull in this fix 
which should then land after the main linux-media PR to Linus.

---
bod
