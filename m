Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578292;
	b=XW+WfHp/sAUxHmNKOpcs7ucBJ8mFYUPMsnu/ImasZIDql+gg1eJBu1naLq7ngmM5v9ng
	 3A3WpRqsjRjysSomeuibgm12O7uwx4LJ7Iz88uLZ7FdWo94wzP7WvUVmEIor3B3QP63WI
	 PqW1YltNDqRD9MFOdZ2ERTlyfEhd5+K6nFnU+9OWOE7FhBYYksdZj4o7Yq3qSswSgxhWm
	 cZdyHjhiHLBJ2bEZgvnQ5pDe+0HsXD2KRQbszcZmL4hq1mIoG4rRxn3hznGuIY/yIbGqr
	 0eRzAv7B/3R9Q3XnNToaX32XtsZz8mVaZUayfM3TF//TziKgvHKU/ddk5Ds/1tBfxHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
	b=yKIi3zQGNzJk+k59m6xPlphGJl1tai/LoiYLY+LTd4zj5VB4V9ut2NY+Gvshl52jlSdT
	 sFDjY7TUGsEz8VOVqFr+9AKi5z1kQNPitP8hgnzIWW3iOu7UN4dm3eP5bRvRATu7HjbM3
	 4/7irZTLBHcFf+KfsAq5NN9C3ZCL/J43sHKBvOaBFR9xwIQZC9X5ktYUEGWRHQCdhzNNW
	 ef9Bl3qjvMGt8JrhE5jrFe5/5H3J64NpGdAkpvrn7wLdk/Wy0G/5EH42x/gnnaXVMogkU
	 TiXzHqXOXfc1YiaZJWNXJ0Fh15Rqg19d5jO3RDmrE8O7gFgSsoemhR+86+5xIk+zv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pVpn+zxk;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34A9606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B34A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pVpn+zxk
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so15768295e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797578290; x=1798183090; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=pVpn+zxkfpM2Xtc1y4DHdXZ1S/vr32Yik553AubcQc9HGWDQ8y4HS934WrazewrJ+e
         Brw1QDXkeapQfCoPOlNvIrYeRWcuPgiUIIfW92QPiaQBP2dhrUnHbuwxGJ9NV90Vjd8j
         4AtLyWTQSTXYAKJoqqJQTZTm2Wga2GOmI08n/XmQURtYXJRpARrf5HiP7m6nJ3A7g9fH
         JC1yxhB835geyR777LL32mj4HMwxWpLyVnHU9xS25oRiMRQAo2SgySUIQn+qrNjlcFLw
         8kK+fc2YH2sdtgsw7MjBMCXZuYXnvuRlmRsplpHLX4shVtzdTu1/L03UkWhsOIE7gadL
         TCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578290; x=1798183090;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=L0axpIQ+w3vzpWbKjbwwLXLXDMIL+A9m+05Mi1JnDnXUUc0ooAWXsSBc5CfZsgdaMa
         sDiBpR8KNFQrJNNHC3sta/tRVwU532Y//quCRibp5h6TVLyngdSepEFAPnnSPk/X6ioo
         lE+OJO5UAh97TpRUOXrhGJ6ZgNVCv8L1Lc7lsGbtBgDifW6kwFNGtuAbLwDU/Xq0898n
         vKrjm5YsHoXPe3yd6uCTVxtqOqysOK8QApfEyld9guElquNYMu37Sjbc4f++FCf8KmH3
         IeKiI4v92EcZ/b1ZGmFGjAsNH1jVTG+G3IF17SoQItJ4OWGN/rwF0rc/mBaW9Y3QosWg
         z0Kw==
X-Forwarded-Encrypted: i=1; AL+hErFatyOLc5oidTXutFlTaPzaexDaZ8CUqtu16DHKgqmMgZ23GqzAZmiUcpFcLzX/P1zPxRCq1e149LCB4Xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt8TbkTNIkmAH212ycwyMHWb5bb2FhqSlUf4KLt7KYMgp5H02i
	0xhKGDWkCN7boTVwrTDa6niFttW6KIhVOb2cu7YTCdCSRa/s7VF7UnuqffOUIugWHPE=
X-Gm-Gg: AZFdTZdix0LsRisAJpri6ZI8UYz9gMkfjtgEP7pEIZTfNCfYVHJGpmxKIotXRpK2Rgm
	0WBB30jFTuNQhvBlGIuPjcSSC4xTXqDPYZN1EkrI5ACrKRk86TMxBguVtZjvX7xLE4UbbPIAGdu
	cJ+7IZdh5y9VV1/OYj29J5BGiaZGjdVWQnwSw0HKHp6CGcN2n2DAtQPPsMDVwfmoobjqohHMBgN
	y31ksDdGNPR/5wgzRIsNj6bhpBb512LU4zrppcX8+fAncfydwNCVZttmk7W+I/W18kXM/RdMGcS
	1ruTTMYE9tfOb1XyMw5/wdERvcTp60Bn2O1KijlCCt8smChHkZ2iUIYWvWanfcUa3zV9oOigXOc
	ywEUnNC80H9YvYL+M4vAToF0sOYthM+GeaeCtFHHOYfRIcX/8ap68U4F3+loWpuGH+e7yOcfNYi
	YPBDPzH+q7fMj/FRxfP+yJqWdHS7bUjikPXhj8NwU7nbSoFOQaY706ymcI21W0SM2bN4D9xGcEj
	pSO0JVQXuy8HjwDJM0Ds0c+v+6G8EON7XoYi9SQ+NMxojYTEihULVYfb1+mKiq90S4w8NzKdWXG
	4iCtcg6HNcblP4xn7RnfdODxc/U0hOMxpSYinuzTtMXUzOEOVdOCTCHFxjfnrk7IGuzDN8fNbqp
	h
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr58858425e9.25.1797578290109;
        Thu, 17 Dec 2026 23:18:10 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm16518380f8f.42.2026.12.17.23.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:18:09 -0800 (PST)
Message-ID: <658e25bfa6561bf7c7eac1dcf87faed14da9784b.camel@linaro.org>
Subject: Re: [PATCH 07/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Fri, 18 Dec 2026 07:18:50 +0000
In-Reply-To: <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
	 <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andy,

On Wed, 2026-12-16 at 01:43 +0200, Andy Shevchenko wrote:
> Nice, but please, split this most likely AI generated code to a few phase=
s.
> Start with bare minimum to support one type of the device (I see there ar=
e at
> least two supported) and add feature-by-feature in a form of a patch seri=
es.
>=20
> 1700 lines is hard to review from scratch.
>=20
> Also make a commit message readable, and not a Dostoevsky novel.

I thought it'd be nice to have all the info. Anyway, I think the new versio=
n
is easier to digest.

> While deleting the code for this email to be shorter I briefly looked at =
it and
> it is not so bad, but due to length it's hard to review.

Thank you for having had a brief look nevertheless. Version 2 is adding
this driver more incrementally.

Cheers,
Andre'
