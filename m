Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797554841;
	b=21/T3zYBIHju3bDlwUBDDNRKAS5rWghgmExm3dImTBLSVdoccnddk8b9ix3kLOHhhyHL
	 Sv0hQpWSC4R6//A4a16Xvz+rPds6D4wzUnJjYwInKWlrfDn+JsZXjlbMYx3Dt5rqull5h
	 ey5JuZPmDv3j89UfagICmipQQ8rnVMHVPurV7QQAOiiPdAFygKsZkN3sdu25rH9eSQAOH
	 xjf3lf2afVEmzVo+xRU9rimR827eTOfifH+Ky7zar2hi4h6ZN674h9lW4ErFiDeOZlf6f
	 JDzq8K5SZjO4C36B0tsemz1HpLxnLKcy9UaDQQSPHZQGq0q4AwLoX8MzcUzOrZ+5h1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
	b=LBdga2lgPkSzuoQDb1CYE2bPFDQK/EZhUEBV9xpXUMXKNtQqBOZx9ZFNO5CkaUSMxr3C
	 HNQqymFT5CMxHIA0Cwf3QSwNkNCpzm0CfUM5VMEnN+qOy4c4YlKBDRaHmvs7SOYqvbHzs
	 mFSfTNIR8prWK7TOuQnG1akXbcr6BddumK3SGvgUCbgybuBlgW9YvRjAW3VEcTCrx4yTB
	 SZZI/ZT6mC16lJvX8ujRkH0wCkcLqvgZhFgCioh5aWFqqyNp6c2Zk+sExhle2GCeFN+M7
	 lYFpJdiwviakebyjSvB9IwKNO+SWVT4ht+UlqVc/Jg0r+3zqQOtA5tHchMo3hTgDwUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4HpjL8L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59502606A323
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59502606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4HpjL8L
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso21845e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:47:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797554840; cv=none;
        d=google.com; s=arc-20260327;
        b=q9BcY+iM9DiYk2OANbKVecfo5rNeOxK+ZBBOrOQut2LZnc2x3e6o8Ik+jTQY0YCKP3
         yEyLMUVs5wq2gi+FhPo8bn5WOeU9iOT3ybQbQJ3l9t/BcaQwBe1oc35fiywqTDwPRAf4
         KWBE+tGbumJGGyxHe7d1U3VhIlhHAvrEsi7PFYqKGXN4JCx6pAfSvA1n5QhswMkhNDRt
         Wjb3y0X2peXzPfHErmv5/EcCEp2DtOiNp/TRdk9pLeBVRYYt3pQ0K3jvQQtbjcJql1iw
         3Io8w6PGus88J1ayj3xx24UVbVuL7Wf6Md3wuIRGh6itMiHB1OCTc9SX/DFz/rSxEUrQ
         I8Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
        fh=Wm0g9WlHtBTt5ZVh5fGGb785RihxFGqtCim3Ew59+HQ=;
        b=LRNWlK+ZDm10mFtjbBqDes/Odmmt4DhFZkdd9WEyV+ydF2IjBYsEQMkFEeW3W5WVcZ
         t7KxbbvurkMl2y0i09dF7RKn090eqTV0CoXnmnPmkYNAuwNTlrSd84Frl09aKFuZX5id
         3rGpCvqHrpMU2M/1mXbt/pMxF34lOzPBND634NWUb6rFj2MEJGSqypLspZfrfKvAVV+h
         6VDlx1aKM6n6cTMAt7bjNouVgR+551iUpt7TcGnmusWcOeHL3w9HA8YWPFTBRnq9yS7d
         HCL+8kVKvJRA25rEI9MEd8zVnYlCVC3jO6lfLlGxWxqXIvTP31ly6RqhDOmAJSiq22DH
         CTiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797554840; x=1798159640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
        b=R4HpjL8LB7S2SKYGU3T4Qq7MaIwkZjKZ7CbmjlWQimUAMHM/HiSRyKDQaQdBOnbEJx
         r3/a11QyjRPGPWxD4kJiarxhi5zXBosqo7+2RqOr6MVO7bq9uFfirpoTNqp1npCTVZAf
         Mo/eDkarsu8boKCrZxFz74qkxva5iFPVrBDfDTpUARXAFvFv2yhFAAc+kqdUlTCdeJB5
         Go11BLx/whxqQ0pgBVj7aRuuJJa4l0VAlQnqk7ncAAAg3Uaedf0I4KL0Z5k7MoGvKMkJ
         Z1YGn8qB0DpJEtAfR00NG5ByGqra4qH8XEclNPId5wDMZyIOpr88LvvV0hhF7mUbMF2l
         YX0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554840; x=1798159640;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
        b=LlIV17iBeuFvVAO/gyx09RZgjl2z4+AtXS4P2g2DtCd5pnrG8D2zZLiE+br2/i9AuZ
         qkILbr8ACGeThRsvMCCdbzB5k5bT49rs6st6kenNZqhm293/O//3K3ScOzw7jwMxOePv
         byFpDWGByYivuXqI2Dc/SBBXRPYzybOoV3inxecdJm5RW86/ckWdmTOvMgsY7O+QltvN
         jHdEJnFDwJo/bQhB8RkV5voJdL0B9kWR9AY20nFaZNyiBE6s4yvRuAjjxrZl86Latua3
         fyaFl+xNXNkdK2qQplt5XuFVblM1t3YsXIOYGcNo5VLpjjOrJf3c4dfTtTKxkpuyYXP5
         1dwg==
X-Forwarded-Encrypted: i=1; AL+hErFS7aKpXQmAW7j3FAGYPpBclOINl+94f6U1VlSqzKD3JQBxU71yc+mtiRvHvYEuGLYbRFC980PKxcEMgJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn2+E2VoeuWZIZpvT2DoQW0VYNePcyyFCLBgF6SlJ17/midNvJ
	NhIwLAEd6lMFqnlxToX+m+cpyIHQhB1IdjHfOq8p3sc/7wxRZuG8M4TPyX3jUVMOFk0xXahRPul
	iTXkrOJ7ae3ORWZPHkC6EgfSlXnhViQz3rqzmo7y/
X-Gm-Gg: AZFdTZcfJp74Tvbd+7A/oXD1bOCOpfIfEY8y6+N88f14v6KmOfNAQQeZPrlD8TCQ/WZ
	Swjm+kJRKAS46UkPvoTAzFikIr5vR2hG0sU3vGmXg1eRdQbxdO6CCyMq4c6lnL0aEBbzT9RGDk3
	q9emagVOjxTl1vLgMjIPZfo/VtoBu+aw8yZMB+X7+3FVlUONfyz1n/klVHSmsDuGvsSGsKQpsYM
	e3Pt6aPXSfUGpNGVfXzzHM1+SWQAsMlll2ic5I3tq11coqlp7BqG8xEvHY3CNstB+eAzrtp1+X8
	S2+Nf2gakZjazoGxHnyyuyO/Knm9sxO+W9RXqsc/jFmGVwmRFuXGqSVUUNvKt8ohE95UJMZwhF3
	7xKSserZGwS+bozo9rzAJYX8tvvrvJ1qA782FBmkejkS9PunrGwcQPkCoRkeOgcOokqKcc1hnTw
	HwJwdXKj+p9JlP4zvxgGd+pN4CP0zXRrpexcybmKJOuW15
X-Received: by 2002:a05:600c:468c:b0:4bd:a6ff:a2ce with SMTP id
 5b1f17b1804b1-4bda6ffa5bamr21635e9.32.1797554839374; Thu, 17 Dec 2026
 16:47:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217234536.2274583-1-cmllamas@google.com>
In-Reply-To: <20261217234536.2274583-1-cmllamas@google.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Thu, 17 Dec 2026 16:47:06 -0800
X-Gm-Features: Aa3M54r3f-fvKQY_5FT64MDFXJcuq00_A6qITPRyoJZt1a3WENdZInem6x_jGqc
Message-ID: <CABdmKX36X5iinFbQzMxoZXsLTYw8my2QOk0Fx7Lo_qVA5NsGUg@mail.gmail.com>
Subject: Re: [PATCH] dma-buf: system_heap: unmap with DMA_ATTR_CC_SHARED
To: Carlos Llamas <cmllamas@google.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Jiri Pirko <jiri@resnulli.us>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Jason Gunthorpe <jgg@ziepe.ca>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Leon Romanovsky <leon@kernel.org>, 
	Benjamin Gaignard <benjamin.gaignard@collabora.com>, Brian Starkey <Brian.Starkey@arm.com>, 
	John Stultz <jstultz@google.com>, 
	"open list:DMA-BUF HEAPS FRAMEWORK" <linux-media@vger.kernel.org>, 
	"open list:DMA-BUF HEAPS FRAMEWORK" <dri-devel@lists.freedesktop.org>, 
	"moderated list:DMA-BUF HEAPS FRAMEWORK" <linaro-mm-sig@lists.linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:45=E2=80=AFPM Carlos Llamas <cmllamas@google.com>=
 wrote:
>
> In system_heap_map_dma_buf() the cc_shared buffers are mapped with flag
> DMA_ATTR_CC_SHARED but system_heap_unmap_dma_buf() unmaps these without
> attribute flags. The DMA API expects the flags to match as explained in
> commit a34bd60bdaeb ("dma-debug: Ensure mappings are created and
> released with matching attributes") so pass DMA_ATTR_CC_SHARED to unmap
> as well to silence any "device driver frees DMA memory with different
> attributes" warnings reported with CONFIG_DMA_API_DEBUG.
>
> Cc: Jiri Pirko <jiri@resnulli.us>
> Cc: Leon Romanovsky <leon@kernel.org>
> Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap f=
or explicitly shared memory")
> Signed-off-by: Carlos Llamas <cmllamas@google.com>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
