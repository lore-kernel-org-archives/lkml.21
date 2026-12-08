Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696080;
	b=wQwidQx6Iv+oo3j0JTLzXJpvdXfWbxGytNMfgXP7vRvcIijwqed/OIoSAHFCF4ZSb3qn
	 QeL5NC5AhYWMvEE6TQuDDuih4duEQa/81gRwrWGislC0GTUwinLg0ZO2ZfJgOMTT+wfeF
	 +OIjEPbXg0q25wevNCmd4Og7c19hRUNyaT1PEUbMwici1Hb4DWqpdj6WQO3t61oTc+ZEx
	 sof8+iTvnlnZO7puSKqQ3WsHyMLZFzQdTF1JTIKTy0BQkoAFECjSJkgrYB0HlP4Kr5+63
	 F7LMVXPB4MwInBfYQ3wDh5lDsE8jROzk5c8o+YaoVKH0n77JjvoFZiYtA2xz7/gLz6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XeDLPHrgXQeta2ubMXlO5JUCCTu/IZ71fKB9pXSNroA=;
	b=QtDJqjpKeg002ID5Bfp0/GEeiaTfGFacvIo9b2T14F46P8a+JDeitOGY1rQIu2qfJKtY
	 pNhCDBh6Spwt7zufamu7UYs0wz05sq6Q+k82v3hdWr5ZNsEsST9RcQyUJjA1zD5+3JjD4
	 rf/vo5Gq/kGzZUKQ7O2yk9wRmZYIsJvPZhB+eWYvbYLvz0yU/xmk8phLt6OQCkUYh/nXq
	 RITONoVP1gX2HsNB68enXj2xhYsWqZf6ckJiAEAH5z+DPbmcM9YvT+NoR2dqu86RrILU5
	 avqgkbliariOMKzHuDOLEe4PVMv9Z9Oje6EZU45lZ2Q5Gj60sL4EN1fF74v9dowkofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONgcQBdq;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D270E606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D270E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONgcQBdq
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e521df962so24336581cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796696079; x=1797300879; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XeDLPHrgXQeta2ubMXlO5JUCCTu/IZ71fKB9pXSNroA=;
        b=ONgcQBdqEj0DHISGxXwSP53cAtBS+Iq+unzHKWrNubUdEDwKD9Rv2UZ82S3MkB1Fxp
         4lGLIxn3QR5iOdUF39vR/kS6cohaLg1OeHaDfKRuDyz/Wz/qNKvGyWidB9+zX1PdYveV
         tE72CN34bH01YfDxxTPYWZ6l+yUzQQlkJtGx20XEV8dA88bcJ0uAqQqfjfZwLfvCCgJK
         g0BQVl/+iAi2o7qxenbbwTeifneUjUfySdTuVINpkULgLRINXb4T1ubLqVZDBQjtZsBp
         FYqNXUklZfpLjfKcnQSPcEUbytPtBdV5qfYXGkeRagTp9SBNsU6gLz0o69sSB7LB1Fqf
         AxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696079; x=1797300879;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XeDLPHrgXQeta2ubMXlO5JUCCTu/IZ71fKB9pXSNroA=;
        b=wI0GS0HB3if9vTbKBMZBzkoGUrFfWvb6KFGxLE1f0D45nukmBYTbz3MLV3IjnqN/CD
         AymPw40udAskd9AcvI1jNIFjotrteID01gnI0b+MehfLzRQiWam2WMi+UBjI8ESlfkJ4
         iM6oWD/3rRJmUri3oKMpBJqmOu4c2n016VooSbnCBRpJKTOzDG0k7w3nKAQaV/8MEeq3
         09SKgw8MwTPduFq8tgcgRUh9YL+MfxWWWP4DMrBvKvvF7s5olILFjM0bDT6D8aq6qMnb
         bsyP/NjVxfy+jpXLieZfVTav64FbVwTAWEmX5gBv3XUFc6suuhZMU2iGK10zUgUJ7yhl
         34NQ==
X-Forwarded-Encrypted: i=1; AL+hErEEYT857IfPCNDFUfx1wQpFBJmXlyttDS5eoaQYDgFlhb3kRDqAbeWAKeu3PJpnmv0i9CsibhB0VbfKRVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mNp4j3yHEhxGTUU9NQuFhGXR4UelUM1xHVR3CwA0W1Ze4Pawf
	IzxKkXs64KlQ0+9z3wddh/YFftTP3OOsSJnC56ECoNHt0KN11SCk/3iMbvRYVYV7oRQDwE0d4W0
	/thYdhWhjUA==
X-Received: from qtqv15.prod.google.com ([2002:ac8:748f:0:b0:55d:38be:35af])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1e92:b0:55d:36ca:3d59
 with SMTP id d75a77b69052e-55e3896b0cdmr181746541cf.12.1796696078533; Mon, 07
 Dec 2026 18:14:38 -0800 (PST)
Date: Mon, 07 Dec 2026 21:14:37 -0500
In-Reply-To: <20261129020508.70428-1-zhaogongyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129020508.70428-1-zhaogongyi@bytedance.com>
Message-ID: <willemb.30d4ad4cfe4a3@google.com>
Subject: Re: [PATCH net] tun: reject oversized skb head allocations
From: Willem de Bruijn <willemb@google.com>
To: Zhao Gongyi <zhaogongyi@bytedance.com>, netdev@vger.kernel.org
Cc: Zhao Gongyi <zhaogongyi@bytedance.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Jason Wang <jasowangio@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Zhao Gongyi wrote:
> tun_alloc_skb() moves payload beyond the page-fragment capacity into
> the linear head without checking the resulting allocation size.
> If the head exceeds KMALLOC_MAX_SIZE, kmalloc_reserve() retries
> without __GFP_NOWARN for tasks eligible for pfmemalloc reserves. This
> can trigger a warning and panic when panic_on_warn is enabled:
> 
>   WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x111/0x140
>   Call Trace:
>    kmalloc_reserve
>    __alloc_skb
>    alloc_skb_with_frags
>    sock_alloc_send_pskb
>    tun_get_user
>    tun_chr_write_iter
> 
> Reject requests whose aligned head, including headroom and
> skb_shared_info, exceeds KMALLOC_MAX_SIZE with -EMSGSIZE before
> allocation.

Please also fix the same pattern in tap_alloc_skb() and
packet_alloc_skb(). Separate patches, but as one series.

> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

This was introduced in commit ce7c7fef1473 ("net: tun: change
tun_alloc_skb() to allow bigger paged allocations") (ae6db08f8b56 for
af_packet and 37dfe5b8ddeb for tap).

pw-bot: cr
