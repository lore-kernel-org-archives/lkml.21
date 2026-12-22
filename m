Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797918632;
	b=aVpY2lFpzffzR2AC+ItZmuWn12GVJmvPig9oR7x6O25CKIOFrcyFO8OSNcxev/j+O2T2
	 ujerDK+C13dzYlt5i8eW0/mTM+pzQBGF/fiYsLIUfWWvPxih4UzvKBtLx6e3/gXsldcOq
	 P/WdU2oPdhhommudsSACjaQykRBLLxHkml4/mqrTtO/WZ6olPob7xgpOw+l4cFR0SNOx3
	 Boy23tZyLP9KRyz3M7yr9iLNfIB7WJC8yQkipScoS7it4bhdg/GVI+bfTyieJGj4JHWKy
	 HvygbiX8Y9scZbw1wFQSwHINFV8WWI3TRFFyXXlM31U8ECUpnK2sxUZArB8IPMANPSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=arITTNYYIgI61cZZmJYviz3ZOZiMkHukmhhlOMtHB5U=;
	b=I8NEAyywKYKNmijamod3AXAF5wvvaWP3YaZA37tVDb8wxVCBZL1aFbHPJdXC4e98T22+
	 rc4KjUrTwtlvPKfhn5ikyWJrx/tKpBG6l2EIEKipDzv2BoKOVcpQVmIj+NbHMPLF9KoFk
	 /+199r0FzoaU1JhcM2rRrxnNoYBVRT0m3Ciz6eg82KDJ47iVgZWXywmU6QEKyE5PSkjf8
	 zFMQj9g6XOYdRCsrE0MptddpCFhzDGD24P2aitoXECqBFYa9dPTdmMoHw9Fn6O2eJQv7H
	 0Bh7H+ebDB/MgiWM1ZoRejkcp8NROpSxi8YjT+N20AqOLcQkegy13RjGOZwBWAgvtUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1K1AlqZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E32606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1K1AlqZ
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-731aea7597eso590904eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:50:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797918631; cv=none;
        d=google.com; s=arc-20260327;
        b=agal1Tp+nOZsegLpXz/a+XP+XWVoRpZaWN9FPxQsVV+WgJBSukC3aoAj31hk5aKYXO
         GvgsZmcaAiib2g5c80+tDAY48s+6iv77wQZdWBynYFPgszWZjQHQNDEXEvrgA8fp/O/0
         NAJlyatDpSDKoQZh2x73x68YL0oA/4tJDpj0s2gU57v5GPi9eQBu+vLX9hQnetbURRQM
         dibwOro0xFg5pdmrLAsN/9Rb8l7/1o6cjYywY/8U3dsuk7RXIt+0WiuzPpL1MkQEKeKv
         jP/UXYskV3AeKsCu4k1ILFTF7IxjENBll/QdqNsX2ljj5iUpPaenBLxUt7ouBzHr81vY
         2Anw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=arITTNYYIgI61cZZmJYviz3ZOZiMkHukmhhlOMtHB5U=;
        fh=3uCaHrQd/tJGSgN9H7onqzJl5Dflf+N+C0PpxK+2NoE=;
        b=MQNWAIdmlKmCcoVpBXKI/WDdhSItCSYlBIOn1cMwoaJyGY3x2JBwXvCjZLZLy4BQ98
         roKBzhjGD/6hXZHLV2qAWKn52lBR//7UcBu9tfM76mGR550tCya5iuiJ1305LwDY+x6n
         gUrWKVxaafVd+LtVFc6mmhaWxFXj5uwGeOuqMEkWn6s8mLa1I2iMk3odFngU+B2HhzB2
         a8FSqU81StFIKKWM4sUkC/RwzxaZ1mUFAdh7SoJkyTH/MNzog2y0CkHD1vqzGGAXSgKZ
         D9XwX/xv3mMqvCwVeQpQQO6q9jqwjBzzW+2oo1UmFWXNn30ibfRSfFVgN6oc0z7nEG/y
         VV4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797918631; x=1798523431; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=arITTNYYIgI61cZZmJYviz3ZOZiMkHukmhhlOMtHB5U=;
        b=R1K1AlqZ+jk8EoBqt/S6mkZARr7svATUkfyYsKH28FJWdT/+AnUbG5nnTAHzhdhDsC
         opTJwzLXUs6VccB+zdSWU54Fh5Li/Y+2psoLa/DV2bUIVTHnOTfZpx5asIXJLMxmDgY7
         U1piWTnKZ5tjTcf0eU84n7fQGJ/Ey/YIppcWswFBQ9lOYs7WoDdTHPQs042iw9g0nHGC
         Bp9BOyuPesNarknAtYes8lcEofOGEY3WVfRw0wSCTjoOqXTA0JnWv+m2Ib4FpCrJJ17U
         +LhvR+kTFUvDu39kUQ/YW1esD46B0k2uI+Rj7UpRXTnGK/8ZupGH3csd+kYRCg7m9sPs
         Qjxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797918631; x=1798523431;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=arITTNYYIgI61cZZmJYviz3ZOZiMkHukmhhlOMtHB5U=;
        b=AbszBRSYLO402C4X4KUHZEbtM7X/hZ6d3FdokoTXOzP2Yu/3UcnuC1J7cZp+ElkqkR
         5piQHcoImgZgwsYw7LSS3TswUeJLl6EwRwXzxoyTktocdUynNwjfj6CfZPvDmbsFbC48
         hEqZA8PDTKBPMDPW3ROaKhY9XfNBnMY7sqkjOIHq6KTlh50k6zMQPElcDlhF6soMqBRU
         dIot7uzE0RGKkn6cZ1gS4lyACEsN8eIedOijVwMD8mX5I3oq4wfm4FqMEu3Je8aUzetJ
         Kc3yXNVXZJ3qmAsy83HQ5sT3bUqSYDEIbyRm0ET99nEX+hgbfFKgh1tdt4IpuGkuaQ/1
         /1jw==
X-Forwarded-Encrypted: i=1; AL+hErGX5w9bHlHUu7tRVnYUHlgL9Fwg37l19SnxlN6WaDcq8Er1urDiuWKGo/V3UYtcrNLZIRwnQCSf1BTmxgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPmVkjLbG9k6t0wL6y9evm65Tv7y5hqTN1u8lto0oNC/s9OfQu
	ROLeZjETtLBaBPCOl+ILqAZsaNLuOPI/QDBBr8DhJOuHraubmUsN9loSOkMNJa6HncuwNUYVLF0
	32i3n8j284kc8QajxG0I3R9k63SsF6W8=
X-Gm-Gg: AZFdTZeGhJNM5w+ZyXK5fmTBXPAhkeV08zG+VFPk38C8pkeWguYQhkyDb2f+bZOTRQi
	mZHV/ka7Ao9KFQqVDsQksUGxrFxAJZqDVYjAXDjwDgg40WIjkXWapqMHEMuojIcvkI8GZD6cSJT
	ATFUbCZDjhptLlKAJvXcSuLEbddTg6sVVR94njRkkJ4mKehmUeaH+zIZnYWRWRmNzHkZDMlC5zG
	Yc9IVETwRWkGRvHqKU6XQLE5TwaCsI8vp1z4Cc0JVpzyKxCRbybcwsudHcI4N4DJr7rVCaviEel
	Po2xg0KbuDoxIzud2wzPqNwMka/Rj5o/QyMRvJXV/QopyCAHhkov+yl4rG4oJydG3ez2/TNE44+
	U14ZKeJC4keSVNvfQ0tKU8BR5rn6t3NgjZVvfEng8RD8hYS+UBT9T3UQhUd/CVBQI/yPiA/Z8HF
	ewT4iNaQJQW4cpPPv/WbQb3jM0FXdY70GTcRsghd1l48YZqKSr
X-Received: by 2002:a05:6820:1c9e:b0:71c:3bcb:4c07 with SMTP id
 006d021491bc7-7396b490e86mr1672786eaf.27.1797918630976; Mon, 21 Dec 2026
 21:50:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179791455483.243262.276498704293728521@whu.edu.cn>
In-Reply-To: <179791455483.243262.276498704293728521@whu.edu.cn>
From: Vidhu Sarwal <vidhu.linux@gmail.com>
Date: Tue, 22 Dec 2026 11:20:20 +0530
X-Gm-Features: Aa3M54ohSryjXom-R4qyUwwhDKn7F0kIqUr-v0jGiDGgmGMLm00FdB6kF4iZlFU
Message-ID: <CAFqz8L+jygW2JoGseoxV-8rA2qVoOWzJigQiSDcoN4Ym=YyvSw@mail.gmail.com>
Subject: Re: [PATCH] iio: imu: inv_mpu6050: release st->lock before
 disable_irq() in suspend
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Keqin,

Your analysis is correct, but this is already fixed by this patch:

  [PATCH 12/15] iio: imu: inv_mpu6050: don't disable the IRQ under lock
  https://lore.kernel.org/linux-iio/20261027-llm-char-misc-iio-v1-12-0d818334f6c7@linuxfoundation.org/

It was applied to the fixes-togreg branch of iio.git in mid November.
It has not reached mainline yet, which is why the bug is still visible
on v7.4-rc4.

Thanks,
Vidhu
