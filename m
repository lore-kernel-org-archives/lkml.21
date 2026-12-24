Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092791;
	b=wzpXqbFIutasX4uUPcJ48vIfdPl5WVhM6cyTm0BxF4RPDr6lVRrfbdLjS/C4nzTPpumn
	 ux1JNDivxaAvWRnOFb20f2hQ1zWcR6OS/U/io6bK3WzQFUFhhujyBsK6UJFIE1RaUAXKz
	 3Dk6PHax6sbZoWpCV1A+JzgL+8Npw6f+1btQtBG2Upeh9Fr/+wrg0hQCFBNpajWDjQogx
	 CNpKG425bv3C9CiziKPgaHkkQ+AFFn+OSOABv3YG4vsIaPLOZFmnJ7/+L4rc7TKHEAl52
	 ft2k5f99g0HuZcJDTcMF5RyEQDg5d1L9t0MhOCmntxONkgJ2M+/qrO8gXMyyb739dRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092791;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hr+QjphdGil4C9JuD4k2fQ+1ErZHQS0PvfjiUusRL5k=;
	b=UhIAoL8xAxpgabFzxOlAOt4vpmBvkFvnAQY74PTJnNbxqEpVhVqV2Cs9s47Y4lwZq+V+
	 RnsggDmboDpEXLMtU3T2PoaIx9PsoGXmh0M2I78CntoFO/I8UyNNO1ANo5YIck1AFItB9
	 /lqC/miXt23v8Zo4GjEIXbUff83fiEeriWp0MDuKN+oE3nEfVQh9PPEdlk5imRBuzRBdz
	 uebyhwv0t6IhmurWyHHUb9aKQtfQMwBTWa8K2DHWyL5zdGcQf5wMbcdSBIIVMNuah3LRL
	 MHltAw6c7/Frr48bhtqbChR3SwzJXNQ/cGO/mf+8RlWP/ckqdzypyuzjxNmlUFEea0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nOUw9LZV;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E2A606A31A;
	Thu, 24 Dec 2026 06:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nOUw9LZV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=hr+QjphdGil4C9JuD4k2fQ+1ErZHQS0PvfjiUusRL5k=;
	b=nOUw9LZVUT7uJVm8yfVDJQ5tqybU2AhfeXiAiusuGU37j1g6Uu3TBWKAYiUNQL
	xGOeVV3vrFjp6c6aeQ9D4sXso/y1MyQH18caVAXtMA3H7vKF7/X3QRBFHYXzxhGr
	R9lR6IgyVTsQRjA7CRsn00cSfVaSaCFCXzq3eJczaQfXU=
From: Yi Lu <cod2643377464@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>, Yi Lu <amatri@whu.edu.cn>,
 Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,
 Ruichao Liang <ruichao.liang@ntu.edu.sg>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, linux-afs@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rxrpc: Fix lost wakeups when recvmsg() contends on
 call->user_mutex
Date: Thu, 24 Dec 2026 14:11:59 +0800
Message-ID: <179809271968.36344.5606422842341756463@163.com>
In-Reply-To: <179806148796.179043.2246213981790610070@kernel.org>
References: <20261220052927.394-1-cod2643377464@163.com>
 <179806148796.179043.2246213981790610070@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDnLzqvtyxrZdzWRA--.36242S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFWDtw4xtF17WF45CF4xCrg_yoW8JF15pF
	W5JrZakr18Jr1jyrs5ZFWxXF1fXay3Jay7G3WfKwnYkrWxXryFgFWjgayYkF15Jwn3GFWj
	qws09ws0yF4rXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U-a9fUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8xEA7Wsst7EebgAA3+

On Wed, 23 Dec 2026 21:31:27 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] In rxrpc_recvmsg() (net/rxrpc/recvmsg.c), the MSG_DONTWAIT case
>   still loses wakeups when recvmsg() contends on call->user_mutex, which...
> - [Low] The patch leaves the rxrpc tracepoint enum out of sync with
>   recvmsg.c.

Hi,

Both points make sense:

1. For EPOLLET and FASYNC consumers, returning -EWOULDBLOCK on a
   contended MSG_DONTWAIT read without arranging a deferred notification
   can leave the reader stalled if no further packets or completion
   events arrive after the single edge was consumed. In v3, a failed
   MSG_DONTWAIT trylock sets RXRPC_CALL_RECVMSG_CONTENDED (followed by a
   barrier and re-trylock to close the race with concurrent unlock), and
   releasing call->user_mutex via rxrpc_unlock_user_mutex() tests and
   clears that flag to fire sk_data_ready() once unread items remain
   queued on the socket.
2. In v3, we also synchronize include/trace/events/rxrpc.h with
   recvmsg.c: rename rxrpc_call_put_recvmsg_peek_nowait to
   rxrpc_call_put_recvmsg_nowait, drop the unused requeue trace enum
   entries, and only emit rxrpc_recvmsg_dequeue on non-MSG_PEEK
   dequeues.

I will send v3 shortly.

pw-bot: cr

Best regards,
Yi Lu

