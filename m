Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519510;
	b=KdHZew0IYCbOMDxEwAhxisZz5/bmf08id6X8DTHEbJ3JWWFYv87XaVoZlRPnhKiK3gi0
	 JeIkL8F32ZG7sbvq/7zlfHlulTrdFoZSS1CzidFkjSOGtyCjKd9V7+pdMUURJiVfmrn2A
	 zPd7+VF6kknBRYT4ggmFk5XEjyo50QnHSu84UEuGtRtfYVTApKxwqP5+HAgJjNBZW1alx
	 RcGWDrrJXtHODcCpD5PQP81YVhaHCkK2KJfmIhHv2BKRzJSCpyti8jtrJ+3xX0R8WzrmT
	 +a/vBq0p+DzkhNfjs3D7xl2xstonITB2CpeKK/DDuX6LSLY9fcxHvRwXQRduBdvF24w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519510;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2v0jrRpwQF3frjFm2Hu9H2a6R7Xn6rxDlmwQtCxmY20=;
	b=ILSsvFfL5XjoVc43eNomKgSoAH74YZ7X/CqEqPLzxudixZuQoy+jOig1HUhvXx8TJ4H2
	 EKP1V2nRbtzIv1IstCnUuhz7/daHddu3zDc/MJ9NrpZKx4z+NwVzNJiH6X2MMQkIBl+Eb
	 +nSi9XZ0OeulJkgcwOezFGZMkJf0bCgyHCKdiXFuNel7fC1nNimEvLjVM6MHwvX7UNmA+
	 jjG3vnGhk/M1hPeqUWzLAi+ZaDfkfl00M+GSDwQiPZcgkNV6oVOwK46LSsHph9BhDlGC1
	 CvsVzrlN01pq9YJX0zap2cjlCMPx2NrX0XO3xZXxVOAvi4ngn+OKaOX1MzEC/Tk2U9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Ndgw/+IH";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BBC606A330;
	Tue, 29 Dec 2026 04:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98BBC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ndgw/+IH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=2v0jrRpwQF3frjFm2Hu9H2a6R7Xn6rxDlmwQtCxmY20=;
	b=Ndgw/+IHnaGInsEY7uaOn7uaLqK88NV7fUTD0SZbfkVSThUagTQHXIxn+Lqcj2
	AT9ehqrxDD4i87NoG/vPmYczmmVwc33F6vqjJl/N3Z9upGbAX5LqB1wFr6ztNyyU
	aq3l7GPbXxwucfryLwQDgg71iGLr4LcZ8Y8R6tcPNTxoo=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgAHPXmPOjNrrRU3NA--.33056S2;
	Tue, 29 Dec 2026 12:44:00 +0800 (CST)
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
Subject: Re: [PATCH v3] rxrpc: Fix lost wakeups when recvmsg() contends on
 call->user_mutex
Date: Tue, 29 Dec 2026 12:44:01 +0800
Message-ID: <179851944138.286.12588255397069475130@163.com>
In-Reply-To: <179843915495.179043.6589935165940328439@kernel.org>
References: <20261224061252.415-1-cod2643377464@163.com>
 <179843915495.179043.6589935165940328439@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PCgvCgAHPXmPOjNrrRU3NA--.33056S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXrW7GF4DCrWkAw47Gr4xtFb_yoW5CFy8pF
	Z8Wrsaka1DXrn3A392vFy8X3W0gry3Gay5Gw18Ja4vyryI9Fy3KFWUKay5WF15Gr1fJF4j
	qa1jgayUAa1rJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UD3ktUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8xBaSGszOpDnvQAA3Z

On Mon, 28 Dec 2026 06:25:54 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] rxrpc_notify_contended_call() (net/rxrpc/recvmsg.c:76) sends no
>   notification when the contended call has RXRPC_CALL_RELEASED set,...
> - [High] In rxrpc_recvmsg() (net/rxrpc/recvmsg.c:558), a MSG_DONTWAIT
>   reader whose second mutex_trylock() succeeds unconditionally clears...
> - [High] The new RXRPC_CALL_RECVMSG_CONTENDED handshake needs every
>   concurrent update of call->flags to be atomic, but...
> - [Medium] rxrpc_notify_contended_call() (net/rxrpc/recvmsg.c:81) drops
>   the deferred notification when sk->sk_state has reached RXRPC_CLOSE.
> - [Medium] rxrpc: unconditional atomic RMW on call->flags in
>   rxrpc_unlock_user_mutex()
> - [Medium] rxrpc: extra recvmsg_lock and refcount ops on rxrpc_recvmsg()
>   fast path
> - [Low] The comment above rxrpc_notify_contended_call()
>   (net/rxrpc/recvmsg.c:64-67) describes re-notification for contention...

Hi,

Thanks for the review. All seven findings on the new code are valid and
will be addressed in v4:

1. Socket-wide deferred notification ([High], [Medium], [Low]):
   Replace rxrpc_notify_contended_call(call) with a socket-wide helper
   rxrpc_notify_socket_if_pending(rx) shared with error_wake_next,
   dropping both the RXRPC_CALL_RELEASED and sk_state < RXRPC_CLOSE
   gates and updating the comment so an edge owed to other queued calls
   or pre-shutdown items on the socket is never dropped when the
   contended call completes and is released before unlocking.
2. Preserve pending notification across concurrent MSG_DONTWAIT readers
   ([High]):
   Do not clear call->recvmsg_contended when the retry mutex_trylock()
   succeeds; leave it set so the winning reader's own
   rxrpc_unlock_user_mutex() consumes it and notifies if unread items
   remain on the socket.
3. Isolate contention state from call->flags and avoid uncontended atomic
   RMWs ([High], [Medium]):
   Move the marker out of call->flags into a dedicated
   call->recvmsg_contended field next to call->user_mutex. This avoids
   both the non-atomic __test_and_clear_bit() on call->flags in
   rxrpc_call_is_secure() and dirtying the I/O thread's call->flags
   cacheline on every unlock. In rxrpc_unlock_user_mutex(rx, call), skip
   kernel sockets (rx->sk.sk_kern_sock), only convert userspace unlock
   paths, and do a read-only READ_ONCE() check after smp_mb() before
   xchg()-clearing recvmsg_contended.
4. Preserve the uncontended rxrpc_recvmsg() fast path ([Medium]):
   Perform the first mutex_trylock(&call->user_mutex) under
   rx->recvmsg_lock so uncontended receives keep a single lock section
   and adopt the queue reference without extra refcount ops. On the
   contended slow path, move rxrpc_put_call() after spin_unlock_irq(),
   re-check under rx->recvmsg_lock whether the call was released or
   drained while waiting on user_mutex, and use sock_intr_errno(timeo)
   when mutex_lock_interruptible() is interrupted.

I will send v4 shortly.

pw-bot: cr

Best regards,
Yi Lu

