Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144355;
	b=tF1n5F7iKctgSC/+CWGon2ucwJV1MXj83npaTmCuMJMdCKzdlQo1Y5rsEkrcmg1BTqDL
	 +oZl/WvSSGFjb+RdeUWdgFRC+ej4ILbP/W81RJgavQArGk7u6XxdzIu25Qhoa8EOZmhSD
	 fuPOgU/4fS5usb8EUBxnbiZf8Wtmat5//75sZzx731CngdYCeKw/usRDEjUke8ItSg+Y3
	 GP+yslFLX3vvEeXr4Q1sfFFf7MNelnidALiedSBEfT31bcPZsJj3SxBmghL+6r2qddqt+
	 mLIWzvngsyRYiFvb8bO7g4MxvlGvxGTbm3nh2ZtMtCAJ126gevWBClk3JNAKzYpB4QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
	b=pD8Wdknuj3qymiLYH/KzUuDynjrTq39vcyMR4ZSn/UX/3TJ1ckPJKVXJEDA4lm0+Yl5Q
	 BeupGjXINrdO8R7q1ioqYyCz1DvLUfUcZhwx57rTJkqJPBhbDuREZ1ad44I7/tByFIzCm
	 IU/6F7TjaLGJ75O68qS/GuU8FyUJu7/D8pGaw5nWPfUhNGNilc5e7oHp1TGlLykPahVsh
	 56WsjdKOFNLqk4wMgc7Hldb22mEZ2gK8/e/qAO2whQf1xfg2wyCXfsyDo/ehIk8HsESvy
	 WuraPlScPMB7ydH5/CEQ1JHngppLs2nlIEVU5R5vnZfSaR+f2zfjiEIxz8NxOCK591Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=EJNeQ03f;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFA3606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFA3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=EJNeQ03f
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so13708855e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796144353; x=1796749153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
        b=EJNeQ03f0ALuHOiPsXkedWP41N4cn80x+/xQA11uXIv+T9oM6AsbdT5NyHuXsBrqFA
         GcOa+0FhSRbB0TjqJTk51Qc/7hk/YQviTJlSlp53MS3xVj2r1licQDsixf4rlPKeWfqf
         PbIlgaCNIzzzmUXTtSLkoOjC7YR0RBSlwLQ59xIh67pRjtAsLqn/iQUUBjLZCTA9UUPr
         8WJqtiM9um5DzRw7eeZHh93vtfDMHduwqe2RW7qu7wF888CYWFGiWy2VBbu6snqpyJVS
         We/PZXSXOh5BucCo6y5WF53YYSLW+lJMq8EgSf4w9I5RMDAcJcyfjs91Upye7Nuf9hTX
         qdqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144353; x=1796749153;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
        b=0z7PlWDvdOWoJJYA50wCK9BcU6kfEk5fggISgJtWnxkFttnOj8I0TvXy22y3B++NMb
         Yfev0XrjXkqPbp/H3q6OQn00KoYfdRH3fo2j2Xj465P3fY7nTVejmqH4b2EhIeAgZtpy
         d81HpW6DPl9QzjJs9awt/ZtclV+9N0or40/5ZVFESSZxqExs3EJWwiPNC7UOwCkH59vo
         pveTn50BiE20+AgJXggVHhbm63y24EyYM5li7Fg1dRH+jz35Gu7jyU1/lFCc/9FaYqEQ
         +XEO6E7TpQG6+jzIUgEwAKEn3h8H+F4+hef1iLtB80P2AfS/1+Q72oTU9YA+C2Ikj5Qy
         6bDA==
X-Forwarded-Encrypted: i=1; AL+hErFS4rIWV7GXrgUSLFLusd41n4lOdEUOJtb3MRLsleSeRnpDebvCDY0pnVd7V0z7hR+ZmBldsoxP4dmRgWc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oZDPwGxtPtivqIzHkgo5RBw80voOa6GGPXa1Ey8gU6AmuUotV
	hN4DbtSO8+7TcaDhUY/n7jnrXYpp/tEwxiCOBA/XLNoSPAG0TMhUl4MPmntk60/hivg=
X-Gm-Gg: AZFdTZcTES+T/JtxJVuXjgbEvh+dJKXnnoF8N6vwiglDcujs5TpYRnyN/4WUkcVwoxk
	IWhLU8yNyVxElcslgJyk2o76a9c9/6e5ocfjOZ3r3/Jple3QABuXGLJq18KrzP115liZBYjJZW8
	OQdP3Le1l3HLC+xOQzrCiQETZtCIqK+zUypwgZcvwjHzXinEhcJeceappdjKssBAscrPyqgqILr
	z2DF4ZLacGhyItmcPFqyXs9pK+mCDG4uY24+G2Qx88Kc9m+wmowX1ebQeK/wT9iHpRgxT3LJ48B
	ezDt9iyKAUB74Zy1o0Q9yCwEam4WgN+NZ0qknGhUE0xN6ZPpNTmiHN9NPkxhPS5k3xt1ONxa2rC
	SqCyviYGwoz12kO8u0z0yMJCA+VzeLq3uqJ0ZJBKceIfl+OPuu5UKBeD4vPQxfSDbreyi8SyaBt
	g//Lr9ZXYRb/IJJqT8KYUFCuMihGkyPnyp0o0aZlsnP/GcX7qsCfmMYD09PvRcToBCgUcFFv6jB
	z+OMCTK6VMKnR9O2eCQqmBJamqZYOgSKWaaUYnENg6fzcZEyPW6aUysEPAZpsWN0fVxa5+82u6a
	EraLd888byw03/ZOobI9PvGbPoTM9uBUEuhG07MUDZRTm5hjbRW7NFwOzFu815rP3vp1YFDlboO
	iCQ6l
X-Received: by 2002:a05:600c:34c5:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbbf7ee3c5mr203063165e9.2.1796144352845;
        Tue, 01 Dec 2026 08:59:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1080082225e9.14.2026.12.01.08.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:59:12 -0800 (PST)
Message-ID: <8fbd5150-50cb-4092-b28a-3647dba61d11@6wind.com>
Date: Tue, 1 Dec 2026 17:59:11 +0100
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
Subject: Re: [PATCH ipsec v2 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1795797791.git.ralf@mandelbit.com>
 <3c91d1fc49e074fea1e87a7fdb8d4157fc42b342.1795797791.git.ralf@mandelbit.com>
 <2027ff78-c342-4ab2-a289-c343f0c4a457@6wind.com>
 <20261130165103.526794-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261130165103.526794-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 30/11/2026 à 17:51, Ralf Lici a écrit :[snip]

> - xfrm_policy_delete also runs from the policy timer, in softirq
>   context, and for IPv6 the bump is fib6_flush_trees, a walk of every
>   route. Policies that expire together would walk the FIB once each in a
>   single softirq, and both policies and routes only need CAP_NET_ADMIN
>   in the netns. [2] turns the IPv6 bump into a counter increment, but
>   that is net-next.
> 
> For the last one I see three options for net:
> 
> a) defer the bump in xfrm_policy_delete to a per-netns work item, like
>    policy_hash_work, so that expiries coalesce into one walk in process
>    context;
> b) keep the bump synchronous, as in this version; or
> c) leave expiry out of this fix.
> 
> The first option seems the right fix to me but let me know if you prefer
> a more "minimalistic" approach for a bugfix commit.
Ok, let's try this option.
