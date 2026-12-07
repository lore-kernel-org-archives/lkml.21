Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655453;
	b=1XKIMbdwpiRQ4owwF75XVg8kgGVhxn/SDhLWL49H0Yjs2UAVvjZ5VJkE3lmRG7Qo5g08
	 Chp9+bGuMI14wTDfAg/0uD8bv8jB5hl+42FHTBf7YZFyxgy8Zib4m0hzMMdAZYredLdwa
	 R9Ow4EVBQGYRcZPLNoEGe+o6Z15wXDbG93DI4b5YKgmCD4h3ImC3gkyuwED993o+njJwX
	 2AxOkne9Np+DHdFoug+Xnz6QmlWdPwb11fgbGNolD6iUzC4kAkBwy2S8lMyzeDzyykrae
	 0ei2TD4AYY/qRzo1yvwP0E286UoKMB71uVEsW5vYDGv8zrH+fXKV36Tqt2Ak4CM6QeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iWTVUz7/DnqEhcnv+WDqVV3yA4ls9g/FwKBUFzyhuJo=;
	b=e29YcHK9sywr0X59AOVr9CPWIxhxS4bvrEoa6M0rT3zKTOMHT8pNzj9XkP7HwwZfJ5n6
	 pOT7TMmSGUTywJjABUYImNZUGtSZm8c3qWtNBYG+aVkXayX+wueF6WkJ6eOSKWzEeNSDd
	 Wh0DYfWottcqy5PeQdLwa1c4dh2u0NY34KX5unPFra5t+87YbkBAR1K9MYEv6Ae9TOUgN
	 OO3aSOwmcdm/cENOVu2/dBIjnCzVGMYVWRErEcR8uTIv9eHj3G+FLW6HD5U4ZzP1wIAGg
	 HdlC7Pbzt+xycIyIxsLSuuyBtXfXhAwvMz26cjQoEEE5ZdVPOG0ONrZa1xHIHG++7vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FoWmZwiY;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49E5606A696
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49E5606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FoWmZwiY
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso940668a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796655452; x=1797260252; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iWTVUz7/DnqEhcnv+WDqVV3yA4ls9g/FwKBUFzyhuJo=;
        b=FoWmZwiYXqvt5JS+Gjyjck90tnctUE3Q6k2Fw0iEmPQ0uV7CLBW5Kqp94LhR3Vpbv8
         htt9tNFZMSZTn4P+vILqF7D7i0DXOESFQ9toPIYGZXyNb5x/fDP/A2UeVDQm3Sp85/Sr
         +aRACz5MlVK9FJos5SLz/MiNs4Pe+7yc6lbAOsCpoA7lhMuHSVXFcG7RnylxkrsuZKTR
         UDrNDtyf89/HLwYEBDAJcBGBAyWhZh6I80bu/5MYhqe9b9Wi/D6pdq7kiUdyItd9QZkt
         dN3kNvLDKlC+d/yJqsZt1XClhT3VWURJLVviH1qxlMXMH0sTW9w4yAe/fSpXwa8Fb1tN
         i6/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655452; x=1797260252;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iWTVUz7/DnqEhcnv+WDqVV3yA4ls9g/FwKBUFzyhuJo=;
        b=Ag4Afj0H6JmmmYLTIPtX5473UIl/23JQAgc/IDWZzMAlts4FQAIXlAzyydRxlDcF8I
         Ktlvlr8MJI2KMbZ+Pzs8Ceod/6sqy3pSTUwwqGqBlhYAuRxUjdRM9zYLUe8muvpyRLDu
         BYB7OqMnR196glurcV7yaurJXZbKxaJ7VAXXyfaP0tE7zZskUG8tVyBiWuqp2nFf0iax
         lRohxgwcMfAVR7lTXFJUv/0vff5KcVkHrV946dX9QJtPq1DKkf1nrnw2l28PtOdIMNeZ
         jIYtmEc0epT0C1LTHHHk59Y6R1AxHdq0QXKdksx32Fxo4AfnmYEE45wpo4bHOL36K8K5
         yNZQ==
X-Forwarded-Encrypted: i=1; AL+hErEcEwdeKkf94KD1x83KIlEf0+z7xKK0rlxLUeqVYP2WBBId5azU+8yQkS/sGGXhGFq78U2n+UzHic6BkmU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZxYW1O3AhA1pHzpVZpGUhABNjn8Ih/bStJ/oB8z6VaH9SW81N
	k/1hSM3KyrmtUvHI3lmApNDJoNq6Yaz2cm7cpZUmkaMbPIwggNPLY6kp60VDr9wyESZ1RqmPcLW
	8E3e7cw==
X-Received: from pgca12-n2.prod.google.com ([2002:a05:6a02:638c:20b0:cca:d82:90fc])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:d84:b0:40d:f5c0:8533
 with SMTP id adf61e73a8af0-41562921f42mr11619100637.68.1796655451840; Mon, 07
 Dec 2026 06:57:31 -0800 (PST)
Date: Mon, 7 Dec 2026 23:57:31 +0900
In-Reply-To: <20261204054107.96092-3-tavip@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204054107.96092-1-tavip@google.com> <20261204054107.96092-3-tavip@google.com>
Message-ID: <axbFzq0klamxNIQ3@google.com>
Subject: Re: [PATCH net 2/3] tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 05:41:06 +0000, Octavian Purdila wrote:
> In tcp_zerocopy_receive(), when copied_seq lands in the middle of a page
> frag (offset_frag != 0), the loop breaks with zc->recv_skip_hint still
> set to skb->len - offset, the entire remaining length of the skb.
> 
> For multi-frag skbs (such as GRO or BIG TCP skbs), this overstates the
> number of unmappable bytes: after skipping only the remainder of the
> current frag (and any subsequent unmappable frags), the remaining full
> page frags in the same skb are mappable. Returning skb->len - offset
> causes callers to read() the whole skb instead of realigning to the next
> mappable frag, and causes tcp_zc_handle_leftover() to over-copy past the
> frag boundary when copybuf_len exceeds the remaining bytes of the frag.
> 
> Call tcp_zerocopy_set_hint_for_skb() before breaking when offset_frag is
> non-zero so zc->recv_skip_hint covers only the bytes up to the next
> mappable frag.
> 
> Discovered by code inspection while investigating low TCP receive
> zerocopy rates with BIG TCP and copybuf enabled. Reproduced on an
> unmodified kernel with the new tcp_zerocopy_receive selftest added in
> this series, and tested against it and tcp_mmap.
> 
> Fixes: 0c3936d32f75 ("net-zerocopy: Set zerocopy hint when data is copied")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/ipv4/tcp.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index b94d5b2d77daf..bc9548c4212b7 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -2291,8 +2291,13 @@ static int tcp_zerocopy_receive(struct sock *sk,
>  			}
>  			zc->recv_skip_hint = skb->len - offset;
>  			frags = skb_advance_to_frag(skb, offset, &offset_frag);
> -			if (!frags || offset_frag)
> +			if (!frags)
>  				break;
> +			if (offset_frag) {
> +				tcp_zerocopy_set_hint_for_skb(sk, zc, skb,
> +							      offset);

here we know frags && offset_frag, we can skip skb_advance_to_frag()
like this

if (offset_frag) {
	u32 remaindar = skb_frag_size(frags) - offset_frag;

	if (zc->recv_skip_hint > remaindar) {
		zc->recv_skip_hint =
			find_next_mappable_frag(frags + 1,
						zc->recv_skip_hint - remaindar)
			+ remaindar;
	}
	break;
}



> +				break;
> +			}
>  		}
>  
>  		mappable_offset = find_next_mappable_frag(frags,
> -- 
> 2.56.1.915.g69d5ec7298-goog
> 
