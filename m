Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293270;
	b=NpPLgqszIYh/VvnpC1baXGztfl70lzoZlyN3s0MhG6HC+8PHctJAunSQM4HVF/y0N30t
	 9n9ORk/CPyYvAJSEOwqdMcW/fsn5CtQBV+IRfMAVN/Wt/IZn7BOxzGaLO5cu/6tZQaySl
	 TV0hIRao64iR5rUkUneym8i52nbCpdDIOjO4LJlR9i+UWU4ojzscx6XTRtUzmno9+CW94
	 SnEmgbi1zWCZfTTgDpKzrcCnLiysk/24dRaGXac6qR9ygSssvtJt1Pj6MegMZa1V2eIMZ
	 2a8fb6+kh1i8dLNHXBA1nCwBR+aQvC41lhUeAdeG5SFLxNwC82qpHaY/+coeUAXvarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=6TD1bGF9xquBHh7wb5ntJPvzR77IR8ER3ZOVzqETDgM=;
	b=UhH0+/PAFNVhdAbOZbVJYX0e1zrBt6FmXi1aVpkdUvFVNXSsKh6YVIHwsUD3WVcGsdJV
	 r4YPqRXRmkQZoOcpsyv+N9F7hFMlGSrWM5a+kzfwkSlzZVmwKoDioA9KBIyNisKsACCuK
	 Srj0nuJwp2k7KzwXb1EcfJn1znCd9QYKMYQY/KyNEM84S4J0auNxjsGywQfLUv1T+f/CN
	 xq6rsjr61vlOKDefZmPCm/T0bvyZxYrDyI1zpdajbY8HIpqgZ5FWJXKCL8ZgAdV7hybF3
	 qC+E9IFBOfa5SG9Ji3KaqcouFxCSCVeT6ZaUDzIEOMIF8vQWbxOGkkRbFWZRSMjM+6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=klHCp6Fy;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B41606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=klHCp6Fy
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38acbc73b74so4036281eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798293264; x=1798898064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6TD1bGF9xquBHh7wb5ntJPvzR77IR8ER3ZOVzqETDgM=;
        b=klHCp6FysnEOdyRMANZb9Mz3qOZiA4wwfUniyHaAjAzCFnpIlGshQb2uNdEqqIxeMI
         Mtv6Bt5zAl3FRObM8G11nasiAX9T+Iwelei0x9iwGI1uTJjmLWZD38b3pKeu1bbBYfWf
         HtCVqt15MXImZr9b+QE08ZbybOqwWL73FuJMhSqDbugJMboGwYIqVCgbAeek0C0+aTU1
         b2muuQg+hrrSmd0+tTk2ZH8sx4JDHh/TXvJb3MBwIHxgmAfCqZ11uGh+ZlWyrDjOTK91
         MHd1fDw1BcPuM27NYWwe1pNcck/2AFaIE8O441EHe3Dn0cS5d2xQcAwyteLuK+GjGMHm
         LrlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293264; x=1798898064;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6TD1bGF9xquBHh7wb5ntJPvzR77IR8ER3ZOVzqETDgM=;
        b=gZx+U+E/kY+OPr4xuUnq0gM5ggGDWyFiob/v30cVT4+PMXQPp3EtKsSwRuni17IS0W
         46JTdipsCxjcPw6CfX5Qw4Gc0ePt761b1SzoOPvMQFq8xKpJL40+Fgrp7RGFqkp1Xjhc
         Pcqc2xRW/8Ed4rSs4l8T+cfi5Avsb9IkJY14KVs4klikMus7W2GyE95ahff9/EsrnwNh
         HavyYflpJkXAx/zwQzNu0vLkZyWID6Wu/7v2aZ8+pvZ5KiUYBLTqFNpzRcjBnNJKjfJc
         y5vE8fBDux9J/GE/bNorQHRihaF0GlF5FkOUdkMHBzPNwY+Z/AUbPzZKPHWU/aYXVjHI
         2f+g==
X-Forwarded-Encrypted: i=1; AL+hErFhO90MIwPuhTGwVLaujwGgIwBVLAQsIgMv5nrI+mZsiFr4huzlKbpV1+tpsyvgP6ODzWR+8EDy/xdMxas=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtVZ6sXChL45O5JV/ZdJou5Xw2nM6gOE4exvcRj+cqYxiaHCoe
	X23okpZPI8FwUObFPYLkScIFx3ZHTCoqCZZ39dlP9qZF41+4ts2CE1ln8HNIpMivkhX/ZLZ3ctB
	geUKcFJ4=
X-Gm-Gg: AZFdTZfpiOFH4z3K5GU7BhEuZQgyj8qwLrf4aEChbyo6wBuTAxzv7eshQIKARUtbUOW
	hasCuJiViNDJ50E0WYIfGl4/qkwY25xJV6agWz7Uc7P5W/83gkfjMXiYIoDdA45Y48kvl7qpVji
	p8iO8pHsghjr/xip+Q5P7FXrI2HTLuxCY4B7nX+fJcvn4nkOEsTwgn5APOzGabXPnRX9+um6Nn3
	qbCWTdr/RE1BznuVASdXyKJcF3cXkX6oE2yIHnWZtgzIjQ07s5mmPusE/Xe0AYIcPIzFf17qKne
	TQL2Wz/myoVHQe7W6TJmJSktkA1AvPWKwk/FKuXy5autsnpa5zY1A4Tf7EaO8QG0HJ3K6xjFwVu
	2ogS3RQVOvb2HTIyKafgJam+JOgZtB2QhEgbBgh6HvDLUAXkvfNw2tIQ4GwJr1eZmfvpT0bng7P
	51gkDk+WR5eEVU/auuLVw7yLx+QogUKOyhvp40piH0wCz3tYDmBsa5I9j3ci9piIpLlIAkCzPPC
	0cMMD59mmSr7PWq3FaAFi8USNGBqc02isQvGhVqL6Zhykdgt775KQGI7K5Qlw/03eJm3DrHG7yH
	nNMnA+jCo4AW8uvAwiu3O2M4RIjvL7TepXrbmSv4pNwbc3rWWcd5LLZXGztMuj9xaNLxJ8X9dvq
	AO3+Ta8WvPrLnQqumL+Uq192zfCJg0uhqxaIITtGyYfwDKUdYBA9Tcj0EgNX0m9rOOTQEzoYzkF
	i94de6tXkuT5zTBNUOcQ==
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38b27a7cd2dmr23021463eec.12.1798293263541;
        Sat, 26 Dec 2026 05:54:23 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm68516442eec.4.2026.12.26.05.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:54:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Damien Le Moal <dlemoal@kernel.org>, Miroslav Cimerman <mc@raidlab.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>, 
 Johannes Thumshirn <johannes.thumshirn@wdc.com>, 
 Chaitanya Kulkarni <kch@nvidia.com>, David Sterba <dsterba@suse.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>, 
 Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224130101.599720-1-mc@raidlab.org>
References: <20261224130101.599720-1-mc@raidlab.org>
Subject: Re: [PATCH v6 0/3] block: fix zone write plug error handling
Message-Id: <179829326256.252891.9629639361545013754.b4-ty@b4>
Date: Sat, 26 Dec 2026 06:54:22 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 24 Dec 2026 13:00:58 +0000, Miroslav Cimerman wrote:
> Patch 1 fixes the zone capacity helper.
> 
> Patch 2 rejects a write that starts past the zone capacity before a zone
> write plug is allocated for it. Without it, patch 3 would leave the zone
> unusable until a zone reset after such a write.
> 
> Patch 3 is the patch from v4. After a failed write, it aborts the
> plugged bios before they are sent to the device.
> 
> [...]

Applied to block-7.5, thanks!

[1/3] block: fix the zone capacity helper for a smaller last zone
      commit: 532a89ed8560acc8a2b202cce4db6758185eb455
[2/3] block: reject writes past the zone capacity before plugging the zone
      commit: 58fc1e1784c5d21b4a3938b0674b222e17b7de7f
[3/3] block: handle zone write plug errors when the bio fails
      commit: 09c6a57ac580dd4af6bcfb46911f120db68167d3

Best regards,
-- 
Jens Axboe



