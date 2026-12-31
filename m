Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798757228;
	b=BCLby7xgoap8EWgkvcSlWI0bDp+fTnwxVNtcQQ4PiDrEPDKXmdLYL5YsPcE0cOh1c7XI
	 V5759JyUdGUZhAdNX9cMvC9kRpoAji/z/YMgfjdWUn9lGuEDUSxy6B9/UaYz4JJpLIj3y
	 sZT0uOSMBnBRMMOWOdET+evCQoeAPEwBsSc/IyTcmRRrUwTk20HCatTKEh8mXWXFCdvax
	 Xl2henvKEJLuzAaY4czv2upOPnXUc1nGOrbIhKHFItok/kznPy9TM+Q5Qrmw+Kve5XK1c
	 Qw/l/XoMj+mAwY6iaC82oqinxdyCqhYPRew18ijrPmabP8/w8zKWswlZQpY1aCfUmFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757228;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=j1YMPXEV/KJtkPAz1yvLVL/DecVhsNhWb7KxKWmjNhg=;
	b=XUZBBpgDLyCt1bMysaorXbFWtMfEW/vHkahF4b3OYawIJqkqbkBzq5XD0l/crJO+Iqui
	 Oh1fgG2tAxy6jlvnAThaHWTs6qHo/t/v0RLmb5L01pIdVOxD++aNJ4BDrKCc/kUbl89FL
	 4cYE+Up1h4F+OnHuxZzwIyqVYpAZ3nO+pi8rLjsFSLhxekBkhtl728LojqaqPqYrj/Wmu
	 U+mhLW/j2dvnkWDc1wHqewrV4iZs8xzkH+cXBAD0tH6Bpw+Bf2IRyaA24Wfl51uiIhRY2
	 LC1facbPucjDjaExpgl0drRp8oPLLjDC/7tsjcf8RvtUb1GSYj2c2n03a0+K0GxXrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4x00XB3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD011606A31F;
	Thu, 31 Dec 2026 22:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4x00XB3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80B11F000D0;
	Thu, 31 Dec 2026 22:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798757228;
	bh=j1YMPXEV/KJtkPAz1yvLVL/DecVhsNhWb7KxKWmjNhg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J4x00XB3TmVnm1E19DI1e8YFQeUofbA2WSvw4VZk/56vC9mdVIpAwHv37puufC9Sw
	 a9kp2czl2VCnprx8kldOivyRXe8ZezcPOi2CXE0EeECf6oyXj4dXyLAZ01s7JWMt+v
	 5omF1E/CeyMeUggTYyMeK9QMlo1VW+791a8wR0fHePqif9j30JX5g0367XSionh0x7
	 XrtUMTN0zr87zDkyXpotCQbTboj+LSUzW8tB4grYJU9vUuBBiPqBD7jiE8KtKj1wv2
	 2c8Q9LbH0fPUKG/021QnLqyNqC+vkzfQfOS63ABT7G7yhbJkUOCt/9qqKnwQc3Pt3i
	 RyAS1QuxmqLfg==
Subject: Re: [PATCH v4] rxrpc: Fix lost wakeups when recvmsg() contends on
 call->user_mutex
From: netdev-bot+sashiko@kernel.org
To: cod2643377464@163.com
Cc: dhowells@redhat.com, marc.dionne@auristor.com, amatri@whu.edu.cn,
 chenjing@whu.edu.cn, cnacwu@whu.edu.cn, ruichao.liang@ntu.edu.sg,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, linux-afs@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 22:47:07 +0000
Message-ID: <179875722724.2435140.16528013486167158059@kernel.org>
In-Reply-To: <20261229044410.377-1-cod2643377464@163.com>
References: <20261229044410.377-1-cod2643377464@163.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (4) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Low] The new inline helper rxrpc_unlock_user_mutex() (net/rxrpc/ar-
  internal.h) releases call->user_mutex but has no…
- [Low] The new post-contention validation in rxrpc_recvmsg()
  (net/rxrpc/recvmsg.c:572) reads call->recvmsg_queue with…

Unanswered issues:
- [High] rxrpc_recvmsg() (net/rxrpc/recvmsg.c) can still swallow an
  exclusive wakeup when a reader is interrupted by a signal.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but a non-
  MSG_PEEK reader in rxrpc_recvmsg() (net/rxrpc/recvmsg.c) unlinks the…
- [Medium] This problem wasn't introduced by this patch, but rxrpc_poll()
  (net/rxrpc/af_rxrpc.c) sets EPOLLIN | EPOLLRDNORM only when…
- [Medium] This problem wasn't introduced by this patch, but the
  uncontended fast path in rxrpc_recvmsg() (net/rxrpc/recvmsg.c) does…
- [Medium] This problem wasn't introduced by this patch, but a blocking
  MSG_PEEK reader in rxrpc_recvmsg() (net/rxrpc/recvmsg.c) can take the…

--

rxrpc: Fix lost wakeups when recvmsg() contends on call->user_mutex

This patch keeps a call on rx->recvmsg_q until call->user_mutex has been
acquired, so contention in rxrpc_recvmsg() no longer creates a transient
empty queue. It adds call->recvmsg_contended and rxrpc_unlock_user_mutex() to
defer a notification for MSG_DONTWAIT readers until the mutex is released. It
also forwards the exclusive wakeup when a blocking reader is interrupted in
mutex_lock_interruptible().

> diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
> index f0c8cbcc5dd5c..f74c891c13124 100644
> --- a/net/rxrpc/ar-internal.h
> +++ b/net/rxrpc/ar-internal.h

[ ... ]

> @@ -1442,6 +1443,23 @@ extern const struct seq_operations rxrpc_local_seq_ops;
>   * recvmsg.c
>   */
>  void rxrpc_notify_socket(struct rxrpc_call *);
> +void rxrpc_notify_socket_if_pending(struct rxrpc_sock *rx);
> +
> +static inline void rxrpc_unlock_user_mutex(struct rxrpc_sock *rx,
> +					   struct rxrpc_call *call)
> +{
> +	mutex_unlock(&call->user_mutex);

[Severity: Low]
Should rxrpc_unlock_user_mutex() in net/rxrpc/ar-internal.h carry a
__releases(&call->user_mutex) annotation?

The mutex_unlock() it wraps is declared with __releases(lock), and
rxrpc_send_data() in net/rxrpc/sendmsg.c is still annotated with
__releases(&call->user_mutex). That function now performs the release only
through this unannotated helper, so the declared lock contract is broken at
the wrapper.

There is no runtime effect. It would only be visible to static analysis, for
example with CONFIG_WARN_CONTEXT_ANALYSIS_ALL.

> +	if (rx->sk.sk_kern_sock)
> +		return;

[ ... ]

> diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
> index 0c960f13b5fc4..3551ba5a0c740 100644
> --- a/net/rxrpc/recvmsg.c
> +++ b/net/rxrpc/recvmsg.c
> @@ -61,6 +61,25 @@ void rxrpc_notify_socket(struct rxrpc_call *call)
>  	_leave("");
>  }
>  
> +/*
> + * Wake socket waiters if unread calls or out-of-band messages remain queued on
> + * the socket.
> + */
> +void rxrpc_notify_socket_if_pending(struct rxrpc_sock *rx)
> +{
> +	struct sock *sk = &rx->sk;
> +	unsigned long flags;
> +	bool notify;
> +
> +	spin_lock_irqsave(&rx->recvmsg_lock, flags);
> +	notify = !list_empty(&rx->recvmsg_q) ||
> +		 !skb_queue_empty_lockless(&rx->recvmsg_oobq);

[Severity: Medium]
This is a pre-existing issue, but does rxrpc_poll() need to use the same
definition of readable as this helper?

rxrpc_notify_socket_if_pending() and rxrpc_recvmsg() both treat a non-empty
rx->recvmsg_oobq as readable, while rxrpc_poll() only looks at recvmsg_q:

net/rxrpc/af_rxrpc.c:rxrpc_poll() {
    ...
	if (!list_empty(&rx->recvmsg_q))
		mask |= EPOLLIN | EPOLLRDNORM;
    ...
}

If a socket using RXRPC_SOCK_MANAGE_RESPONSE has only an out-of-band message
such as a CHALLENGE pending, rxrpc_notify_socket_oob() calls sk_data_ready()
and wakes the poll or epoll waiter.

The re-poll through rxrpc_poll() then returns no EPOLLIN, and epoll drops the
event. Can the application miss the CHALLENGE and leave the call stalled?

> +	spin_unlock_irqrestore(&rx->recvmsg_lock, flags);
> +
> +	if (notify && !sock_flag(sk, SOCK_DEAD))
> +		sk->sk_data_ready(sk);
> +}

[ ... ]

> @@ -504,36 +523,87 @@ int rxrpc_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,

[ ... ]

> +	if (mutex_trylock(&call->user_mutex)) {
> +		if (!(flags & MSG_PEEK))
> +			list_del_init(&call->recvmsg_link);
> +		else
> +			rxrpc_get_call(call, rxrpc_call_get_recvmsg);
> +		spin_unlock_irq(&rx->recvmsg_lock);

[Severity: Medium]
This isn't a bug introduced by this patch, but can the uncontended path in
rxrpc_recvmsg() in net/rxrpc/recvmsg.c deliver from a call that was drained
just before mutex_trylock() succeeded?

The only emptiness check on this path runs before user_mutex is held. Holding
rx->recvmsg_lock does not keep call->recvmsg_queue stable, because
rxrpc_rotate_rx_window() uses skb_dequeue(), which takes only the skb queue's
own lock:

reader A (holds user_mutex)          reader B (holds recvmsg_lock)
                                     sees non-empty recvmsg_queue
rxrpc_rotate_rx_window()
  skb_dequeue(), queue now empty
mutex_unlock(&call->user_mutex)
                                     mutex_trylock() succeeds
                                     list_del_init()
                                     rxrpc_recvmsg_data() == -EAGAIN

The -EAGAIN is converted to 0, so a blocking recvmsg() can return 0 bytes with
only the user ID cmsg and MSG_MORE set, rather than going back to sleep.

The contended branch below now re-checks for a drained call. Would it make
sense to do the same after the first trylock succeeds?

[ ... ]

> +		spin_lock_irq(&rx->recvmsg_lock);
> +		if (test_bit(RXRPC_CALL_RELEASED, &call->flags) ||
> +		    (!rxrpc_call_is_complete(call) &&
> +		     skb_queue_empty(&call->recvmsg_queue))) {

[Severity: Low]
Should this new check in rxrpc_recvmsg() in net/rxrpc/recvmsg.c use
skb_queue_empty_lockless()?

rx->recvmsg_lock and call->user_mutex are held here, but
call->recvmsg_queue.lock is not. rxrpc_input_queue_data() in
net/rxrpc/input.c appends under the queue lock only:

	spin_lock_irq(&call->recvmsg_queue.lock);

	__skb_queue_tail(&call->recvmsg_queue, skb);

The plain load in skb_queue_empty() can therefore race with the WRITE_ONCE()
in __skb_insert(), which KCSAN can report. skb_queue_empty_lockless() has the
matching READ_ONCE().

No functional failure was found, since a later rxrpc_notify_socket() requeues
the call if the new skb is missed here.

[ ... ]

> +	release_sock(&rx->sk);
> +
>  	ret = rxrpc_recvmsg_user_id(call, msg, flags);
>  	if (ret < 0)
>  		goto error_unlock_call;

[Severity: Medium]
This is a pre-existing issue, but is the call stranded if delivery fails
after it has been unlinked from rx->recvmsg_q?

In rxrpc_recvmsg() in net/rxrpc/recvmsg.c, a non-MSG_PEEK reader has already
done list_del_init(&call->recvmsg_link) by this point. Any of these can then
fail and jump to error_unlock_call:

  rxrpc_recvmsg_user_id()  -EFAULT from put_cmsg() on a bad control buffer
  rxrpc_recvmsg_data()     -EFAULT on a bad data buffer, or -ENOMEM
  rxrpc_recvmsg_term()     -EFAULT from put_cmsg(), which also skips
                           rxrpc_release_call()

error_unlock_call only unlocks user_mutex and drops the reader's reference.
The new rxrpc_unlock_user_mutex() doesn't help, as
rxrpc_notify_socket_if_pending() tests the socket queues but does not requeue
this call.

If all packets and the completion have already arrived, nothing else requeues
the call. Do its unread data, terminal status, user ID reference and
rxrpc_call_limiter slot then stay stranded until the socket is closed?

> @@ -584,30 +654,16 @@ int rxrpc_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
>  	ret = copied;
>  
>  error_unlock_call:
> -	mutex_unlock(&call->user_mutex);
> +	rxrpc_unlock_user_mutex(rx, call);

[Severity: Medium]
This isn't a bug introduced by this patch, but can a successful blocking
MSG_PEEK reader in rxrpc_recvmsg() in net/rxrpc/recvmsg.c absorb the only
exclusive wakeup?

Suppose a peeking reader and a consuming reader both sleep in
prepare_to_wait_exclusive(), with the peeking reader first. One
rxrpc_notify_socket() call wakes only the peeking reader, which copies the
data and leaves the call on rx->recvmsg_q.

The follow-up notification is then skipped:

	if (!(flags & MSG_PEEK) &&
	    !skb_queue_empty(&call->recvmsg_queue))
		rxrpc_notify_socket(call);

rxrpc_unlock_user_mutex() doesn't notify either, unless a MSG_DONTWAIT reader
has set call->recvmsg_contended.

If no more packets arrive and the peeking thread doesn't follow up with a
consuming read, does the second reader stay asleep with unread data queued?
The patch forwards the wakeup for an interrupted MSG_PEEK reader, but not for
one that succeeds.

>  	rxrpc_put_call(call, rxrpc_call_put_recvmsg);
>  	trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_return, ret);
>  	return ret;
>  

[ ... ]

> +error_wake_next:
> +	release_sock(&rx->sk);
> +	rxrpc_notify_socket_if_pending(rx);
> +	goto error_trace;
> +

[Severity: High]
Do the wait_interrupted and wait_error exits in rxrpc_recvmsg() in
net/rxrpc/recvmsg.c need the same forwarding as error_wake_next?

Item 2 of the commit message describes an interrupted exclusive waiter leaving
the remaining waiters asleep while data stays on rx->recvmsg_q. That outcome
still looks reachable from the wait loop, where the task is also a registered
exclusive waiter:

		prepare_to_wait_exclusive(sk_sleep(&rx->sk), &wait,
					  TASK_INTERRUPTIBLE);
		...
		if (list_empty(&rx->recvmsg_q) &&
		    skb_queue_empty_lockless(&rx->recvmsg_oobq)) {
			if (signal_pending(current))
				goto wait_interrupted;

With two blocking readers, and a signal pending for reader A:

reader A                             I/O thread
prepare_to_wait_exclusive()
  (reader B queues behind A
   and sleeps)
list_empty(&rx->recvmsg_q) is true
                                     rxrpc_notify_socket()
                                       list_add_tail()
                                       sk_data_ready() wakes only A
signal_pending() is true
goto wait_interrupted
finish_wait()
returns -ERESTARTSYS or -EINTR

A returns without rechecking the queue or calling
rxrpc_notify_socket_if_pending(). If that was the last notification for the
call, does B sleep indefinitely with the call still queued?

The wait_error exit has the same window when sock_error() returns an error,
and it doesn't check the queue at all. The wakeup sent by error_wake_next can
also be lost this way if it lands on a task about to take one of these exits.

prepare_to_wait_event() in kernel/sched/wait.c documents the rule for this
case:

		 * Exclusive waiter must not fail if it was selected by wakeup,
		 * it should "consume" the condition we were waiting for.

Would calling rxrpc_notify_socket_if_pending(rx) after finish_wait() on these
two exits close the gap?

>  error_no_call:
>  	release_sock(&rx->sk);
>  error_trace:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229044410.377-1-cod2643377464%40163.com
