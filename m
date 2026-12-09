Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858221;
	b=aptnrEa39/HYxTeMtGLqeqQmfXTymHxJnIA2OV7fc9uPO88G3CGOLVEA5gbfPX/t3psT
	 4AymQPwEACmZMgwLS+v62a1EJ2jqTJgu60ZwtFoVqqG34kbK5VxExTKxqii3k02VTOsR0
	 w32FLZsGoaULtlDHy8STie+wv1ywh3lVd9cjfZ+J1P37xAEbBW8lfGfSx/w12/QQR3gHA
	 pFQhf43mTg4XLwSXVPC12niVltwLshj0NUQWOOKXaPTvcVH4IrToWc6H3+48hui9bCTTX
	 r4Lzw1576sbtkAPSAdvcXmBLDfeLeGsxPPHO17H4J5EK7WuJYkk6bvYzZGG7933wcvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=gxJUHwZ3nNoAlFzSPTbw4Jg3mqyesRfxdkZXsYsVQfc=;
	b=A7R1lHvq8FTgtC57NXSe7u/dRKV/+vBTOm2FBAgq6nispV79Bo/M7r3UZrEY/7fV6FL4
	 YvoIOExnWGJnA3FFV6bx5usDxe01Zicm4ejsLxQzj2tNwzgVEVVWmpZPDpe5hzWJmPxna
	 GdY16Vu3iDkTKi8rucwLtOQKEOYQkSObPFDkeHZV/+aTC5TYZzcaCk4N+vK4oAql2b7dg
	 l3HAOhGhlXZu9AKOlQlPMqgKiKVlUdb1Mg2Pbi9KgCvTNMRS6EZVwlvDFFrW2XzgvAMxs
	 7doFRALBs4tUzSZO3pIOgcPN0mDvAvcLURgpjK8+ifYCsIH6iYAP9CXYGbOfIDBQR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=bCzq5wBi;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9AA606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C9AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=bCzq5wBi
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55e6287f7ccso419851cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796858220; x=1797463020; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gxJUHwZ3nNoAlFzSPTbw4Jg3mqyesRfxdkZXsYsVQfc=;
        b=bCzq5wBiU6dS5VOFfpzqhquoTW2WDhvld5qi5awI9pi/if2xnsCWe9+H1vaFfX0QSh
         qirNDxqd5m10c5WPWiANa20eYIciYSYimnaNYa38EuytwegUQe5s55qtks+d0WqJhFXo
         cTi5wN9l8Ta4ngx5NfnJoXiOGQktS3V5fwI2mIVvfr8KfF+L9Ma2HNo+nRS87bMs9vF4
         2SiVX8zDc5o3SA2dwcZARGSHtyH0BSCCABAkMtVsRm8KvrBHDd2Crq/HvTF4SqXY9U0X
         zStcG0hNn5Aq33RG1gBQC8qCHQW5M6eFfJFZ1EhX5UwcjOrrxcj4FK86hSC1DOuoTlZy
         rRUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858220; x=1797463020;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxJUHwZ3nNoAlFzSPTbw4Jg3mqyesRfxdkZXsYsVQfc=;
        b=aR7AIb8r5sAkEDL+PJfzDInK2O0bcICByUhq9uq80sxHYTL59SQQaVztY1ZG1iT1VT
         3R6CIM7zY3cTITRDoOpOTRnA/RMd6FFy7s+xxyVK9MfJN6Hsb/BbwKf5tbNMR19avrA9
         2vQRTMy/QG6ujsWjOT4MypkyuWQYLuDTuGftXHvs4c1pi6lk1MBxcmIoafe6emO5erlh
         DSM8WDD+NZ+OcNm1lUf6OlHN1mBnch7FI8P60Ep/eY/b9q6PtHXLN0JNUAVbLOwZzA6s
         qgZm9H8am+6LCjvZTOIMXiSOdXIn3rIdxuKkAI+8JO/YpIdPXnWrT5ytC9Agdhu/Clth
         hvtA==
X-Forwarded-Encrypted: i=1; AL+hErH11UWuxpd3hLXLVgBEcqpVBxqqUYdMb1FRn5+GoLYNCJ+9qNmaT2dB0YFQKjiyjBfEt6yElOPHHbZhiZg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9C5rk/trD3TFqOFqiaD71ihQ631ZMKTWHLvvY7qSF612Dp8MqF
	wA0Zw33ZKPF6CJyLn9SExoIY1PtxdH5/kdQbcPL1zYrsNKuwVF6bLDqS+/J5aysWYVI=
X-Gm-Gg: AZFdTZdpH+v27BTDWtGvtmypzkQRYJ6796qh7IxjxB9zHbaFgGnqSMOGly+J4u9TyaY
	dSMconmLja6gZdosTCsdu1V2fOsKGUaJY7K+X4wt6/F2dh5Go/DvA3i6ITfGEuJgXyCL+jGSlMj
	l57mb/lsoJmoHBLY9Py8V0EjGKf4AtPSe3XT5YDLfP6DpPAlV2oADeO0cY+Br18HJepxD7D+5u/
	VYa1k5dRNy57CiBPpJyI0C31Jecbyzpp6Jt9a0I1Reb+aLmSZnlt38cD3UWOJCum6kQBZLhsIDj
	AN7Nc8XWuNHVavxnXdmjpETS/61eIShEt9XYNPkgpytsnuo/WZ1A4QUU/3UbtzJs8jkCxfsoyme
	/CYTLx720p62DKTTqk6rY3JLGJqgUCXvWo/0/lMcDu8oIGmBJTuVBbHF4cSkBLr+TSmR/V+/6Q6
	OmzCKz1NCLNuG/egQNWz2ziK2+U8h4gDshNOTI8I4las5T7R54IlwOP8V23QbakmJK/KOpKznqH
	QDhrC7hVoROv3g8LJGK1K7rVRB33ZtXgxSFZzWSo0Vzi+9dO8xkhqRWIQLYdI/fZHDwv+x2UYeJ
	HUccIm/65gVIe5hKAGW7AxiLcpR3txVdpog9boGSjdTtDi5VzNn33n6N+aWkNanDt8pFMGJfSNf
	zLWdxRi46tlhl+jkzlXFNMVhAPPD4
X-Received: by 2002:a05:622a:4894:b0:55d:9d68:b25b with SMTP id d75a77b69052e-55e7da30d1amr57968341cf.32.1796858220035;
        Wed, 09 Dec 2026 15:17:00 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923d4b24d3esm1601456d6.17.2026.12.09.15.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:16:59 -0800 (PST)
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
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Chris Mason <mason@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 hao.li@linux.dev, cl@gentwo.org, rientjes@google.com, 
 roman.gushchin@linux.dev, david@kernel.org, akpm@linux-foundation.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209050705.18210-1-mason@kernel.org>
References: <20261209050705.18210-1-mason@kernel.org>
Date: Wed, 09 Dec 2026 18:16:57 -0500
Message-Id: <179685821784.3270528.5416667889813399379.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-09 14:44 -0500, Chris Mason wrote:
> If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
> another task frees memory, instead of using the reserves.
> 
> A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
> short. Then the fallback can use the reserves. But the page allocator
> keeps retrying small allocations even without __GFP_NOFAIL. So the
> refill doesn't fail, and the fallback isn't reached.
> 
> alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
> For an OOM victim, it can even fail, because the page allocator stops
> retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
> NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
> that, and frees VMAs that are still in the maple tree.
> 
> The fix used here is to let the refill fail early with __GFP_NORETRY,
> and to keep __GFP_NOFAIL where there is no fallback.
> 
> Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
> Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
> Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
> Signed-off-by: Chris Mason <mason@kernel.org>

Reproduced w/ out-of-tree module:

 1. Create a private, unmergeable, sheaf-enabled slab cache.
 2. Hold real order-0 pages until ordinary allocation is under sustained pressure.
 3. Leave substantial emergency reserve w/ min_free_kbytes
 4. Make the target allocation with GFP_NOIO | __GFP_NOFAIL.
 5. Use a watchdog to dump the hung task after 15 seconds

used kretprobes to observe the state at various points to validate the
changes.

tl;dr: before the patch things can just hang, and after the sheaf refill
fails consistently and the allocation hits reserve fallbacks, so:

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

