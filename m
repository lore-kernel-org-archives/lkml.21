Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241240;
	b=aMfYXm3XGm+1I/OfOIUV7cMCOfSPileCTdiUeeh09HOQyABJUvrbiVaQZEW7ZmT+j0Mn
	 XrqaRVjMrq9bbrV7xuIzbhmpZI+Nt2ehNkCmX2LbcWftPHXwtzG3hg3/nz9MFer1XtTqr
	 q0HoPq3t0+TJtjxtj5ZfQQQ9Y8YaUN+mjSIFdQhoxz7RWZ03zg7+RrqJDcg6Gx9aaDaU6
	 bs4+QY1kiC9Hv7hBHvflLJknURB7iMfQLx0YwpIZCOfc3nbaEORsoAtC/DZcH5tGuvElO
	 PCk6FgsQSo441wJBlpfmsCNsBoGmkjyP4vmggCaNY5py+k2OGV85AKV/EuUjfBRNMjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
	b=xKD8fX66x0nIahSrtT001E/uGfypfToiVDi7Og2YdzhNHtwFumd/jg/8LnM1GZcjeOjD
	 5ZwFx0NOIDFIlWyIPpxgD8QdJ5YSCjOrkU3sGuflC0npBe4FXPwoL+TDvQID/6uBeyclX
	 751XgQqfjkQpBxOdQYZ6GJyxATjtUYBA5j2jl1+3T/dOzDfpCGNfaEPQsgmGdLdfcHhzh
	 38uEOAH5D3arH1T6M+khnqG9mPutB06CuzW5N24L/ESKtEd6k2FaDBOybU3cuhgqZPWZi
	 QiL7SJJMDUoubps/wsX9tmGFj8U0V80WGvlM4JTfpSue4fQTp136Ac54ZjQul8NzIcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iIGf2o/g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521E0606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIGf2o/g
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b0d126f631so26330517b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:40:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797241239; cv=none;
        d=google.com; s=arc-20260327;
        b=Mf0erywdbEnL3YXjP2xEmgW7THrFw7KgfGXOXYDYpM0nyIDjK/ndkJdTVJGgtr4k+x
         VaujUpbvVCPrkwtzzcQX8BmL3ruIXAE+2Y5gKlle+b7rNjWwdDwh6EEA1JxeZ00YY4hz
         LHiiruixdcB/tdQhlKfubclJ7TDgqGo7yRWadbxdc4HfGOBnQtu48qDBKt1X+w4EPSaz
         FwXfHeFH8yGiK0BqwMxfrlznxFxn7A2XZS4QwbncoDub7dB6I/QNaMVWIBFbejWi3WFl
         7+Ttv5CpENng/gaENjZs9QZCqeBR/kNUd9Kgl3LarMEp406CkGPVs4zarUO0gk2IQsk6
         tQiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        fh=bHjFV7MKWc6hWa0rnwoNGe07OVQVHHsuRVuBNq/vZzw=;
        b=jewcWV6HfaDwY1nkGpLrJHXQipSKBTuTNMXH1XBvLeKoWnU2X3gLqqlaKnlT9pK9Qu
         zdaS0oxRzSv+UkaAKFPJPDMtIaanX9qMYa831aL+vO7f2Wp7zxxJnBYZNZBeOM/v1ClC
         F3r9qAGGmBdVNp+iygSX5tKYLZVvl2eOkhhTduesoHlOcJinpN2MICNpXCBHq0txZSOn
         mCDf6BCxQgEo9M6je2GRslbKQ3z/3m++f79CpCY88Nz0hcXOl+G3g25tKiq7C9L5K2cb
         J7IsWm5FIXhO3+tYdj7kEyq3xzJyZ1HMURPaAuIvuPtJuAb0PbDClcJNUpta+OpVcVCM
         q7dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241239; x=1797846039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        b=iIGf2o/gFajDr1EkoVogtshiVvV3QhmpTxrtueAw9+MhmPbbQ10HdU512ffRrZNc3t
         T13vuoTSyiieauBNkvcO31aPU5Arq7Li6auvJKpYvelJncwJ8DSxcXAYWyhvhd9xFY4n
         F2hqTk2a/vYAS5Bp1nAZoiZPfnb4lG3XUjLWP4XbtFYm89Z8ezq2fTApDom8LwK9Lat0
         RCcw0Uy9/uG8XNBSuqQnKwpltJih4IuGYleuErWKIpdFuRBR3raTdflOllvKHW2dM40B
         BNGUBP5mr8/Z7/68s9B8xHijEHBH7VYbQeMqRPXk8lG4pyNqbNtvThNK9Wq/STz9Xrcp
         jI/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241239; x=1797846039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        b=oQlLH+vk5kFLlY8ZWjKrm50M33SybmCUOJX9Vk0GJHxsVemzindaB8GZSAFhGbFjFW
         3di2LyXzi2ZjzTo8eWJTvtFTykqYWPWsn1+dLkozIOl/w1X7nV0l6r3Pt4UusqIkQnDU
         K9CzYeciaGiMQlDZXU4kRlIskZE9Doj+w7w5arCHVM6rEI4PblbH8px+9PIJEmmz4L9O
         Y+hjtIpcaxRJVKEhheJxX2ytqkxFZETeYObSjhtzbgcM3NQ2LhDl/HxniN3bWbSRKZo6
         GbE5fj5kiO3tDNp54tnirVj54PjfRK/DBKTbJl9FONes1BPzgqrr5AYnUtBOsuijdBOS
         KJNA==
X-Forwarded-Encrypted: i=1; AL+hErEtJz8E54KkYBd+4ulPnvKrRqS4Il8OnAyGjBmvUWKI2kZOmgeBzshKD2MHBpVW8iHd1NGt7z8fWaeU89s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRUDljCZ8eDmZGcPTKpA8G0t7s3Ms3XdvY1tDu3FPrHY0Faa5V
	L6x+YaEjbGJcte7GxR61V2zZ2xauiLHGM3fl8HYpLs8EL+8n8tcVa4QCYI8Ed0Ld2RO2iUQs8Hs
	cbOvPEFgzQaBNBEH6w4ewThc6leJ6BtA=
X-Gm-Gg: AZFdTZcD0EZszbO6ne69Tz69pB5qboMnNMFWCyk4AHwMBs/LBc+wbuG809NEOVUju9r
	eQAQ2ZmIG9dvpkwC1iivpJa4euDP0zVx+Gi3bCScO7wHJdSxnXThzdBTP3MkYvG3/sZjjTo2uqi
	BX6niK0oJebyxTHE3QLAJh7C49fmKBzNtfRs6meibAHnK5ljiFUb/qupMYj1TFhNUd+8qxWtTFd
	aGqxF6uGlkbhi1MJc1ox2T/KgDo2uA20Lr5X5SvjdCucpaeGzPNGChpa5BQokaxIJe2mh7tjBfX
	DRWn1QKRwtUHTF+XlJH/t9Pixe59KOeiJplc2cnBcTbGwwGOrTEUpLfc9xpSICmdtxW0tKK9kd9
	iVcSOzEUeljyeTryav4maxoOLPuNMM2vb/+X4YGBIGqRGpnB7GnjzfEZ2AYU+7rJD1km0lA==
X-Received: by 2002:a05:690e:1699:b0:680:3741:9723 with SMTP id
 956f58d0204a3-68067cc1d69mr2418142d50.3.1797241239129; Mon, 14 Dec 2026
 01:40:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <179685379814.65207.2456386783788588697.b4-review@b4>
 <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com> <20261212182723.10b9f120@kemnade.info>
In-Reply-To: <20261212182723.10b9f120@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Mon, 14 Dec 2026 10:40:27 +0100
X-Gm-Features: Aa3M54q1lEQ7O0IYCnLCfNnbn-JRu9n-2XKPdXQW4tSP9_x2cb4K0FIxs71LWyg
Message-ID: <CALcvxfGBD_fB49EPPpn7M2yMyCBubHCV0fARYP9LAeD6Do4=Kw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 6:27=E2=80=AFPM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
> There are differences here, while FP9931 and SY7636a do not have
> calibrated values in nvmem. TPS65185 has.

Thanks, good point. I'll use the TPS65185 as the reference then.
