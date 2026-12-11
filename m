Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990909;
	b=tJtJunc0hFuytYlRLgibgzvgxJohTE4Tz/Af8q15AdzjJEH2Hmi9PPFE+o7mLZpkwd5z
	 2h8JB5URqkRx38ez6/bT5GIHV+d4rpg0PJMDnmmP8Ud1fvNVoqncAfHpW9XDWtxMs9hTy
	 iLOytchHEw5PFkvhhNdJqqOEcs77wroxfmdW+kPZyo5HFv5Ny/83dUJngJlZqnHs1IVjL
	 4I1lRUdT49wcKZip9kNLNlpLtDsTHKejr6O1GNaIEVkkOY8WuyYsM0MUCyydtozhoxF/z
	 OOBYOmMGg2oJ9jEqloZ1fJDpx2i02DZtVNGx0iEJqu5l+6QoO/TilT5hQzB+jVDzVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
	b=ePAjklEBEmKlDk+sp8VwjB+Gqzq9745GzmpThw/MPnbcTSfHMmXdKY2NFM0b9Z1JGLdl
	 wqx+J1grw0QFoFQdudANpoZ5GgxGFJP7cEqleyF0BHNZdvs40sxB18DnflS/EeWctWD1q
	 lvbPBedKMFhjvzLODQ8KCaeFUg+7EZZNW1t37P0tiLXw9FDs2Pu1yO4uriBTB5vPw1zUm
	 +RYmpVkPLxUIAeZyzNmF+GMscsyImmUKKHfnKe5LCQBTAjs/tB46WLqBYvQdrAUnxZ3dm
	 pHm7X446hziFJBMH9xF3qgNf6ZjKqm5uPWTFHI2G3gBppjQJhhRhLvY/2/JyAz7BjkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWe3yTcA;
	arc=none smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F982606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F982606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWe3yTcA
Received: by mail-yx2-f1.google.com with SMTP id 00721157ae682-8b70fa0f163so2033197b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990908; x=1797595708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
        b=uWe3yTcAdE10AVxPRTPish+M6uND8waLHavc0UA0ClUf+c++lrawg9rQHpPcLgwwLv
         fiPt01BrsJAljdBo8LggmMWGtUsOwUQsWOM9QIy68R5drYoTeOGBYOZ44LLJFz+vlfjx
         ejZfAwvr4BqTYFdFs9Y8yamGuU0GYlw4TyqOvUw7ffC+NoX3wxQDupOH3jxnJ2Slk5gG
         4NVhVp5TW+IF9xBGN2m7XFZNkKbmkklfl+k9M+jH1w1iAoXFimpnqVc/HrurcY0uwUxB
         b4do5qn5TbZh8YH2QHpUYy6tIxHulAcz+xwYC1IU4+P87bdE4e5o8i0i7+faVfo0VHIY
         UToA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990909; x=1797595709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
        b=jrGZtLV+Kn0A5eAgUYITuIhl4gME9tzmOSGNPE7NCkreT/ySfJcjRdMBTm3/Ac7TXs
         okau29dDfiKE3cCuOA2LWZkPxsc9Pn16jlLMDXnk+7xv6RIUla1WqhbXj5kEnSbAKvfo
         RTH9PYLrufInaQsl4tj9g8qexDRqWqkDmqKdkr2K2wr6/wAHqccegiH134cvicymxYQ9
         O4FYAqV8qC/pZF7qMpVroPqn38olqfajkn1U9E5BRjgX3CIKLF7uoV5Hu3jdzs76vq9t
         iF9EOx6JBTXWXpmX+1spiaIEd3idkiBHHUTz4f+SYpSshcXl05R3e64fW/gkpPAPM+0F
         VfJQ==
X-Forwarded-Encrypted: i=1; AL+hErHkY7nO/6ANR36i457VypUKBJWKNp8c2ijhnM3udn5xaY2k1vOjmEonjgBmejRkIUS/h123m4v+pjjjbwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uETe1/6C7wrCG/9QRe1XOZPHdcpGAHYz0+ANTxhx6IUj+EPrJeZ
	vcFvQe9wxcH0CXWfDJ6A/1S+ndkuo1mxHHKqgvBP0GpScDbKk5dCPWLa
X-Gm-Gg: AZFdTZeb7HBekFIOUMBDbiKunE9EHkjuaRwjP1sKT1KczW2pkU5lkqMhLCtQGFPuS+V
	bOOe4E94jfzJppJ7eomv8oj+IjYq+cPIh2Tcp6EPCga/7WhtRMhrRLPqwStjkZA2vYwF08P6Kwk
	Fryoy6r8wMvehHCWxjztqmrCnLIu+oGknyhzusCwICFjL2lXWvO67Jpee0O91knfDDdfgrnDosJ
	NX23JNIiXtkcYJy8jDFZWLPAhMErcRu4HSoYb7EHDaowXXth2vFdHjncn1lCN6umwBwT+NuHVvF
	wCYnbaH7YUgbhff4aZssU9eOwbZEB8IwHyI78MuvsuiW+Y0upmh4pXGzaz8Pbs0rQYKeiV8nUF+
	CAHhTDKkmfc4aEqBkuLJhzYdoE6gYglyu2PxHXIMIBGzbOVx1cdkNYYszEDSVksS4YoGTI/WEox
	kpLsTg87PBxgsUUv2d6WXee7DSITEJU0qwJJ5HczmMlmuZW6QEYGD8ztQLdboROpOx/tlQ0tfX8
	h0jRSD/XT8UxEZID6GJov9m0Eeo5VD5v0F9rlEOuZi6PD+xmpmRCcV5XpgvySggceN9LJHQ/gHe
	mIZZ7ZzS6yi7BB3PoxmXZUkGimDOh9Wqx7EBytXRN62vJpQoFR6rSYzOHw==
X-Received: by 2002:a05:690c:6608:b0:8b4:ef8d:88a9 with SMTP id 00721157ae682-8b75e9ab039mr10862437b3.12.1796990908500;
        Fri, 11 Dec 2026 04:08:28 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebffd57sm9270707b3.38.2026.12.11.04.08.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:08:27 -0800 (PST)
Message-ID: <9c3f0b58-1c9d-48b4-8aca-59b80dad5196@gmail.com>
Date: Fri, 11 Dec 2026 07:08:26 -0500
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
Subject: Re: [PATCH RFC net-next 4/4] handshake: perform TLS 1.3 KeyUpdate
To: Hannes Reinecke <hare@suse.de>, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
 <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 06:39, Hannes Reinecke wrote:
>> +    buf[0] = TLS_HANDSHAKE_KEYUPDATE;
>> +    buf[1] = 0;
>> +    buf[2] = 0;
>> +    buf[3] = 1;
>> +    buf[4] = request;
> memzero()?

All 5 bytes of the message are written here, and only these 5 bytes
are sent (the function returns HS_KU_MSG_SIZE). So no byte of the
buffer goes out uninitialized.

>> +    u8 next[HS_KU_MAX_SECRET];
>> +    int rc;
>> +
> memzero(next) before use?

The first HKDF call writes next[] before it is read, and the
function wipes it with memzero_explicit() before it returns. If the
first call fails, next[] is not read at all. I will add "= {}" in the
next version.

About max-len 48 on 3/4: the netlink policy is static, so it can only
give the upper bound (SHA-384). But you are right that the length
should follow the cipher: handshake_keyupdate_attach() accepts 32 or
48 bytes for any cipher today. v2 will check the length against the
negotiated cipher (48 only for AES-256-GCM, 32 for the others).

Thanks for the review.

Martin
