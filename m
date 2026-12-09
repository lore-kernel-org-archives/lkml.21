Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796782855;
	b=DR7UwPghaUqq7o9wK9BMa9RmEqFao7RBvissRim8ap35FWbg8s+G0hsI8RG+W1OjiOoQ
	 5uJLaqdLrJYWBVxglJtu9TjyR3bvhXB6X3awjUMq72tXKEaLemrFLxxK3QcWHR1kxZ1+O
	 zTDOqkGai98QxuzyFhoGxTWHMRZf2SChBbfZkXsOVnYZeJspPgI1RlqXc8xxThZ8AjEKt
	 lCHHMTMpHottCRAjjd3C6hF25z4CxayRIqwaOLDPKRSkJAHqXbvsXMrkM4dj70/4CUy4d
	 aphNitvhdGDus8XT0PZgTdIcp/VpQsuZjaFZQUrfVk3AYnVtVX0wEYC1N/VowcmELkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dsqyr/IJtN/1oameKzVqH7xr7A5f8/217Mr4eyUHhK0=;
	b=44UNLGWWOziLF1TGuM1/9j4S3msy9EijmINEDJl9AD5RcO5JcoZDZ3voJtAKAqy5yg9k
	 pTKRhNdudNWN+a2X6nAJwB2B9H3rGHeDCZkyddx0gB1wPcTFQjOUJTWQaUx/P7s12u0a5
	 emr2CZVEUMaF1KKN6kiIqIjpObQIVHw+vYB2y9J0RlSossVgwK+4MBn5U021r2GQd2v0I
	 i5uIdC7SHi6F5x4p4XXO0rmkQq+IjRK56jpmKvjt3dwAy73XrIxNocFxK+1Yj1PUNOzdr
	 cr8+OOywIQABb3SR1hiVrkIuHio1x8vR6AVh3XZAj8z+nT4FjbjQEOf51oZp0xxQ/Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LefhjOR4;
	arc=fail smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3E8606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D3E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LefhjOR4
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c521de65d01so56897366b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796782854; cv=none;
        d=google.com; s=arc-20260327;
        b=csZCOo8Ir/YmmATEcwz8nn1Ht+OaRCHWmYHbwdtBxseU8Y+jxYWl7+bxR7GBQwjiNO
         c5NaXft18Ab9k94jLiZrotpUyVT1yoozAL64t6fq5352uZwhyMH3zCOk5gCrH+1gEjpg
         T95yueUiy4TqNjfVbT+K7gRLYCmHiDeTZ+f44iMVQbbV/87pP+8M+zRoOAjDStPMnahM
         /YJujYPzxHrlVWu4jdJOM2onno1hCGGNvR+ZNNvpQMc74Q2DYPr6idzkHPln0V5IJzSy
         0i4Or5w3Q4aBbi0Ec1V/dqGNLPI4i9MMCeQ6k/gatpO4CI/eJMASafwj2SISlb6MGy4r
         7QaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dsqyr/IJtN/1oameKzVqH7xr7A5f8/217Mr4eyUHhK0=;
        fh=9RFJHdUC2EMHThhYiRucIq/3Cco6omUYgS5I9D2IQZ4=;
        b=KaBhLdsFRAiIMWrp6tGVjQKrSWrDXdRj/hoNQQVxJpx4+oXOEhn+XgzqYOVtNTC/Vt
         Ijm2F7T/1baDjbGo2wf7sJ9EJCPVaZLeLI7LBf4QRWEtWMQ0EGi7jogd2Aw5waoj1kDj
         WUeWQ1GqMW9J0HoePWHOm6F5SriHntIG0unjudCd8PPszWg3gnDHh11aKEt/kCza++Ej
         BDmOgKTXHv1R9gGyA59llXHdwNj8JTRrPj5l66vTFDRZFTmfxaRrVzCASjrXRCRn9LiC
         BlpuudM7YarXdE186IwRlvV3V6qxnfuUYlTlfQqTLHkFZYGHELdWe0+4mFDpZuT1DDpT
         PM5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782854; x=1797387654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dsqyr/IJtN/1oameKzVqH7xr7A5f8/217Mr4eyUHhK0=;
        b=LefhjOR4UYH4g+J5a+719kNItbhEp/WlX1mYBZps/wbXNjVIyjIGWnuC96u/sbw5eH
         aRjAQbo9WbwDlMUNmkSrhl9rG59jTwt3LssAgS2sz1QegqxY4xBOaVMMsnpmN1tZuz10
         X34t9baK4N6Wnir+v3H4b7/dJWYO3RB06l/To1dqvjmMGnKiO8arU9slfiCTI4YiTE8U
         Q4HEXrsyg5PswKBfub7FVHblw37H421kS+kvewC4Vd7RlSiomWTzCKs8kDZ63vnxB621
         ykNMbx2Vlsy4OJSDA+OC9vH9JotNXrOl8jPD/vyANFLHG8Py8scvutAHzCHDY2klluuy
         2RUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782854; x=1797387654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dsqyr/IJtN/1oameKzVqH7xr7A5f8/217Mr4eyUHhK0=;
        b=KviH66bWdmZ20JeiUk7EUpwjPKf38hctG8d/pzYwuBczMkGak19VftXTH2fc6rK8eb
         L0+eDrYHYhRrTJx4g99nNuKet/Vknam1M/AfhryST6/5LoMEKX3ckYXqMKsLwhENad8Q
         IUoweXbL2xmbNMSkrwx64WLOu44TcjjucVMdVmvu6sDLdV2HsqjE/a9MbpeFPVLVsYby
         2S64wA+hLO+SOml3SjopIX3PYr3ggMCg5OC0FvZRj8z01gQEUwNt6C6Xn7d5StfqxzVS
         YfYi+MdWTn9KMECKmlQpxsWRThRvgAJmTHj2Ub5eT7cYRMPvaDloJvkFW2HRtOfvcYe3
         peMA==
X-Forwarded-Encrypted: i=1; AL+hErEs/8xCDoqRYEomtJnCgBkoNXuSFnuFhAeXMaoDMVYDUeIuG8O8ubLfMnbzZr9rAbXP7KVR81kydbn9tlU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fk84sDOZNX+ICgzg4Q/pMNTs9C5z83a4OSMu2LMdGaA45av5v
	6bHNnwH4+OgOAwakxk9QqMmzx/8pWsRs1KsMIYFQSagFa8uCikU1dDS6nnGGgTtOZZwEurLEJQD
	d5B6+pt5KCGBa47LkgnHX9HPqdAjnJA==
X-Gm-Gg: AZFdTZcQrnyexUD/DQvI+p2npgqikaFYookgO1oC6YrUl32oLaE7D2qRTuas1mEdjq6
	Ip7K/aeIAq+l5ECWgtwx9bDH5rhwqji109avJH2MFq/2iqJwdmPIyviSukawjYAQvhgwPCR8w9G
	EilUxNBOjMDL48BXw9EtPQ8xFbPXq5EWlAIB+K1sGzm1Jwu6JiOludxX1gZKLiiMmNnuF98Lkyh
	z3Ur4IjW+A8c/8AAYWUzdvhs0MxiVf050p9gf7StV6v4XPzL8RxR8txwYWUQm5VyV1t0WYqHCJ+
	6qH88fTqIbLQ7U+T2ylyaIY+FTGyxZ4Yy8gPjCs7EHT6KHzzxx7pmF47LfpsK2mrz4kfFLKKBFL
	F6WslumlytpxcKbZ1gdcQ0Wk6vTVmQXjf8Q53Flu2TH3O9jn+nZVir1azq7fh7gm3uA==
X-Received: by 2002:a17:907:c22:b0:c51:9ab1:d1e8 with SMTP id
 a640c23a62f3a-c559661e13bmr91831866b.47.1796782853916; Tue, 08 Dec 2026
 18:20:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125194951.19072-1-matthew.laux@gmail.com>
 <20261125194951.19072-10-matthew.laux@gmail.com> <axgdS0p-KFKxq3xT@mdjait-mobl>
In-Reply-To: <axgdS0p-KFKxq3xT@mdjait-mobl>
From: Matthew Laux <matthew.laux@gmail.com>
Date: Tue, 8 Dec 2026 20:20:42 -0600
X-Gm-Features: Aa3M54pYJVmPUsMa7nHQ629SmoF6AeTiyMVW4mf-72j80dJnoWgoYXlyAb9659g
Message-ID: <CANkyri_QrYR62ksq9kuFa+Zz7SpZSL1s7cYHvg1nKYDvxOnnTw@mail.gmail.com>
Subject: Re: [PATCH v8 09/12] media: tw9900: allow board-specific register
 tables via platform data
To: Mehdi Djait <mehdi.djait@linux.intel.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mehdi,

On Tue, Dec 8, 2026 at 9:10=E2=80=AFAM Mehdi Djait <mehdi.djait@linux.intel=
.com> wrote:
> If you will keep having access to the tw9900 hw, would you like to
> co-maintain this driver ? Help with testing, reviewing is greatly
> appreciated.

Yes, I own two devices with the tw9900 so I'll continue to have access to i=
t. I
have some additional improvements in the works and would also be happy to h=
elp
test and review. I'll send a separate patch adding myself.

> If yes, please send a separate patch to add yourself as a second
> maintainer for this driver.
>
> --
> Kind Regards
> Mehdi Djait

Thanks,
Matthew
