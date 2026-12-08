Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746661;
	b=J712eMbzuOgc/5O5UOvb07MuuNwzWB/wqIjdMv9PBSS4c5A4gAZpvYTonjtP/cdrTs0x
	 JSJf2QZGK7hYdjGeiVE9XcklyLCWSZe/aLXQUEoYz2aMJkCIrXFuZ4HMMBwqZ6RbGD7rf
	 oOY4AE+v8RaUc2/H8FoLRZzIj8X0L5RcA5ZYUYI1mZnWQ8hnAczv1V1DytpV6/JE9wHYM
	 NdZFXc+Ps229iHX+lDyAgURn0mWaakUsitsq9OAShMWfa8nMV9yfH/tsItyfZwaNJ3Cyi
	 YrM5cRCDMtlIgSoNZqal5rYzei+MsSGr+dX213RWZYdA8yIR7S/4Oct7yw2XHR8Ph2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/sK5zzkdKagvDiQg4CZPjiWskQLlCfcj1saUYU2q4UQ=;
	b=IePxk5jNRX0Z9+KVumQaEADCKDeWIryXK8VLk0YblQa7IuGyqIW6/jGIDXx7mTxN/SPy
	 kBv+u8y+xxuMos+krTQpOE88cOQVcZeDd7JZwnsFQq0aUYUUvSss1hTCLHi1ZZubH6jLn
	 J9hHti0RxNtB/AMp/fEw86v+5ZeQgSffo3C51EtPEuYOnI5ZS/bhBLH0v/6aAp0PW9iFY
	 zFCMsmOORCKCxF86q3P42f480HtBHGLfurFy5DuCKyAEPo9xOWPxCWvr8/3kd3zOwdcHn
	 I7z/N2zf0gItMlKjTGukQagT4T9jZ81PFix1Yj/waSJqolXwJCk/Zj1subIL0Vm6nPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VUghejef;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58861606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58861606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VUghejef
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso40128915e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796746655; x=1797351455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sK5zzkdKagvDiQg4CZPjiWskQLlCfcj1saUYU2q4UQ=;
        b=VUghejef25GYbULR2a0E8QwhCeFKmiF0ZFgHnKviy1gR7fSG4NZyjT+vI5iANOEOyR
         e1/L1SdPbYnO00B1JySvJ0r8YsskTGwwR8P7txS8vNlb8/yql2oTYdvMqwnu/c0Mzxvj
         haeYTqsB4KsPeGNOpB3hJjyQhkD35M5vbBUgAZfsSpXNumv7LLo7SwzZdESWu+nm3OwG
         qQLSDV8eN/2eg0jjpa1FqngIEJp7CIDJaeA4IO5CNr5ACwVDk0AtfbfKrA/qTOLrTqXK
         1lLgHW39YCh2XR6OQbExtTeGBlarLCqEtRCXKsC3H95tunk9x5gotUd1hTtbRuavg7N3
         +U0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746655; x=1797351455;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sK5zzkdKagvDiQg4CZPjiWskQLlCfcj1saUYU2q4UQ=;
        b=FFRLrnZhr2CC9/fMc4ul34jtjcetgFZUahI9rE1Hd8UCsUkAEiRlPITuaamBDSUM3B
         TlsQX9HwK/iPy3d8YemTJdUmsvxzM2IFlcI8p8ewD/PIKZG3Tb7HEtuOcqQPXBawt2jR
         C1L7F2qKZ/iDBhe0sMP3Qpg1hBe+ArnWUVtXI76Jb11c/G9zT2GW9BSw2RHMF2RhAQfU
         bMjSntvzYmaqwftVgk4pkiNdKdK2Fb6MH5p4poSZAgSIaAH/Q8ObztLfFe5pj7v17+wE
         3iQtmEOe13dWzKasAfvGY9v/k9KkjCkRVoOlV/jtlv+pKrsv3kgPsx/1fA0t1QgFM2U4
         6wYg==
X-Forwarded-Encrypted: i=1; AL+hErEVHxtegNyt3sCR79dAgreY18ARje316qT8LN9VrPsNrDv6ZSoEBtP4jS1RqtfssR5eNCaAzuHlTsXI2LU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5w1gJ+lnSd+kJa5THuynns+hOcP4el2v1u3mxSz40RV8scHqC
	i06TDCKwHus99YV77FD7O6cHtSCUYmdPo7bqgzFLPKSPa/l9/M82rby2JaAae/Jb2jU=
X-Gm-Gg: AZFdTZfm/OYNygsuvD+vdb9DbJ/m04Hv98auxzIhQc/aCrlFcqrhD48CN50DSqtodNt
	sfoeZyiUS+6N1M2FA/7P7UAqkk+vv4lyVt83Hi1LbZE0/lrcwkaI679scIq9edM3Y0nhYstpgpe
	gkVVVydHnIkbpedKcR7x84qfkFfzizWnJO8wvdSI34FDtocfrgYxOFafMCf7llyvyCgolcvBKt4
	t4IcmSIhxlJ9ua579k8AO8qgA66ESfwAAyIxlSH8QiX59Zx4JdyiFFHFcB4UKI7S5p3Xl0OU+eq
	TB81o8dkCGRZuDGUCeD0p1eR7NykvSVP8giGdpXLGo880lEYyYZyPltBtESNo+WpwDBoa9j/vtG
	fMUwznFKx/FzCseirktK7xFW2LDnB0CvAyprIfXXv12Nro82R4POXN1FwmccHc73RkDmbSPTQLD
	BUAtY2on9yyyquw2eFH/hxk83ZZM4/83hwxOYhg9xmYDCluYHuEbslOKVOCHNmfxjLBUQNYtsQV
	8op4n59kuzB+yW3gV/IZYC2feCQHDxUttYrTuAZY4mmtXfyS81u6V7eNZfWsfMD801lRXzPYrWu
	rl1w7oYZNzqCJaNvgO6RxOfOL9m3YAPpOJpNcl6S86DG+NznCSry2Rdgvg==
X-Received: by 2002:a05:600c:840d:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bbeb8bc0f2mr345400195e9.7.1796746654622;
        Tue, 08 Dec 2026 08:17:34 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm74705215e9.1.2026.12.08.08.17.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:17:34 -0800 (PST)
Message-ID: <f89af442-982f-452b-ba09-ee7b1ed98a96@linaro.org>
Date: Tue, 8 Dec 2026 18:17:30 +0200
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
From: Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCHv3] thermal/drivers/samsung/acpm-tmu: Fix spurious CPU
 throttling
To: Christian Loehle <christian.loehle@arm.com>,
 Alexey Klimov <alexey.klimov@linaro.org>
Cc: bzolnier@gmail.com, krzk@kernel.org, rafael@kernel.org,
 daniel.lezcano@kernel.org, lukasz.luba@arm.com,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-pm@vger.kernel.org, =?UTF-8?Q?Andr=C3=A9_Draszik?=
 <andre.draszik@linaro.org>, Peter Griffin <peter.griffin@linaro.org>,
 Juan Yescas <jyescas@google.com>
References: <20261125173959.2198116-1-christian.loehle@arm.com>
 <CANgGJDp02H7-wLv6DoaPMeiy4UvDUC2nvSR=+mngEZ+Z4Hqgog@mail.gmail.com>
 <2162b02c-642a-446c-973e-ca80607da294@arm.com>
 <CANgGJDrnH7R9aTXhH-nj710OjwNcUTfpxE7eWGSP=9a3eoUnug@mail.gmail.com>
 <4adc1712-3608-4fd7-9eba-79b129c67b77@linaro.org>
 <d5dc9289-12fd-4827-8d94-59e97b338f41@arm.com>
Content-Language: en-US
In-Reply-To: <d5dc9289-12fd-4827-8d94-59e97b338f41@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 5:36 PM, Christian Loehle wrote:
> Do you want me to amend this? Or is fine as-is?

fine as is, thanks! I gave my R-b and T-b tags.
Daniel will consider it for next when he gets to it.

Cheers,
ta
