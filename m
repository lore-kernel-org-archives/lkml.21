Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421333;
	b=MJPWquaaSKWUM9ZYcJrsSoK0vdYfjexQsrLwsnthrnQpQ8Cbjg6s1pzSrrb22FmU8glt
	 yVikAcpw1MgvwkyBChD47gTxx1rsPJZp7GYDq4XlRal1RKbmdfztMIFSf2t04nNyxQsGl
	 uHmpkLD2K7JDoMYEQzoKv+MPyr7xqUqhXzkY/nmSmcPpVG3CizKzwwx4avjfclNm+Nsz4
	 7jOckrC9JkATix1qUnxq7rBLH6ChtJEchI1V2KHaSBqpBJdf22ZLA/m0ilt3JHmjhkjHx
	 WpPXVfYs378leTClzahAE8Whoce5a88hHHRj0KAkcnZ7hJx/AR+wtFiL/0vUJQGSiDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
	b=PbOtC7ds+ZOeb7YRwlFv30xVUvJlzyQw9Jwn4Na+6JBSymiOe4c8yz3y0VjpJZZTtLHE
	 HqGeTwZO5HJMzCq+XPOB8SpIV+DS+nyXNGCbhEOTqHhOioDg3eL7BVEnNZHp+2aLIGnYc
	 JPynCjQuyVWYO9z8ozFU5r6zA0AZ3Y8B+h+bVykNOPSWiS/EJD1C2eACcPyr/48CIs6ez
	 oRtjHqLJoHHOtXLI6E5QF0J1ncn/iIh4aE0Kjed4cs2DpjOfpMGkiK8TDKOz98VjN3h17
	 OaXbFvx3XwZqRoHg0MsLzWNBw35bu9yGUa/w8lYRb0iaANIqFZvLK7eMdBk3tXIO2yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+tKHD0Z;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E492C606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E492C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+tKHD0Z
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1165136a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797421332; x=1798026132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
        b=C+tKHD0ZWK68Vj0LSbbYbmK0M1CSZtSjD23GFAFZU2bPKE3K2jnBX/ZNLaalw4a+Vp
         7TpHw7UIWHwIagShdfrS3k60HSFm7ouM8fcZ735DFp7X/ygGv+uuBX36cyo80OBuAmfn
         LM0/aqwn38872Dd3lpYtv5ztu2GGdFymbfUxDFNnUIDZQKm6Gbs3yyb0miy2mll9ohCL
         evelVzgkq8nWWOqrnug/XsUDYhiHKwVY/64SWnDGY1Nt7QOvCIX//yLMVJvTISRvstBQ
         lLLqzE6CtIbvBJZVBUKpTmlzLSoUnUc47oamRDbj0P2YlIv8itw2E0QSKSeWZCJjHIsg
         PzsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421332; x=1798026132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
        b=r6iQL2dAMcZB1WZVh3xSdFYz3MIVVo+LeU4xibsta/Pn3hi0FRTukTUWPO3E6LIZ88
         E2iS+bReF3lBDMC3z0Y6VUkfQqy2gawWZJBzE9QlC2ft6prHiZdSHS6q4avEFpleC2rs
         gudkpk36RDbhRiaU4N+Pdi8HcQ2/fvcp3IqyilbUx4R+6w/JqMjSPUhie01d2WJ6U3Kg
         5s0hPhEJazLjG+K+J80Yl9tCL2OQAnDGZC67uRJBxD6wV9w21ajRNuf0Qhm60jU0QxvC
         yeDJPgSAtMUkOhi4RzY4bYBowPqNFugKzQz6t+jwm5lcZeOnok6Bwc/BmPf47Ir7FwDA
         OWbA==
X-Forwarded-Encrypted: i=1; AL+hErFvuX3/rin5vmUcgnLZNZIb1BzUPPY7oKswR14TzTTGLgsv1Eq9cu8PVBD+dICORbRpwcN9JgJSN9A3p14=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp9M9QgYp/yAQlPjer5Gue/2GEKCiPfVnae4mLf32FKxPyHj/Z
	nyAzdddPCyYh1guZ55hfsBZj/4BcK0OSZ2QKthLq2OAJgVzredX/Zpii
X-Gm-Gg: AZFdTZdH/d4u+XVtfIfuOIemRUyOM8qz2tIKQ+WKdioDw3/rcbhcKjGp3z5pC54tHID
	XT06B9lUVM1pniQub2lf+3g0b1wZ+gR6I7ywPceENqlkMKYx/qZNQrXN125U8R1ujJzD5ogJR49
	y+UfM94lljPHfyLo6Mkxm9EVEvpYmFM33MKs5dCoF5xwOBqf2uH1bFXVwBwXEDfvIu1ZI+3wZ8B
	lnZug3TsfDCftF+TM0dq52uaGxdrKfau+pycoYpi7xZNeCriT0irN0V6qNb3r1+7xsSLiP/j5x9
	sG7SDlkpbGeNe8B3M80i6+ifmTw9EE3sjBSZx8+R1YGgmyNJkOmiEQgn8xiEqaf1Ono6z1SgyRP
	qTm0vk8PLjVIeFypaYge1Km2QO1bSNNuf9+KeNAIsmH+hj4S9BXBSi6Brm7RcnKKWG4kKzSza3/
	VKhHfSChA0juortqf1hasZN8EiyjtsQdE54VRSCZvoDrMEfAjX1Su8LPSLlr/yB01CDEhd4Shqu
	ZFmVIVOOcAk5p088N+7Q1vZywlN4aQ+T1N33CeC75Pey4G3859LDFTlRr07SZibY9KMc4wm3EGQ
	pWyM0yzq8u1/5CipWLtOBMSlCPPpIB3pWkvWFWtfvicQ5PuZJWn2wNKXamj5E/eWS1DQ3JqiCAz
	RFAZv7eVAv/bDv13d6LUz+6EwZV2HDewXItjBC74+ylI=
X-Received: by 2002:a17:90b:2544:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b94602e684mr2363446a91.18.1797421331924;
        Wed, 16 Dec 2026 03:42:11 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm9715067a91.3.2026.12.16.03.42.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:42:11 -0800 (PST)
Message-ID: <6e266823-66ea-4f9f-b6af-1c3cef0c36c2@gmail.com>
Date: Wed, 16 Dec 2026 18:42:06 +0700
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
Subject: Re: [PATCH] crypto: sun8i-ce - fix comments for struct ce_variant
To: clabbe.montjoie@gmail.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-kernel-mentees@lists.linux.dev, shuah@kernel.org,
 skhan@linuxfoundation.org, me@brighamcampbell.com, jkoolstra@xs4all.nl
References: <20261209165942.245898-1-woradorn.laon@gmail.com>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261209165942.245898-1-woradorn.laon@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 9/12/2569 BE 23:59, Woradorn Laodhanadhaworn wrote:
> Update the document block for struct ce_variant to match the current
> struct definition.
> 
> Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> ---
>  drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> index 468d99bf5bf6..2404f5c9b106 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> @@ -127,10 +127,11 @@ struct ce_clock {
>   * @op_mode:	list of supported block modes
>   * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
>   *				bytes or words
> - * @hash_t_dlen_in_bytes:	Does the request size for hash is in
> + * @hash_t_dlen_in_bits:	Does the request size for hash is in
>   *				bits or words
>   * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
>   *				bytes or words
> + * @needs_word_addresses:	Does the hardware use 34-bit addresses
>   * @ce_clks:	list of clocks needed by this variant
>   * @esr:	The type of error register
>   * @trng:	The CE_ALG_XXX value for the TRNG

Please drop this patch. It is superseded by 
https://lore.kernel.org/linux-sunxi/20261216-hmac-v1-0-c8228105579b@gmail.com/T/#t
