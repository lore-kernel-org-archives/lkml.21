Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742436;
	b=alKfsAYxmHbjCooQndSg3bnzp6w/Zk/JJmnqY/IequXbC2fRHJVyPzbBUGOqhU68Dm78
	 W1sC1Oos6Cj3G/llWFkg6sUSZ2TF7hgtDdMqSLzpZQHxd4S1syY/r0PAnAqu/Nf00E1GY
	 Grsee2rMkAuu/SJ5TmUKPx5iAUgmjplZJwVkfWB9Erc2UFz5acCFBxzDr76yCrHCmkbJ0
	 VrhFHr8mQLovY7aN8+DEAsaOQaYm79Fna47cU42+XS3PaNFnidlRgUTp2rDOzhtfeI6xr
	 GO7dGoLesRN3Wthhc6zdNUoix77dQTeG7snajlAXxxfGpmuk+h0B0dvLnWzVqKYOUmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742436;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wIatpANWACowaSFktY+uQBfZIYRvGhk3Xn5YudrmtVk=;
	b=arj0awP9mSF7atD1rjMAbjhTI9uOkT3wA7Xr7DFVvucHqHRzZbntQd9omqzG9/v8mfc1
	 qZA7aE3BziFxAWxgRY5SPbfp8TKFQFOtKUA4hhjg7UtFVTj5nK9DdSjrUxx/cO0oygQxF
	 Xal+tHTl3W4PhpFAF5g61U6mFkBLl8nYa45JqVcm8C8z6QVYS63h9HWNEUNjgbeygRuSN
	 EcwR08zWCjZOOOWCkQacevRd6AAFVDpqyICPwUpqntOdHs4IEbl0yQZkeGB3Lj9yML3+m
	 c0KtaBz2A3b6d7Ct1i25Yz+usyNbcFsser5Ifd1ygiGuTMmMkrPI8sZ8Mrb5CplczHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaLir6WD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E42606A31A;
	Sun, 20 Dec 2026 04:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaLir6WD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7E301F000D9;
	Sun, 20 Dec 2026 04:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797742435;
	bh=wIatpANWACowaSFktY+uQBfZIYRvGhk3Xn5YudrmtVk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TaLir6WDg4DcqqeW5B66d4fFou7sB2i3HnH+EPT+lwH8qufqxCMrrv9/tdEknr34v
	 KSd+FRsBwwbrxTYwNIMvjY7ejtApHop2QuEpQv0I+vUnGXAd3x5niWjA9+FsbnLZqp
	 C6c0P+vgAdFNrGoIjtmCUWBu6c9B6m0wAtam/HmUl+5n46cvr5v1L9MI+72L0uOWpg
	 ipr/87NoYHZnDpNbDlhgmzPvsyRjdxGdngjs145vSG+7lGudACH4AkC9727Kd9D5Ks
	 VqkUGm1kMxL7IcV0LC+jkexmLJqYYjt/H/fkubvoueR/QChnJLVo9dwP14DsIJoJA5
	 Nvidu4sIwrCrw==
Subject: Re: [PATCH] rxrpc: Wake socket waiters when requeuing a contended
 call in recvmsg()
From: netdev-bot+sashiko@kernel.org
To: cod2643377464@163.com
Cc: dhowells@redhat.com, marc.dionne@auristor.com, amatri@whu.edu.cn,
 chenjing@whu.edu.cn, cnacwu@whu.edu.cn, ruichao.liang@ntu.edu.sg,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, linux-afs@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 04:53:54 +0000
Message-ID: <179774243432.3147.11291163392399822426@kernel.org>
In-Reply-To: <20261216043618.1511-1-cod2643377464@163.com>
References: <20261216043618.1511-1-cod2643377464@163.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: the MSG_PEEK branch of error_requeue_call
  in rxrpc_recvmsg() (net/rxrpc/recvmsg.c) still loses the wakeup that…
- [Medium] rxrpc: sk_data_ready() on MSG_DONTWAIT contention causes
  EPOLLET spin
- [Low] rxrpc: inaccurate Fixes trailer citing 2c28769a51de in commit
  message

--

rxrpc: Wake socket waiters when requeuing a contended call in recvmsg()

This patch makes rxrpc_recvmsg() call sk_data_ready() after releasing the
socket lock when the error_requeue_call path has put a dequeued call back
onto rx->recvmsg_q. The aim is to avoid losing wakeups for other readers
and for poll() when call->user_mutex is contended.

> diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
> index 0c960f13b5fc4..51ee0363f3399 100644
> --- a/net/rxrpc/recvmsg.c
> +++ b/net/rxrpc/recvmsg.c

[ ... ]

> @@ -596,6 +597,7 @@ int rxrpc_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
>  			list_add(&call->recvmsg_link, &rx->recvmsg_q);
>  			rxrpc_see_call(call, rxrpc_call_see_recvmsg_requeue);
>  			spin_unlock_irq(&rx->recvmsg_lock);
> +			requeued = true;
>  		} else if (list_is_first(&call->recvmsg_link, &rx->recvmsg_q)) {
>  			spin_unlock_irq(&rx->recvmsg_lock);
>  			rxrpc_put_call(call, rxrpc_call_see_recvmsg_requeue_first);

[ ... ]

> @@ -610,6 +612,8 @@ int rxrpc_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
>  	}
>  error_no_call:
>  	release_sock(&rx->sk);
> +	if (requeued && !sock_flag(&rx->sk, SOCK_DEAD))
> +		rx->sk.sk_data_ready(&rx->sk);

[Severity: Medium]
With MSG_DONTWAIT, does this turn a contended call into a busy loop
for edge-triggered epoll and FASYNC readers?

When mutex_trylock(&call->user_mutex) fails with MSG_DONTWAIT set, the
call goes straight back to the head of rx->recvmsg_q and requeued is
set. sk_data_ready() is then invoked before -EWOULDBLOCK is returned.
At that point user_mutex is still held by its owner. For example,
rxrpc_send_data() holds it across rxrpc_wait_to_be_connected(),
rxrpc_init_client_conn_security(), copy_from_iter_full() and packet
encryption, and a concurrent recvmsg() can hold it too.

sk_data_ready here is sock_def_readable(). That calls
wake_up_interruptible_sync_poll(), which runs ep_poll_callback()
synchronously and relinks an EPOLLET epitem onto ep->rdllist. It also
calls sk_wake_async_rcu(). So the sequence looks like this:

reader (EPOLLET, MSG_DONTWAIT):
    epoll_wait() reports EPOLLIN
    rxrpc_recvmsg()
        dequeues call C
        mutex_trylock(&C->user_mutex) fails
        error_requeue_call puts C back, requeued = true
        release_sock()
        sk_data_ready()          <- re-arms the epitem
        returns -EWOULDBLOCK
    epoll_wait() returns at once, rxrpc_poll() sees a
    non-empty rx->recvmsg_q and reports EPOLLIN again
    ...

This repeats for as long as the mutex owner keeps user_mutex. It burns
CPU and sends SIGIO on every pass for FASYNC sockets. It also wakes
every non-exclusive poll waiter, and takes lock_sock() and the
irq-disabling rx->recvmsg_lock over and over, which contends with the
other calls multiplexed on the same socket.

Level-triggered pollers already see EPOLLIN in this state. Before this
patch, though, EPOLLET and FASYNC users got no new event from a failed
MSG_DONTWAIT attempt.

In the MSG_DONTWAIT case the reader never slept, so it did not consume
anyone's wakeup. The only remaining concern is the window where the
call was briefly off rx->recvmsg_q, and that window exists only because
the call is unlinked before user_mutex is taken.

Would it be better to limit the wakeup to the interrupted
mutex_lock_interruptible() case? Or could the call stay on
rx->recvmsg_q until user_mutex has actually been acquired, so that no
wakeup is needed for the trylock failure at all?

[Severity: High]
Can a MSG_PEEK reader that reaches error_requeue_call still lose the
wakeup?

Only the non-PEEK list_add branch sets requeued. With MSG_PEEK, the call
stays on rx->recvmsg_q and rxrpc_recvmsg() only takes a ref:

	if (!(flags & MSG_PEEK))
		list_del_init(&call->recvmsg_link);
	else
		rxrpc_get_call(call, rxrpc_call_get_recvmsg);

On error_requeue_call, the MSG_PEEK case just drops that ref:

	} else {
		rxrpc_put_call(call, rxrpc_call_put_recvmsg_peek_nowait);
	}

So requeued stays false and the new sk_data_ready() call is skipped.

Here is a possible sequence. Reader P uses blocking MSG_PEEK and reader R
also blocks. Both are asleep in prepare_to_wait_exclusive():

rxrpc_notify_socket()
    call C is queued on rx->recvmsg_q
    sk->sk_data_ready(sk)        <- wakes only P (exclusive wait)

P in rxrpc_recvmsg():
    try_again finds C, leaves it queued (MSG_PEEK)
    mutex_trylock(&call->user_mutex) fails, sendmsg() holds it
    mutex_lock_interruptible() is interrupted by a signal
    goto error_requeue_call -> MSG_PEEK else branch
    requeued == false, so sk_data_ready() is not called
    returns -ERESTARTSYS

R then stays asleep while C is still readable on rx->recvmsg_q. It only
wakes on an unrelated later notification, its timeout, or a signal. If all
of C's data and its completion have already arrived, that notification may
never come.

This looks like the case described in point 2 of the commit message:

  "If that waiter aborts on mutex_lock_interruptible() and requeues the
   call silently, any remaining exclusive waiter stays asleep even though
   unread data remains queued on rx->recvmsg_q."

Should the wakeup also be passed on in the MSG_PEEK branch? More
generally, should it be passed on whenever error_requeue_call is reached
while rx->recvmsg_q is non-empty?

>  error_trace:
>  	trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_return, ret);
>  	return ret;

[Severity: Low]
Is the second Fixes tag accurate?

As far as I can tell, 540b1c48c37a is the commit that introduced
call->user_mutex and the error_requeue_call path in rxrpc_recvmsg().
That path re-added the call to rx->recvmsg_q with list_add() and never
called sk_data_ready(), so the missing wakeup dates from there.

2c28769a51de only changed how the requeue is done. It guarded
list_add() with list_empty() and added the list_is_first() and
list_move() cases to fix list corruption and ref handling. It neither
added nor removed a wakeup, so it does not look like the origin of
this bug.

Any tree with 2c28769a51de also has 540b1c48c37a, so the extra tag
does not widen stable coverage. It mainly misattributes the bug.

If the intent was to record that this patch builds on the list_empty()
structure from 2c28769a51de, that is a backport dependency rather than
a Fixes target. Could the second tag be dropped, with the dependency
noted separately if it matters for stable?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216043618.1511-1-cod2643377464%40163.com
