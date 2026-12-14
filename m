Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275074;
	b=jda5nCQ4prqD/3qvl7s97QrKki+suo+M2NF3CFPonv7oRGq5+NGCw5hyBHNrDR6uxgTR
	 fndsYxPo/FQZ7A0O0w3EsuOfe80GdQ9lx1uKNQVuum23ktZJBCrUpI8A7QirhJ5zrJMDR
	 39mzfLT/372TH/Wuu3wZH/UlM6A78KJ6ZOEtEgZQXAfsyMWCUOSWCl8MYjYkaw1JD6YTV
	 rdXpqEdDqlZHtYdYlI/YHqfGq9+6Oyr5S4GsT4BevQFqtc8j5RL3F6PwVgk1DeiswWa8U
	 D3XR3VGTgk5y/WK+MJlW2IqjQ/3X527zYVKvLRnxwj+Q4Aimmuyqe/AFA2N3e1lzUTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tFtiG3sBPze0tshvXNy6ufL59HZCRrgvqzgK3cnf5IY=;
	b=u1Ytq0G3RbQBH0dAzMN5d+Js3oDJgVy7tWf25J4q5G9oTYXtsVtr3vzDB11h4LJXdL60
	 JVnV1vjxX1L50mHfxEUXOxRSYBLn1+yo3Xdl3Q2P9v4K2uSYyDzeKhQeRYY8fud4LdIn0
	 FxrQYkIBOPYhIJopHThQUkhTECVS8ENYI1S638usT0l4c6EEoxPMOhPraHllMSW5ViQi2
	 rjeTxzvqOL+uNabhwpZfYqHJQ0fuifLjOEuS0IzST6JhHYAQBQoqGlGjnAMwJ2vucKZCe
	 Fv4+mNhEk+cuGkXYCiwTaQuL3EG8o8bSs0aXavTfk9C+QVgTqv7SS2Fn9mvRqPpsZyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E/mjHYV2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2BA606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E/mjHYV2
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2267415b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:04:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275073; cv=none;
        d=google.com; s=arc-20260327;
        b=IvHDB8VUIJyf9f9MX0GmQF1KUAYoZnCKZAX9oQpqUyHudQuXBg/NJliG6Elc0M6ULp
         kZo2Tt9AnyC5rrp+q5p6vNM8yOQyOXbiz7n542qQ1FqfzaHdqdYqs78sUtORwMdqkWne
         Jlrldkdd3HmHlgZ2FYo70f9GT+eUvKgaEKPJUjj62upy5blomWRdJbRYiC84uYVfWM74
         6gkUHH5QvgOaZ/C2Fau6Q0FNO2dbFscrpd49RyBsuRMiAjI+vpfQQV4m8M3vnrGifsF7
         P9k1Y0hLzLc+yQmPms05LXD1TWHBCnVAc21ZmhiUIWnPWDFmIAZ6mBUQHOkPEtiWFzkJ
         CHgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tFtiG3sBPze0tshvXNy6ufL59HZCRrgvqzgK3cnf5IY=;
        fh=1h3zkoAJqTy2UFNhDOt6moC+wbfPGvZpCRknzHdvI3o=;
        b=Xmbm9peOTmW1Wt0TRAxNS6KM7BsXr4tiAH15LsT/4YrMwRq8hq6IUcwGWZhDiAJasf
         GL8s7VZpZY3BsZkFpUaSVKiSgIcWyvuic6A4VubIkvvO/2SrTKXz2OEAQq+7Qp9t7ysM
         1cdwlzl0QycVRe9/0NBoiV8oZrzHCfLx6qUFsXw1R8DhzjjK6ziHIu5bbA4cUPKYiLWq
         BffgiQ5s3b3pqecrK3mMFhof6zjxrBDthlPF3vs2WBhHATMtMUfuRjNfBWb3Vwoz1h4t
         qs3MgLJ6ZGs2+jmkS1hj4jEi6+8oiDuMMMwKkA0QwrWDm5X4hGAF/gyfeH/W1ne0p3Qg
         F3VA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275073; x=1797879873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tFtiG3sBPze0tshvXNy6ufL59HZCRrgvqzgK3cnf5IY=;
        b=E/mjHYV2lS2kYFxHqILHpSiGAdhLipfMLed7jdh+fENVVCmf3qoJ9VMjkc6YEzQBJd
         5OKpIRGkhUQSjWrE5RhgzO4veqk2ZgeLd1aWEcDW3M/opoEhtQw/qflD/je6m9KbjFy9
         2GqgEjjFZgqxHthKXMCBtiuSY1ncCBSd+9NPTbOv+Fd+S/+0i8G3v2REluUnzcQrQnat
         cFsYQTJia86Vu+6pqOYnhwtHHZQaaSiOTErWWP2nZjRkWOE/vPq0yaeGabFfcipuYaqe
         KeDTpAJuvfWA9wCVVLjVtXmSdVYS2AQTyVZx5ZBPfsdSutpg+tHlo09j8KThpLBO9qhl
         9dQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275073; x=1797879873;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tFtiG3sBPze0tshvXNy6ufL59HZCRrgvqzgK3cnf5IY=;
        b=woeVfNEGforDy1M6GBiXQbm7ABCCKmoPs2QJC9DZkxogFxxYirHzX4jSIQPeWkz9RV
         R6RoyMtTW8WY3nDjoNdmVF50CVU8Mw4JVt7zEt0XgKoAKKTa3nGAGdfhjH78/yz3hdei
         v8b19756e+6b9CO93o7EWj8tVNfbD7AyM7KCUavrV4uBDJptNK1LkCfGc0BVCFFFtmIY
         wiOan2dm6C1aHn5x7zvnzZEvkb2T/g+jzKjh6tDYutZTAr97eIjDFB4nKo5XQrWVSUyd
         OpBDBUyIhRNHJNuH1vbWjIjcmEkDbKmF728CHCysTawXuoFssmP0Dacy+FX0zHOuhB4n
         wNKQ==
X-Forwarded-Encrypted: i=1; AL+hErEV9S4RuizIDTBN+oQtGQH8rApgxcHQ7Fl0+1f8B0YHGu6no22p+A9ko/89fkIqdrooUrt//therCOPOWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsGgrXdqW4mtErrG0NVNzX+o7IYjqos6uYikZ7SwD1vo8lCmdd
	JSUXoqKFZfYibgtwEntbjTJ3Rdmhv6X/+rO/JeEo1/h13dw4GA642to68nN2KuxeGYFljZmmD5L
	zDgJSWFA/w+Yp2ynxxig3dMNen6LKtnwB9Hn2NowTxY35
X-Gm-Gg: AZFdTZdMgkElETZqwaLXTHDz1GG+uFx4wXKq91IEt1FeL0mr/cImhGh3bA5AXJ9MDf8
	ViFq//k6Giug/cJyk1uryB7Q62bob3u+ifeeZjf4+wJxt6t2iGXEI9lMKzgRKuCnbXXxVCBM04J
	/ykDM4WYNFQKtfsGJ/t/sHzTWenmRJmWGuFujH1447vDtIZIYkV3KXB6yd6OIcNNcxvs/uJZ9xO
	8cHf4qlFUSiRTW+dDJRNNooknPu8f1Rzjz0FdDNpOZmqR0O7VuvrX9VTe9Jpk/7pryIh0UsTVRC
	HQtIe24z30aQQlegYfBs570F9C8+4rPQ5QXfAn0vMaqfa6S7iGpxhM0n0ifgMQc7zTvvBEl7r1/
	X3mZoUxMjn2zsKIegcS4je9DOT0mlgeDVIOIPw82Fyjt5XqUKMvEOta1bf0/G7BFr+cPXBgT0V1
	ahsilx/DivWVC4Os8=
X-Received: by 2002:a05:6a00:4f91:b0:892:e080:4edb with SMTP id
 d2e1a72fcca58-8e9eaac264dmr5154988b3a.60.1797275072885; Mon, 14 Dec 2026
 11:04:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 15 Dec 2026 03:03:55 +0800
X-Gm-Features: Aa3M54oL8v4kKITOVEUECDuCAKWSK8C92U2Uwv6rtw8OliucO4NKPVc7eNBEP-g
Message-ID: <CAMgjq7CDbiFoVxCmrg0ek1Gf5yh9z=-+XCZYPRLb-uAcFg0-hQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting memcg
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Barry Song <baohua@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:36=E2=80=AFPM Ridong Chen <ridong.chen@linux.dev>=
 wrote:
>
> From: Ridong Chen <chenridong@xiaomi.com>
>
> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
> decoded from the shadow entry matches the lruvec of the refaulting
> folio.  When a folio is evicted from one memcg and faulted back in from
> another, the refault is dropped from the statistics entirely.  This
> happens whenever file pages are shared between memcgs, and also when
> the evicting memcg has been removed in the meantime: its private ID is
> gone, so the shadow resolves to the root lruvec.
>
> The classic LRU accounts the refault to the memcg that owns the folio
> now and only uses the shadow's memcg for the activation decision.
> Reading a 200M file in memcg A, reclaiming it, then reading it again
> from a sibling memcg B gives:
>
>                               workingset_refault_file
>                            classic   MGLRU   MGLRU, patched
>   A kept                    +48648      +0          +48643
>   A removed                 +48648      +0          +48643
>   read back in A            +48648  +48643          +48643
>
> Userspace that watches refaults to detect thrashing, such as Android's
> LMKD, does not see these refaults.
>
> Account the refault to the folio's lruvec before looking at the shadow,
> like workingset_refault() does.  The per-tier refault stats and the
> workingset handling still require the lruvec the folio was evicted
> from, since they feed that lruvec's PID controller together with its
> eviction stats.
>
> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  mm/workingset.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/workingset.c b/mm/workingset.c
> index 1504f91cdca5..475b390977f2 100644
> --- a/mm/workingset.c
> +++ b/mm/workingset.c
> @@ -302,12 +302,12 @@ static void lru_gen_refault(struct folio *folio, vo=
id *shadow)
>
>         rcu_read_lock();
>
> +       mod_lruvec_state(folio_lruvec(folio), WORKINGSET_REFAULT_BASE + t=
ype, delta);
> +
>         recent =3D lru_gen_test_recent(shadow, &lruvec, &token, &workings=
et, type);
>         if (lruvec !=3D folio_lruvec(folio))
>                 goto unlock;
>
> -       mod_lruvec_state(lruvec, WORKINGSET_REFAULT_BASE + type, delta);
> -
>         if (!recent)
>                 goto unlock;
>
> --
> 2.34.1

Looks good, thanks!

Acked-by: Kairui Song <kasong@tencent.com>
