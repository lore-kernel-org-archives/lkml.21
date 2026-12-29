Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573464;
	b=MlIM0zDWBxWcUkXjNY5kBF0azPbFexr1MiwkdHQlhla40AuM7iU0Q5IBvKrwfzGDAYKk
	 ejTlbJY+fYkWj5nJXo7OsC8+vFXEwpy71gQ7Z9lJYMwyIjuYM8XEuqMbWg5T5z/iJlk3b
	 sebHcVpHtTT1gEFbbZuUr/YJCT0iwGEWkCFSUyJ60QVN1mBFgzrJKbT2XIWwwFB7gOkiG
	 IR/SRS/4FMPOsHQxDru5kdWl/VxJGkB9w0He9LymHPrgHz4Pbcd/FUXBzQuzajqO8ilc/
	 gY4v3oLNXDsyI0s/sfkhsDBeeJNTyYy3JGYS1gOWOTJ4W2HqjTmR/rHvFn7bQoiqnCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573464;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6qVHyD5AKdHYHhbCztiLX+dH8OMuGTNw1V7IHIKUzus=;
	b=ShLRWOpGtQhyvLlzktBrjDQ0EBEqN5vuMYnTOaq5x/bkDhHqXyvrAHu6A1jHO2ykUiyz
	 4WgqmTboOOiPtVchJAjVCGmC6R8F1oOcmo5VBDJhEBdzMHz0e/de6kYBNXcXVPNyqcyLG
	 OZoStVgA+GDgpe7EPlXkKacFk7YN6wFRy/fRtuyBIoBbQYMzrDVJ5rt2H6gjQCavabNTN
	 1wKTOOZnZ+MjhRVrsxFmbEQeQMVRb7fJKrUTQ8WdOff899LVaZO3QeEdF+bmzyilakAia
	 ueGCdoA0QlayayDIsgdKqdLwbK2YAJg6eg4j5JVZezQV5X+w0n20puK0lrDaBzvj4kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2j0wuxo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2342F606A683;
	Tue, 29 Dec 2026 19:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2j0wuxo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DF281F000DA;
	Tue, 29 Dec 2026 19:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573464;
	bh=6qVHyD5AKdHYHhbCztiLX+dH8OMuGTNw1V7IHIKUzus=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R2j0wuxoRB8pzbRNCi+LwpwhFlMi4QPso25KBYHIs+4kht8Pby9k7CHRXKeHHhQxe
	 TvLhtcjo8e+15WTRQB9PQPlUmeo/wmyCa2EVopiSgs3jMjlhg5q5Nv2u1hTtGVxbUs
	 gI/Zl3i28JHO1xST4SpC0pNJlP0fnTi+jXldHXg8vcOPrU4SMJgVUk84xGqZb2cFef
	 QXUjjxjzIRo8vt2q4KKyo6/EpK0y+WqzKVqmiyWIBl9PHAt8RHkBKP9uBO4+XlWoKD
	 87FgR7vpvCDasYtKo2QOTsSyLeZnpfkdxRQH4c/UgOc7TFHslipU3dxfZ9TJS7kY3+
	 OauoWy1CXIJag==
Subject: Re: [PATCH net] netlink: don't let a socket filter trim broadcasts
 for other listeners
From: netdev-bot+sashiko@kernel.org
To: malhyuk97@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 19:44:23 +0000
Message-ID: <179857346304.2435140.7252194520348017692@kernel.org>
In-Reply-To: <20261225193259.969893-1-malhyuk97@gmail.com>
References: <20261225193259.969893-1-malhyuk97@gmail.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] netlink: unconditional skb_clone() drops fast path and adds
  OOM overruns
- [Low] After this patch, do_one_broadcast() and
  netlink_broadcast_filtered() in net/netlink/af_netlink.c disagree…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the patch
  makes it easier to hit.
- [Medium] This problem wasn't introduced by this patch, but the retry
  loop in netlink_unicast() (net/netlink/af_netlink.c, lines 1361-1381)…

--

netlink: don't let a socket filter trim broadcasts for other listeners

This patch makes do_one_broadcast() give each multicast listener its own
clone of the skb, and free that clone after a failed delivery instead of
reusing it for the next listener. This stops a trimming socket filter on one
listener from truncating the message seen by the others.

> diff --git a/net/netlink/af_netlink.c b/net/netlink/af_netlink.c
> index ee573ba6396dc..ad270651d61e9 100644
> --- a/net/netlink/af_netlink.c
> +++ b/net/netlink/af_netlink.c
> @@ -1476,18 +1476,9 @@ static void do_one_broadcast(struct sock *sk,
>  	}
>  
>  	sock_hold(sk);
> -	if (p->skb2 == NULL) {
> -		if (skb_shared(p->skb)) {
> -			p->skb2 = skb_clone(p->skb, p->allocation);
> -		} else {
> -			p->skb2 = skb_get(p->skb);
> -			/*
> -			 * skb ownership may have been set when
> -			 * delivered to a previous socket.
> -			 */
> -			skb_orphan(p->skb2);
> -		}
> -	}
> +	/* sk_filter() may trim the skb, other sockets must not see that. */
> +	if (p->skb2 == NULL)
> +		p->skb2 = skb_clone(p->skb, p->allocation);
>  	if (p->skb2 == NULL) {
>  		netlink_overrun(sk);
>  		/* Clone failed. Notify ALL listeners. */

[Severity: Medium]
Does every listener need its own clone here, even when nothing can trim
the skb?

Before this patch, an unshared p->skb was handed to the first listener
with skb_get(), with no allocation and no way to fail. Now
do_one_broadcast() calls skb_clone() for every matching listener.
sk_filter_trim_cap() only calls pskb_trim() when sk->sk_filter is set,
so listeners without a filter pay for the clone without needing it.

This affects some fairly hot atomic senders that often have a single
listener, such as ctnetlink_conntrack_event() and
psample_sample_packet(), both using GFP_ATOMIC. Besides the extra slab
alloc and free per message, delivery to that listener can now fail under
memory pressure where it previously needed no clone.

The clone also happens before p->tx_filter() runs. The cn_proc
send_msg() path broadcasts with GFP_NOWAIT and cn_filter() on process
events such as fork, exec and exit. Each listener that cn_filter()
rejects now costs a skb_clone() and kfree_skb() pair. If the clone fails
for a listener that would have been rejected anyway, p->failure is set
and all remaining listeners get an overrun instead of the message.

The unconditional kfree_skb() after a failed netlink_broadcast_deliver()
adds to this. With K congested listeners ahead of a healthy one, the old
code needed at most one clone for all of them. Now it needs K + 1 clones
and K frees, all inside netlink_lock_table(). Unprivileged users can
join groups like RTNLGRP_LINK, so they can increase that work by opening
more sockets and not reading from them.

Could p->tx_filter() run on p->skb before the clone, and could skb2 be
kept for the next listener when sk_filter() left its length unchanged?

For the unshared case, would it be reasonable to keep the skb_get() path
for sockets with no filter attached? A plain check of sk->sk_filter
before sk_filter() looks racy against a concurrent SO_ATTACH_FILTER, so
that would need some care. If the simpler unconditional clone is
preferred for stable, could the changelog mention the added cost and the
new failure point?

[Severity: Medium]
This is a pre-existing issue, but the patch makes it easier to hit: can a
failed skb_clone() in do_one_broadcast() hide a lost message from the sender?

When the clone fails, p->failure is set for the whole broadcast, but
p->delivery_failure is set only if this particular socket has
NETLINK_BROADCAST_ERROR:

net/netlink/af_netlink.c:do_one_broadcast() {
    ...
		p->failure = 1;
		if (nlk_test_bit(BROADCAST_SEND_ERROR, sk))
			p->delivery_failure = 1;
		goto out;
    ...
}

Every later listener then takes the early return, which never tests
BROADCAST_SEND_ERROR:

	if (p->failure) {
		netlink_overrun(sk);
		return;
	}

If the listener whose clone failed lacks the flag and a later listener has
it, netlink_broadcast_filtered() returns -ESRCH or 0 instead of -ENOBUFS.
nlmsg_notify() also converts -ESRCH to 0.

One affected sender is ctnetlink_conntrack_event() in
net/netfilter/nf_conntrack_netlink.c. It broadcasts with GFP_ATOMIC and only
reports a failure for redelivery on these errors:

	if (err == -ENOBUFS || err == -EAGAIN)
		return -ENOBUFS;

so the event would not be retried. If the later listener also has
NETLINK_NO_ENOBUFS set, netlink_overrun() doesn't set sk_err for it either.

Before this patch, the first listener of an unshared skb got the original
through skb_get() with no allocation. Now that delivery depends on
skb_clone() too, so p->failure can be set one listener earlier.

Would it make sense to set p->delivery_failure in the early return branch
when the socket has BROADCAST_SEND_ERROR?

> @@ -1523,11 +1514,12 @@ static void do_one_broadcast(struct sock *sk,
>  		netlink_overrun(sk);
>  		if (nlk_test_bit(BROADCAST_SEND_ERROR, sk))
>  			p->delivery_failure = 1;
> +		kfree_skb(p->skb2);
>  	} else {
>  		p->congested |= val;
>  		p->delivered = 1;
> -		p->skb2 = NULL;
>  	}
> +	p->skb2 = NULL;

[Severity: Low]
This isn't a functional bug, but is there still a reason to keep skb2 in
struct netlink_broadcast_data?

With this reset, every path through do_one_broadcast() leaves p->skb2 NULL,
so no skb is carried to the next listener or back to the caller. Some parts
of the old reuse scheme remain in net/netlink/af_netlink.c.

The check before the clone in do_one_broadcast() is always true:

	if (p->skb2 == NULL)
		p->skb2 = skb_clone(p->skb, p->allocation);

The two frees in netlink_broadcast_filtered() only ever receive NULL:

	if (info.delivery_failure) {
		kfree_skb(info.skb2);
		return -ENOBUFS;
	}
	consume_skb(info.skb2);

Could skb2 become a local variable in do_one_broadcast() with an
unconditional clone, dropping the struct member and the two trailing frees?

>  out:
>  	sock_put(sk);
>  }

[Severity: Medium]
This isn't a bug introduced by this patch, but can netlink_unicast() in
net/netlink/af_netlink.c run into a similar trimming problem when it retries?

The retry label sits above both the portid lookup and sk_filter():

net/netlink/af_netlink.c:netlink_unicast() {
    ...
retry:
	sk = netlink_getsockbyportid(ssk, portid);
    ...
	if (sk_filter(sk, skb)) {
		err = skb->len;
		kfree_skb(skb);
		sock_put(sk);
		return err;
	}

	err = netlink_attachskb(sk, skb, &timeo, ssk);
	if (err == 1)
		goto retry;
    ...
}

sk_filter_trim_cap() in net/core/filter.c calls pskb_trim() on the skb in
place. If the sender is blocking and the receiver is over its receive buffer
limit or congested, netlink_attachskb() sleeps, drops the socket reference
and returns 1. The next pass then filters the already shortened skb.

If the lookup finds the same socket, a filter that reads beyond the length it
returned can reject the message on the second pass. The sender still gets
skb->len back as a positive return value.

If another socket has bound the same portid in the meantime, it receives a
message cut to the previous socket's filter length, while nlmsg_len still
holds the original size.

Would filtering a clone on each attempt, or otherwise keeping the untrimmed
skb across retries, avoid this?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225193259.969893-1-malhyuk97%40gmail.com
