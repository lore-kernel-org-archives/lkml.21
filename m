Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372046;
	b=XqYeVEldFx2IQdKIJHLYio58Hnznvm101Vw3ziadSWAncFzYUTfTZPMJL1866HSE26q1
	 +5i3Me+XTwupoK0cs537/xUvW69/Aw81kkw6B2PsT874XbQ7oexsKHRBklgrdv5sNu6tg
	 5mUZKBj8ar1NUsSoyweCZj0zupzT8ldfVaWwf94NlwdBRWIeVx1aHR+HCgEurRk4dFDgs
	 kkuTj8lmFFcoXgT7BV3fn2/kY9w61MjJ0PSfzxd5RYo0xV1SwkW1RsYjy/ggwsLpTkZvC
	 vC1ON0KYGh+RJuKMQvvGGDj9jDKwZQlx44mSFM+L12RYTb0HDRfYQ7+tbC1a53tsf5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8ln5radJRQ5/Nv+TVPJ8n3aZURUOZI9iBdZkGPDD+6Y=;
	b=sCXQevf6i1RgXN3i6fQdliq8kUQYhaGy6LrnDgFFCE5Y05DH0GJyipJzCyShHGnENWuC
	 pQjpZ2cFuHlRrLFM/CQEDLFptHed4UXcwHzjM+98Jl7ENjatM22KaTIGcnx9f6VksXeWu
	 pnr4oh+UR696qjV/col+nPVslFVgki/RTXD9DSwb2qUwk5s56PU8g5FnpduApXXCpVHRy
	 hLdzCm4vq2CBNIXpu4XFxVMNKBqsJ/+fAepWp1yWmKEszP0KBUAQt2iK1eleyajCrV/pj
	 lU4EZd7b6v/mNE1ILkqsZh2Rs9rVYhV+UhMDzUVPfcQfFFv7pKUxl/n/qll6D6lEmxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B38Htqj8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9D0606A681
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9D0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B38Htqj8
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5255770bf8so151588466b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796372044; cv=none;
        d=google.com; s=arc-20260327;
        b=OOfM1Z4fnmSzCmR3UO66+1DpT5TsTKIEG4IMo+FbDTlI8w3xXgsVDOLYY+txq022SV
         Tx3SjddEU7pvTZvFEjWlzuYlzlfWTWWK/kgvll5gP+hnu86Lf/5hyEuegTTSzgSjFfif
         uR/C62JiHpjXysZGnN82i2ZSy1ZoMi8gqWZHk4cBYiEWlNXIcfegSZYOzq97TyDOypRu
         Xj2KHjRbAtRdSG05MEB4+OBS+AoPO6vO9AyE6dpwi5Ink8ohFk8B2M/m9UZOxhArwP4d
         xpo1ao92XQbKPDJb7XuVpaSUTKUqSCEuNalVWTlBbcfZjBxdrafktNP61N0KL/SAiAhG
         lbJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8ln5radJRQ5/Nv+TVPJ8n3aZURUOZI9iBdZkGPDD+6Y=;
        fh=NVrhjZhyOOjNJ+pdQjR0eTcN4YPo0mt+OlKoWuGN6Sk=;
        b=XOcT+5B90J7ZLG/y2wPnjlf0PLzpAxKCNLCQAa9I/OKsDKS4+IEpDeJsTk21skVgWt
         QxPi0vSWQG9doBIAxBm6y5ZTLz7KLrOUISuUGyTB2kInfCmQrCPE1ySlZ8q9jq5GakQm
         02iny7ytpwOCRpEk/BwWenSYqb1JZX3G9QQgWXSMtvEBu2fQudPFGhXl0QnOUkr09A0o
         k/kCtEg6IWXse11LYFlZNryM0vsqA1A+eUr9Q/hJwN3DIxDDBNMxITRc3D2j3DPD7/9A
         ORQYOlo1h31hUXR33MJQuToABshgYVF5gqJG03TyzdCftVIms6ARsxCszUq/prd7NA0F
         jR+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372044; x=1796976844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ln5radJRQ5/Nv+TVPJ8n3aZURUOZI9iBdZkGPDD+6Y=;
        b=B38Htqj8JnccMc01oNV52c8Zq9NqdZusDRjYj7X94zUlONuNWHwlaIgu44O+4T7Ib0
         0J1o9jqFmEn7cJEt196Jfo+p0eWUKaZjMiP0YOxGbUW5szmYgru237V3/LKJrywXxtLd
         7wh3SmU625P7cjpBx87yYKkHCnhph4alsCrwpshcHgZ1AmY7JoVbO4fjZyZwUnv1jI19
         O3F6NaNPCyRrVRTCkxrB3b1jkn/Q3wIcUF9RvCXEDybdkObAiZz9EuT/t4Wdi1VzFwUs
         /K2ts67J2ObqbBrBWsaAjAgysBFZFDymhDme35pOC563Elb52aJX0Idx4Z+vd9R1KQKj
         sdKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372044; x=1796976844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ln5radJRQ5/Nv+TVPJ8n3aZURUOZI9iBdZkGPDD+6Y=;
        b=iaC6Yo8ziWHUWd6tqh4/3iwroo9QRMWHwiH8LcI1dyKROb5u+iv+m0NShdmLUGUN/3
         Zn//tuRCXmf0DkKYwGb43LZ7JddRtUIPL5r3IXBCg+7Ohz1B3F/aBD8LfJMtvUKiOFq5
         KM6Nbh+9tIuYLxpMZus9isnB4uPDiO++fJkFvVQdT629Ujwg46NdEJZCdJjRt08lxJ7H
         lQh8lYiAy9RFIgeXgvHqmu6iNWJqCRPovqQY9mzjTzbWzI8MesAy0K6oCIp+4dTgCxcs
         HFQ2pn4ie5Kivni6nISD7OdZGqIfOCRbYxYqXZAc+NYJBZGVb7z8i7Y1Sfh7a8R63o/f
         4V9A==
X-Forwarded-Encrypted: i=1; AL+hErGAqkjYOQHLgMDU+/KsOuTlPTA7e8NrOl5XuF9xUUxHAi5YiUxMoqT/PT5MNY1o4PdyWvkDklGdqU6qeE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+t6mxuiBMirHSOkOyVxiH5Eb6J9Q+qBIvZ48dmcxvCcFAuRYBo
	MVktjWUth06B3OB4APblNUmJ/FGTG7D2m/CNjZAzkzwgO52OtJ3mcbaGX2DRfEiabyzgQz4wwd/
	rY2lxz/H9i/ih4874i5EA7x/Cux9tito=
X-Gm-Gg: AZFdTZdIX9DHqkAFNoDSOAHiInEV3R+D7CkOkbpQoaLLhwYcOUVyxJNG7m77vHaAp9d
	pTo+HrW50xv4NE7B/WH9zD0+lmjtAUAT+TWqkGJeMeGiQzIgSOZYojtkWmXplFvHPMj7liYsGf0
	NCT5siSq7v+efRSJDQ8ahOA+nSkof1PJga0EydyobCr6DkF9XZiShSPCl1R6J8B5Ae22FO50BqU
	k7k0E3JEEAAlJobBS8Oi+9qXvtYkLNJS36xL76pWJF0en987eUxRwH9o5zyW4XuXEVy0lg+Xkaf
	ZuD9stckSVC7ykwtq/yFTxSmISKOyurbfMBlKZ+VXT39DMWbrbCMIkLgEAf5J7i8ZqKk7PDU6R5
	KGeDv9mQEJv74Jj9Ct10X8xyEAzeHFe74nrpYkW3VfjFom1B0w8t64uAQk4A=
X-Received: by 2002:a17:907:2d1f:b0:c51:e6f3:27f1 with SMTP id
 a640c23a62f3a-c52625148cemr80118466b.24.1796372044135; Fri, 04 Dec 2026
 00:14:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203144653.27577-1-andrii2014hatsuk@gmail.com> <2026120433-ferris-scavenger-fc4d@gregkh>
In-Reply-To: <2026120433-ferris-scavenger-fc4d@gregkh>
From: =?UTF-8?B?0JDQvdC00YDRltC5INCT0LDRhtGD0Lo=?= <andrii2014hatsuk@gmail.com>
Date: Fri, 4 Dec 2026 10:13:52 +0200
X-Gm-Features: Aa3M54pkMjrMrA7Sm4zVVmgZLnYCCBh0alWRg6DLnKUVvODkpE-WWJxO5fSY34Q
Message-ID: <CAAYrM+qL1oH7h3y65Xu-bqhBNCW0MFaJ859rzNeMT1TdXsphXg@mail.gmail.com>
Subject: Re: [PATCH] staging: greybus: uart: convert tty_minors IDR to XArray
To: Greg KH <gregkh@linuxfoundation.org>
Cc: johan@kernel.org, elder@kernel.org, dtwlin@gmail.com, 
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Got it, thank you for the explanation. I saw this in scripts/checkpatch.pl,
which currently emits:
"WARNING: Deprecated use of 'DEFINE_IDR', prefer 'DEFINE_XARRAY' instead"

I will check the archives to understand the context better.

Best regards,
Andrii

=D0=BF=D1=82, 4 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 05:54, Greg=
 KH <gregkh@linuxfoundation.org>:
>
> On Thu, Dec 03, 2026 at 04:46:53PM +0200, Andrii Hatsuk wrote:
> > IDR is deprecated in favor of XArray.
>
> Not really.  Please look in the archives for why this type of patch
> keeps getting rejected.
>
> And where are you being told that this type of conversion is necessary
> or wanted?  That needs to be changed.
>
> thanks,
>
> greg k-h
