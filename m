Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061489;
	b=R/1EKGVV4+WRHIEdr5z0TNuPnz9OlMfJ97F9foqVLjM3jEAP1fwy6GwukSzjx9XeCXz1
	 g/tjIEJF53DNajTmAN3QLUmy9soy3V9BuHihIjGuTW45d2TFq4ps9FwkwFVPDiF/HsyC8
	 eYtRQl3XK3NeFDirxbG+sDX51JNlGAg7CqDegFGaGMiCNnz+JoStxVpqLf5qUrVvoNSUS
	 VT/pDO3R8j5bbf62rQUMrTCJFoXH1dJFGF2IF7J31HFEf6O9VA63HSvJipjjfvn9e96Qv
	 tq/zKznibv0KY5xrAlnbd+JEangoFQSGae2hQS4u9xfOFSa0sF7wFjc+mUtuqS8+hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061489;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FaN22qlVecvS/TIi8xFffVxqro2RTf6Uw2QsxwwIBt8=;
	b=4tsvZEJZEKM74BGZBolKgaTeM5Wtz/DrU4pvm+yvFEIG8E3FYAwUmMCs7UNPpjZ1VpKW
	 Kl+N6v2hJCCzQ/MJiRgmao76N2MorIIhymy8FKGGvZzKzFk5wJQfz8BH8P4VHoTawXbnc
	 QS7/BglyLH4hUkieKWG32TMYfNTQM/88y9fHtDy0Je0WUCMSX57k3vxYsKawYIjWP9keF
	 GCzzyVPX0sDwQLKFA/303QKdTW/XoIJ7fP8FFw6Bh5ixzR0gB4nO5HoXdr06pyKTpaM8j
	 O4RoXCdHU0fYOaaTir0BKD8MIopQQZs0+fLvmSS37pQFvu3XvAz+DGCn19taVs1qQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ng2X7hyr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8319606A31A;
	Wed, 23 Dec 2026 21:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ng2X7hyr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702801F000D9;
	Wed, 23 Dec 2026 21:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798061489;
	bh=FaN22qlVecvS/TIi8xFffVxqro2RTf6Uw2QsxwwIBt8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ng2X7hyrReiq7uBVf2nvQUscedBXsWypcOEpE3ZZjcrkUQPDB7ZNBcsRFHsLWbMh8
	 4sM3tdm4/QBWf8bxsuzIfbXLVWT8Kt+pcZUWb6ODb7L50MYkdOvXqDkK1HWXoJI/Fc
	 WcfemitxIOjdHx3quqiZqDwd3EGrJXHahmT0CvrnmZbIKpQm166/em513t0YVGCvSR
	 ai1mnzE/qDrfzn+1ltizqO0bwz2xXzENzJ4Yun8jwZZwEx9af3vlANhgnzLpWh1b08
	 1RAxK9lIoatHzng+HlWrVgepiJyG9MzJcmaimCMBg2DZ+RYgI95mOfK4i3mfok1+r5
	 tFOQw2D96kzwg==
Subject: Re: [PATCH v2] rxrpc: Fix lost wakeups when recvmsg() contends on
 call->user_mutex
From: netdev-bot+sashiko@kernel.org
To: cod2643377464@163.com
Cc: dhowells@redhat.com, marc.dionne@auristor.com, amatri@whu.edu.cn,
 chenjing@whu.edu.cn, cnacwu@whu.edu.cn, ruichao.liang@ntu.edu.sg,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, linux-afs@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 21:31:27 +0000
Message-ID: <179806148796.179043.2246213981790610070@kernel.org>
In-Reply-To: <20261220052927.394-1-cod2643377464@163.com>
References: <20261220052927.394-1-cod2643377464@163.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In rxrpc_recvmsg() (net/rxrpc/recvmsg.c), the MSG_DONTWAIT case
  still loses wakeups when recvmsg() contends on call->user_mutex, which…
- [Low] The patch leaves the rxrpc tracepoint enum out of sync with
  recvmsg.c.

--

rxrpc: Fix lost wakeups when recvmsg() contends on call->user_mutex

This patch changes rxrpc_recvmsg() so the front call stays on
rx->recvmsg_q, pinned by a temporary reference, until call->user_mutex
has been acquired. For non-MSG_PEEK reads the call is unlinked only after
that. A failed MSG_DONTWAIT trylock now drops the reference and returns,
an interrupted mutex_lock_interruptible() forwards the wakeup via
sk_data_ready(), and the error_requeue_call path is removed.

> diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
> index 0c960f13b5fc4..cbc1f8abeffff 100644
> --- a/net/rxrpc/recvmsg.c
> +++ b/net/rxrpc/recvmsg.c

[ ... ]

> @@ -504,27 +504,37 @@ int rxrpc_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,

[ ... ]

>  	/* We're going to drop the socket lock, so we need to lock the call
>  	 * against interference by sendmsg.
>  	 */
>  	if (!mutex_trylock(&call->user_mutex)) {
>  		ret = -EWOULDBLOCK;
> -		if (flags & MSG_DONTWAIT)
> -			goto error_requeue_call;
> +		if (flags & MSG_DONTWAIT) {
> +			rxrpc_put_call(call, rxrpc_call_put_recvmsg_peek_nowait);
> +			goto error_no_call;
> +		}

[Severity: High]
Can this MSG_DONTWAIT path still lose a wakeup?

When mutex_trylock() fails here, the call stays on rx->recvmsg_q with
readable data. rxrpc_recvmsg() returns -EWOULDBLOCK via error_no_call and
does not set up any later notification.

An EPOLLET or FASYNC consumer has already used the single edge that
rxrpc_notify_socket() produced. It gets EAGAIN, rxrpc_poll() would still
report EPOLLIN, and the consumer goes back to waiting.

The thread holding the mutex then releases user_mutex without signalling
readiness again. For example, in net/rxrpc/sendmsg.c:

rxrpc_send_data() {
    ...
out_unlock:
	mutex_unlock(&call->user_mutex);
    ...
}

rxrpc_do_sendmsg() {
    ...
out_put_unlock:
	mutex_unlock(&call->user_mutex);
    ...
}

rxrpc_notify_socket() only calls sk_data_ready() on new rx data or call
completion. Suppose the readiness came from the final data or from the
completion/abort of this call, for example the peer aborting while
sendmsg is copying user data. Then no further event arrives, and the
reader stalls until some unrelated call on the socket produces an edge:

rxrpc_notify_socket()
  list_add_tail(&call->recvmsg_link, &rx->recvmsg_q)
  sk_data_ready()
                                thread S: rxrpc_do_sendmsg()
                                  holds call->user_mutex, release_sock()
                                  copying user data (fault/userfaultfd)
thread R: recvmsg(MSG_DONTWAIT)
  mutex_trylock() fails
  returns -EWOULDBLOCK
                                thread S: mutex_unlock(&call->user_mutex)
                                  no sk_data_ready()
thread R: epoll_wait() with EPOLLET
  no new edge, keeps sleeping

Level-triggered pollers would instead spin for as long as the mutex is
held: poll reports EPOLLIN and recvmsg returns EAGAIN.

rxrpc_send_data() drops user_mutex before rxrpc_wait_for_tx_window(), so
the window is limited to the copy/encrypt phase. That phase can still
block indefinitely on page faults or userfaultfd, which the reproduction
setup in the commit message uses.

The commit message describes this path as:

    - A failed MSG_DONTWAIT mutex_trylock() never removes the call from
      rx->recvmsg_q and never consumes an exclusive wakeup, so it drops the
      temporary reference without calling sk_data_ready(), avoiding an
      EPOLLET or FASYNC busy-spin while call->user_mutex remains held.

Does this replace the busy-spin with a possible permanent stall? The old
error_requeue_call path didn't signal either, but this contention case is
the one the subject line says the patch fixes.

Could the user_mutex holder signal readiness again on unlock when the call
is still on rx->recvmsg_q? A flag set by the failed trylock, or some other
deferred re-notify, might work.

[ ... ]

> @@ -589,25 +599,14 @@ int rxrpc_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
>  	trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_return, ret);
>  	return ret;
>  
> -error_requeue_call:
> -	if (!(flags & MSG_PEEK)) {
> -		spin_lock_irq(&rx->recvmsg_lock);
> -		if (list_empty(&call->recvmsg_link)) {
> -			list_add(&call->recvmsg_link, &rx->recvmsg_q);
> -			rxrpc_see_call(call, rxrpc_call_see_recvmsg_requeue);
> -			spin_unlock_irq(&rx->recvmsg_lock);
> -		} else if (list_is_first(&call->recvmsg_link, &rx->recvmsg_q)) {
> -			spin_unlock_irq(&rx->recvmsg_lock);
> -			rxrpc_put_call(call, rxrpc_call_see_recvmsg_requeue_first);
> -		} else {
> -			list_move(&call->recvmsg_link, &rx->recvmsg_q);
> -			spin_unlock_irq(&rx->recvmsg_lock);
> -			rxrpc_put_call(call, rxrpc_call_see_recvmsg_requeue_move);
> -		}
> -		trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_requeue, 0);
> -	} else {
> -		rxrpc_put_call(call, rxrpc_call_put_recvmsg_peek_nowait);
> -	}

[Severity: Low]
This isn't a bug, but does this leave the rxrpc trace enums out of sync
with recvmsg.c?

Before this patch, rxrpc_call_put_recvmsg_peek_nowait ("PUT peek-nwt") was
only reached from the MSG_PEEK branch above. It is now used for every
failed MSG_DONTWAIT trylock, with no MSG_PEEK check:

	if (flags & MSG_DONTWAIT) {
		rxrpc_put_call(call, rxrpc_call_put_recvmsg_peek_nowait);
		goto error_no_call;
	}

As a result, a normal non-peek read is shown as a peek in the rxrpc_call
traces.

With error_requeue_call removed, nothing in net/rxrpc uses these anymore:

	rxrpc_call_see_recvmsg_requeue
	rxrpc_call_see_recvmsg_requeue_first
	rxrpc_call_see_recvmsg_requeue_move
	rxrpc_recvmsg_requeue ("REQU")

They now exist only in include/trace/events/rxrpc.h.

The rxrpc_recvmsg_dequeue ("DEQU") event has also moved. It now fires
after user_mutex is acquired rather than when the call is picked. For
MSG_PEEK it fires even though nothing is dequeued.

The commit message doesn't mention any of these trace changes.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220052927.394-1-cod2643377464%40163.com
