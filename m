Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045609;
	b=h5H9ujjCIcr7hWDeDlfV1HfQeVc4oMfiLv4P7NXEDxL7ti2/2DprDRIrFP8UQFq6Q/rz
	 prbrYYELz2NWpXiktG5svfQ9fQaW5x7VDUw9HHvtKHDqwERARJ4MzheNwiyrnTHEJIJWV
	 ywjVJCni4Q5z7IyDKI2oRZtk6yWxwevsr08uqGlzGqsiIKZAXo3PF7Syv4C6etUz4RWXq
	 ubAZ8HuI8l1lRX06d4bCGBXV5ub2aSe7zldaznyj1qhl7rMT7WkYSWVIyTpGEZU6fAGXu
	 3wBX3LLZ3gXcIARsXlY2jchBkMaA7hco0Wj3iwfX1NmCAuQy3s+1m+5uO8xj/9oxQAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
	b=PyUSTb9hyaaVCbZg9sEEyisYdFO88pqWBVBnfRM2nOCG5ROqQoGtohlwgjnH6rcYZ7Cj
	 sSmiYuXLeMywbT1GfBmy6ki1I0ZHKEPM3+0iUUpdDnzAujaXkJ28/Lsh+uCHPrCUIgeTR
	 D8jId6BxDoaqJ6JpzCW2wJqqQxUw8JQKcL0O8ZnZF/sp8Q15on8Q7ubgPv8svd3oTkzBw
	 0pVR5DXXgihOeyZcFY1FjaPX86mSZtD+xDyCJEstbP5ep+mjDQlaMm50+BpFQtTvxLdCW
	 S2AXJfWYo7GSwMmccnB8tt2qez9SeKiwN+Q2qg1OYEAco8zk9zruZjYOweTUGc6SLBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=fcD8I6CM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EF0606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77EF0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=fcD8I6CM
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c51a14bd405so693010366b.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:33:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045608; cv=none;
        d=google.com; s=arc-20260327;
        b=KFR8yL0WNSronJyPBgTYk1WfFSE+psLjtzx7M5J8sN1xmq6CmrXAv7JpjFWwK9gszz
         dRYHEEul8KIkErMVkOwdro/tL/VheGTcfwkxBK8dr4Ynn3p8migRiF47RqzPINkJei1/
         Wvy5VWWFF8lFeITMKHwzQDBgxFbVgnj8kquBf6bfiv7lflUwryiudjf6k+L5i1nINlzX
         6o20QuZnl2kPXeqazAd9n6wO8DLV3KWW66SopTDUjJ3OcLKM7g8pK0m4RcZQzbFpDr99
         2aEwQgWztkIzWAegyli/30A0Bj0Ly2tM/U+9A0Vygi/AsZ+xzHdfGZKNbNEh+D/RylDs
         JQLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        fh=fgsh42jJXrkoA0twtNba50scn9W0udFOz5ZDd5H3y2g=;
        b=KuubhfW+bnG6ALq8sTlxjjGKe01YDHUHSLoI0FnfqMIdmrw+EHf7Fd0GBjnRC6svyb
         Opwe8xkpC74bYIjk3BO1NAAj0NWui6kMK8F36iG+mc50lDLvOsza94sqrFHvm/S6dXOA
         LfKbQFcg46y1wfOhYpoa9eSrtawtkrj928WDI/eC++jC12q7t57pwN5N21uuthnoUsW0
         ELHtZjz98xCWCYbnvc/Ddr5Y0GPnh2F4fnUzkCB22TnLdpohz24MBh+CoV8KWZhuakTn
         hhBxSDg62p0tjR3EckIkqKkLvrJVK0o65HllF7pKiydJxP9QQMYvLKgueDC9H5uVULLe
         HDXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796045608; x=1796650408; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        b=fcD8I6CMKzUy7ACcYITKxhthkBFfv5KDrbaeqY6dBSZeHRdYNi0PW/hovDmlDM11rV
         jnznU/1bFbBOkQ9x5zI79CJpdCj+4T3A03oP/XXyKRSu/QFmdeqAgWy/96xrYAuhrke1
         CvgWLj6uilePARbNZ1RA6U9gW2I4zPi1xhBbfcQmS3x/Jq0bFvXEO1u3Qzw2F6gVyBfY
         OMUPsYnagkpCwvYIwtzSvMoBYOAqKbvYF8skhQ1gJstcOGE5DvhA27/j4vKj2Lj3suv2
         ve56WmrlP/6kU33Ow2aWBFgVxTTVZIAPdvGN7AN0b1rZVc8E0MVuRF8SHoaqAx25Hhgt
         YEuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045608; x=1796650408;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        b=fdWTv5NjH3gzknNq7pDjRafPghzTmdTMOZw7ZcMFHVVvu6bWWbrkWKSTCj3lyfVYv0
         DtmmQ7mKU7T5Y5VeOu9rM89B9FqANIj6N/KzV7Qm/0eyvEeY8JmLnJdCE+cEDMH6WNjy
         IHB8+8He2UIkonuB/6Hd/SNQidNAGZoiQnhwNaDG7k80vDZ0gmEV3pV9dqEVavGjh0Ui
         ZbvHXtAAm896ijCI/qutoARNeEukz9ABla/olwhCbhyc49gdzCnEDa665FgnGbSNBUaV
         LHEZlR2+0AqipstZrsjfjVx4p3P7pBDMFJa7X4gZAsAxED5JvIUv27uaIOKKAjF+UWoC
         t0xg==
X-Forwarded-Encrypted: i=1; AL+hErGv4pKMGQsXVg+/JD121DUUml1XLgDsJG8VFS9rYjv3ZFuzcpa00hwfqDPEYWgDvcYw30Bjg37dnv+sOFI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Q1vNqV4/77i7xSkBaRfN63MWT4hUykEHpnZPh+YZiR9PUyB3c
	eT7bsOz3ISmuEdEmpv+j2ZLrorQVEycVPb+jCvX6BefZ3ObwZr8OSIYVge/bCDpyOyOytdtV0p0
	0nV4N8mYdaumD6naDRuX35vEOAUHwQew2oYfliTpALg==
X-Gm-Gg: AZFdTZe7tr6Rse3FeP5YxcyCwIdkE5YpOIbIIgbAtr1nhDB9uxKdDItmNRciYS2zlhs
	uWRERsQ2j5JMUoGCVd89OJ2ifHvYC+LlePQYC3nPpBGCTi/yamoo/VochCwRAFqp5xhjPMElHGK
	wp8ZG6wY5AZpnSa626znxo3Qjz4e27OS+kiDoy4UykoLhlhlX+DhyB9n9JKtwlJFQTHTiTLGW67
	wzrt/IOvbu97QYfiwdiuhOWg5PNlGH7Z5Yh8Omt/aTNbbXlDctc5QqYlGa6ftkrlhXZvIoI6EWc
	g1C1JyNUpnyugAy4/+j0ttulAoX0u/FYQ9+Q3F0eYLaWmM/Oq28kCYoEyQuURMM6WHja7/ngeSK
	w5RpM3cninIViMQMk9I7uriY1y/RBNFVkGksTb+zH
X-Received: by 2002:a17:907:d01:b0:c51:8f06:99c0 with SMTP id
 a640c23a62f3a-c518f06aa3dmr1652696266b.25.1796045607827; Mon, 30 Nov 2026
 05:33:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127142550.66326-1-rmustafin@cloudlinux.com> <179587778754.3135.634434342885030903@kernel.org>
In-Reply-To: <179587778754.3135.634434342885030903@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Mon, 30 Nov 2026 20:33:18 +0700
X-Gm-Features: Aa3M54rlFEIjMRRyTihH3aojSExmxFfChG0_R0uIqWVbhsDFw2OFKs5KOAGCOVo
Message-ID: <CAG6=z5vmGYE3qziF+0o5KVJESDZsqzSrGpiTyfuLNDsfMghx4w@mail.gmail.com>
Subject: Re: [PATCH ipsec] xfrm: iptfs: report the too big error to the
 frame's own socket
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, chopps@labn.net, netdev@vger.kernel.org, 
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, sashiko-bot@kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Nov 28, 2026 at 9:56 PM <netdev-bot+sashiko@kernel.org> wrote:
> > @@ -1832,7 +1832,7 @@ static int iptfs_is_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
> > -     if (sk)
> > +     if (skb_to_full_sk(skb))
> >               xfrm_local_error(skb, pmtu);
>
> This fixes the IP-TFS caller. Is the same NULL dereference still
> reachable through __xfrm6_output() when the SA is a plain IPv6
> tunnel-mode ESP SA rather than IP-TFS?

[ ... ]

> Since this is tagged for stable, could __xfrm6_output() also check
> skb_to_full_sk(skb)?

__xfrm6_output() is fixed by the earlier patch, which this one follows
up:
https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/

> > -             if (xtfs->cfg.dont_frag && iptfs_is_too_big(sk, skb, pmtu)) {
> > +             if (xtfs->cfg.dont_frag && iptfs_is_too_big(skb, pmtu)) {
>
> This isn't a bug introduced by this patch, but can this deadlock on
> x->lock?

It is pre-existing and this patch does not change the locking. Whether
it can really deadlock needs a separate look.

Br,
Rustam
