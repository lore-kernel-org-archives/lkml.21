Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439156;
	b=eI/8f9YlKQn78mk9Orf8KIq4Z/IBY21UnTu7klVJpTRZHJH6Y/e4lL1yCjzkcJNFGQqP
	 nE0s1xGvXP8S/rJbhyoiABHFBbAoyg3gl+ep+xDOq28W46XfG1YbNZ7CjP42U2yU29MoD
	 vayIJxV7fdXuZKz+1xLdd2O8S1bJXao7jDx9B1P2bMnZj/cc868kXdcaYCT+7sr4Nu9o6
	 7YIQnzOyuC2CBWKIC7grCY0b5hn0iU+94pNT2NWrvRJxET7aSYkQ6XL+CnxOZDy7NGJtN
	 zlLmjKMDDVFHPax7ap8qDSJwovLUUgb3y5pY6bpHfpWl+g+kr0LvcMd3BguRDC/qFAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439156;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HgpZZjDDP1TXA+cMdcbKBxRY/igHbtp0uw+X7uV2QYI=;
	b=kF/T7gXbs/zd5Gdl20of2DTnG7AqJNYyF3blXKILh8thZUrJyeExXBbk5DdFk878rpP5
	 FLJI12iWpGsKPdcPDuVU/8aXhuuKSDHB21Br1/CgfznAWVbk2eWUgQyGXIczpxBl4iUjL
	 8Yh0JmmPrm5a2or1XyPPh+H4XXKicR7ulHkg3VfSGMGlJF4PJ120Kb/xiqEonQqOSXyoy
	 zqeMQp0jof1tPHNq/8rpAtMbgY/t9w9//pk7eG2Rp2CbILhEeoGNdEG1VrSC6pVM+QGXk
	 Co1ZWpke+lV6z1OZqhirw3Huh4T7UwftccqWzzH2VL8D9ewyk9PpRBMDVXAAJFY3j6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeOTBOTs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99354606A31F;
	Mon, 28 Dec 2026 06:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeOTBOTs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628271F000D9;
	Mon, 28 Dec 2026 06:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798439156;
	bh=HgpZZjDDP1TXA+cMdcbKBxRY/igHbtp0uw+X7uV2QYI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FeOTBOTsIRwpVimfn1/uqr5bcUCMhfXTzvqyXBAA7nBwcAMukbo4+QfVA44OAYG/w
	 j7qyOJ3NnC4cSG+VdJZh+jIrhI/GIhUnB/FUtOg0SxcT6h3Wctu9rCu3aXOFc2p1Gn
	 2aK67APbPRb5oVsljqOzZdvZGXcssyU6QVlhUUwJ1COhVScLOXsnGcRGfnDqZDCujD
	 jy8gYDiQmId3WD3LYiryLSr9xCStaYxtgScl8Ld0w6Lp3rAkSUv7KI+bz3g7S0v08t
	 i/zhqD62n6IWBThuy521qGejKygnQNGSOpAugVTxt5u88TQKZr+n23b0r2vMXKYllW
	 u2x/ALe1KxOlQ==
Subject: Re: [PATCH v3] rxrpc: Fix lost wakeups when recvmsg() contends on
 call->user_mutex
From: netdev-bot+sashiko@kernel.org
To: cod2643377464@163.com
Cc: dhowells@redhat.com, marc.dionne@auristor.com, amatri@whu.edu.cn,
 chenjing@whu.edu.cn, cnacwu@whu.edu.cn, ruichao.liang@ntu.edu.sg,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, linux-afs@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 06:25:54 +0000
Message-ID: <179843915495.179043.6589935165940328439@kernel.org>
In-Reply-To: <20261224061252.415-1-cod2643377464@163.com>
References: <20261224061252.415-1-cod2643377464@163.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 3 (6) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] rxrpc_notify_contended_call() (net/rxrpc/recvmsg.c:76) sends no
  notification when the contended call has RXRPC_CALL_RELEASED set,…
- [High] In rxrpc_recvmsg() (net/rxrpc/recvmsg.c:558), a MSG_DONTWAIT
  reader whose second mutex_trylock() succeeds unconditionally clears…
- [High] The new RXRPC_CALL_RECVMSG_CONTENDED handshake needs every
  concurrent update of call->flags to be atomic, but…
- [Medium] rxrpc_notify_contended_call() (net/rxrpc/recvmsg.c:81) drops
  the deferred notification when sk->sk_state has reached RXRPC_CLOSE.
- [Medium] rxrpc: unconditional atomic RMW on call->flags in
  rxrpc_unlock_user_mutex()
- [Medium] rxrpc: extra recvmsg_lock and refcount ops on rxrpc_recvmsg()
  fast path
- [Low] The comment above rxrpc_notify_contended_call()
  (net/rxrpc/recvmsg.c:64-67) describes re-notification for contention…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the
  wait_interrupted exit in rxrpc_recvmsg() (net/rxrpc/recvmsg.c:656-661)…
- [Medium] This problem wasn't introduced by this patch, but after a non-
  MSG_PEEK rxrpc_recvmsg() unlinks the call from rx->recvmsg_q…
- [Medium] This problem wasn't introduced by this patch, but rxrpc_poll()
  (net/rxrpc/af_rxrpc.c:787) reports EPOLLIN | EPOLLRDNORM only when…
- [Medium] This problem wasn't introduced by this patch, but a blocking
  rxrpc_recvmsg() can return 0 bytes with MSG_MORE set.
- [Medium] This problem wasn't introduced by this patch, but a successful
  blocking MSG_PEEK rxrpc_recvmsg() can consume the only exclusive…
- [Medium] This problem wasn't introduced by this patch, but when
  mutex_lock_interruptible() is interrupted in rxrpc_recvmsg()…
- [Low] This problem wasn't introduced by this patch, but
  Documentation/networking/rxrpc.rst:313-315 says the remainder of a…

--

rxrpc: Fix lost wakeups when recvmsg() contends on call->user_mutex

This commit keeps the front call on rx->recvmsg_q until call->user_mutex has
been acquired, so a contended reader no longer hides it from other readers.
It adds RXRPC_CALL_RECVMSG_CONTENDED and rxrpc_unlock_user_mutex() so that
socket waiters are notified again once the mutex holder unlocks. It also
forwards the wakeup when a blocking reader is interrupted while waiting for
call->user_mutex.

> diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
> index 0c960f13b5fc4..d637d3d3275e4 100644
> --- a/net/rxrpc/recvmsg.c
> +++ b/net/rxrpc/recvmsg.c
> @@ -61,6 +61,36 @@ void rxrpc_notify_socket(struct rxrpc_call *call)
>  	_leave("");
>  }
>  
> +/*
> + * Re-notify socket waiters after releasing call->user_mutex if a non-blocking
> + * recvmsg() hit contention on this call while it remains queued.
> + */

[Severity: Low]
This isn't a runtime problem, but does this comment match what
rxrpc_notify_contended_call() in net/rxrpc/recvmsg.c checks?

The text can be read as requiring this call to still be queued, but the body
never looks at call->recvmsg_link. It notifies if any call is on
rx->recvmsg_q or any message is on rx->recvmsg_oobq, provided this call isn't
released and the socket isn't closed.

Could the comment describe the socket-wide condition instead?

> +void rxrpc_notify_contended_call(struct rxrpc_call *call)
> +{
> +	struct rxrpc_sock *rx;
> +	struct sock *sk;
> +	unsigned long flags;
> +	bool notify = false;
> +
> +	rcu_read_lock();
> +	if (!test_bit(RXRPC_CALL_RELEASED, &call->flags)) {

[Severity: High]
Can this RXRPC_CALL_RELEASED test in rxrpc_notify_contended_call()
(net/rxrpc/recvmsg.c) drop an edge that is owed to the socket rather than to
this call?

Consider calls X and Y on one socket, where thread A is in rxrpc_recvmsg()
and has already unlinked X:

thread A                             MSG_DONTWAIT reader R
holds X->user_mutex, copying data
  [ X completes and is requeued by rxrpc_set_call_completion()
    -> rxrpc_notify_socket(), then Y is queued behind X ]
                                     consumes the edges
                                     picks X, both trylocks fail
                                     leaves RXRPC_CALL_RECVMSG_CONTENDED set
                                     returns -EWOULDBLOCK
rxrpc_release_call(X)
  sets RXRPC_CALL_RELEASED
rxrpc_unlock_user_mutex(X)
  test_and_clear_bit() consumes
    RXRPC_CALL_RECVMSG_CONTENDED
  rxrpc_notify_contended_call(X)
    sees RXRPC_CALL_RELEASED,
    does nothing

Y is still readable on rx->recvmsg_q, but its edge has been consumed and no
flag is left to trigger another notification. An EPOLLET or FASYNC reader
would then sleep until an unrelated event arrives.

On the normal completion path rxrpc_release_call() always runs before the
unlock, so isn't case 3 from the commit message still reachable here?

Could the socket-wide queue check be done regardless of whether this
particular call has been released?

> +		rx = rcu_dereference(call->socket);
> +		if (rx) {
> +			sk = &rx->sk;
> +			spin_lock_irqsave(&rx->recvmsg_lock, flags);
> +			if (sk->sk_state < RXRPC_CLOSE &&

[Severity: Medium]
What happens to the deferred notification if shutdown(SHUT_RDWR) runs after a
MSG_DONTWAIT reader got -EWOULDBLOCK, but before the mutex holder reaches this
sk_state test in rxrpc_notify_contended_call() (net/rxrpc/recvmsg.c)?

rxrpc_shutdown() in net/rxrpc/af_rxrpc.c sets sk->sk_state = RXRPC_CLOSE. It
doesn't drain rx->recvmsg_q or wake readers. The holder then consumes
RXRPC_CALL_RECVMSG_CONTENDED, this test fails and nothing is sent.

rxrpc_poll() would still report EPOLLIN for the queued calls, and
rxrpc_recvmsg() would still return them, but an edge-triggered reader isn't
prompted to look.

rxrpc_notify_socket() has the same sk_state test, so this may be intended
policy. Should it also apply to an edge owed for data that was queued before
the shutdown?

> +			    (!list_empty(&rx->recvmsg_q) ||
> +			     !skb_queue_empty_lockless(&rx->recvmsg_oobq)))
> +				notify = true;

[Severity: Medium]
This is a pre-existing issue, but can a poll or epoll waiter ever see
readiness when only rx->recvmsg_oobq is non-empty?

This predicate, the one at error_wake_next, rxrpc_recvmsg() and
rxrpc_notify_socket_oob() all treat pending OOB messages as readable.
rxrpc_poll() in net/rxrpc/af_rxrpc.c only looks at the call queue:

	if (!list_empty(&rx->recvmsg_q))
		mask |= EPOLLIN | EPOLLRDNORM;

If rxrpc_notify_socket_oob() queues a message while rx->recvmsg_q is empty,
epoll re-polls the socket in ep_deliver_event(), gets no EPOLLIN and drops the
event. The application then isn't told about the OOB message, for example a
challenge it needs to answer, although recvmsg() would return it.

Should rxrpc_poll() check rx->recvmsg_oobq as well?

> +			spin_unlock_irqrestore(&rx->recvmsg_lock, flags);
> +
> +			if (notify && !sock_flag(sk, SOCK_DEAD))
> +				sk->sk_data_ready(sk);
> +		}
> +	}
> +	rcu_read_unlock();
> +}

[ ... ]

> @@ -504,32 +534,52 @@ int rxrpc_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,

[ ... ]

>  	/* We're going to drop the socket lock, so we need to lock the call
>  	 * against interference by sendmsg.
>  	 */
>  	if (!mutex_trylock(&call->user_mutex)) {
> -		ret = -EWOULDBLOCK;
> -		if (flags & MSG_DONTWAIT)
> -			goto error_requeue_call;
> -		ret = -ERESTARTSYS;
> -		if (mutex_lock_interruptible(&call->user_mutex) < 0)
> -			goto error_requeue_call;
> +		if (flags & MSG_DONTWAIT) {
> +			set_bit(RXRPC_CALL_RECVMSG_CONTENDED, &call->flags);

[Severity: High]
Can this set_bit() in rxrpc_recvmsg() (net/rxrpc/recvmsg.c) be overwritten by
a non-atomic update of call->flags?

rxrpc_call_is_secure() in net/rxrpc/conn_event.c runs in the I/O thread and
does:

	if (call && __test_and_clear_bit(RXRPC_CALL_CONN_CHALLENGING, &call->flags))
		rxrpc_notify_socket(call);

The generic __test_and_clear_bit() loads the word and always stores it back,
so a set_bit() from another CPU between the load and the store is lost.

The call can already be visible to recvmsg() at that point:

- rxrpc_process_event() sets conn->state = RXRPC_CONN_SERVICE and only then
  queues the RXRPC_SKB_MARK_SERVICE_CONN_SECURED marker.

- The I/O thread may still be working through an earlier batch. A DATA packet
  in that batch can start a new call, and rxrpc_incoming_call() sees
  RXRPC_CONN_SERVICE, so RXRPC_CALL_CONN_CHALLENGING isn't set and the call is
  notified normally.

- The I/O thread then handles the marker and calls rxrpc_call_is_secure() on
  that call.

If the store erases RXRPC_CALL_RECVMSG_CONTENDED and the second
mutex_trylock() fails, the reader returns -EWOULDBLOCK and the mutex holder
later finds the bit clear. rxrpc_call_is_secure() doesn't notify either,
because RXRPC_CALL_CONN_CHALLENGING was not set.

The non-atomic operation is older than this patch, but the new handshake
depends on updates to this word being atomic. Would switching
rxrpc_call_is_secure() to test_and_clear_bit() close this?

> +			/*
> +			 * Pairs with test_and_clear_bit() in
> +			 * rxrpc_unlock_user_mutex().
> +			 */
> +			smp_mb__after_atomic();
> +			if (!mutex_trylock(&call->user_mutex)) {
> +				ret = -EWOULDBLOCK;
> +				rxrpc_put_call(call, rxrpc_call_put_recvmsg_nowait);
> +				goto error_no_call;
> +			}
> +			clear_bit(RXRPC_CALL_RECVMSG_CONTENDED, &call->flags);

[Severity: High]
Can this clear_bit() in rxrpc_recvmsg() (net/rxrpc/recvmsg.c) erase a request
left by a different reader?

RXRPC_CALL_RECVMSG_CONTENDED is a single bit shared by all contending
readers. With holder H and MSG_DONTWAIT readers R1 and R2:

H: holds call->user_mutex
R1: both trylocks fail, leaves the bit set, returns -EWOULDBLOCK
R2: first trylock fails
H: mutex_unlock(), delayed before test_and_clear_bit()
R2: set_bit(), second trylock succeeds, clear_bit()
H: test_and_clear_bit() finds the bit clear, no notification
R2: rxrpc_unlock_user_mutex() finds the bit clear, no notification

If R2 used MSG_PEEK, or another call is queued behind this one,
rx->recvmsg_q is still non-empty and R1 never gets its deferred edge. That
looks like case 3 from the commit message again.

Would it work to leave the bit set after the successful retry, so that R2's
own rxrpc_unlock_user_mutex() consumes it and notifies?

> +		} else {
> +			ret = -ERESTARTSYS;
> +			if (mutex_lock_interruptible(&call->user_mutex) < 0) {

[Severity: Medium]
This isn't a bug introduced by this patch, but should this path in
rxrpc_recvmsg() (net/rxrpc/recvmsg.c) return -ERESTARTSYS when the socket has
a finite SO_RCVTIMEO?

The other interrupted wait in the same function derives the error from the
timeout:

wait_interrupted:
	ret = sock_intr_errno(timeo);

sock_intr_errno() returns -EINTR for finite timeouts. Here, if a signal with
an SA_RESTART handler interrupts mutex_lock_interruptible(), the syscall can
restart and sock_rcvtimeo() supplies the full timeout again, so the receive
can wait longer than configured.

Could this use sock_intr_errno(timeo) too?

> +				rxrpc_put_call(call, rxrpc_call_put_recvmsg);
> +				goto error_wake_next;
> +			}
> +		}
> +	}
> +
> +	if (!(flags & MSG_PEEK)) {
> +		spin_lock_irq(&rx->recvmsg_lock);
> +		if (!list_empty(&call->recvmsg_link)) {
> +			list_del_init(&call->recvmsg_link);

[Severity: Medium]
This isn't a correctness problem, but can the uncontended path in
rxrpc_recvmsg() (net/rxrpc/recvmsg.c) avoid taking rx->recvmsg_lock a
second time?

Previously a non-MSG_PEEK reader took the lock once, unlinked the call
and adopted the queue's reference, with no atomic operation on
call->ref. Now each such receive does the following, even when the first
mutex_trylock() succeeds:

- rxrpc_get_call() under the first rx->recvmsg_lock section
- a second spin_lock_irq(&rx->recvmsg_lock) to unlink the call
- rxrpc_put_call(), with its tracepoint, inside that second section

rx->recvmsg_lock is socket-wide, and the I/O thread takes it in
rxrpc_notify_socket() when incoming DATA packets are notified. The extra
acquisition and the longer IRQ-disabled section therefore add contention
between the receive path and packet processing. The commit message
doesn't mention this cost.

Could the first mutex_trylock(&call->user_mutex) be done while
rx->recvmsg_lock is still held? If it succeeds, the call can be unlinked
right there and the queue's reference adopted as before. Only the
contended path would then need to pin the call, drop the lock and retake
it later. The call would still stay on rx->recvmsg_q whenever the mutex
isn't available, so the wakeup fix should be preserved.

The usual order is call->user_mutex and then rx->recvmsg_lock, but a
trylock doesn't block, so this shouldn't create a deadlock. Is there a
reason to avoid that nesting here?

For the path that does retake the lock, could the rxrpc_put_call() move
after spin_unlock_irq()?

[Severity: Medium]
This is a pre-existing issue, but is the call stranded if delivery fails after
this list_del_init() in rxrpc_recvmsg() (net/rxrpc/recvmsg.c)?

Errors from rxrpc_recvmsg_user_id(), rxrpc_recvmsg_data() and
rxrpc_recvmsg_term() all take this form:

	if (ret < 0)
		goto error_unlock_call;

error_unlock_call only unlocks, drops the reference and returns. The requeue
through rxrpc_notify_socket() is on the success path only.

For example, put_cmsg() can return -EFAULT for an unwritable control buffer, a
short copy to the user buffer gives -EFAULT, and a failed allocation in
rxrpc_verify_data() gives -ENOMEM.

The unread data or terminal status then stays on the call, but the call is no
longer on rx->recvmsg_q. If it has already received its last packet and
completed, nothing else is expected to requeue it, so a retry would block or
return -EWOULDBLOCK and poll() would stop reporting EPOLLIN for it.

Should these error paths put the call back on the queue for non-MSG_PEEK
readers?

[Severity: Low]
This isn't a bug introduced by this patch, but does the unlink here in
rxrpc_recvmsg() (net/rxrpc/recvmsg.c) match
Documentation/networking/rxrpc.rst? The document says:

 (3) If a data message is only partially consumed in filling a user buffer,
     then the remainder of that message will be left on the front of the queue
     for the next taker.

After a partial non-MSG_PEEK read, the call is requeued through
rxrpc_notify_socket(), which appends it:

	list_add_tail(&call->recvmsg_link, &rx->recvmsg_q);

With calls A and B queued, a partial read of A leaves B ahead of A's
remainder.

The text is accurate if it means the call's own packet queue, since the partly
read skb stays at the head of call->recvmsg_queue. Could the document say
which queue it means?

> +			rxrpc_put_call(call, rxrpc_call_put_recvmsg);
> +		}
> +		spin_unlock_irq(&rx->recvmsg_lock);
> +		trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_dequeue, 0);
>  	}
>  
>  	release_sock(&rx->sk);
>  
>  	if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {

[Severity: Medium]
This is a pre-existing issue, but is checking only RXRPC_CALL_RELEASED enough
after a blocking rxrpc_recvmsg() (net/rxrpc/recvmsg.c) has slept on
call->user_mutex?

The check that the call has data or is complete runs before the wait:

	if (!rxrpc_call_is_complete(call) &&
	    skb_queue_empty(&call->recvmsg_queue) &&
	    skb_queue_empty(&rx->recvmsg_oobq)) {

If the previous mutex holder was another reader that consumed the queued
packet in the meantime, and the call isn't complete, rxrpc_recvmsg_data()
finds no skb and returns its initial -EAGAIN. That is then converted:

	if (ret == -EAGAIN)
		ret = 0;

The blocking receive would return 0 bytes with MSG_MORE set, instead of
waiting or moving on to another readable call.

Should the data and completion check be repeated once the mutex is held, with
a goto try_again if there is nothing to deliver?

>  		rxrpc_see_call(call, rxrpc_call_see_already_released);
> -		mutex_unlock(&call->user_mutex);
> +		rxrpc_unlock_user_mutex(call);
>  		rxrpc_put_call(call, rxrpc_call_put_recvmsg);
>  		goto try_again;
>  	}
> @@ -584,30 +634,19 @@ int rxrpc_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
>  	ret = copied;
>  
>  error_unlock_call:
> -	mutex_unlock(&call->user_mutex);
> +	rxrpc_unlock_user_mutex(call);

[Severity: Medium]
This isn't a correctness problem, but does rxrpc_unlock_user_mutex() in
net/rxrpc/ar-internal.h need an unconditional atomic read-modify-write
on call->flags for every unlock?

Before this patch, the uncontended release was a plain mutex_unlock()
and didn't touch call->flags. Now all ten converted sites also run
test_and_clear_bit(), which is a fully ordered RMW that takes the
cacheline exclusive even when RXRPC_CALL_RECVMSG_CONTENDED is clear,
which is nearly always.

call->flags sits close to call->events, call->notify_lock, call->_state
and call->ref in struct rxrpc_call, and the I/O thread uses those while
processing packets. Dirtying that area on each unlock can bounce the
cacheline between the I/O thread and the sendmsg/recvmsg side.

In-kernel users pay for this too. rxrpc_kernel_recv_data() and
rxrpc_send_data() are data paths for fs/afs and rxperf, but only
rxrpc_recvmsg() sets the bit, and it doesn't handle calls that are
notified through call->notify_rx.

Would it work to do a read-only check first, along these lines?

	mutex_unlock(&call->user_mutex);
	smp_mb();
	if (unlikely(test_bit(RXRPC_CALL_RECVMSG_CONTENDED,
			      &call->flags)) &&
	    test_and_clear_bit(RXRPC_CALL_RECVMSG_CONTENDED,
			       &call->flags))
		rxrpc_notify_contended_call(call);

The explicit smp_mb() would still be needed to pair with the set_bit()
and second mutex_trylock() in rxrpc_recvmsg(), but the common case would
no longer write to call->flags. Could kernel calls skip the check
altogether?

[Severity: Medium]
This isn't a bug introduced by this patch, but can a successful blocking
MSG_PEEK read in rxrpc_recvmsg() (net/rxrpc/recvmsg.c) use up the only
exclusive wakeup without passing it on?

MSG_PEEK readers wait with prepare_to_wait_exclusive() like any other reader,
so sk_data_ready() may pick the peeking reader and leave a normal reader
asleep. After the peek, the call stays on rx->recvmsg_q, but the notification
is skipped:

	if (!(flags & MSG_PEEK) &&
	    !skb_queue_empty(&call->recvmsg_queue))
		rxrpc_notify_socket(call);

The unlock here only notifies if a separate MSG_DONTWAIT reader set
RXRPC_CALL_RECVMSG_CONTENDED. The normal reader could then stay asleep with,
for example, a call's terminal notification still queued.

The new forwarding at error_wake_next can also hand its wakeup to such a
peeking reader. Should a successful MSG_PEEK read forward the wakeup as well?

>  	rxrpc_put_call(call, rxrpc_call_put_recvmsg);
>  	trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_return, ret);
>  	return ret;
>  

[ ... ]

> +error_wake_next:
> +	release_sock(&rx->sk);
> +	if ((!list_empty(&rx->recvmsg_q) ||
> +	     !skb_queue_empty_lockless(&rx->recvmsg_oobq)) &&
> +	    !sock_flag(&rx->sk, SOCK_DEAD))
> +		rx->sk.sk_data_ready(&rx->sk);
> +	goto error_trace;

[Severity: Medium]
This is a pre-existing issue, but does the wait_interrupted exit in
rxrpc_recvmsg() (net/rxrpc/recvmsg.c) need the same forwarding as
error_wake_next?

With two blocking readers W1 and W2 on one socket:

W1: prepare_to_wait_exclusive(), sees both queues empty
W1: signal_pending() is true, goto wait_interrupted
    rxrpc_notify_socket() queues a call, and sk_data_ready() wakes one
    exclusive waiter, which can be W1
W1: finish_wait(), returns the signal error
W2: stays asleep with the call queued

The exit doesn't recheck the queues or forward the wakeup:

wait_interrupted:
	ret = sock_intr_errno(timeo);
wait_error:
	finish_wait(sk_sleep(&rx->sk), &wait);
	call = NULL;
	goto error_trace;

A direct jump to wait_error has the same structure, although I haven't
established that rxrpc sets sk_err on this socket.

Could this path recheck the queues after finish_wait() and call
sk_data_ready() if they are non-empty?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224061252.415-1-cod2643377464%40163.com
