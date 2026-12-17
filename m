Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797466736;
	b=d2vbdrsf6aQqSNpbdLg2GlM6fNO/oowLAufP8lCwFxucDenXId2FxfoyACSmiA5W3q6y
	 HLOp2WbcwQN6MT+Cm0AR1BhKP6xO5ePJwv1mYaaX4fmr4ia5XRlIZAXE1xS1LwiIAYnBP
	 xOW9Ejp+AH7L9ic7qy1+QerKQ1ukV5eEiWz3CCrIXRIU0sA630fw1QaW/9nwP1fZgQaN+
	 0F8IQlSpG9BCg8k/w89AiUmj+kve++XcNqkJyl9E5flLHajoPI837BMOK1EOOvvpi3ckL
	 FjzsKlMket1Dhs3Nqn5OF7ez/NAPseInSXiIKp8OYBDJytOFFFZ/mGaQgCZfqXC/ElA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a/AOi7K5b/RdDE8WkFgS3TafHMCOGcgH7iTg+wOazrQ=;
	b=fWcUJzMUlEjEoJ0+uprFL63NGn+oTKrVQuzsJiXFQMnPr/KUHJowqf+FkxZ5z+MJrXjd
	 PFnRv6vdo7YiU/YBnyCMr1AyfcW1WFrLBa23GHOl+zPipBhHSWRGWQ0DxhqfwLDkxsR3s
	 2IJyo98yrSiOd3yx+XMjlfPUAPSUjxZE06t4uWgrQhH1AbsjGSvwejhelPVlCKVnCX2fc
	 5j+v+x/elJfAmpQnkViQiUHVC/foNCSgTAaiH4TObHiEmXndiGoO5SUnhNgxG/FMLKlCC
	 YhZRAxddbl6Nqqq9c1sX8YJWaJvTm4MO8ZhqU88p/2IBf0YiktVsHgu0LqorXLQHKMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+HpMHY+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1509A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1509A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+HpMHY+
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d59aa5d2so676236d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:18:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797466735; cv=none;
        d=google.com; s=arc-20260327;
        b=C2V8XagotdKgVhyGl4PDK7wornBr8kpEAllIA/rWiYIQDcKlSo2yV4BbmQgWpboYNQ
         sC6YLz9ufLtW1dGmanxeCGZWeWyYTSpi/hIcwjvnrdw+jAQY2rOisEXObNjscMILCoTx
         75aSPLM3Y4zR28yrHylqjpipk7g3nlEdSk2qYcP/3fsTFFEJ4pCkbkThSKWm1Rtu80nJ
         gtpu22p8cESyVz+0yDpqXl4s1Xw7vWeB8ByZ2WVJOqxt95wfFbwUcrLUGVKWIZl6FMYn
         QI/5IZWtlMeR8x9CbbYvlWhq4Dr3OG9/psR6EFkiNXICd5JwS9b2H2/PGyyGPHo7UzFY
         kWEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a/AOi7K5b/RdDE8WkFgS3TafHMCOGcgH7iTg+wOazrQ=;
        fh=O69ZXY7V9rapuJbuAi3Tc9kZB7phHSe767CIQb6p/GQ=;
        b=IiylZAw6Rfhwrr7k5O5dneNC44GW6Ugu3EAw9qWRoPwKpEaCTcnYa+wkiMEtw6mOEJ
         6GgPDAlftBjc8+u5bwD9eEvnNk3hxERJzE6AFa0jUQIWS9S74yWFh97V/e4H4KCT/wAD
         eA05ePHg8Sp+JHfYbvkv4LaTGpjW1dTicawS29/WpV0/fLN/nSaZW9gouUHyZqEbYWyB
         9teqIPFSJfroxklskg8aTnN+b+DPhPMPod7ymG/81LLSZkGdy4U8h9dZCZ046WE45m3y
         rU2KrB4t40vQRq/K8SEMZy78GYFHpG6pq80LMXFqnWzP7BewXsDczJAvWjTp4btDqYAt
         X+xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466735; x=1798071535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a/AOi7K5b/RdDE8WkFgS3TafHMCOGcgH7iTg+wOazrQ=;
        b=D+HpMHY+AyaDXxY7sTRF4eo+PwzSkIxmzwnZOWttU/qXGZ2A/eD7gxdvGZjFMF7gLX
         UtERf2asHpI4mP2YjsgIW+uv38kMqXMIV8B2rSxkATXxhQF3rjQlcZxxMsAh5qPKeS5W
         mnt309nmBfVwNsV9/N9Wa+y4Ql4XTmyX6Ie5emvT0lthKOgaQxW6zKbdAakmQ1BvjxWO
         qBS1oTY5wn4c/NVwDI1OsVumXz/HipNLcLBQiKyuJ30DIhFnJ56Jkmmguzsa6/1iGu7D
         psSdFvvdmBMbip5O20HZG3Kh2dTF4waG+3o2F7CXJW+OyvtRFfU0M9wDEhg73uPLdACB
         0Klg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466735; x=1798071535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a/AOi7K5b/RdDE8WkFgS3TafHMCOGcgH7iTg+wOazrQ=;
        b=iwejBh7WEh3oysLP7SpAGjshKDPtuiGSKS9FGw75XLy/u3YIwpOer9ND2AmVs6r63X
         x8AOCTAzH+/n7QckYqcg90OyMwuXRvAQW+7agFJQ2M6omGIqbhcVJqzhXJe43t0IK6Zj
         QBaNF8y2mSVPKuobKHhVWHTOQXJa3bCQQthyH0AGIyHD04pcGJ6ZBCCBXzK4X8kGPV02
         HLEnG+RXSYmcdiBy0PWkqHTjgb/F9YIzX7aM23lwLvu4w+WWo6RsLCxyBaAmjJX9dTIE
         7f+Jnp8FZ0CMNYD5KsHT7rznt4DkQbK5u47diKGbYHT+4qvCIK41xUD8skjAiNsZzQ/W
         OXpg==
X-Forwarded-Encrypted: i=1; AL+hErH+YlF40gHk7tpudM3yj4XM0JaQq24VYCssaVIQqVzkAM8Y0uFqYhaWooDGsrpZDpaxlFpAMQ4gziikUXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuuZIhVNy+HMonzhgDIrACYOnhmAApp00qKyvTeyqheUKmh1GJ
	iUg++B+MRSOIrKKZEV8GFQP8EuiJwYTsLWoQdgxASmEkgbW1RK5Q1iXa8NIJ8IYAdVkmKmzrcGv
	JCxQVM3m3o8CPiCQJDwvRP75TwH5JhCA=
X-Gm-Gg: AZFdTZeF6EDk8vjBgbjGXkFBoETUw5H0X5DPXOCKlYwR2LN3R8BrVBTmoxbh2DzQn7r
	5/IY3/xJ+fV79dPCsAKZSgj4Xfq9o8IiNukaCP+jtGSi64bspbAK1aMag6Z/s2OANrE28hnwIhS
	2Qm3D6g3JATDQ22KKMpUa51IWsou7YKSnFPm4fLY/MqYfxZrFVqxcM+Dxt2mlCou/YpeBiAc6CJ
	FCmN3sLild+0G00Ro7/amHiKB+DzdRA/WA0OUR6FXAS2U8Px8HcGz0AcmjU4MkMYIBuyehMcAUj
	kapXKy9U4ciGh2k2RzxZJ1OGaPjsrY+AR+fMCsLKnb+/FCOkq8hc2Q6GzFRqGV6YgCmcebHXCba
	4xDSBQJOFt1LztG0lNFjLJzV2SUrICeXn0xSpxTyDtxRF3MAl7aE9gN3PnVwlI68SeMBf2zrvd3
	l9S/gdCIKG/e/5+s+JFppu6Uc9Zv8JLrQQtzcFPCjjZ9KPR5Gll1H0uZAWSRgoHJP6DuP5sWB7s
	woxzD9jDH8KOZ1y2SeYxmE8pC3cbe9UhetWde0qlkd4Msks5m0svByH6pkUFmqUtYFG1uIvVKw=
X-Received: by 2002:a05:6214:cc9:b0:924:3f41:e317 with SMTP id
 6a1803df08f44-92453362933mr3565936d6.20.1797466734705; Wed, 16 Dec 2026
 16:18:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMAsx6e=vMib3u7oRk5596wAx3+7YzPCO4sBwnteczFVGapRqw@mail.gmail.com>
 <20261213165927.1501550-1-ic.gabrielribeiro@gmail.com>
In-Reply-To: <20261213165927.1501550-1-ic.gabrielribeiro@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Wed, 16 Dec 2026 21:18:43 -0300
X-Gm-Features: Aa3M54rZ76mlBwqfspfXcfyPHwbIoeaW04YxnwqF7RI0Ex20nLixchQxOmvIySc
Message-ID: <CAMAsx6duJ82S1MGT6zUnBs2wKx03jQane0m5ucOS_ySoJapFGA@mail.gmail.com>
Subject: Re: [PATCH v4] docs: translations: pt_BR: translate stable-kernel-rules.rst
To: ic.gabrielribeiro@gmail.com
Cc: corbet@lwn.net, lucasadramalho@gmail.com, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em dom., 13 de dez. de 2026 =C3=A0s 13:59, Gabriel Ribeiro
<ic.gabrielribeiro@gmail.com> escreveu:
>
> From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
>
> Translate the stable kernel rules documentation into Brazilian Portuguese
> and add the page to the pt_BR process index.
>
> Signed-off-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
> Co-developed-by: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
> Signed-off-by: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
> ---
> Changes in v4:
> - Rebase onto current docs-next and use the plain filename in the pt_BR
> process index.
> - Keep Lucas Adryell Ramalho as author and add Gabriel Ribeiro as
> co-developer.
> - No translation content changes.

Hi Gabriel,

Thanks for the quick respin. v4 applies cleanly on top of docs-next
(a0ead7121d71), the authorship and trailers look right, and the pt_BR
htmldocs build shows no new warnings.

Reviewed-by: Daniel Pereira <danielmaraboo@gmail.com>

Thanks,
Daniel
