Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654533;
	b=fs++2Iuu4zWd4RwsRumCb4hHMkQwcwGTx4fbuf/eCssrvIHxjibo7vy1f3CUsBJz++yq
	 WtcpLqpfJQYStbYnHOk1PofVxZejQhXmI45XElDGzY0WOwTlRvJQyCfyiXet6noQ069UX
	 kSISspcJHzK8UrQs3Jkfv5jdqlxVMIbOXX84Z2i0RpYgTDuOokO8MoHTVt4NtEiiBKd4S
	 hxCZwIGJVjlDXU5nhcm77YcoQLsSeIjJa2p2ZNejI7XcIySee02UFoBgKuOK1+hgad/uR
	 /UBgmvY5NXXqDmbAZirG3k2HUZINa7ZbWjUxiYFEIaQyMV7T+dtUZ3aT6JE03tkZNpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=M/bMGAsfpLcNQkHS62jscySwp/nKPZYke9n4iXYG6GY=;
	b=KmepS+acl6ELvrxbKBm+xQznI8/0HZPnoW/H73lRPhMD78k/KABCxDh2+hCPlQ9F1Y4a
	 WkXSxBDoUXrsazEnowd4ya3f/4/gLB5fvNKAmA7u0LZsM0fcTlQYc/kXrytPCwNlPFSxa
	 TIe0s2YjXQN3tzTXzppoJ0UGiOTMZJgghDfN4fpV3HMV4CUmq2/Hv1LvrwYA5b72ussaN
	 yALDAkXXFcfuB2LtI3bU73RsSLdiimJkjgR76WnlQYrLvQAY8vEoOeSiVJ0zgQTVoC6uq
	 HER0CwRm14l5nMSsqFkPWR+wWE5zdg8fKFd9kZWnsEjwE5l470Azf/w2MXCIzTWDbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JlmZtVAk;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC733606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC733606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JlmZtVAk
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso33875765ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654532; x=1797259332; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/bMGAsfpLcNQkHS62jscySwp/nKPZYke9n4iXYG6GY=;
        b=JlmZtVAkKJyo9Vy2AhhHhS2oby9D4GB77IL9N6qaNHBAdvusBNQyoWyk8Qn3fqR/Vg
         U3eE29RgUJuzY4YBF01SwqWRtrFXlEgEucpbFOVVbZ6ZyXvCTJfOkWtEzrQDv7MYm2qH
         Op3dzELUkmBl5jpzOUz4Ldh+GPH1g8OQ+k9TOBRfYPB8f5vIeLAizYOSE64d0imr7fMu
         wz78JjfpZAz7aKT//Jg7J5mfewzaAx0dkVfTIyGE4q2EMHp6sTLZxIKSJhqNJddFaFcM
         Co9txNTafqS93q02A2Xs65ntEn95TF0AsoReXAsD8RjX+WkTPgimTaRuRQjE1+qOQx0v
         BsJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654532; x=1797259332;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/bMGAsfpLcNQkHS62jscySwp/nKPZYke9n4iXYG6GY=;
        b=gDv2h4GIvxgQNCnvFqU/LJdbc7e7RdXCYmc6ChTZ2hDOzRbjiWrSrpHYndydB5QGgY
         iSyf9fUgiS24D2V/C6tQ3E6OuiyDQikEplB7fkut4asUDFSgmtCc+mufxaRti43rYui7
         SkyCYnIKTPeFwFfi0z9jYv3HoHXVbE9GRYZvlnGmVuFrUd0/CBukqj89QY/bvUb0Hk70
         Sv1lnf/4Wporx7mt9u8pbZnjEaEqqEB0KWhu7KFEUcJ5IWvTjNgMB/9Zw/bxh897eIMh
         eAkd/81jJ3TWTIeq/4DVMMSAApA4Ctvq4pcw/Qjt78vyilVKp+KzwZmq/jiC2ggFl/p5
         YzxA==
X-Forwarded-Encrypted: i=1; AL+hErEfjEWxksO2FCAqZp+T6pXmlfnlHAnrnN/lha6Z4cexUG4LlTtoZJFp6uOLPSVid27ihYEzIEmWkZWVM/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFxZjUO8iVWIQR9peUGHmGxYNaMMG1EKjmV0dfmI6GeuPTMGvC
	UZ+qjW9qddHUujCNTw9NWagNqgtXU4iYuJf1ZuqXhNzB9oFg/J4rHiDBEnVyeIem/2DyPIFEwQz
	gbk7Haw==
X-Received: from plblo5.prod.google.com ([2002:a17:903:4345:b0:2e8:bfd5:b889])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:3c68:b0:2ef:e25e:e13c
 with SMTP id d9443c01a7336-2f1b9e789e2mr106013065ad.5.1796654531886; Mon, 07
 Dec 2026 06:42:11 -0800 (PST)
Date: Mon, 7 Dec 2026 23:42:11 +0900
In-Reply-To: <20261204054107.96092-2-tavip@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204054107.96092-1-tavip@google.com> <20261204054107.96092-2-tavip@google.com>
Message-ID: <axbDfJb__Kxu53M9@google.com>
Subject: Re: [PATCH net 1/3] tcp: avoid spurious leftover copy in tcp_zerocopy_receive()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 05:41:05 +0000, Octavian Purdila wrote:
> In tcp_zerocopy_receive(), zc->recv_skip_hint tracks the remaining unread
> bytes in the current skb while mapping pages into the user VMA. When the
> mapping loop finishes because length reached zc->length while at least
> PAGE_SIZE bytes remain in the current skb, zc->recv_skip_hint still holds
> those remaining bytes rather than an unmappable skip length.
> 
> Because tcp_zc_handle_leftover() runs before zc->recv_skip_hint is
> cleared for length == zc->length, a caller that supplies a copybuf gets
> copybuf_len bytes copied out of the next mappable page. That advances
> copied_seq into the middle of a page frag, forcing subsequent
> TCP_ZEROCOPY_RECEIVE calls on the same skb to fall back to copying. This
> commonly triggers when GRO, coalescing, or BIG TCP produces skbs larger
> than the user's receive mapping buffer.
> 
> Skip tcp_zc_handle_leftover() when the requested mapping length was
> filled and at least PAGE_SIZE bytes remain in the skb, while preserving
> sub-page tail straggler copying when fewer than PAGE_SIZE bytes remain.
> 
> Observed while investigating low TCP receive zerocopy rates in
> throughput benchmarks with BIG TCP and copybuf enabled, and confirmed
> via code inspection. Reproduced on an unmodified kernel with a BIG TCP
> loopback reproducer and the new tcp_zerocopy_receive selftest added in
> this series, and tested against both as well as tcp_mmap.
> 
> Fixes: 18fb76ed5386 ("net-zerocopy: Copy straggler unaligned data for TCP Rx. zerocopy.")
> Assisted-by: LLM

nit: this tag is obsolete.

> Signed-off-by: Octavian Purdila <tavip@google.com>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
