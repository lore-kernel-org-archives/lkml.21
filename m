Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797829159;
	b=O7/j7RjTQ4kXzr/a4sfcjXXOD5toJHcoQhK8HekJ9mx8xn+EcCuUVZSEhRaYOXNQ0aY3
	 JWC5VaMg9jVEtk23J0UR63UMmfSrmuCuxjURjzza3B5gNf/GSTnguEgVjE4sTwUBgvHnw
	 UHnY+IBXUJTQPVFBpID+zvc5mANaUV3LH54AFt3at+h3IPsNFQFnlU500Tfcyov9GhJbc
	 BXP90lB7fTmg0Vsuxk9Okf4d1JlyojW9S+ZJY4BmHXvooJTKbKK9BxNCXBRmEPkXjoa1l
	 Mq5Vg1vhUABTJj3otj7YKywegyHCFYQjpFr4ajDbhAEGuVQLF1fxEU7vK85XUmc3YGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
	b=Ib1Hpkg1JZq5AwO0WLwvMWfkLwVhkY+NKQhMYm0Z8a2WVbIWvtY6kKzsPkPjgcyPDdb+
	 KU4bjuOKl6yE1SH+lue9sAie7gukEBlAkvgn6xQr0ubGju5dLpjldMnrQtz9BHEnNbxdz
	 qScoBTtRarRQ2Zs8cThCSVmGAPE7KYUlGDsD0/H2mNIh0SWReof2XTnbsvA1vT91lwRup
	 9qGPqogKfjLvulOkdWs+ZuPOdDWQkDEisRM2Dqq8Zgb+lptrBmJd4/d8nq1YZ/yfgocsX
	 nnimu8PhevEHWlgxubuK7DMRMklU/QgCCS3Zcv6g1fAxPac/0fHPaR6QepJQInTmPcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0pLr9lW;
	arc=fail smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CC6606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CC6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0pLr9lW
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7f44f6e3aso23512217b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:59:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829158; cv=none;
        d=google.com; s=arc-20260327;
        b=ZSMM1jR6DikrSFbTiM+Y2tzDKpJCi2Kv+gNapMOIZfRvwfWBhPQBmIKhGTMxKzPPL3
         R0pdvn2sPgIVlhwtMSgZO2vv38rLonQHeoaaHGBM4qpDrI0pkOairIe9EgyUErmVPZkz
         FOzQpDLV2cgymu0X2Fd5vgi1mKDI15AmliwIDBdGXmRMqTxqu/O7Hqyu/kuhlDHLIix9
         zqwUILHlyXOZkOZUYguuc23a1H9nxvtSH5noI9/Fo1p8ILqI/uSQhJsUt2K2xiNp21Xw
         3Lm7mUqLaY3NiSoELkxAhc5anK5y1pVJtKuFafQDtT9UVm/E8wMGYw3U+Faem9QgO353
         PqZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        fh=pSFfWP0or4tmY2bSXoQfd/N9aykFXoMH6LW64dDvqss=;
        b=o6hA3YorEICKgKfVAXXXl/qj7AeVI5O3+cg4K6gTJ/nFa7Xk5qZnTxsFxSsRCJbDrO
         rW6KAR8ApynIk8v6/6zeMfFT9VXMSPdcDYxGG4/D6LLlpqefskugKK+nD4lvME1NQPdP
         wKDvk0yxSE+08WL4g1BtiByjGJKQ3ob7gumOe9KyUZee3QBNc8SYtMFtfk6l5HXz9vSO
         q4RZ6hkewdzCOC4+T/MR///mFWS7sT9ZKj8gLdfE/fEnNx+9BvVjPBOvqC5pUnh+i6DU
         fh92WIIe+vKOfwv8sHVG2Fxna3mrNTNTj/VgIX6BrW2KA7+DQfuAzkeFqWWpDSA8rzX8
         46Cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829158; x=1798433958; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        b=F0pLr9lWJWOzqcHCpBySpa2xezoaQ85Pwts+I+PJ8C2teZ0r58VlWRXEzX6lqf64r4
         e1u1ZtXYUpZBaxRadCePLKSrp127dTYDK8kO9UnTdyzetggySXWuHyjkhHf2j1MwgLBv
         XXlXAQTzyMymvnV2nk2iOGqxOebP6ctwxKndvkzYSsxrFNFNDQoNebjplS1KE2xa9BID
         9QqcJC+trrHvXzLgf4BWUWyw/5Trr3gXfMDRdehoS8KfWsuz6Vzgu8XAMu9svWIwGmbb
         3ndvuLdSyyweZ/5Dl90N+wxXxWUFr4wuGktcdPVH1aNnI/OuzJDpOOXLth71g/mYVZGl
         SYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829158; x=1798433958;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        b=Po+/poUTcbFfw1EX/8UXbo/VT0tgWgCEtYafuTZchbmf4ceG2/6SJs8GgeKMviYQ+V
         PP18uf78DoovVwebzaCDFPUlQqDAEqOePkVv98UqZfqh07xWgv33Yo4Rp30Ix4BicfYJ
         8tHNt9MJYxm/B5DvNvnN6Qfzw0WkuAqTyBJS0dZwbNFYy80PKry3GXSUUMOn6QrYQRw6
         j3AYdlusnIbspFAQiKSg7kZEt1tJjOgfW175zLT1IjDEfTJM8d2wneocpQmzcpzW8IZf
         z9tp7rZ+s6u7sYHshiJ944FxcCCHvYfTQB4atDF+zgF3Xcz80EF6ARJ+3uyzW1iFrZff
         92Yw==
X-Forwarded-Encrypted: i=1; AL+hErFgwo8IwVvpOuFoEUiQy6IlGp4W4g1zpaGaBpmUBVL29jWyOL8E4i+xuyPmiuHuUV8Dy2u9d8+HcCmjFJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZOUEDGttbv304Ekwsgd3w4Jnh/A+rehKA1LOaZEnZI0In9ZuR
	5KSpxuDKlFB9/ZPKTsqawI+PpmlixYpJFcVC5zUSVk2IBVLx6Qqt+n83znqmTi2ihyb414vdxsM
	ELaHxQQe/SK8NnAfxhp/5T4hWi/9Cea4=
X-Gm-Gg: AZFdTZfmzY3GYMMtc6PbSst8unqP4WV+wuZxuAwwVQ/zN5OeOVVoX6xwe1jgqLGv3Df
	b7cM8t8fUwXRWt8oGVuN64zFwlyufpnucZSn4LwtEn/HrPu6y7FgNUSsc8sy6MvgC5mURn5AtHf
	ILCnE+ww02yvLMW3+MiZvdHGE9jK8RAVzOtmt1o5UxLYN54JhUHBnCKG5Z6xCGiJ9Drm5aKFhox
	UANBvkSvX5yEmzcfrxJ3Dcl4t8c2QO5B5AdhFNL+jumKCSFHyc6aEfbvdlof4NL7vFonXy26kNY
	EvTZSSb/y+RF+wXE0Ov2NhTelxwNHbwyKdnOJT3RXWhEOG/+Dq1RZlQreo4zmKyPjP/zS6kL9qF
	W4yj62xAqxk6XlrXGyrojc6Yx8/nizBBnrZ8nMhKP+KA+zSmK+kID1TYAkj8G
X-Received: by 2002:a05:690c:60c6:b0:8b3:5969:f27a with SMTP id
 00721157ae682-8b8e4aef41emr17064707b3.6.1797829158140; Sun, 20 Dec 2026
 20:59:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com> <20261220004301.57285-1-brucer42@gmail.com>
In-Reply-To: <20261220004301.57285-1-brucer42@gmail.com>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 21 Dec 2026 11:59:07 +0700
X-Gm-Features: Aa3M54pat1V8ozx91cfTAUxA-qNnprmhBXU9oBrfAJnvV4yA-ElFQw0MOnKaZtc
Message-ID: <CAO26r3S=P9BD2B_-EaiYmWT5gio+7RNw30zV9s2EngAgUNhHkQ@mail.gmail.com>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
To: Bruce Robertson <brucer42@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 20 Dec 2026 at 07:43, Bruce Robertson <brucer42@gmail.com> wrote:
> So the write side works for a second driver.
>
> The driver also needs the new Sync impl for I2cClient<Bound>: it
> keeps a &I2cClient<Bound> in its driver data for the property
> callbacks, and with that impl removed the build fails with E0277,
> since Data must be Send.

...

> For patches 1/4 and 2/4:
>
> Tested-by: Bruce Robertson <brucer42@gmail.com>

Thanks Bruce for testing this with the SMB347 driver, confirming
the write path and the `Sync` impl for `I2cClient<Bound>`. I'll
include your Tested-by tag on Patches 1 and 2 in v9.

Thanks,
Coirul
