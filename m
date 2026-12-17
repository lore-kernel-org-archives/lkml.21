Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493007;
	b=EGec/VLuVwR7TmpWOxKyffNKaByOx08oRf+fltLoNJxlzkH9OBkpQ/9XosOBK1hIuFmv
	 7VSY/kcDcdIGy8PH4XHa9jSLvrEi4y9rJ7MpJzrFTFPV+JaU0aeoIzSLC8+jGYzgYnDce
	 GTZaLdMGBsZ35xkaTFv/GdXoA2W4mzzyy3m+lqW3kXlWiop3aJ/wUD9BrG5jkaF/GM45M
	 RhNmxTGzHRKQeCei/F24YUVc4pq5jNV00sJ072+Ljs2E/hyWOD5sj24C7qRqiwg/ob3E3
	 NZeSSc4WXTdNSq8IAl/bGxDrdXspUybr1WwcjwDu2Q4MAF4sqGgH5/p9abMq2HprE9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dliQSXsjHKN2onDx2sEfWSTeG0xBpeENRcyHfuNdeFE=;
	b=dtjhOIAzKZ0sQTg/Wh3sMMXXLnIDeuc3byuavJ+p17rPyM6Z4TiWz3P/bARY/JNwALxH
	 R1e+bM11ZGemwmcgafBn0PGqlx43C1ZRU+g4lWzgagB6fBCSPePbES2cLMdBY3AtnQpN5
	 DQkD5FXT8R2cDaIs9B8fd1ldxpTc68R1o9UkJlsndzZGf/QQE6fq3RSGaJ/NdPzS6Q95F
	 52D+0Dyk3d6meOP9Ifo046hvPKsVy6RbYhivsEhSYCVjWLcdESi+c2ZN8JeRYbEQhb/F4
	 yqnnpN0GlpQjmyB58qsH0szj/2p5IU29sDAVf+PJp/2ynkFJweBoR5vlWxTitJF5JeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d1wmb+xS;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEE7606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d1wmb+xS
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so1133474eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493006; x=1798097806; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dliQSXsjHKN2onDx2sEfWSTeG0xBpeENRcyHfuNdeFE=;
        b=d1wmb+xS5OO/RS3hUoF4ca79sZocclHUZ7rPbC7kl8AVKOuA7wv5oURhIFESU9hAmV
         tfYZPMia7sUeaLiktjnVduIpkjYK34t+saPO9MQ/AjciZR0csvUB9koT/IHbuqi9OgE2
         DEts5hK/QOTTbJ3G8FvrKr+GNCgq0PJXe2tTw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493006; x=1798097806;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dliQSXsjHKN2onDx2sEfWSTeG0xBpeENRcyHfuNdeFE=;
        b=S/1ikGe5x/EHgiBMcwT4X9wSskrbW/2Or108zixNBSmJzyV7RabVoItMtP53RDhWHT
         sNqVz6Iq9VWrZEzKEnGlWwRtMfgA/Q/s99YBCdS1jFURG0aYGJqidFRNq4oAOVYXgRIN
         ls9PYdZ/4q/pr1MJNAaWLiUPfz3divAongNihvgO7fQ6CRp6h0qXpyZoA+O3yxqB2Jjv
         GG8GOKP6JBSpTqKFmnVCqmC3zzihEZJubJOPWf1IOXX1hVeg7YxUDoDzcGLfbu307Bbu
         j4qzva4C5LQ5R3qkLqVDqAUkVHxkKoWEDPM+I7UteUhSwJLn2j85XjLyqx5gTlun1C+g
         6LNw==
X-Forwarded-Encrypted: i=1; AL+hErHWQfggd6LCNBXeKwBiZDk97IacTYzmJ3yei8x18HBpNLEZeE3gnvBpp3fRTrA97Q5bZrBVqn1oqCRQ1EQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOIUBQkulYlXmKjYiwJdm1SjJzxTSHiGQOMuQ88L4NrUUsVT3J
	VU4E/FHwccvskZA+CogFiHgYR27WfH2/M5r2oahTkfRTN6pxjfPEDp9aIEfO0eu3HA==
X-Gm-Gg: AZFdTZcjF5ImU6lmzNNPtGxdKhdLIkSpm/C7i84fQ3E2cFWRdusibAocgY9esZ5NIiY
	zc+gEV98tsVEeH7wy7ELlG0AlzpHC9AEtwnh2Zgij5y1ZIItBwdMy8e9fel0EugBLNUh+7eLrI9
	p+ndIQw1lkGxkcn2xLukANE+CJ9hEqP4QyXKKg6Xe80pD0KBCoBGU+yZMLn2cJjWSPhjHSy10Py
	oW4+9YmiqcTRIV2AuFQhYKaNaFWYF5tqcVIQSZOSvF0TdhLKaZOzMJOcsaXHnsCb1J2SeWcOw0n
	kX/vz3USExELoMQQVYI4ju39gV7uMDP9L/PdubUGSe97wxU9lFEDH3EzJpBKnTamM0SrvzXr7NW
	MATlm6funUILBAtrsHbv/Mgy4OUKmNXzd8BTHDICoWS1RToDdTfvAocouYHJTCRIT8VT+yztBfG
	5wTSSi/Tce/HmIog/VlBnizvAxein8IALH2YXgF79OEzl7jvntxEMwrOB/umBLBZt09OsQMzRQc
	15YM5WiAZFMnqLxpS1PUhrgtxdAylPDOR2yZ1dJsg/Q4e9uHPHl9fzEwzTNTXBb9PJtpjEeE2FE
	de8VWYEomr0EoMT3qgqyXSpGEMz6OrfQokjcxqGV59qt7rgEoeanq8QAJta0e7UExOOuPXHCVgH
	S2WnOFqE/R0s67o4=
X-Received: by 2002:a05:693c:2d94:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-38a7262aa18mr1276649eec.27.1797493005468;
        Wed, 16 Dec 2026 23:36:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:d977:9565:d36c:70d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm19397568eec.27.2026.12.16.23.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:36:44 -0800 (PST)
Date: Thu, 17 Dec 2026 16:36:40 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yingjie Wang <flashhhhha@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Brian Geffon <bgeffon@google.com>, 
	Richard Chang <richardycc@google.com>, linux-block@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] zram: fix bitmap size truncation for large backing
 devices
Message-ID: <ayOPfobfGBWx40aq@google.com>
References: <20261217052442.223608-1-flashhhhha@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217052442.223608-1-flashhhhha@gmail.com>

On (26/12/17 13:24), Yingjie Wang wrote:
> backing_dev_store() computes the size of the writeback bitmap in an
> unsigned int, but keeps the full page count in zram->nr_pages, which
> zram_reserve_bdev_block() later passes to find_next_zero_bit().
> 
> With 4 KiB pages, a backing device of about 128 TiB or more needs a
> bitmap of 4 GiB or more, so bitmap_sz wraps and a much smaller bitmap
> can be allocated.  Once the bits that fit in the allocation are used
> up, find_next_zero_bit() scans past its end and set_bit() can then
> write there.  With a 128 TiB + 1 MiB null_blk device as the backing
> device the bitmap is 32 bytes, and writing back 2048 pages triggers:
> 
>   BUG: KASAN: slab-out-of-bounds in _find_next_zero_bit+0xe4/0x110
>   Read of size 8 at addr ffff8880100871a0 by task zram_bitmap_tes/310
>   Call Trace:
>    _find_next_zero_bit+0xe4/0x110
>    zram_writeback_slots+0x5e0/0xee0
>    writeback_store+0x785/0xdf0
>    dev_attr_store+0x58/0x80
>    ...
>   The buggy address is located 0 bytes to the right of
>    allocated 32-byte region [ffff888010087180, ffff8880100871a0)
> 
> On 32-bit, BITS_TO_LONGS(nr_pages) itself overflows when nr_pages is
> above ULONG_MAX - 31, for example with a 16 TiB - 4 KiB backing device,
> and the computed size is 0.  When the size is 0 (also a 128 TiB device
> on 64-bit), kvzalloc() returns ZERO_SIZE_PTR, which is accepted as the
> bitmap and dereferenced on writeback.
> 
> Compute the size in 64-bit arithmetic and keep it in a size_t.  On
> 64-bit such a bitmap exceeds INT_MAX, which kvmalloc() refuses with a
> WARN_ON_ONCE().  The size depends only on the backing device chosen by
> the administrator, so pass __GFP_NOWARN and let the store fail with
> -ENOMEM when the bitmap cannot be allocated.  This also removes the
> warning already hit by devices between 64 TiB and 128 TiB, whose
> bitmap size fits in an unsigned int but exceeds INT_MAX.
> 
> Fixes: 1363d4662a0d ("zram: add free space management in backing device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
