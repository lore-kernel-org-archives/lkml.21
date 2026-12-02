Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210958;
	b=lWOtE9FSGJgyRq61skRVUpoYRzG5h70qzkLnnflcuqFzYh0t0dKGNqDVRDPW8gb3v+Gg
	 cBu+Zj/k+FlV2H6mLTmcDHGhDJ/M+jnZ4U7NB0dtoZMlONtwnEvTCrnJsEzYHyPQgCsaI
	 sDOOToZnTh6rJ1xniUfAmi7BC1QseVHAw2dbWBrcAkPtXntiN+lT+Fzz1ZLZ16fxhA3IK
	 qz3pU4pJxQcS0KXyZwrkQBh1zaeId78j+tvw00OL1bOQq6utX6cDhQjYwYQJPJCOKhuKr
	 EtcYxX9PrGKeTU/uCkK8Rl+EU9sXHzc4tNlUDbVCHex6OU5Dj74BCdcVlwgEr5xEFvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8iUqX04NnvFSBERDtrvpbaG68K/PocNLYFQXAChqwr8=;
	b=U5MF6Gkup7Em0DmUICZ59By+W14//l9N+FZh2kkK+CYChhaaJ/4a2QwOVp3O6b2NYvKi
	 PvImentCHlLbpem/vSSz5IBsjp5uaJIw71njmB91XZIZYpUicI0bw6DkeIjQKY7o+8uu6
	 L4kkXhmCJqIMZoXQieupyxwANeKoLOyZNEtwlq+Wy5pnlULec7ldvlvE2ZD9gmS4HvKBK
	 onKh5y0QOlEvU4oFOQ5gOq9Iqz2fnGdhfXvllKltPIl7XAdA2hOHMk5HHY1OpUfPIJh1P
	 m9NH86HYqCCMswJRQEPqyrf8lhAxKEyBdLRyKkbpC25PROACjyS/4MwRzVTtIRFXgwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUxRNQfK;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FBD606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUxRNQfK
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so119587745e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210957; x=1796815757; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8iUqX04NnvFSBERDtrvpbaG68K/PocNLYFQXAChqwr8=;
        b=WUxRNQfKTcxGc1UyiEaMGMajTcepgmou5x3dQ2WpR7sLMeRL0lBzlNOQb7/WoPfQrF
         JAg9kVfXGMjr2/vato0rid3GR5jWFMII8So75vZiWKHYfY6kkkmyO7TE+euyj/cV5vVZ
         btO569QsvnIy48zpiVS9MaqzS2NpPzDNMP+Wr+SXUbq/Knjb/yO1LcscLEMhjqOsMrbt
         zUWnUO+fHefzX3xqkwmu9hEP8uOvG/f4AuuIwUbnxyq9Jotrto6A6TxiFt/MasvqFft1
         02AJFN1LmaSCvr0hyND8Om9Nyfd2+S7EAocaMaq6niF8qpGHgoQF7ZKG7Zya/u2hAITK
         uVFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210957; x=1796815757;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iUqX04NnvFSBERDtrvpbaG68K/PocNLYFQXAChqwr8=;
        b=PEmeoeXDUn6buHM8UVLnrp1necsfFbaAQnTV4UpicB3t0zWW+yNdamCVAD4k4XCeKk
         VfZSC3pUHEmFwuqDJ/RVepuswUuEI14d4Ts61vLfTeviQXKrixrfpxGNST5h6XJ7uCLA
         SUFk0E5BIoPfGxsWByNGCbpMIGdgNohQ9zDAXh+zO1o3/HiWdwEAfTsd6DJC9ZWcgq6G
         +BT255DgRtkMpopuVW/D7b+mTyvk9SRC5assUcCJ1i4onVFZTtUnrCFKoOL1Ovx3VdSY
         Zj0WkkO+2iaV52niI4KzxILqrY8h2Vc6D9FMwYdMCa/mtVHEQmzpTPbxFB7qYoDQExKV
         dsQg==
X-Forwarded-Encrypted: i=1; AL+hErFmr+K/FOswFbHXPdwQPKohDt6yjqEjmdQzYbjlh7y92yxjWBK118ay6VP2UesRq4thxOJSDyr0qe3LGb0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lqqe5yVQBuIEaAr+gHn4KY3WJQMRJfAMQxl1ejiNyhV0wO0pY
	+6ZllBxdb9jjkNa63zoeHequIV4G3oVU0CGaBU6vurmF6OLXQd1Bz3mcEkuLaA3V
X-Gm-Gg: AZFdTZclIUtUkxTLm0acNLz7o2HdllRvX5UNkXPE1IaSwOkoCjfaUYPeYu7WZdt9p3g
	1bW9f3LcKZwin6gCh1nom4q/TqTZ0IDv29tUOrK+Ziv3bGMtKL0Ajapu5CYzZEPYJo3GZCZ+mJx
	8WR35OyHHYp+ZqRNYJ97XHBX3oS9Z4g6fUnSDBeUfvVVuLuj0Z1Y9Sesibvxvbms2ox3W0g4d0F
	SeTTN2yO36ORag8X+Gn8AmJrJ7E+ewl78K4NW121wRDyaAUVZvb1vxIe1aXmrBe+9eS15aXOs7V
	hbmzEfObj4kFWFNgI2JT40obp1Y6m//9yJHtk7lciT1m3Don0SPvGhy+mbl/uNFDSV5RqU1FIgN
	R+Tyc4zBiKvEypY1jESgKphu8IB5PwoQTERoUjamNWSFqTMB2sspLnbYG4ifHcnLygHkxCpciwx
	rz+xIth/oGuf5C5HUe7n0n5njkXjNypOakSSvN1V7gnXlubWRlSecDvpOiyG86+bPyaH/hbMoiv
	HvXtNgfTbhneOko/c5XX9xOhfIYPnYqPH7DEZDFlKNf3mgoZptoXaCxQ0rBk6QtMY5U1PACDepU
	166LKf6BSoFDlQ5Vdb+K5OhKEolMfZ3LKpPiuy8UkGlvqoioR9sZ7s0=
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr833667805e9.31.1796210956790;
        Wed, 02 Dec 2026 03:29:16 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1260899665e9.11.2026.12.02.03.29.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:29:16 -0800 (PST)
Message-ID: <2b517f05-7c9c-46f9-b7e2-609ffeb23cd9@gmail.com>
Date: Wed, 2 Dec 2026 12:29:15 +0100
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
Subject: Re: [PATCH 0/3] mm/slub: two small cleanups and a small fix
To: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>,
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261201165256.1286791-1-ekffu200098@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 5:52 PM, Sang-Heon Jeon wrote:
> Hello,
> 
> While reading the slab code, I found two small cleanups and a small fix.
> 
> Patch 1 removes the always-true check in calculate_sizes().
> 
> Patch 2 uses kmem_cache_alloc() in bootstrap() instead of
> kmem_cache_zalloc().
> 
> Patch 3 copies only the requested size in kvrealloc() instead of
> ksize(p) bytes.
> 
> These are *really* not urgent, so it is totally okay to respond after
> the firefighting is over.

all LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
