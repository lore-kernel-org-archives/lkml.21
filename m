Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497037;
	b=eHcsw6CTs6+EMzZk+U8g5BHiKYTPE2tGnoaUlXpDhCk097gngTRsEu7J+a8mAn1vUYP8
	 xfPBn9JcPcG+mTKEewk95UbblXC7Zw1iXrWwD8wnJjUnhwsDQ6R6AALbwvK5RUm0TSv6Z
	 D2rl3fBzWFhd8bB+5GxKef5tpo/SCVAaqAvnjlXrur+OlcznsJHj//Cv0+ZeDdiHDGC9z
	 x2RfmmYoUGUCp+LF+Efn1FmdLFNZRF1uRSTqtk4+RyFZOhMeMcqua9eyiaKtbG8YdzVF4
	 CCXBlmrxweYuZnp9K53KA184rDUIet1+3gTB0xUUkTcrLBnxlybOmuTm2xQZlUk89MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Iilr0tIcZiMJ2Bc0FM2J3OvaQeegh1esGH5KJam/5tE=;
	b=UZn0RlQnjbnjBCLvdtu26VHe+cymKSxPi5dbzPNqjz/aUAPz9x8D+LMf8MD739BiBRx6
	 JDHcg/Bm8HcLVoyfiFgaXjctKJdvFfieLJ8uEqLbINJ6UC1NiaArOR+lFjivY6VW+GdEI
	 dY+AXh1cqXKf61z2GM9E6M8AWc02MKzAtc8g0tp7Tl33FnMcS4bClZ76m7To2jxPrHXhM
	 cuixxeAWIj7Iz8k9ZmXonrRn/N65l3k/pPsDAjsGUzLxh2QPOkf0ErRKQ/IXvEHRmRkmT
	 g31Qwjw2UvEMhbu8YEmnZuXW//pwXmL2pub5zHjbE3K5tZI6hJoM7NG5bbPQqkZkREw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MSSeoI9r;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACA9606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACA9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MSSeoI9r
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560753073acso66903791cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798497036; x=1799101836; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iilr0tIcZiMJ2Bc0FM2J3OvaQeegh1esGH5KJam/5tE=;
        b=MSSeoI9rr7RF2Wx/oUuKI2xHhukEnvxxdudaGdEQCUABDNxHRz4mklTzhz9wHtG0Vk
         7Q7ZFfarQACN1wVxl4gNod6eFpqoq4dvp6HhOwL0l+JLpyAaeYP/7z1qN1qbDtvvjTJ8
         XoAtaceX3wRv0zds18R5LQY/4OzKBjKtlFv8fJwvhGXvJxrtb67gUWi5XqlwBf6/JTvD
         kTm08kpzTWI5wbXfvVxXaqbWOGmkIFrlvEdbvEBGCeiQBTUxCCbDUoIVcz0KXCpbBQCG
         NrECTu2kEqSF4IEHXbVTTmC4lyw2e0J4CFVb61fhNA5VEshJswXe24WXUHs4t/O0xiHt
         G6aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497036; x=1799101836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iilr0tIcZiMJ2Bc0FM2J3OvaQeegh1esGH5KJam/5tE=;
        b=LJohlY6ur0VGw+hTfJVQ4P/iO0SmPXyIYfKlmKlS3bRJ5L9WOmX7bJwtASib8AD2E4
         7CT7Hp9tdpEDoOQAj2dskuSGcR7bU8qJ4ctRdT3u026UXUljD4m7TdXaIohq4fKGkL+/
         IqefPSB6X6jfye9xJStAypGTy5no2dQ1QSWeXWSZtk3bCwjk+e2jnm1kzD/h3M//KgCI
         863sxiWigBPveR/k/N/hl13XtWOSkwYzGJMyPYYtG4dbljUD7t0iMvW8DceIr+7JTUIn
         2WWqBuoDQ2CPsAdbX2EsP2UdbdSLFNhM2GGfR0s4avuz6HJFzdinaWl/d8LuoWGY0wNT
         VJ1Q==
X-Gm-Message-State: AB4q+uG67uxsgLjONgAQSJqswexR0J+4n+k6T638Tr4n8oBKNojGzJxM
	1xW1NRFKvn9x41CcWlhH2zOqV+8diSy0jGTt62mcDeFVL0AtnJP0VvkD0kxBu/uHy3mRhkYfLB6
	oRjPVqjyH9g==
X-Received: from qtblm13.prod.google.com ([2002:ac8:628d:0:b0:562:3602:ad87])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5f4d:0:b0:533:3bd5:b6e0
 with SMTP id d75a77b69052e-5608f49dcb3mr346613361cf.59.1798497035526; Mon, 28
 Dec 2026 14:30:35 -0800 (PST)
Date: Mon, 28 Dec 2026 17:30:34 -0500
In-Reply-To: <20261225-auxclock_v3_netnext-v1-3-c90526c21bd4@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com> <20261225-auxclock_v3_netnext-v1-3-c90526c21bd4@intel.com>
Message-ID: <willemb.2f07064fb73c7@google.com>
Subject: Re: [PATCH RFC net-next 03/10] net: Capture system counter in sk_buff
 for software timestamps
From: Willem de Bruijn <willemb@google.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, John Stultz <jstultz@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jason Xing <kerneljasonxing@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Christopher S M Hall <christopher.s.hall@intel.com>
Content-Type: text/plain; charset="utf-8"

Christopher S M Hall wrote:
> Currently, software receive timestamps are currently taken early in
> the ingress path using CLOCK_REALTIME before the destination socket is
> known. To support binding clocks other than CLOCK_REALTIME, for
> example, an auxiliary clock (CLOCK_AUX), capturing CLOCK_REALTIME is
> useless; Auxiliary clocks use an independent time base that is not
> related to CLOCK_REALTIME.
> 
> Add struct skb_swtstamp to struct sk_buff to record a 60-bit clocksource
> cycle count and 4-bit clocksource ID (cs_id == CSID_GENERIC denotes an
> uncaptured value) when the swtstamp_needed_key static branch is enabled.
> Place swtstamp immediately after the headers group before alloc_cpu and
> tail so skbuff_clear() zeroes it on allocation, and preserve or reset it
> across __copy_skb_header(), skb_clear_tstamp(), napi_reuse_skb(), and
> dev_queue_xmit_nit().
> 
> The 60/4 bit split accommodates future growth in clocksource ID values
> defined include/linux/clocksource_ids.h and sufficient counter value
> range to accommodate wrap around. A 60 bit clocksource counter value
> wraps in years.
> 
> Hook swtstamp_set() in gro_receive_skb(), napi_gro_frags(), and the four
> ingress paths alongside net_timestamp_check().
> 
> On x86_64, swtstamp packs into the end of cacheline 2 (offset 184) with
> no new alignment holes; struct sk_buff grows from 232 to 240 bytes (4
> cachelines), struct skb_shared_info remains 320 bytes, and struct
> sk_buff_fclones grows from 472 to 488 bytes (remaining 8 cachelines).
> 
> Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
> ---
>  include/linux/netdevice.h | 17 +++++++++++++++++
>  include/linux/skbuff.h    | 14 ++++++++++++++
>  net/core/dev.c            | 17 +++++++++++++++++
>  net/core/gro.c            |  3 +++
>  net/core/skbuff.c         |  1 +
>  5 files changed, 52 insertions(+)
> 
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc0..336662922f65 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -5471,6 +5471,23 @@ static inline ktime_t netdev_get_tstamp(struct net_device *dev,
>  	return hwtstamps->hwtstamp;
>  }
>  
> +DECLARE_STATIC_KEY_FALSE(swtstamp_needed_key);
> +
> +/* Capture the raw clocksource counter for later conversion by bound sockets. */
> +static __always_inline void swtstamp_set(struct sk_buff *skb)
> +{
> +	static_assert(BIT(SWTSTAMP_CSID_BITS) >= CSID_MAX);
> +
> +	/* cs_id == CSID_GENERIC (0) denotes an uncaptured counter value. */
> +	if (static_branch_unlikely(&swtstamp_needed_key) && !skb->swtstamp.cs_id) {
> +		struct system_counterval_t counterval;
> +
> +		ktime_get_system_counterval(&counterval);
> +		skb->swtstamp.cycles = counterval.cycles;
> +		skb->swtstamp.cs_id = counterval.cs_id;
> +	}
> +}
> +
>  #ifndef CONFIG_PREEMPT_RT
>  static inline void netdev_xmit_set_more(bool more)
>  {
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a14..91d5918a67ab 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -601,6 +601,15 @@ struct xsk_tx_metadata_compl {
>  	__u64 *tx_timestamp;
>  };
>  
> +/* Added together must be <= 64 */
> +#define SWTSTAMP_CYCLES_BITS 60
> +#define SWTSTAMP_CSID_BITS 4
> +
> +struct skb_swtstamp {
> +	u64 cycles	: SWTSTAMP_CYCLES_BITS;
> +	u64 cs_id	: SWTSTAMP_CSID_BITS;
> +};
> +
>  /* This data is invariant across clones and lives at
>   * the end of the header data, ie. at skb->end.
>   */
> @@ -888,6 +897,7 @@ enum skb_tstamp_type {
>   *	@network_header: Network layer header
>   *	@mac_header: Link layer header
>   *	@kcov_handle: KCOV remote handle for remote coverage collection
> + *	@swtstamp: clocksource counter and ID captured at RX, zero if not captured
>   *	@tail: Tail pointer
>   *	@end: End pointer
>   *	@head: Head of buffer
> @@ -1100,6 +1110,8 @@ struct sk_buff {
>  
>  	); /* end headers group */
>  
> +	/* Zeroed by skbuff_clear(), so it must stay before @tail. */
> +	struct skb_swtstamp	swtstamp;
>  	u16			alloc_cpu;
>  

We cannot expand sk_buff itself.

There are other ways of sending data along, such as skb extensions.
Not saying that that is the preferred option, just an example.

Or, use skb->tstamp and the remaining bit in skb->tstamp_type to
denote this cycle mode.

Similar to how commit 97dc7cd92ac6 ("ptp: Support late timestamp
determination") added a union  in struct skb_shared_hwtstamps.
