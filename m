Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798503730;
	b=qq/I+1Lk/eLVCRD1j+Dgh6P+lwS7jKjQdlJgYvkURC3hYeaav8x4ODxnYaPMUhGjHGxQ
	 URd3rzEnqrdtnM7Adl5SSyGBYW2g8B02JigypIkoD3QpijRqoaGmMY3CNYsA/Dx8Wr7hv
	 FBv7B8RrBk9CtFR6fe7OEFtGhclt+YCj2S1d6YISMOzzunL658rwGHjR3G6sXyto+vDNt
	 VrW4lzOZnWoI+y+wBnBpf6HYX6qNRYdFGffrk692Bb9kjY8AYXwc0wMqqijzIeyGrhD9/
	 NHp+mbt8x1KDydJ8sWeFBOpHqUlLcK0mAzhivKvDwWYnNhMVX3sXVr201x5v8PUzqPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
	b=M096Qo5URM5LsITctJ2PT1KxTsYCBAsSw48oZPJ+Ao4H/4tnqpyhQRExLWiupQu1wecp
	 7HcLRanI2jSIx6KodwFWGoTP7juu35UST9GyYNnU7BM5WBFcQ8meZnxrlJaLrDbjWnrGU
	 HUWyffIK5fwygjFTnGbBUfrDUq6uZDRlcvoNCjn608gECXwCNL9yOrQ9ZXvI0jaXK2tKN
	 Wa/y/7HPXK4YkpsgB6TgoTvvnjoisvUVPzTaSXz7cugmhLCDUj7iCvXxqGYdYpwu1hmE9
	 kZPbYK76LLPkLZwLHREYdxgXDs9xSDLZ4+fwohMxnhdA62pBWI9fYooEry8EMoNTnEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoMEUYK5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75C7606A699
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75C7606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoMEUYK5
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7dd7794a8faso3089384137.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:22:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798503729; cv=none;
        d=google.com; s=arc-20260327;
        b=QmoHkCtoDgoP+gtHg1gjw6Vww7pbS01GXJ9N6UIo04LRGP4gEim/JUG7av5q/fTrjj
         jlT6fu+V/Nm421GRtYRvAMReNf/N5EYkUONhkypK23MW7v5K3t26F3xyuvRw79+B3cSA
         ntp/douVrJJYQdCeb0PLxAqV8lehy24Ja60EkbYg9bUOh7wDBz/esMulcPKfuBKx2oSd
         UaBy1bL56urZwrR2XR3bdO7IZsKUIwLrI7t81SJ2RoRzJo+mQAi6gwa8ymtcS2CMW1+t
         Es7ijqZ2DJw5t6poA6gZJtnnUYlF8AdVRDPay6dh8YGthFs2KszqkuCLbPzRoPIc8iE/
         oA6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
        fh=uxnZolLC9x6l0yqSaKgnrmVrpWmedgIGR1sXiAL5Qwc=;
        b=EelNTqqMZqGo0kYTcWcafcxPsOOjSSKcv5szKzj6pae330SPO0y1ftl0yxsGLGEcKs
         EX5qJ6xtV8Dj9n8IqwPeAZPGqemqlFvBYUtOk8O60jSEJEFvwRL8Gt9v3Z27LN5lAVHB
         MJ0FACkrQkLrmhA4gSnMOKdFrnDcSUnG0qgwxxli8EhUNo/cMoNnYaE0DMQvlyMritE7
         beVsMctfVRHa51ndCGKfDQSHb+o2vmgS0mbrLi3q8hXuVp9aqqz6WeItLRpN17eIDCGI
         d780y8GQ+WbUkfk8NEloKlw563kvWrA+ExtUIgnEx/SKI/IbtW2FSXmbN1M5cy2fNzfJ
         FzgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503729; x=1799108529; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
        b=yoMEUYK5EntrYZ4tBeIPcepoejgkGcP3Qmsc26G2sqJqYRYl8XuHHzYSTR/JG/xYjH
         a9byAPvnpgvBgilheL1KopjuFHgRTMejbVjCo5E2U+fKsabV6ucGC8n3iNjiX6bWdhDd
         6JESyZ7Ds1PLpI5xsDsq4DNuyrQ+qzIupf6inwBcreNcHAqxbgD+o10Y8l0h2YIrRIFH
         d338gzPFQWZLBtrCL2Q9ZoZKe/cHn/UhyWy6cYy2wn/pLwnf5XvApxdVydl6qkUsZels
         uNID5cT5jO2rtNSk1dV5zNvP0H+vX5ByV9I/j7n8/5S+6so3lWW/L3mX0mUVwZ3QIwKp
         0NPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503729; x=1799108529;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
        b=OVz7gyk4LlDJ7rztGxSTvV03m7vKdnvrZscZxxUnJR1zrxS7mTgIBRe3cNawAB6lFy
         7cshf+vIM+QMn4i8yFP6n/jCJcgFjMPWrB1cs9DaOm5skIItjvpyo8v6g2eRxXqHlMV1
         3RQGKc2wV6h1Bgq4xJ7BSHFJOGMUt0oz1n+ePc8+5pUPbkxvSODLnq/yDUx5wsyFK+OV
         LRilFAXJwsWfvpnrdZQBzCozlX4DhMyxdmDq9NEniAbKr+lNwbkaTqO79yKjE1O6axZC
         ZOU1W0ofFp3mudGTQOrA9ZYsdvDZf8Mq0NW5ywYtPSbJx7qOnJkdcnSck5h1myt5gE4x
         9JkQ==
X-Forwarded-Encrypted: i=1; AL+hErEpnzDiI7nJNdZlJPpoI3l5zEQn4tih790XUE9xHWkld6pQ+RXpkDqRVi0kX33/xsAFI/macZq4JSTQgRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzsmLGJ8Up2nb49Jc9Yb2V23UIswjDq9Yek6ARLF38oJGfxSrq
	Vul3BN5/MTtfYcHMAvlR0xnPnMoTKvSKaQSzfHg0JKlbygJwj0zQXougQ8v3sOOgbtyiFMDoT+9
	ayORpCiAw0OKpbd4CmFaxdR4b9M2wBlM=
X-Gm-Gg: AZFdTZfDjLhIcHmqSuJSsjnuOrRyHWubyj5h3D5GgebF0eMCVG8kh9gQkjXPYkjHlZg
	T/QIqf8sZs48QbdZIVQp+7HyAZBF/JO3tiWOhSYLtrqKNhU6FB5NhB72l5JwM+0xbZaXxJTdjpg
	QlSfQJGnV9JymyjCOM7jIF0mCfDOWPrGsT4QBOP7apPrNTEb+WFtijayw8UikMB9ViFcjNbpT3i
	c3WNrB2Hk6JrfMQIEJSONw34W8zE+iiUlXbq/yMbYgzfV24ng3m1yq+L499UQ9avTy4RMbXWKYZ
	29FXNDwpQBFRZU7z4FUbgh2db0FGWufCZbeGMAWRebSjxcVP0xGodnqh6YTvygYckBhG7lMoroC
	L00H96e1ZSkkxhmNW+TxXhmfijr6T/f2mW++BUG1oiddvqTE1+4Vc2CGO3i/KxBpTdZzfnOpfaB
	zrBsRchi4nRlzj6vnOLaTeGWRzhu6ifoAuwNM8UpCpFctpeak68q32u/z+xw==
X-Received: by 2002:a05:6102:50a0:b0:7dd:88de:19b7 with SMTP id
 ada2fe7eead31-7ddc00dfe7bmr6208369137.36.1798503728716; Mon, 28 Dec 2026
 16:22:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 19:22:08 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 15:15:55 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 15:15:50 -0500
In-Reply-To: <b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-4-mauriziocasciano7@gmail.com> <b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Mon, 28 Dec 2026 19:22:08 -0500
X-Gm-Features: Aa3M54pt9zN1o24GLW5Fay01D8RUtFHHT941whYEhKzJTTam7m-SGmGZWdCsEr8
Message-ID: <CAO7O_xhDSv1XOPZpoTbBVaGvrxv6TjAVETjcX_ZtXmB5YjTABQ@mail.gmail.com>
Subject: Re: [PATCH v7 3/3] platform/x86: lenovo: Supply Yoga Book actuator
 properties before probe
To: Hans de Goede <hansg@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
	linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
	dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

> I believe that the solution Dmitry gave to suppress the drv2604
> ACPI enumeration completely using the drivers/acpi/x86/utils.c
> mechanism for this and then just fully enumerate them as classic
> I2C clients is the best.

I'll drop the notifier and add an X91 quirk to skip ACPI enumeration
for DRV2604 only. I'll register both clients in x86-android-tablets/lenovo.c.

Both _PS0 and _PS3 are empty in the published X91L DSDT. I'll double-check
that on my tablet before testing the change.

> I actually have both an X91F and a X90F (or maybe one of them
> is the 'L' model) myself. So if your interested in helping out
> with supporting the Android model better I can help.

I'd be happy to work on the X90 too. Could you test both actuators on
yours once I have a patch ready?

Thanks,
Maurizio
