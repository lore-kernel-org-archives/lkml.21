Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600330;
	b=c2CXe0zvClZSnTTZb4cu5WUmyCs1AY5wEi2n/FA0GPUuo6dNaKtWcIdIGExNt/vgu3iZ
	 EfoR0sa28wfyad7p+PwyxjNrSZ3QzEKxIJkMuhJGEAN9Mumz1/Yyaeu5IwDoZs241Qv5c
	 xzQ9f4A4z6ZLvbWzWFt7noFS+TYTbj0j6ypl/6EmCTY6F98kOaubobpZXMbmDngYfwDQK
	 8vms6jk+gxA1bYFZJXn4CqF5iFsZtpGXQn/VDWiIoPBSwNmqw8ZYkK6++YZBG84nXJNJk
	 qbi4toY4fJ7iBc2bzhAcPwNSLqKGKZwtEEejvSfQtpWzXAK8Kw5l1+aTYwT7rzOZgDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OZLgPp/gpr3StzSdbu+aoortVHOTUouatkIfLZW90zQ=;
	b=am//oxJs4rSjp+gDTqvMVMCX9oV/SASRLr8UsOSXytZGj1r1wgbkqkCQWEXzN3w5HHEt
	 WZrKuxwjx5+a96IDmBjKyzIBL7bj0JPXnRWuoaCnPURZxVYVe+MsJD1MqQSrf9L2IHBGn
	 HnBUQkrMy7MAZk6qy1MzzJCScmYHpGcT5IC0Pl/Xsnl8sDDaCR6omvrK/7sVgG/FKPWKL
	 xTsyJ1t8cJ1F0FVGpSxruMp1MDBBiHPqnJx9pUtpvbP2nv7xvdPeZlFLQkHfX/tknDv6v
	 RMCAuSTqHbDVA2vNPrhhH1+ifXZ3vd8nELIwLevCIm8QWyzOkmpL/9u5wvQjUnZtGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C5sdf0Bh;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5857C606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5857C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C5sdf0Bh
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20dc236b7so17993865ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797600329; x=1798205129; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZLgPp/gpr3StzSdbu+aoortVHOTUouatkIfLZW90zQ=;
        b=C5sdf0BhUjc0my0bxqW0XGPlp1GUEo00OC8SFKdZJHAsN3d5aLFLyyQFWvpgu5yW3w
         /fihTS3BT/8YPrRY89xciZ1o/PE3Rbo8XJo+k+cgAfZ324QttRNGqPnn5KwE5mMvQkha
         rwkv99S4pc6Z8O6vy1SseukukhgyT8zaQFsDwyfkYp1craKdgf/9SRX5eYqL/BVnQkWH
         7SOcLqJ6gEP6NEopFbN/tWyP/RUpOL32n+P1gYf+KqNgS93LvIinwRClDZ2g9c+gwOK4
         YBAW1Kp7kP7U6XZ+x/ewYcZRmqOLWsZx4aILSC5kBf94hKgvemBSGgMbh8kN3n8GquRJ
         ixfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600329; x=1798205129;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZLgPp/gpr3StzSdbu+aoortVHOTUouatkIfLZW90zQ=;
        b=c+3QL8Q0QZQ49opVnl+3XMx9HoIyDYdUhoOHUt+XW2XMoVhODgCUMwz/gJ9BdkbzGe
         e/yGL8M29oTydOfDJmmuE9ZrXgfrLgkdbSzNQZGrhS+XUDCYA+JApUjQLGqDe1KxQ84m
         HAmxiz+Ma3tdShOBa9GXwTfnw9Lrol1dwPAMQUlgU2h2vNlH0Thw8Di79hlvV0tr+DhG
         oz6bgSm8b/sGawjaNNiQPpgz5CnBzPlleH8yZbYw0Nag5rFO984ffBz4rpLvPcbTW7dQ
         5nO7osow1IEPyYVhAMxUpXPCmZbfXlpqevkV9HBhRFuPx9UWXExlHQm6s+lz5JBBYmuY
         GwFQ==
X-Forwarded-Encrypted: i=1; AL+hErE6aB33mUV3GSNwQ0GUrqSwc5qNze6IzTHrLQ713G4Ng7lUZSmQI4GwkypVsWKXzhW36ng5zk+VnEQp2cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaL1JuhhDqTTnLuS0aeUPcXVfKxOcgGojpz33jmR5UFd03nW57
	KzfxbvG77BTE2s/EAHtmJOGNoZ0G8ZPR0sqjmMXpSVyjTNVxHy+r5sriRBbtzRGdIGlHUZUBkfQ
	3/IGA9Q==
X-Received: from ploz23.prod.google.com ([2002:a17:902:8f97:b0:2ef:dfba:4d60])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:32ce:b0:2f0:4168:fb35
 with SMTP id d9443c01a7336-2f548eb9274mr50810715ad.11.1797600328468; Fri, 18
 Dec 2026 05:25:28 -0800 (PST)
Date: Fri, 18 Dec 2026 22:25:28 +0900
In-Reply-To: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
Message-ID: <ayU0PZXA9siWI-gE@google.com>
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Mon, 14 Dec 2026 15:20:27 +0900, Xuanqiang Luo wrote:
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> 
> In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already been
> received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> past it.
> 
> tcp_rcv_state_process() currently only ignores segments with
> !before(seq, tp->rcv_nxt) in these states and falls through to the
> TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> 
>   after(end_seq - th->fin, tp->rcv_nxt)
> 
> An overlapping segment with seq < tp->rcv_nxt whose payload ends at
> tp->rcv_nxt and carries FIN (e.g. seq == tp->rcv_nxt - 1, 1 byte of
> payload and FIN, so end_seq == tp->rcv_nxt + 1) bypasses both checks.
> tcp_data_queue() then treats it as a partial overlap, queues it after
> the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
> 
> Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq()
> non-zero after EOF and causing __tcp_close() to see unread data and send
> an RST (LINUX_MIB_TCPABORTONCLOSE).
> 
> Per RFC 9293 section 3.10.7.4, also ignore segments with
> after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
> (seq < tp->rcv_nxt and end_seq <= tp->rcv_nxt, such as retransmitted
> FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
> after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
> tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK and
> an immediate ACK.
> 
> Note that overlapping segments carrying new payload past tp->rcv_nxt in
> these three states previously fell through to the TCP_FIN_WAIT1/2 reset
> path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
> seq >= tp->rcv_nxt segments.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
> Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557a5260
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
