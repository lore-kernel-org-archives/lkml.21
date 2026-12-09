Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796831577;
	b=IG+g/HMTz+rrB/RpbJODibxaaM9X/7Vj+PL6HTNINwnPW48A9zLJVLzqDebcYpK0kS5P
	 YsfFhV6QHmijfPBViD53HzEBkr7Zwyp8V9DOdZS4e0Ck0UWdUfNpi/mMfgDiuNxosMXcy
	 8O+kVdF/jmwVztZjlOgKxidZPP1KCRXAZFWpoiImUTU07zVzu4Jc/AYxVPzgk7AYXCZAI
	 m+vaYU9ld0lxpbw9D/jgF8rY7yKRAhdDUu4IhL+xJh0jgztmMknYx4gdsEOuCQ27m3zyQ
	 GO3mTxqtHUlrcHGKTRV8fDJ8pyXJSaO2s1biINaX9ZFLxiAURtBsOZ0e+nPwjweWdtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
	b=N0Lqby9omPIYPkmtVLhrLOTz6X4qDCbmcsoTlGjqxUL3oq2YKfH8NlPOFzzY9UcDe4yW
	 5GIWHsC1CnPgkB7T9q1cNtX1KAAyON5veO7gcVQvwm5FT5RyjsrmQe4ExfOYqluZaxYpk
	 umKQ5hJHuBCKuU7ESf3fYgZ3lpxwgFxXbaJWnKlTKx/99cqyRjSVH9IXB+zEcRPFtXkns
	 Xm4h4Cuz05tRqyVKTS9ggiIBUdEzxvbTLnbUjWuEXl3x4iFyqKgu2TRlG9xgVFBct8rW4
	 F7lGoz8DnvCp+Y8GWVOlqF3ThpGaqy2L6eQ46fQsNnLe2+UjSCu0BC8gdMK0z6+zw6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gLzhjMd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8294E606A686
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8294E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gLzhjMd3
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b0dba37a7fso9860087b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:52:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796831575; cv=none;
        d=google.com; s=arc-20260327;
        b=dMNrrA3BH6ifrhkCS0a6FsfMX0vQllehGhnJBdm47phX0nXUsi6esY3yMmuAvRN++U
         Jc4Mh0lqvxqF3dKhFxBhQw8WjvWP8Xu+1RcASmHZrw3X83L2GQ8l//laYEUAWpeJEEQT
         LzJ6ET8Viv2eMeAp0olb1onUM0c1q2optAp2ZHMWn3vEJXfAdSQUM3Ic07TFtZ0CBkHo
         moRXOH102JKRdzLWUc7s73cPz3wMPg/aFrWgwnG+6x8hlOMi9gRcGRmMHNFwG1ZsFl3N
         USs80oaph1PlLhfn0JQpGCj59QYiffzK7NZTcXOINgRyRVnzdwJoWCBocRrtIr7u4hUR
         f1qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        fh=jNXXU1Q1o6tdYxX2rKFEvGiRPOanyeQLRLpxODvbQt4=;
        b=PTEWGnqRxSTFANuyDm2fE7A0QYUKVir5RbkUYmrMsImwv1LQF8P9xwIStyJ09l60zS
         gH9xrldEUc03ELdfjn6OYqLSxE/93ReJI6PbNkwZdU1IUHMEHn1f7PYPggtba9ZE6ZPV
         P+MegCDnuw0WBM78JzCw3Sfk7g5DR1GdLtAr3gk9XriV+sVZOrQpx3+m5qwnV//WmaO5
         hjWUgXRX2O3CFbu3EjvNsMrHJAwZu+bdXDi8n2S4nlwokWPYVeeYB9FwXYAcuQCOsXFb
         pEk31iuG7kgLI1lZSYCc6o2SsC6/p6DRWAPVqezYRxmkvGFfOWcKDzS0BppfH4/lVgyw
         ovQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1796831575; x=1797436375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        b=gLzhjMd3aGyRURG//8WCLjl12Ymw6aRqZrWpf7zTh3F9EOo8tPKyN2j/fWAq8v72zS
         BPdv2T7VHUrA5jpVroh31RsBSVntGvrxLrhigVGo61oD9zOLEvhWwyE47stOQ+Vx2Z+T
         Nvbc3iu1NHim5SHLWkHwxWg/MLvgaqLxECM3R7nz5ttJT298oCj9SWfIjXA+5ocFB4yr
         /CvwlR1s4R8RbI9X/+ga1ueO8g/3uoaBQd0dmtC6bPCZBX2hAixrWp1+0nHHcu4ioWix
         qyby1WhOcpbVuump3k2WTj6xdgziz8/n4HSjOkRPUu67cv6NGKH3t3KEu6gyJCWtr7mg
         w3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831575; x=1797436375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        b=wrizF4hkgyZAWQgB938UA0YQT6a3y4sbmNEf2oM7M7f1zZr5t4NhAyGX3FVmXWOyaC
         jHMtUUXzBfvVaKNxtvue3pAi1WJLM8n1+mu3pXXzSQ5F99qsG5oqM2LVHJAortH1sIyH
         tXjVwwJ7caLi/rPaeC+5KVf6vXJFZecxhB5LsRaNCSgTIfvHE8jgCcfbqvhsIQKcHEUp
         BHPX+TfpbzX5efM6R/YqqJNFCwY38fNo6Lz5VTxUyGvUX5YM/GzcwfCNvw6K1bnE4qEa
         QyJzr4LgxVhG+mvi9gmblG4nTzM9kwzZ9XIULAkJCthRDcvM83ZawkEtzeYgFbhqCice
         /i0Q==
X-Forwarded-Encrypted: i=1; AL+hErECU8EAEFsY6neENl5wRGPh13N+0aqyIJQWC0sATpfJtocTKXC4UondMPebSbWQB6QtlAvxGSqmheYu7+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ScaQyzzwWQsphyiUnEKH31637swhKm5tCQOf+NQZ4mtJsopk4
	pZ1IrGQQ2GtdkbOoHG5PAODU7qFaaKGfVI+Sn9RwRrz45rwpyHxNP68gjAF8trr7c/lzQ7QcjX0
	NCGkZDSsuMcKvVAyPxx6VvjEunXlX6n3HrS2BCoT2Lw==
X-Gm-Gg: AZFdTZduJ+eYjlns3LUN9wDrYaueb2Gd5xSbbfLGvwlElBpH4+HmC7P6Yk7Syz7ptvJ
	KaTeJxF04iZGVMwfBLcDBo/h+IKyeuU3feDDBPjujr1Plia5mlyY0Fs70WqIlD2JWW19Vjgqix/
	PF5O3XZKiacfmdwaHVTkdijTMd7ZE5BLYjhMLmQpaDd9DGBuYTBNi6JuC2HGM6luzoQynf6TxFm
	QGLRGVqMRU/WTcD915UDHWjdcz7bTvYDAJzsN35K1p6xEzc6vusMlKxadtKdQb4OpF7nslkOK3m
	yNnSFR1JR1nCJ4GzGyy1WL/gGkh7Q5lSx7WWY2liXTEFV/tSXygnYGwSoaIdG48MTGOBc0Wrrs9
	5k9Aap4rhr+Yc0vRVvjA/zffg7BG+w++HM3DMzJeMWp2Ix3SCim4C9nr1MozzW8lJvdmy
X-Received: by 2002:a05:690e:12c8:b0:67d:ab75:a917 with SMTP id
 956f58d0204a3-6802dab32d8mr1048468d50.60.1796831575436; Wed, 09 Dec 2026
 07:52:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai>
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai> <axjS0mZGabl_AzvD@google.com>
In-Reply-To: <axjS0mZGabl_AzvD@google.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Wed, 9 Dec 2026 08:52:44 -0700
X-Gm-Features: Aa3M54pXRP3ME6-u0qkaoUag0FNZ6e-cG_VuHC2eYDR7L6IgyM-mf_If5JaGvEE
Message-ID: <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.com=
> wrote:
>
> On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > compute_score() scores a listener bound to a device higher than an
> > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() return
> > the SO_REUSEPORT pick of the first socket that beats the current best
>
> This has been raised multiple times, and I have local
> patches to address this and related issues more cleanly,
> so let me post that.
>

Thanks Kuniyuki, I am fine with that. Could you please add me to your
patch threads so that I can locally test your patches in our local environm=
ent?

Regards,
-Kalash
