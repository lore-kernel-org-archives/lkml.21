Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300358;
	b=K3qOGnikRp7x5xjyMQN3VzQ7sFl80FU2pcwZnwgtD/USAZybXab6Ij8qg8/IYK0d39f9
	 ziYVqNnaFrBKu449LPs/rRjAdpxKkFu0pmQuzjURSWm6V0xX5mStxUpzRjTOZvGLTeG44
	 YKjG3OJpoC76EA1QhvjA7mMHrLasyItyxoj29TK1uzC7DLaiDyJbeHIVk/HFy7vySfZQ8
	 PnpDrsjRHoufHySqp4lkzC/pTtj4PFZZQI5f7KWuS+XjAO5l7YJzNJBhBx/EYInVZcKba
	 l3eLYG3UjrMmfNapODFejNJujaN44h7Nor2mjvIJrypr3mLDpBNC/mDlcq1HP16V/sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xFR821R8YERkY4BLeq3uSBwcDRQxUvSMacQruDFmrVc=;
	b=VJG2PNgvQzNIDhBw+XXCiuGHP7jp1OpN2tKsi5LpF+AVIB9vIcsiiHP6TKrdPfpWQpao
	 MUBMnrU+bLJEAwWn0AHtmlhxV+ExUKAy87qS/SEUL0t5/LOo9O3Q5eT5SfLZpnoIwSa8N
	 NYbACXx3jkAGFO1tdRGgXxFa//Y+eyzWAp8b65G7N3eknBqMfoDDXIEEwH+AjDg0mB/k7
	 XbWJQSkkcu8I2MbQNCDtT3MQJJAPiU36EOCFINVa21vjdncEw4D1OFYX5wv9J1ZFLGaoB
	 rseAQfKVqH5nzoexBojX/1TKlJB//6ZXA8ioYrCVNsGCz5AvTFkOxxCKaPVGs2QncHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0YI8SGA;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A23E606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A23E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0YI8SGA
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3504481f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300357; x=1796905157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFR821R8YERkY4BLeq3uSBwcDRQxUvSMacQruDFmrVc=;
        b=W0YI8SGAuxdM6xYBx2IsN+rgnqbLxhUyLFMGvrFS+2X1nbBpm9Py228mYLkyughE/G
         QH2G6BmOaZ7yz8zNb/45VPUV4SpgCa+38K6VyVEQpvCUF+vI/JYWJQj3/guH51GBjQjG
         vK+Az/q1nY6SD+ghKJgMz6TV81ez+8g3NiZ37qBuFONtODL6ph3yBL48hD36yvPWkQvC
         MjxdTHirjOeopqb+rMEFXr17DlOWuPrnsyyXxCFs5m/qu6yB3kYOf5ORMdU3si/FFnfo
         3icBP2yu29Ez5ZC+LNrxpttN9ZlC7pJRriv39CV9p+jT3Mnh5pvkJBVuda6PkQPt8yUd
         APEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300357; x=1796905157;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFR821R8YERkY4BLeq3uSBwcDRQxUvSMacQruDFmrVc=;
        b=ujdcCx65ybwSUD4EYakA7ursIrPYKs/0A8I9AW3Pj7XpR5otuWSuvt4YHh0wZRHpoK
         t7nPD56cAsn5b0p+9JYL3DZSja1MYKGmTxZnmr5lxsNHnWsQKBIZJSw1TlxHFdSPbG+c
         XKHGzAESbIWfIArS1FCqumFF7bMiZ610A0L7z2OBWM9UsO3lEW/39StNQDyxQt2MIWdN
         rogEkinX3JO0B7qKyKnVc/Tkph6W7swtqaFc8XvntuDQgA4wTP/rWBMDWYNRspghJ23D
         zeQPyEr0lRhCeeoKXSVOlhiZG/evPGYXOidV2oOLOhWv0bcS/hZsIrqIJzArM2R0muaV
         NkPA==
X-Forwarded-Encrypted: i=1; AL+hErHWoCHys7y7yarhxg+uBVw78J2staSOvxaDQOQRwjYT6jiie0e+B910pcOeB3wcB7tirKgvxDPJXFMKXQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GcmpnXBZfFVnSQ7SAiaSYSLkxPaKMmYMcVPzNSJr1jXa3Z0zF
	AA+JohRySSQFwgtiiKS0y+uZR37r4LPuHwqpoyRwyY/CwEMKnwmYv5hO9WUxjA==
X-Gm-Gg: AZFdTZfOdgSvitwY3fx89+lxrEdal/rokxGwUy/k+woJeSwmXRjecXnzJI5Moas9VWN
	HdF3Tzcedvy4Y+96hfz1vzgQiwUO0Ui+9P/1MCCNKKdHUdRE2K6JDP+gnC6LivagWFYr0QeuuT4
	LnRwcW6EltNsb8+YBVUSU0eTkaM5HxtNAm9ZgJIe6BuRujbRUIy7xNoRifUF63mg+2jxJGaK3ym
	Ou1Y2mj2Yb5at76Yv3Wieh5xpasKVMWxprNVc041o63Fn52pFYPcBBfmGCkBNwaJQ7hFqwHfVYj
	VbFYIOaibbNYDnocGtBip600rZwCVSAsfHG2nHy5KokiGf8EQ43N9d66vW1fjmZDvK/qVaUNGXY
	ZF14xiVy+eJeuqGYxRw0NLcrgOHO4gPVp3tcKjK/eJiksSfuMtE+irb6srznlZlvJUuG2NRBlZf
	M46gAQr075oJMRIUHM67IaSkEOqHQBDw7zVOvy5HX7KzGljC8tVFZfcABems0EccrL9DZCvO9tc
	qQt6f3DmtlPU+W95xQ1/9jOrZE10fQvY54Bs/dhnbVDqATFa1a1NJ7ldQ5N4MPR4y1rXbTZpONG
	OJh43ldLxPpHmcuW0BHHao+yHsf4Crku2NUzMDf2BmtZybQcOTtIFaRjjmdJXP3mrd8vd2taMeZ
	FuX/7NxtLWvh2vaQApugEvAVNme/uQUqsdzLDOHXy9lpZ/HquTLKZPx5GLhr8QT/QzyFw6Fd0b7
	W90Ag=
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr848653905e9.35.1796300356688;
        Thu, 03 Dec 2026 04:19:16 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm55792635e9.15.2026.12.03.04.19.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:19:16 -0800 (PST)
Message-ID: <c4a43fb9-f787-40be-86a1-8c5628a03ed3@gmail.com>
Date: Thu, 3 Dec 2026 12:19:14 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] io_uring/dma-buf: reject dma-bufs larger than UINT_MAX
To: Bilal Hashim <AeeSec@126.com>, Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179610714926.42980.6300011710027404841@126.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <179610714926.42980.6300011710027404841@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 06:39, Bilal Hashim wrote:
> __io_register_dmabuf() currently validates dmabuf->size using
> io_validate_user_buf_range(0, dmabuf->size), which permits buffers up to
> SZ_1T (1 TiB) on 64-bit systems.

As Anuj mentioned, it's a problem of the block layer and
Keith already patched it there.

> However, when dma-buf I/O is submitted to the block layer,
> bio_iov_iter_set() assigns the 64-bit iter->iov_offset directly into
> bio->bi_iter.bi_offset, which is a 32-bit unsigned int in struct
> bvec_iter. Similarly, nvme_rq_setup_dmabuf_map() computes the DMA page
> index from the 32-bit bi_offset, and bio splitting/advancement performs
> 32-bit arithmetic on bi_offset.
> 
> If userspace registers a dma-buf larger than 4 GiB and submits fixed
> read/write requests at an offset >= 4 GiB (or crossing the 4 GiB
> boundary), bi_offset silently truncates modulo 4 GiB, causing NVMe DMA
> to access the wrong region of the dma-buf and corrupt data.

-- 
Pavel Begunkov

