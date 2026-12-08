Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765259;
	b=luqv72w8bSvT8XTHcMAW+8h1kHxDztohS3zZaAx95nb6DhqxR90S4Bc0EuaHmlgiQn05
	 YjhpPVZqnovV8meXb+7QHro+78JXrL94JrTil48X8q4tF0VhWwPo3CSRTHu5GLXURx8or
	 vGq8qeheZxH8DhrL2fMnl2rsQ1leH7GK/YGi4xW8AZp6lKR0VFKTHn+BN3x8bEY1Evb59
	 n48uuyWnNydfC9Qw6xYrmzCVKLyOtOUnPwSrjxt0AhzDeYDO92s6kNulYPGkMqx9nOHP6
	 T0j6bOOjfa+u+ctAXUBSKK2VgdTa5gV6msIoSRPJFKhVWVh2vS4PPVuToNFSaUlerfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
	b=Z/SLwdteTkmHCDSYyVQMN34N3YodkUsDtFizEXC94SLZmRxxQQzqlHOa+zKM2O5pIFtd
	 l2qZxdltPOzuvvCnRw/+dlH4jnIhRITQWleOr+BfHtM0nK2T//4yiONUKfndWMbpOM1n0
	 aBRBuxObaQ1SjGrAv52iJBMHElpM4AVYDoID2mLkkr7fjj8UlUdsV2kCDa/pZ6bjqBow8
	 EdJc1p/n3agjQpjRwYH1UbbpI4SuqZ0P9iMnpo4peodXclYGTadCOWdXqrcMj6LcdUrCM
	 bcY9s6xdLVUvSbBesH9HZzn6hCYQkn3rDjQg0T5mxKPJETCwI9GJQevWe3FalmJvRlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MN2rY5M6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E69606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E69606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MN2rY5M6
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0918f9e6cso1297935ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:27:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765257; cv=none;
        d=google.com; s=arc-20260327;
        b=ozXJazGMasMRFEzt4WKNTMlER0yhJPcIvpEBC8oJzT8hW1WVnifhaVTl2vSA/ObmEb
         tXotcpjD9CpchUedT5ZXKPKfL434+VOduOcfWB4Lv98qzsPvTWDzDWOm6iP+Bfq3a9Kt
         oLmtd8QH/OxMLDSk5YJ0jy6oNBBC3SexEMz3k7h6vkRTs6wYAtRNHFMhOfWU15t+OkHT
         nvh+Cs/MnDyj4emuU2vkEtBLMQvyjcGh9KOXDqv86Kloc+iQ2+y8RfoI5SzIAMdj5+a+
         +FKkHqTtak/NMTKWteHYuWenUwfvK74MIy9fjgVQ9ndYbXoCRgj2GGf94Bxkw2CLjBkf
         0CwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
        fh=dC9qClU/0378CxTIxuKPr/mnKDCLIX6aL7d321aPfaE=;
        b=SAKEh84QC3tiFamxs7jqq65TiHkZHknLQ5EyduDDesKFEUtyYRmXwhm0XSELLkY15I
         RaEZCxtFGsANPSV32Ajt3V+Zo8WFhm7Y2ZHdoBseazKAwk2flGmSift1t8rSO3yMpqgj
         KTCVDyujpdvSK0hl9r+NZ1CZS0NupPnmG/L6eQwYBLJA5L2DjaQhzmw0EDTmLPLQ36SR
         /qTzWyEWA5tRuscndkz9FuPxONQDUMuzbMy0ouQiREM6VwrxStZAmcRmArsf3lAWsLV4
         mAau1TIDafzXRJFlPOABWO9ALQ7o9qlRjpy4SXzKtCedBp1arBiPyXtOLimD0lvZwuh+
         3H/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765257; x=1797370057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
        b=MN2rY5M623mwPqfm4jsfMjnZfC089gonUFCxgbmYEcxeoQnQJg6xEOnKKwdUhJkAFc
         R/KKCNnxdpi9EKKzzd5uJq2arBfcz/P0V9x3Nj43gZXlRCXONV+paULgG9pX1syLKFOY
         pr4QvHWDqrqxVWDaXKwIpmr57UMbSuK0IN5WXQKbifQD+zNampGbOiwr4Y0mY6qaQtDW
         gMN4ZB51tQlYX2x4MHsqrIkuqDOyDT+GBeaQ1z9YMgCuiZSsGTrff70evFniwoXg+bQ5
         55d3nEHTKEh0KkIOL0oIlTKbBHvv7TFzXaVtn+yuO+pdudIsJ2T9+vbXe1pPH8hkTRHI
         ITjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765257; x=1797370057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
        b=TS0y5bBYF1mGU7pVQCrlS7AnTcZFiv2zdXunWgSJDI/NE2P9usyTTCuMFEk3il9r/w
         8b1gDsk4uJ8Pk/7Go2L9+HZEKs8WkYt29nufUOla6bcHtFUsMCKSCjzasTfmxUsTxx6K
         jFp0A7QbbzyuBY4MOmmhmvnZvywXzsjHxIsv71DSyPFZJWyupZTYjoAp+nl5DhJeO90O
         KnjU2uUcIOdXL9LIvnKPWvR4vYq0t1Y/0/ZepYVZ2B/LCNI+AWUnxXWHK9yi/hnzBc+4
         cCMnCB7c6Y4MgPXGaKju8/+9AGcp9Uo5PxHBxrFv6nq+LOvofnatpkpdowyxjag8xEN2
         JVJg==
X-Forwarded-Encrypted: i=1; AL+hErEHiitKAOymANKXMb68LP/KpwaCuji+3RgWG6dbH/9+5uKxnxNMEqgs0HofbB5m62F/W8hHa/efEzDwiOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNJ027fMIC7v/BBqoSqmMllm3nzOSE7igVDEbwjpGN0bhxszmG
	DwSYkHfcnaetAkafjoiFpkB06cg/fiA6dx9sd5QCMw3ZGoXCy1fwJl5vuGSAsJXBdUKEAZ+H8Dd
	yongZY72/iWOCQdyU19T6Mg29oWTAlBAaqX6ReY9P
X-Gm-Gg: AZFdTZdDaI8K+9UUEtOE5PJwkQYJ5cevp+SOJGT6DJJuldInUVBzkoGdnWoLZQcBPtg
	lTPtqQkF/Dks9FqVXZvnQHUgOybEQ4AJ5HxgkG3Sgz5jleNPrSCiJUEzdD1oGFm3Nf8/8N7wDl1
	bWA49gvEwV3658PNkfGjwM7OkgK/70YedATcn97ARSr7x5tHmsODpsBuu3DvQ8cqeuMZoxTByIT
	gBrh7Ijl+lBuLHAyFXb6vF2SM6maAGsfHG5/EmYWUz+/hZCNRyZ4/QJQhLU84QRlRYuBZU5hI2w
	xbA21ZtwLPKMrVUYB8kDzbXqw8uLiCQt7qkOfjuzmLwFqm2KqsqZ5hmF+FGja5wQIUAmEnUEhxK
	E0JaZU7fDM+O+/60mkMq9g9Asju3P2b0An42VbTo3wxnM3/dLYdaa/gDaku4Y2JUhxz5f
X-Received: by 2002:a17:902:da90:b0:2ef:fb5c:36d8 with SMTP id
 d9443c01a7336-2f42c5373b3mr5643315ad.29.1796765257618; Tue, 08 Dec 2026
 13:27:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127092325.3563681-1-xiaolinkui@126.com> <20261127092325.3563681-2-xiaolinkui@126.com>
In-Reply-To: <20261127092325.3563681-2-xiaolinkui@126.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:27:23 -0500
X-Gm-Features: Aa3M54o2kGFoSh-YK7Px5ZgqaeEMJjqSrsxSP6bNjO44FBXA5y7ftxu5ZztCF78
Message-ID: <CAHC9VhQqFM0cu0hXbSaxXbn2LgWWefkc0m-1ymhmc-+=A2YvOQ@mail.gmail.com>
Subject: Re: [PATCH net] netlabel: fix duplicate IPv4 entries in the
 staticlist dump
To: Linkui Xiao <xiaolinkui@126.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, James Morris <jmorris@namei.org>, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Linkui Xiao <xiaolinkui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 4:24=E2=80=AFAM Linkui Xiao <xiaolinkui@126.com> wr=
ote:
>
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
>
> netlbl_unlabel_staticlist() keeps its dump progress in cb->args[]: the
> bucket, the offset of the interface in that bucket, and the IPv4 and IPv6
> offsets in that interface.  It clears iter_addr4 once the whole IPv4 list
> of an interface has been walked, so if the skb fills up while the IPv6
> list of the same interface is being dumped, cb->args[2] is saved as zero.
> The next round resumes on that interface and dumps its IPv4 entries a
> second time, which shows up as duplicated lines in "netlbl_unlabel -l".
>
> This needs an interface that carries both IPv4 and IPv6 static entries an=
d
> a configuration large enough for the dump to span more than one netlink
> message, but once it does the duplication is reproducible on every dump.
>
> Clear both address counters when an interface is started instead of when
> it is finished.  The skip counters still have to be cleared only after
> their own list has been walked in full, otherwise the offset saved for th=
e
> interface where the previous dump stopped would also be applied to the
> interfaces that follow it.
>
> netlbl_unlabel_staticlistdef() dumps a single interface and never resets
> these counters, so it is not affected.
>
> Fixes: 866358ec331f ("netlabel: fix our progress tracking in netlbl_unlab=
el_staticlist()")
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
> ---
>  net/netlabel/netlabel_unlabeled.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)

This also looks good, thanks!

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
