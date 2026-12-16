Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410764;
	b=EmRA5lun9pn1yiy+UOG8R8yGQyOSeoPcLdHlHiwcP5XSCh3E5fiJMr17HrIZc5giAQT3
	 da35qq3QY6liDCavfpsDD5yNAwNzIRVQYLO4UsV9tGeQLsH+EpvEnMS0HahJZ2xJSZwNU
	 ys2DmLjgMWLK2Ejwet8rMMJ3bLoMjGBq7YU5M9vYr2XvR8VUce98ZK8hArHzCwW3LfR8e
	 Gqa7EpQrbYy3qOuZZ1HYTAloUMhBDqpVmQvTiwWX+DIZyt2E3pGkzYXdgjS08bCCIfhYl
	 qTLYwu57snMtLiyBaD8FCaZM6fZlXDGTsrbUHuK7mu5QnMWSdXQByjh5o5Zz99eCYmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410764;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6GqOQ3IL5ZW97plqay5y+6EdZvZ1m7/WsPxbU3CUy2U=;
	b=1idqVu8UT5hIUN5steZx9Bvom7s18K3tbA27YCC1FDcRX6DVcFw1uDAbHHEI2Gs90/WA
	 4lV9GMRrFcBb9lwPe9rstHgQr04s4WeXS03Tpi+5HOehuqnbcIPpFymCt90uK/qe4jujk
	 jO7nf73dgBW6zGV9D3+drfDZ1uch3ZJ8GWrZ8wlOZIvXcvig8YYMhn6VYRAZd8lGYRGp4
	 dNG8rQFtfhltv6kZbcbrWzvGKMl5U4+bxp2EauBtiHt2Ayz+dp2BgeYdg7Gn13D8UpgMW
	 OIXDVaQnIsL4mCf9PULNBvXD2EK9opABMmNm5LJ0MoGCUyxDYEvkIL3wHJa09VHlrOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W6WLjpGl;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51379606A31F;
	Wed, 16 Dec 2026 08:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51379606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W6WLjpGl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=6GqOQ3IL5ZW97plqay5y+6EdZvZ1m7/WsPxbU3CUy2U=;
	b=W6WLjpGlsdNWY7ZVLNuIFYJ8d/0pt6FZbVG7musNoy5bOO0PgqKRRqsiYQ0GhK
	3GOlVtSQhHo637b4AX4McapIUh/4wovquTM0GrgudSz+BU5haoaJr0nDg8VnTmyu
	5paApDA0yohBqosY3/IhFvv7FhGmtPZZZ8fN52qCcip6I=
From: Yi Lu <cod2643377464@163.com>
To: netdev-bot+sinfo@kernel.org
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>, Yi Lu <amatri@whu.edu.cn>,
 Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,
 Ruichao Liang <ruichao.liang@ntu.edu.sg>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, linux-afs@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rxrpc: Wake socket waiters when requeuing a contended
 call in recvmsg()
Date: Wed, 16 Dec 2026 16:45:08 +0800
Message-ID: <179741070829.44916.476154424438934822@163.com>
In-Reply-To: <179739606146.3294.7358593032700349416@kernel.org>
References: <20261216043618.1511-1-cod2643377464@163.com>
 <179739606146.3294.7358593032700349416@kernel.org>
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
X-CM-TRANSID:_____wD3vx+STyJrA334QA--.60763S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr1kCFyxKFWkZw45WFyfWFg_yoW8tFyxpa
	y5WFW5Jw1kJF1rAFs2yF12gF1fXw1fWay5AFn5W3sayw47GFn8uF4xKayqg3Wjyrn7CF10
	vw4vqw4qvw4UZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UTBTOUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0hRcSmsiT5SWVQAA3B

On Wed, 16 Dec 2026 04:41:01 +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

Hi,

- How it was discovered:
  Found during academic research for a paper on Linux kernel concurrency
  bugs, using our static concurrency analysis tool followed by manual
  code inspection of rxrpc_recvmsg(), rxrpc_poll(), and
  rxrpc_notify_socket().

- Whether it was triggered and symptoms:
  It was not hit in production, and we reproduced it dynamically at
  runtime in a QEMU/KVM test VM (x86_64, CONFIG_AF_RXRPC=y,
  CONFIG_USERFAULTFD=y) with a user-space AF_RXRPC loopback reproducer:

  1. Two reader threads block in recvmsg() on an empty AF_RXRPC server
     socket (sleeping in FIFO order via prepare_to_wait_exclusive()),
     while an active call on that socket is in
     RXRPC_CALL_SERVER_SEND_REPLY.
  2. A sender thread calls sendmsg(..., MSG_MORE) on that call using a
     userfaultfd-registered page, pausing in copy_from_iter_full() with
     call->user_mutex held and lock_sock() released.
  3. The client sends RXRPC_ABORT for the call. rxrpc_notify_socket()
     queues the call onto rx->recvmsg_q and wakes only Reader 1.
  4. Reader 1 dequeues the call, blocks on
     mutex_lock_interruptible(&call->user_mutex), and upon receiving
     SIGUSR1 jumps to error_requeue_call, putting the call back onto
     rx->recvmsg_q without calling sk_data_ready() and returning -EINTR.
  5. After the userfaultfd fault is resolved and the sender releases
     call->user_mutex, Reader 2 remains stuck sleeping in recvmsg()
     until SO_RCVTIMEO expires (no kernel crash/dmesg splat; user-space
     waiter hang due to the missed wakeup), even though a non-blocking
     recvmsg(MSG_DONTWAIT) immediately finds the completed call queued
     on rx->recvmsg_q.

  With this patch applied on the same VM, Reader 2 wakes up immediately
  once call->user_mutex is released and consumes the requeued call.

Best regards,
Yi Lu

