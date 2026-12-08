Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796764742;
	b=fNm0KJosA+xC+Dg6O7jB2vRuET0JXzP+nffjxcRSdkTNuf8xZZ/eid9Ntoh99pYqpsp8
	 A/r8zmArWUwSXFNR9cTHBua2yL2K9uDo2QtH4ggUvol8c642ec1R+LRh3mK6M611eUs/z
	 mRqQQKD7vQ04pbdowohNpsieDDY/5CwEcLHSYOzHqcKKpBKS/SrxZv6FJII2xf0jKyyzC
	 lEVEYTcxMKIWHIRwiEjbTcoBX2BgLChnc9knaaMmI6YwRhrmJKGVphBVYsq85auw2fTBJ
	 u1GrJX8wXbuqJu6PF9I/WcEfZ/YkGF10VLfBVurfo1XNMcsZpFcDf7KV//LCqpkyCNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
	b=KIMZ7h7Ailqdn5yj8rAyv1JigfbQjH8lImPlfepvuqgZ9y+iW4bD1QVKM5e2r2agUToM
	 FUKTjdwbj3ATLKX+oOpsNEywEsaalEfP63rnbWZRz6QWlK9lv7tz4jkjAOuZTCd69BYWN
	 v+2bt78bEoYdgV6MPTPMj92Ru3BxVgn9qFtABY/vI+NL8z9CbHL/fuL/fil6UtN9jpXim
	 Psarvfrw2NpkjeuXn9KEJ+6KTBjV9gjz1hMhubvi6yKpYCClVFFWPFDocE4XMJHDCJK0r
	 SDYko8DrRX92h+qbhV3vqjmYI+EMgq7xGMiWLFd6bFvRUeWubFLQ1zaMzuhGmyNnkpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=USRxiFOz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35153606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35153606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=USRxiFOz
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f041f88577so1916985ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:19:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796764741; cv=none;
        d=google.com; s=arc-20260327;
        b=Vbq55vURtxO+QJ3Q8jtw29V1xuASuJ+y71ABre9jmXGzxAwoYuDrlJbMu7y5rU+HJm
         r8R2c9LcRpcZeTzNrmaI1RigTworaDqbYvEcOSeOsYx6N/mmBNqVeGOVCsK56AHW2WD5
         C90HcjB/FWXP/kLbtR9iesmAdZSyYsiTLtCLZF4KaEwoJqbz0wCC8ezNl/7aonlTPGMf
         rbVFpk+p/2wZ6R51JpMXGaC7zTgus3ptjNGmUTetapFkoXujs+oXa9vb/FzopNxs/1DL
         43sFY/WeuSYcAGiJXl7S73j6OZSLXS6zlURn/VLJjhPjXNecPtBVo4zW8zc2kN2wFSe9
         zZXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
        fh=cOMb7zJGZfu3/zDsk3/caqgDXox7H6G58qkzbFLj4T8=;
        b=cIMiqZz1Q+O6QqwLm6SetmS2twoYAv3IvHIazGIuk2M4mH9zkVkwkttb1NM5wdW8NQ
         w0H0tPthAPI/NfeMQCb+uzrjCza/Q9XtuI8beB3kLz7mi0yc29lVCmfpECsbwgQFYg9+
         v5uKIJjkQXzz8JeSN1EjO5XAoQK2oXnxsWjTP5hg6cXhj+mXN50QIA3WC2+U9aBFTzq+
         A1zF87tPy4cYCsnX4ksFOhgssfPpTKTVCvlQHKcXGesbx5DSZojgEBWxOFPnj48HRw3w
         c5rdumkt9fhn1a9m5YRyChGzGnXZ1IhdWNzRYLVq67JnLltNzlL3QyC+2+fhjBw5oBuD
         yiIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796764741; x=1797369541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
        b=USRxiFOzzY0XDwIKoHjtoOcJSxVeIgjiRsUyde/yddGB+3nGCeOJLT+luEVZ3IZ+gL
         y4XsNeSm0XGqBx+aETYTzpfqOUh0vbjkZjdP5Y4O6X8Lm6uPayws2yZCMfzpqeFssCv+
         Hg7ICJ/vWuFjdB2wrBqbvQm1Yjvnb4+G45rCuUhg+oTxrFRW5sOlBtLKBohjSFFuNd+m
         IOwGmhiBSk5ZC0VJfPFK9LUT4JxEuRjM83OGeaDFLIeROB9YrcfCSs1hoGzgUC2o12Bj
         9wJZRo0pO1Nkz1JtnKzgtv4cfgFcfbeDWP/SguXi2bJ9jCfHXO0VUQb/XHGafyC3c2mI
         4Dew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764741; x=1797369541;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
        b=mSbmhOLK2EDqCDhYm0K6IDGNpoUYIo/0SNtjVh/h8uFy11JyiDFy1bsYuIdqWplzgs
         HFavEvBdbhkuW/VzGvtK0LT1oCfq8LM4LWVxdAx5XDGRAa6bEVAValhetDbrr86Rw0rQ
         cwAlHiKLiniU5iFY6yarQDoFoqrrIpAMdKCt6ELR+UR/nA0mAoAs8EvuOGjaSwLT48yU
         hAc86HN/CQBDC6RlHCR29T0AnlWcbL/N/bssHPEqVhgRgq/aAGR6fLcBmkwwennsKY3E
         4V+sSivzadRLsnS03Mqj4a3eUs4OoRXazeXqv7QCf7fX4K7jkSoZdaAG1+XNE7tZNRe3
         kpvg==
X-Forwarded-Encrypted: i=1; AL+hErEo4FTKomlKb25Yo6Btsua3IeH1KPF3zVMpm3B+lDNiomOLC38LfPF4xcXepIlTQykLOe9b3nN5kDrxLfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtw5YjSRAxa1OX+LWNm1oaiYxiy+o9imaeZhDhVn4a6Qb/jxUO
	HugeXOp2U+xZZZv46gByvq4TlPhVpdQPfyjai2KkE0qTPs44Lj/rbYWuzakrXEIbZhAsAq51YWd
	KyapuE5gUWgTdma+Q09DRN9S9qi2zzxtdx+g/+TKy
X-Gm-Gg: AZFdTZemFehg6zNh7ZHnADRQVPKosDGMUk6b+0wQhKihREzvcuUrZIs8i/gWzY1UHjz
	8vsc9g6rFceAfJG+6Ap2rZBtHn6Sp1JPdVJVif7R3YwN2alq146AR9OntLgk9CUbWw77YQ6G3r1
	Kt32rDGY6q50Pvweqq2L1rLA6YKFWQnzyN+Z9rNwF0Y8HprB55dtOuJb21TJ0MDXbyxcZF+XXeN
	Sav69AcXaT5DYlBIYxqG3AI1Y/MPD3sThsbtisMW11bjJmoEoxMHiPl3J/dcEWHELAQsQrO6woX
	Ke+fwmLus9/jP2T0dHyii/oRh/ITXoYm+GyfdlUjYzbg5ZpJXUv7e22INrtAQlecUUC5mUgyD1P
	qMwg2ADIdDT8ImMU6t/tXKUf8VUsrlTFBeoGd/oN06X3nbSHdjxSQHZ9f8nReZRZA7ZzwRzemVB
	qVW2h6bWS5jBrGnA==
X-Received: by 2002:a17:902:c404:b0:2e9:6b5b:3db6 with SMTP id
 d9443c01a7336-2f42c43e17fmr5526335ad.30.1796764741382; Tue, 08 Dec 2026
 13:19:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127092325.3563681-1-xiaolinkui@126.com>
In-Reply-To: <20261127092325.3563681-1-xiaolinkui@126.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:18:47 -0500
X-Gm-Features: Aa3M54oYbeq6f94Nffr3DtBUDvNKscZOEv98jEctrByOEkaOiLuz9rfVAg0qvX4
Message-ID: <CAHC9VhTfm_kvDmUf8FxJxo7qYmaBNYmjC9Vt3HHMzfD9yTWj+w@mail.gmail.com>
Subject: Re: [PATCH net] netlabel: fix a race in netlbl_unlhsh_condremove_iface()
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
> netlbl_unlhsh_condremove_iface() unlinks an interface entry and queues it
> for freeing without checking ->valid, so it can do both a second time for
> an entry that somebody else has already removed.
>
> netlbl_unlhsh_remove() looks the entry up under RCU, drops the lock,
> removes the address entry and only then calls condremove_iface().  If a
> NETDEV_DOWN notifier runs in between it takes netlbl_unlhsh_lock, clears
> ->valid and does list_del_rcu() plus call_rcu() on the same entry, and
> nothing serialises the notifier against a STATICREMOVE doit, which only
> holds genl_lock.  The second list_del_rcu() then dereferences the
> LIST_POISON2 that the first one left in ->prev, and the second call_rcu()
> queues an rcu_head that is already queued, so the entry is freed twice.
>
> The default entry can hit the same thing without any notifier: smackfs
> reaches netlbl_unlhsh_remove() through netlbl_cfg_unlbl_static_del() and
> is not serialised against a concurrent STATICREMOVEDEF, so two callers ca=
n
> each remove one address from the same entry and both find it empty.
>
> Check ->valid before unlinking, the way netlbl_unlhsh_netdev_handler() an=
d
> netlbl_domhsh_remove_entry() already do.  Everything that invalidates an
> entry does so under netlbl_unlhsh_lock, so the check is reliable.
>
> Fixes: 8cc44579d1bd ("NetLabel: Introduce static network labels for unlab=
eled connections")
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
> ---
>  net/netlabel/netlabel_unlabeled.c | 2 ++
>  1 file changed, 2 insertions(+)

Looks good to me, thanks!

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
