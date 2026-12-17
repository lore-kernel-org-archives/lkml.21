Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548584;
	b=XGIhU9/cSvWlF3FVhFVO+ZaSGqhlRU+q0ASr9Ic6sxAFCEsVwrBzdFeu77c4xKg4nn2M
	 ZY3Kv6aOXw+nauSZiatKnbslWaYH04JDlatmZxN85yi7YGA2QZAfiZlSEP9GnnWFxdKCf
	 eY/dED4J8kbUH0OIA8v7nDOSPhf+hkTTyxJlT6M4rxKwJiAQ6AR6hNq7lveZ+voPt8OFk
	 u/rY9iT7lV+CPMtIz0d+abqU+LfdY6yRWvVhngxIOF2Uu6PNOEBwzGcT6l0E4/TXG0v3V
	 Mf4tgYo4Eu19TIBRadYspK6jz84uOkQSjEdQzE6D01RBv2ojfTFhufMVceym1HBzujg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gaC+mF9dKHp91DQtyPhKNS+qFpvbcQjkuRNuFi+g/8Y=;
	b=umyRL6TKQWIWAkmqBE/XmlVUHbguj2USQ4aT351to4zBcOoQjxgx6I2fLINZPj6OPTKn
	 9Acp1HhutcK/4dkJhybOv5tqTSZsjx8RmIiwleyiz3FfGHMazOhDG06/3SLfUdeSBpD6D
	 cXFE5Qo5tEAHJ73qB9oJGU8X23ZjHy4+pIFcxowPPpeCUn/a1CGREZzoPM7GlE+TVlByX
	 BvZxBdlRKKkXIwizjqkSPwHwGWVEBOHdysZzfFW2kELh/8uVUE87S+JkUBahSwP1iKMYM
	 PLQbT3tni/qaGlUraNvu/+Sck59JMtE8/zwLk9GyO1qC7cEtMW6jl/wR/cTiFSdA6YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jmw9ELnf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E9C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jmw9ELnf
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6dd8e918218so33891eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548583; cv=none;
        d=google.com; s=arc-20260327;
        b=i/LWVl1r1PEwP5ptjD1iQuHoK0QJXOOEBH3A8EQNdJAYhkf6OCWeP5H0eK7+H41W0U
         BqEsrxg+JE9p9Bg7tlgWBXie6Kz7s4iweKAa6FbLYnEYqyS+/Wz9JUeBdHRhQim/BgGX
         5a0HnEdLIuun5cl8BXEznPveVhsRWv+Y9s4H5TeUDqjlA0qxCiSlj2c/cWclZEvzub5W
         OZcgIub3W0VcxF2rbfmKVCF9sBmeC3yGJIv57cjaAriVj/7soTIjiYsF3eS/2rjj8SBX
         F4SfMruZjPmMwTyr9tMgl/3qcYET7kDfKZJz2rqDYCvIMRUncAaA+baLA77thMb0eA95
         ZYGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gaC+mF9dKHp91DQtyPhKNS+qFpvbcQjkuRNuFi+g/8Y=;
        fh=7b3K18us0wyY63s715657VsLJVLc3r/SIblhOO3FWCY=;
        b=rqjGdHnH72Z41J6C5z+oT7wWHlojnm4WiRCz36UmtUZggIkm9l5/udqGqGPVzMjDGI
         BHApLGGe2EyTM5aJue6o5lZKkkzib7bbEV2AMm1E0lJZFYb7ol2tEh/I/n4ATzM5tXCB
         q6LJe7ssmGo74yUqqPKHn4QdElEhAeTLijnRffK5R6zqiIWuAljx56kUqRK0oTHmpZmt
         xlDHHz8WHsiYlIcz/wDB747FyXKcOwqwyXAd2AcyM7JkAaYojkAk+sLOvqYq13iscAiH
         ye7Y2wZKfNB1pia8tMCAcskiqVzuCdxTIGcJhysF1Jgd1LwazqrxBaBUPk4FPmd2xkmq
         mkPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797548583; x=1798153383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gaC+mF9dKHp91DQtyPhKNS+qFpvbcQjkuRNuFi+g/8Y=;
        b=Jmw9ELnfC+kAIDYw7YfxtTbepH5otgc+1R3dgmindmrrNzXHko18s8tgpAvhSSwA6W
         4uPMDAR36NoY5uLE3LPzoAZYnaYamK4aKx0sgOKF4dKRJhZts2g0m+cUBV3nfPlkUmS4
         AxA3sRsJ/jYWLk0tluBw/BhD9EN4j2wOJo6IWADOe54uGg/Bll2F4jyj8L/TNNnHk/mt
         EdzzyEjRb7FuE1s3d0cahNyOmpd22CJ7raKhwoUIRoO6zbIsxg6t0NpNjHG6k7ehBUOg
         eoI82lzMDi9U1bpO1wSW3O1/63WQ97J/5FesT/0bLjRtKu0edPkuJg2pMfLa4K1y0rjk
         Qemg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548583; x=1798153383;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gaC+mF9dKHp91DQtyPhKNS+qFpvbcQjkuRNuFi+g/8Y=;
        b=Wd7LR82yon9y0CniiUGp2tTjGQzYW1o9ihJ/nFnL5Z716z89IWg2fVFcXPjbrftnQw
         PBm5CZnU8qbuPeIgejYz4i+z57d29Hi0yJWKPvQhcY0UoOSTzhWVN9MtlTyhzlKIUvTp
         aGZM9huckanoORhjmHe7rpBKrsrgcUGXWPphGSYEWRV6EqIl1FzsJrwhiA2CUsW7hj6I
         lIZ9DEahmRUfukHHc0wlhINbT9hoarls6YCDv/xS+evFHAzsS6oTBiS6xWrLYmVPnYy5
         ymyR9JytR17U0sptfjDdRHSnml1tT/xTC/idu4E3p1g97V1S+xfdO6ibVzMr3+Xy48oV
         8aVQ==
X-Forwarded-Encrypted: i=1; AL+hErFYvsX63oeYpF03tigyR3RU1ipV51Y+mkw0kA3w6TCg7KkriyBEhg6/lpk2xfQLOOw+H9jXX5U0lkcdJ0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0pOTu7PSs+hJVW94fQzP/RBxCXPDAJv5hlyimhNx08kHHwDJ1
	RrY4Fr83n6+YXAQvbOz1h4BOAiTGf+fx37FVMR/L7+zU2M6E/QhLV5DdPXe4D5gkoP5Y7jprewf
	TOodmtgm1kwhVXQPY/w6LYEHPCR1dc3Cgddx9
X-Gm-Gg: AZFdTZdgbuFHMqVNoTjWtR6ato4mhtN+VzlKkwe/AXcGT4HUHP2eWB5TeOaj7Ls8dlw
	AzVYsmFr7V/h+BltVjYcayFDqbxwObZqzyqXqViYt4EfoPl23OakfQ/dF7yWdY10thflcAMosxq
	Wx6A1BEr6/B7srwro9s8ODH+sS5+EiQCbsz3sIxZE/dQpZ+68d0co9MMbrsuc8w4c9WCAhYibap
	WNPVvBJmyeSa8g+CsrfndB+4ar5f+wUNaS6Yv8caJRtkxTUhiKwIskv1z3JGYOsrTSbcPg2eZKz
	RwuGor6KluK8jIDmtFco2qA07P+7anY4WKIJPSAhTzzljPuYf4RcMhiCkRfT308u83Pj1pzlYU0
	B2uslb6iYyRFQGjk48K1rbH6Co291THXESZexNp0kFrtzzFqd9EtWfnTYTmx3B7kAeSeJgfNE2W
	mlyBE87F6rw+CWm8XReU6NtPgE+eGwoaV6/Uv/xVItu7FX+juLBvEUfz7ugkIMWT5eT8lANsJG7
	+dDmru4
X-Received: by 2002:a05:6820:13b:b0:722:898e:44a9 with SMTP id
 006d021491bc7-725d4f94fcbmr2945090eaf.2.1797548582729; Thu, 17 Dec 2026
 15:03:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-gfx-frame-cntl-v2-1-5543883833dd@protonmail.com> <9LNAK-iwkjuZsdDqk3oTMs6KPG2G3Bx_-skoOrK4bUCk54m115VThZEqy25WHpyk9Y8c-4g4KiOLHpj1A_c1qJl4qsryJfbz2bBr-EYmjyw=@protonmail.com>
In-Reply-To: <9LNAK-iwkjuZsdDqk3oTMs6KPG2G3Bx_-skoOrK4bUCk54m115VThZEqy25WHpyk9Y8c-4g4KiOLHpj1A_c1qJl4qsryJfbz2bBr-EYmjyw=@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 18:02:51 -0500
X-Gm-Features: Aa3M54om6h-ieCLt7HXFTc2oi9onzEbmpc3DYzTNUFa7qhP7pe-QVuzwSYcM08w
Message-ID: <CADnq5_Oy4yGYwRwz2hK3Mw9Qebyzyi_RmbAa8cTPQvY8f=DGww@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: count FRAME_CONTROL in the gfx ring frame
 and IB sizes
To: =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Huang Rui <ray.huang@amd.com>, 
	Luben Tuikov <ltuikov89@gmail.com>, 
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed and applied.  Sorry for the delay, I'm way behind on patch
review these days due to the increased volume.

Thanks,

Alex

On Thu, Dec 17, 2026 at 12:11=E2=80=AFAM Eren =C3=96zen <erenozen@protonmai=
l.com> wrote:
>
> Hi Alex, Christian,
>
> Gentle ping on this one. It still applies cleanly to
> amd-staging-drm-next (e7b61e848adb).
>
> Alex, v2 leaves gfx13 to your "drm/amdgpu/gfx13: remove frame cntl",
> which hasn't landed yet, so gfx13 still writes FRAME_CONTROL without
> counting it.
>
> Thanks,
> Eren
>
