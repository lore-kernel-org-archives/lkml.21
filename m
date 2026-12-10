Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901823;
	b=lSE7WZl713P9zI9fC0EqQSo4uGHh/QsSO/6MMXFIdBXbSBMspOffIpDa8lbO8iPLl6nk
	 GoQXNeqBFkfYfpzaeEfGjAyUXWFctiZSfK7ZT3/Bc3HzQYD2BleoAgViw+aCdEH1cWjG/
	 V5SFTKVW+KOihBTFSrVd6/4+26993RZrBb6/CegUWneqnBQKwihCXtevynREyA3NST0Nj
	 xvvZ37DmI/pkUYnnc3AsR0/xyHxWG7JImKM0bCITCZL63ahDLZB6/kOYEQtlMcaGFkwDF
	 OW2YqYTF0HBVZOtOHmnT7WOdpYB3HAKYai8t3oa2Lg/v9jmyyUSa0DgbJUcLrqShEdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
	b=49jKX1AYsJxefWJYVmV7CdPv6UXi4iFKDk4lgkFCrQCVq5qZaAiJtAbVtsIa0ss/HzIO
	 o60ZoIt2P0rUrz4h6rAluaFTfvsj8wyFMsWFUo5PEBedr0EG5W/HYxBHAnEusYgDw/VML
	 asI8HLtmX7xO+IQkFCHxpAL0qBL+VF4P9K+149Gy9cffz3xPkZOErq9CbvRo4AMXI1EBr
	 1iA6vk6WapE8dm/v5Kmdy79CgloHanWRqhnwkRwLf1eBZ6TmSNpP5SLHhDEh24baAbgzV
	 GUOC6OfLrE9RsB/RzqtZ592o05MbWVckPAY0VwhW5QET+tUkbPVgfca0aoCPEOxTOgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=cEtdgCIe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37CE606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37CE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=cEtdgCIe
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5545be0390so304073366b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:23:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901821; cv=none;
        d=google.com; s=arc-20260327;
        b=AiHJ71NIAWSe06bPQbNQ56IhKVtcmt1QMlf39JFYgDyci2SI+28RtA1OlHli7DEau2
         y/PfdAP22qd5uLYtBhw3ADXw4HUQTLSj+7wG78ZgM+XHLsLhX0FWFCzcEX5eClSYT+ON
         VI5iM7MNuJQDQlE09EajgKEI5qcHG/+vGNSR1TEkskpbBSIBHBKrrZtX0S+OvTX90p3S
         QBesz/1a2dXK5jPhkmDXSQPcHfT/e27G+qGnP6X5p3Hmr8Yh6NiU4jkaQ9V43An8E7OP
         duaJEbZfH8GGTySl0aBmqAzyNs3NTsaqrtLXja7kCqhltku8agBPJGzOZClXyJB1Y/ie
         FrkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        fh=bgd7qCk9cC+9i9EULoeb/njGxEnOw0mEXWraJ2c8wCY=;
        b=h35Ud4ZtbpV5i3yGKMLt1bliyIYdQUXlkwZlrBbR/xaBT0YGeJPn29qyQSSWMrhN9A
         +mks57HMrxBlYM0U8nWS9kp7ttmKrrGp19RmHTHYINOYiEJipd3+heiAwVUjrsYko6AH
         4ib5zXl8qOukPIqzMUye6X6CXYjNPMWnAHL4rOap8ENsb+I2uaJrl2LQZ+1PLe8ArpVe
         d/hMQzemBHFvuDB53a46j4Lbd63QF5719Xopo/QN41CCX+q2p+RNvBwPPqDenak6KHaj
         SVQgtXRmJtVA+UoAgBGBUqvy9E1kShCB+C+8YzEKEhB1k4QAgEqRUmFHC/l1drYsCpoc
         HNDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796901821; x=1797506621; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        b=cEtdgCIesEF6iW6eertBOtIC0sT0qi/gpU166ivS/hucRJXNPEY3/MtLVgBVEWc7z/
         uG+S0zLhRvL0J+h1GajLnX7s+WApFGWUsVANdg/4cILIM4fFUFYDR0z+WUZ93Kxy6Beo
         4r/eP2eIs/9900R7N4Dw87/+TanfgVgQY6K3yMP6WfQyTfqHzTirzvUrHVdI0k3ltWOn
         RIyaWNamtYmhIktp1JG+UbTMwQK8UXOBM6iOdIBP9WySgnkdEvLNCEK0b5ZqnSsZBdJr
         cnPzs4I9+7YW6MTonucjJb//hHloXaxG0st85Za4mt4ZzFJ6/hkYQjqc7De7Ev90EfJZ
         Wq9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901821; x=1797506621;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        b=p3Z4HCf8NnfSt87infRMhqSrBxRD+pZcnLWCA27qPIJSjToh9+Qs3/oNoX+bUwxgvP
         ltRSmRA+L42KF03MFcV2mT9AWv6D2IlH44Jnkhuiy/DgSVVirM/4RTORD6TRMpNoGxzw
         sd7VSY1NcYrJ6Wrpp/IHGAtjvVvSvAfqaeSCuBRp6z0yluc2bC4edMZ4GOom7aTGwR8k
         g+hJjFFa8y36dEDB5L+wyMtT30p2Cp9Mkum1RRM/bYIHS9/QTB0MCr1UY1xhHcnN9EgE
         3US+YEKYwBKtHXY7PKVGn/EVsxiAmB/aUSjw163tVCISrYhTAuYAAjL+VhOKYpsfO0y4
         xOFw==
X-Forwarded-Encrypted: i=1; AL+hErENFOr9yJKIfCKQIZ9RZ+nwJgE3rzdEn2whLQvYxSgVEhKMo35fD0G1vKrIm/qepUhghsnoTC/xWgmUmTw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VRPKfPZiba3GjOdBpImkb00HpBrLlZyEYFWPcpaD9C5j65N/J
	7PXWRVDupbwaqzUhVqmE4RfCyd8ebT9kz24ZxZAmH6wDbaqzWVBXzL1Ur5L6QSTe6YIvgHmymoK
	/efDIjMKUhEQc8TUlk+P+wXTOSb46+waHr8bCIIxBcQ==
X-Gm-Gg: AZFdTZcdxnVFs3dAUxouZwCzHw8Lc9uXQ7MxHmQDwLCgM4MV/u/ADuXKNBrQYlmWkOS
	4aEOPNLtNjAVXKDN89cWwl7ZlcN5oU0wMR0ym2kpLN5cN5VrfESt47X/xEuSIrQS+hPYqrfxZ4J
	or6lAX5w6aopBRQ3lGYaXY7cxBq31wKaWSwtOTRyEk+LBJb61rwZ3wAawZFXVHpbjehbv1E2C/G
	WNlzS+lG2rjsPllpSoKWQTsaiOlfBPhnvUXOXVH6XjqCtC+EfwnrITwWcd/KjhK4iA8b3pg5JZO
	RoxDZNR+3vU5351gHA9CmW7GPvUT6RmDt/G8dRoqO2FPiBcrqHTx2NJquEsfwF+7il9MVFjQ8dB
	+UOpk53EmXPusd6q/pQwwJtPvr7QQN6MfOz4=
X-Received: by 2002:a17:907:2d87:b0:c55:83d9:9817 with SMTP id
 a640c23a62f3a-c55965d5910mr387066166b.9.1796901821062; Thu, 10 Dec 2026
 03:23:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207141707.927138-1-rmustafin@cloudlinux.com> <179689067351.3148.33244166449591959@kernel.org>
In-Reply-To: <179689067351.3148.33244166449591959@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Thu, 10 Dec 2026 18:23:30 +0700
X-Gm-Features: Aa3M54p7-HH3h_6ltbylAQBnO7YOeBJwojTUnhTSDlU6qVDPOb8iNVLDMNbyc1c
Message-ID: <CAG6=z5tduTROp8JKLMB6PGEtz1Kazq-9B2opPj9AEutiajtQ9A@mail.gmail.com>
Subject: Re: [PATCH ipsec v3] xfrm: use the frame's own socket in the too big checks
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, netdev@vger.kernel.org, 
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 3:17 PM <netdev-bot+sashiko@kernel.org> wrote:
> > - if (toobig && xfrm6_local_dontfrag(sk)) {
> > + if (toobig && xfrm6_local_dontfrag(skb_to_full_sk(skb))) {
> > xfrm6_local_rxpmtu(skb, mtu);
>
> Can this hand the outer tunnel endpoint address to the socket that sent
> the inner frame?

This is pre-existing. Before commit 1620c88887b1 ("xfrm: Fix the usage
of skb->sk") this condition used skb->sk, and this patch restores that.
The outer address comes from xfrm6_local_rxpmtu(), which this patch
does not change.

> [ ... ]
> Another option is to take the DONTFRAG/rxpmtu path only when
> sk == skb_to_full_sk(skb), or at least only when both are in the same
> netns.

Steffen, taking this path only when sk == skb_to_full_sk(skb) would
avoid the outer address. The ip6_tunnel case from the v1 review would
then get EMSGSIZE with the inner address, instead of the path MTU
report with the outer one. Should this go into this patch or into a
separate one?

> > - } else if (!skb->ignore_df && toobig && sk) {
> > + } else if (!skb->ignore_df && toobig && skb_to_full_sk(skb)) {
> > xfrm_local_error(skb, mtu);
>
> Is the fix complete? The IP-TFS too big check seems to have the same
> mismatch between the sk argument and skb->sk.
> [ ... ]
> Could iptfs_is_too_big() be gated on skb_to_full_sk(skb) in the same
> way? Alternatively, xfrm_local_error() could use skb_to_full_sk(skb)
> and return on NULL, which would stop the oops at both sites.

IP-TFS has its own output path, which this patch does not reach. It is
fixed in a separate patch with its own Fixes tag and Cc stable:
https://lore.kernel.org/all/20261127142550.66326-1-rmustafin@cloudlinux.com/

An early return in xfrm_local_error() stops the oops, but the frame is
dropped without any error. Gating the caller on skb_to_full_sk(skb)
lets a forwarded frame get the ICMP error instead.

Br,
Rustam
