Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611800;
	b=XYRwJ20ZA4Ltu6+nVcQDkxo3vt5hgLPcBQjnGTpt9KOhxEuW07xHia29B3x9jDXg8oVP
	 /TJ75M+YSdrYg+R2B64zx6ifZUf5Y0942w3wdZe3BIWavW+By7IKc5iG6jtGQ6O69F1qI
	 lYPcS8RLu+t/JhU3Nz8uRn6IRr4zE4oo63vK5/eIsvnKO1Gb/Ua9jXHctXMUNBppjVphv
	 78XErkDNhQDA/xJRpgi58OdltscI3XBClrhyiJgsVaz9W46f2ju7zDiL9xc473Ylt1Hfo
	 15PN9oOFDfLbDhc+VWEcKQWSegXmdOwXL5dpQB8awrLsB4vghlRXHDtlV3UJ58pIXZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
	b=Gp4xL+VHPclfdKN3o9aAR56vAZFYx8SHH6HnttWNabv40dIyormB7bpYaTUlGzcpyXU5
	 so0UVAFkKduqrgJpLSNTKRq2McmS9T0TmF8QztoGpZnV7SrPZF711kin9Bi0DAemf4rwU
	 E60qw8VovL3JyrN0suxkjgWYgo5Eq5ervotSG1Ly1YuWHxxa3bGIS6Q67D9P5STSwGGtd
	 h+aFFzGy2TZjNoik9/BSLg8+6Wq7T4SUKJ0CNFYzRDaDzEaIHbmFErJfAMlZ9Ag4TKFNF
	 WGCP/s1in7zlh1XYCSQzrEPuHd9UOV2hMphRJ5AHSt3V5tGGYXYVrKRn9swsbfZ/Ruw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mXFEuP7I;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CB8606A681
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29CB8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mXFEuP7I
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2440747a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797611793; x=1798216593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
        b=mXFEuP7IDEIr7Q6zE8k6MDEEnNDcQzopVEtxWU+mwAZ/PU56vAgMc0Qj8eMiYC+J2o
         wcquTYO1mE/DnZYkjBcteShEUzQeWLotnhIoOn+vtLY+7FNDSvQF5gYYu5ss+Zs1cmCr
         G6u5OwqBbbYFePKygnRic5HaX0qfDzKWlZXRg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611793; x=1798216593;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
        b=FXr68LR9l+mcob19yuW4rA+4Az28VgeFcDYGFG31upVpMoBxXUXBtv4EpNvjIpnVNZ
         4XE2ESFjh8XtA+yyg9hj2QK5fsMV0JRKecXpbN4IbkPxqdrp0wViD12089rfh7cY7PbI
         Sx5WPwa/mGmt3BL8EZ/luL++3T71ie3k3ba4yYJY0IFyCynsAJBa7qdjTZD1NV7Xsjua
         +zd+e2rvvzTWcy5ORl5ltWiHyPWfCoGngIogghXrnMc70uVssUJOGisJjsoJdwPge44c
         VQ+0qXK3lfhbZLKX5DlDJYDUXLk4VPKfn4zrIdnrOTJm09EIEP68D7f7NrMh6W0pTA7n
         ZwFw==
X-Forwarded-Encrypted: i=1; AL+hErEJxxvb1e8AowaJ9ODTAOsQ7maocWnF/Ta1HcZscRxrU5nhME3Cn6JQ5E3C5j8XE8w2tMyokZTf+oQjG/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB6riFOoqRastjlsgdoBo662Tw/kT13cs2Ieq5jeopuRIw1zIV
	11mfMS9Eh12z4zqsoOTgXUwgQa2cGIragHIv2rcG9jaJCEn3Tdtthj9eBqHLqcHGP9Y1uqtbx1A
	Xd5sjT5zn
X-Gm-Gg: AZFdTZclis40kqOi8WaTiSkljF7aC3JB/D4Myfc8L6BgGWPprQC5Hqs/0EzMWjgA2ns
	XHgx7ArEgyP7wDxIIMoLEgADbDxj52jUi7pDGBcBk5kZjbrFO4bNd1c4hd4lJd2ml9XzsqKYap5
	f89JhK2/tjYzhg+3/xUANkivb8yA3SMsZYTqCi9GgmSfrHw91i72VIH/kby744Tdj46hBbYZodZ
	egnwY2sBU5lt0LHvROiN/sQVUvw5nhaI0NsDSgLpLA0Dpzc65N/VqkX3bmtzFgkB+njIOOoOy12
	/x/UUw6Geip01AOhJYNR0DvgIf95KVQn+tQAOtkF7tsTDENO0gFfYRrCWa2d06MbXcPhFQ5/RCP
	AM3tER7Ay52Ykx45EtGFu9eAyKA1Haohxq8oEdHCVfbJP2QMuGr4AEQHyGhQ+8G91Y/A5LZ4UPl
	PWhg6hdhKnTgn6nrNNxEASeE1QswDuFLSf8343HAlytrA9wb5nNbhOwxqvV7yXT6trn4CKxINap
	PpAae84tPdNPpGp9hHBcQpmR50afJSN/l2K4ETh7B65fW1/pd3WKU+mDx/PH7fBLYjzDce3LQDr
	TJR0DsahdZWHmFmHB2j+IRTKMaGXp7kt/iEUTmYyx1x/NV3g51iWx9R82gmWDOSiLWRjZhXbEWD
	5VMTvAOl/U637CzINqlJrzQvRymwMX6MF+Uk=
X-Received: by 2002:a05:6402:d0e:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6ccac9c313amr1787708a12.2.1797611793532;
        Fri, 18 Dec 2026 08:36:33 -0800 (PST)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com. [209.85.128.46])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm4051543a12.33.2026.12.18.08.36.31
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:36:32 -0800 (PST)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso18450475e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:36:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHD6K6aHrHm+qBnm5ZPXVS0QndbbhPFz+wenMz+bwIiuSoXKjtfStZHmRARFoNFCXJSIBDvhqgLIKyEm1A=@vger.kernel.org
X-Received: by 2002:a05:600c:e554:b0:4bd:8835:d13e with SMTP id
 5b1f17b1804b1-4bda5f4d3acmr41274435e9.15.1797611790688; Fri, 18 Dec 2026
 08:36:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
In-Reply-To: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Fri, 18 Dec 2026 08:36:18 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WOOWRmgxSyGGJ_BdOm85j2Bxw_+n6Ysg3GqUeiMzv3fA@mail.gmail.com>
X-Gm-Features: Aa3M54rDidljyQ5allNVfW8OEJ2_otKfaEAGtFIq2xc0b9ujq8jrUS8Yc94nQjw
Message-ID: <CAD=FV=WOOWRmgxSyGGJ_BdOm85j2Bxw_+n6Ysg3GqUeiMzv3fA@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Brian Norris <briannorris@chromium.org>, 
	Juan Yescas <jyescas@google.com>, kernel-team@android.com, google-soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 7:46=E2=80=AFAM Andr=C3=A9 Draszik <andre.draszik@l=
inaro.org> wrote:
>
> A dedicated mailing list for Google Tensor SoC development is now
> available at google-soc@lists.linux.dev, archived at
> https://lore.kernel.org/google-soc.
>
> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> alongside the existing lists.
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>
