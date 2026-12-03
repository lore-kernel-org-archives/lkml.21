Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295356;
	b=U81D+LISN9x3xHHADQXUCZ0F3mANheJe4cjDGKa8DJCwCWHHBflf+sxByknkNRxb8AfH
	 F7WS8fYBPG80MdySMzSdXH4aQpWj2LdqieikCJZ9xhW3C4JIVDTbhe+2L9PBqVkpBmVeL
	 U/fPOQjIN3/bqjSOZ01Lbl3BjNIdUAA7rw9qRVwIO5zp6bJKNsr7Egjq5I97pB4Icr4Ir
	 AlE68+JO/G98YKiu2RIg76DFGQ87DpgKxG9QicItTkQz5dbt92IXr4wvftl3uCUbmyZIA
	 BC+pGD7RvLcZG2KpePgKCMBNR4fL8zdMCJ+0YJUfu5NPxevCN0/Zg9nN+g4F+e6jh9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yzQzG0NeMPVoMr++xsY373F6tTLm26n7LaIvJh+T0+A=;
	b=x8QDggMJ+shuadx0GTwxzewSwsuxHciLrotUHJxCKC1HeC6oxsvLwAhnJY4F5tDrFFYU
	 r3Ut6VW7aPc3VUxqvTy2V1m+eefHrKqslpZHi1BVrA2zkTRPFRKwcESNv9QeLvZ/nNNVL
	 2nw3vd5HO/u5wPilTRv/o9IVdSI1XkNjaj495jneWbc3u+Sf/+5LGJzFbYxe2Dv9ILD97
	 Ovr56Sh54F4b9hPxhXXnUbK2IQFS4sx22DwYis/KIZwv/NJ6ph6gWpWDulpwz6gWk3afe
	 BVAqNxo9P6/TNOXipSmugRwu5moBbhhXS2oMLpHyWR/Z57+A1VoVJzPdS8zNNWbRZww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VmGepZWp;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F9B606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F9B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VmGepZWp
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8c5408e418bso10391692b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796295354; x=1796900154; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yzQzG0NeMPVoMr++xsY373F6tTLm26n7LaIvJh+T0+A=;
        b=VmGepZWpkiq7N+h4tOw2YJzoBBomYvBbNGGZg3lOFZz69zJN2jJq/yKQYsZFMoDPHx
         zPsWHXoakw/sVgtrLz8SHIhGYpRVmT7E3KpX0OjdME/5RxEAWbGAEk8s55GQkHI/m7hf
         Vz8pq0qcj13W5hGg6aXAhI6MjWAHbzVkqw9LQDdnrHhXuJ6I4ogsuu/mikF/pltp33Qr
         710a59Qo6OwCnhfYabZz9/qQAE5cPtXHfKxo2M2bx4NXIZg+pkoBH0B2DWMragEt8KjM
         FW1Yd7WXyvRLV/aHHKjKBqwHjaRbuQcS4/d+HeLXDydMiQBmkpzNliZNyXxJ4VICZu3H
         Yd7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295354; x=1796900154;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzQzG0NeMPVoMr++xsY373F6tTLm26n7LaIvJh+T0+A=;
        b=HdkepCNZ0NdF66mA/coo+QVY8Uy5aZOWz6egNVC56HKEDCCcVoqtdhuLgRqfJVph1h
         YSDpO2gf4GAEGWGhaK/IlijmW16MqDXFA9T+xPdbhfIOhrbt+K/q1TcOuBEFoQcVnOdc
         G9ufy7n7lhQM7swRdiKOFdPn58es5PaCUdbVRF2DS+oKOZ8kW3rvs7/fIHb903+OXv2x
         Zbhk+ZC8Jm62ND72OiW4AlF/0JXGg0BGb0uZpEtMWK3VAk6m8sMF6MW7ElDpU2kpoY50
         XHFu1nSUnpifLzhYqGFVB9EZtqE47g5nYn6ym6vGDFdgQssGzHY0vKN2WTBRBMyDVqSD
         vp8w==
X-Forwarded-Encrypted: i=1; AL+hErHQSUK/vR6BB/MRtWYJZ6+idzHjAAhz3f0N4nairjnRU1JVoQ+6sgiTqJp4LORBa+43boYz6aKRWw7fSOs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9I0UNweZ1eHbTcYRjvLBaLm/vmwhVQgkS8grfo02pp7tP9JBGc
	uxY2KdOmG1jAtozUy6UAZs03PRQdfRWvb2lDHNp/F3S+cKCx6C0tg/yjEutw99aqzwAKX9FeLYt
	YD8n0Aw==
X-Received: from pgjk20-n2.prod.google.com ([2002:a05:6a02:81d4:20b0:cd8:c4be:4fc3])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:1605:b0:3e0:d508:59a6
 with SMTP id adf61e73a8af0-4014b5642camr47633637637.13.1796295354039; Thu, 03
 Dec 2026 02:55:54 -0800 (PST)
Date: Thu, 3 Dec 2026 19:55:53 +0900
In-Reply-To: <20261127045059.142247-1-jiayuan.chen@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261127045059.142247-1-jiayuan.chen@linux.dev>
Message-ID: <axFKsB7JELrpjnRg@google.com>
Subject: Re: [PATCH net] tcp_metrics: fix zero snd_cwnd_clamp from a half
 updated entry
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 27 Nov 2026 12:50:58 +0800, Jiayuan Chen wrote:
> tcp_init_metrics() takes snd_cwnd_clamp from the cached TCP_METRIC_CWND
> when that metric is locked, i.e. the route has "cwnd lock N".
> 
> tcpm_suck_dst() refreshes a cached entry in place. It writes tcpm_lock
> first and only then updates TCP_METRIC_CWND from
> dst_metric_raw(dst, RTAX_CWND). Readers only hold rcu_read_lock(), so
> when an entry that had no cwnd metric (value 0) is refreshed from a
> route with a locked cwnd we can have:
> 
>   CPU0                                 CPU1
>   tcpm_suck_dst()                      tcp_init_metrics()
>     WRITE_ONCE(tm->tcpm_lock, val)
>                                          tcp_metric_locked(tm, TCP_METRIC_CWND)
>                                            -> true
>                                          tcp_metric_get(tm, TCP_METRIC_CWND)
>                                            -> 0, not updated yet
>                                          tp->snd_cwnd_clamp = 0
>     tcp_metric_set(tm, TCP_METRIC_CWND,
>                    dst_metric_raw(dst, RTAX_CWND))
> 
> So tcp_init_metrics() sets snd_cwnd_clamp to 0, which is what commit
> 363c8c79220d ("net: ipv4: add zero check for snd_cwnd_clamp") tried to
> prevent.
> 
> With an mdelay() added after the tcpm_lock write to widen the window,
> I can hit:
> 
>  WARNING: ./include/net/tcp.h:1580 at tcp_init_transfer+0xc16/0xd50
>  Call Trace:
>   <TASK>
>   tcp_finish_connect+0xec/0x2f0
>   tcp_rcv_state_process+0x8ae/0x3060
>   tcp_v4_do_rcv+0xbe/0x580
>   __release_sock+0x1a2/0x1d0
>   release_sock+0x133/0x150
>   inet_stream_connect+0x5d/0x80
>   __sys_connect_file+0xad/0xf0
>   __sys_connect+0xa8/0xe0
>   __x64_sys_connect+0x42/0x60
>   x64_sys_call+0x2554/0x27e0
>   do_syscall_64+0xe4/0x470
>   entry_SYSCALL_64_after_hwframe+0x76/0x7e
>   </TASK>
> 
> Writing the value before the lock bit does not help, changing the route
> the other way (from "cwnd lock N" to no cwnd) then gives the same 0,
> since the lock bit and the value are read separately.
> 
> Commit 363c8c79220d ("net: ipv4: add zero check for snd_cwnd_clamp")
> already rejects a locked cwnd of 0 from the route config, so a 0 here
> can only come from a half updated entry. Just ignore it and keep the
> current snd_cwnd_clamp, like we already do for TCP_METRIC_SSTHRESH.
> 
> Fixes: 51c5d0c4b169 ("tcp: Maintain dynamic metrics in local cache.")
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
