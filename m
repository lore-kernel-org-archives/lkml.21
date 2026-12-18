Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587387;
	b=hN9Cz4dp8lkM7F/TezMkKKTHboB7kN35ZLWS9TH7pfGDlNK/qDrTA50Lt9owylJvBJ2o
	 TnfMhQhEr8uqY6rCAfXemRa0uJ9gH8H6ucfM2f18bh2e4ZsmzU8oRutV/eB36QUUw7ZDx
	 Umqg4R9dp9KgCP6EXLVa3re4sVFsUPuMQJPtBDKg7wR3LptL7SoXuoKVj2Fq7wUKR/hlI
	 dF3xfp6nQW9riemcoxWRWYkXZJbCd2qzzDCATcdI9HUw6N1LeklWCkIwZF7yQthi8ciCD
	 jq0sZrlFd5ZDhw79NgLcivut7A3A4PunVujDiYVljInED1M/zQ6LFjKAE08vovKliPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
	b=1Ke5UfvVzkaycz+49Rf7vecBzvB9fQAoGBzCHHoZ1vZPUWZiBmj/hR9aWO3tctY3Zqq6
	 xpF051A2VNS1XPvwi/W8iglWXAvgoxpTiRER6FQXnBmMZ/YIz26+avYFSNAhPJRNikjii
	 yAkkhKRvfRyCVQzrg9ZWxzg3OpzZwwekyysPgNHhUTQVF+Fbdg+u3yNXjwvVyaKpWF6Jz
	 Xo10oBKXRrpzOFfc2P7naU5f4CWgfoip6+4XpK42Hov7W6olwl2iAAgGCcytleUsDw/YG
	 ea2CKH9p05NK49dciVkeQ5AbE45p4iEryLI1hAaedopUKgqM9eeFwXanPzLAje8ghNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=DFltBYGg;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16696606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16696606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=DFltBYGg
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eb52069387so99740f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797587385; x=1798192185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
        b=DFltBYGglTcFJpOI9f1yaNUdVzjAHGsR7w2Z39LdxPZ1DZKeeD9MOvNzksrBNkG4NQ
         9tCda9f8W5oCodyOrb/iQ34Qx4l6SeqEfAzfh1qxa7xBWKHUVoai3MNn0Nkevc3vxd8Y
         7hJJpVI3BY0useSsOznFVWy300WXADWIrwB4uRBxFf4Z1oYU5o3sHI+D/g1WKkewDGXu
         6PO1oB8dFnGfFH6jZiwwdoUf8nKCdtv5/E/l4tTgL+/LIgslVky3NWbADDeo88eZhf30
         z8MXz70J47y8a5I524pOGNM7dnO/co+HwGuqh5zCiB2c0PPvSa2qkpSVqvYU23MB7cue
         yAJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587385; x=1798192185;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
        b=ch5vUCBNz7n7RWIL/o7n7MTo1JVj3IsUo2NjK5YkwqnW2gwW1YmfSia9Pu5epOleqD
         b73nAvknaBKkP3IPYZjmGj0utBBgPXGSIc+btmnL+5sWPTaYziZ2ftQyq71CXaI4tSQT
         nCKfOG7Y1mgz3SCWDIeWwE/DPeL61H6tXmI29Vxf7OxyipOOUAbDwhgB2ZnquSMporfv
         c5zLvwF3S+ErvwR5sZzpoVmE0Zt5BhxOAqzO9ONS214wCYBqOiHFaa78ztl+zA9WX8nX
         zuuK0IPP68Qfbzd9YqKZuc3BXdxCNg9uAgRvqsSFeemBE6ZfJljxzwkYY/YFYPwHNxpW
         3k4w==
X-Forwarded-Encrypted: i=1; AL+hErHO4Bmrg8If0fdwgqxJjqRzKrEA01pDYZy0Zv6nT4G6VSOtwFCaogF5/3LnSny+xVZgEzvDD3nt1Yxf4AI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9pOrF1qAp2mmtyjiGz7JrMdVir2jTIExYLkWUPffHh6kr4QMY
	CY7V0iLzeKiiI/TdBM1J2LaURKLSuS4igfQJoZ9tyMwKzhXmdpgF4djfE7Hm6sS5SUU=
X-Gm-Gg: AZFdTZe3S5jMPZa2eTrvtiV89jVBD9fuwQQpVPng04r9nflIAwM8lgnkSqMJYWD/RqT
	nxA55ZnVYIb80UIsj6H1rcNda0ByBVXF9S84nkfEhABpw4hr5SOSi3c6z1NYURCiHRW6fbY7UYj
	/4cVC8IPPGCmK+qLZNr3ORagzr8Tth1P+IBndJFOZmSXPiMnF5HXqAjzckY/ENKO4hS25i/kLcI
	Lb5yEmIMsHI96D+EhCDDLXV19+DeAeQWAJWa+t0YTvs+2ro9NJFaclMogHPtGTMrGxWrqx3OlxM
	tdFjTHDnAxbUvxAEdqDksRkAuyKj2EpKwBYZL29OINbThu0sOlWbcvzH9xcW/t9wSeJgI+226TH
	8q+r96FYH5DJaNUk9yd5jkzdR87ZLs7GNGyp6pG2/aMwRsUVgIwB0svWnW/WDHH1E+vkpJYgyAH
	GQ5NN+Q1oYSRga/49TyLE2y1a6Bl6BStQR/RTGDBOPWgijrOWHhgYItfZzK2MCGv8717zQv272j
	vly573dru2f2TbnHGs/zMhQBUCWWuCaDoUySksTIad8jIo3qjZqfnAkDEjP+leSeMuIby+MxeWT
	/TkwLSbA2yZno/pzi9Eaal8WvRB99gHDJmzai6fPE+RGTJ/pPs9Tl9mC8huadQZFvQdtbLbUeLa
	9bFDA4BWvIgSdid3Y3sA5+WL0Xy/VyTX2hWOWLcDSCsgGl3bB
X-Received: by 2002:a05:6000:24c1:b0:4e9:c2c3:9a67 with SMTP id ffacd0b85a97d-4ec1e13e517mr8511931f8f.4.1797587385472;
        Fri, 18 Dec 2026 01:49:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19799717f8f.19.2026.12.18.01.49.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:49:45 -0800 (PST)
Message-ID: <10beb8e8-a00f-41ec-93b6-9d57006bda8d@6wind.com>
Date: Fri, 18 Dec 2026 10:49:44 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec-next v5] selftests: net: add a test for xfrm policy
 removal
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <20261217100133.209580-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261217100133.209580-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 17/12/2026 à 11:01, Ralf Lici a écrit :> Check that a socket that cached its
route while an allow policy matched
> its flow stops sending in plaintext once that policy is deleted, deleted
> by index, expires or is flushed.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
