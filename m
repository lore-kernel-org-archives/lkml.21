Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714556;
	b=V16x4Cw8kx3BXt6fFoAOvdkXkJ8UwLrVqauFUfDdheWPStcHF9qmcEskiyPa8C3o/nSk
	 s8TcKpdJpWS2oTL4KA1nKPfDJ22CryQLPjxByQYm83EpQZCISMUwczhEbfurQj4pvbM16
	 0xAi+cN4stQk8wxPq048RI2ERP73sHP0BEVHSzcohdvEBjC1nVj+AARjhC56GLyejAtd4
	 5dEd0Q1IraJo/TToNmoAXOpE74K0NuuNkoJnbGLArJ27sMa6Krf6tpq5fOULbTSCZpX41
	 MKttdm28+GIF2aq2AenN5opfbt/4pmmZfF2DM0uuEqnuLNLbhwrbccE7DVKHdCJoTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714556;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oU4eo2guZnNYhCMtL78ValHnRbh0uRDquGiE12j6avE=;
	b=D8krbe1R4CSwvhCDrTTpHI5gB0cEqekOf5vCqgNFsSvaD1z+iYpnpTIemykio7pSBjGY
	 02dNRCXmnMUUMFFoGFXUp6HIwi1xa/lDGiFK4UFunOgjeTQMQqt4CS58CFGAW/vOJ2ALL
	 vfHLaYvkPmzhCCdq2T7084eoStcEs0o3qna8bwZOr6GiRYkERHJPH7ye1dEXpNBizQXvS
	 5AQu11fuLlEUIITm51BwJbFQUdmURbLkbjOVY2oaed40k6CyzlcXIo04LG8mUOsbUT6xi
	 Hr/bzE82KBvBMVGTl9nYK9BH6pU61maf1qeDNYnMvybXmbywNrCIwY10wKCWK4IaDww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxVKM9uh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5801B606A31F;
	Thu, 31 Dec 2026 10:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxVKM9uh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A911F000DA;
	Thu, 31 Dec 2026 10:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714556;
	bh=oU4eo2guZnNYhCMtL78ValHnRbh0uRDquGiE12j6avE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DxVKM9uhaRxu+32GZ9+Ds5hv5Spr4djcbFRmjjipTczWfVlhfYkyfCNjHKFvbh/On
	 A2oxSVt9dySMyftAD1P3N0UR8G2xX4Py4MeXmW5zeiW8pGqhe0q/uStY1V2QTVm5wS
	 EBDjQ9LJt5bC9Zzyel3ZzokSsrnHSCbbhqt6WQzYW33BBYy7udXA/OUkdVAH6mYRdG
	 jz7wfEPr5S4bg/IyK9JTzDUl5AS642nZqO20KOU72JcxsRYhSh4YhJhTNGXnLkKV4g
	 MNl/qK3cMQGeiG02rcbIw3xl69X10CPp1xtlHHi7FPfxYErftAZOS67R9NYPK0Jhhg
	 AHwindtGND/YQ==
Subject: Re: [PATCH net] net: phonet: protect GPRS socket callbacks with RCU
From: netdev-bot+sashiko@kernel.org
To: luob87709@gmail.com
Cc: courmisch@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 10:55:55 +0000
Message-ID: <179871455514.2435140.7565029904359505541@kernel.org>
In-Reply-To: <179852005539.515.13262833247922613396.phonet-gprs-rcu-v1@b4>
References: <179852005539.515.13262833247922613396.phonet-gprs-rcu-v1@b4>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (4) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The smp_rmb() in gprs_write_space() is documented as pairing
  with rcu_assign_sk_user_data() in gprs_detach(), but that call gives…
- [Low] The patch changes the "attached" message in gprs_attach() from
  printk(KERN_DEBUG) to netdev_dbg(), but leaves the matching "detached"…
- [Low] The smp_wmb() added in gprs_attach() to publish sk_user_data
  before the callbacks has no matching read barrier on the lockless…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but while GPRS
  is attached, gprs_write_space() and gprs_state_change() act only on…
- [Medium] This problem wasn't introduced by this patch, but
  gprs_attach() installs gprs_data_ready() and returns without draining…
- [Medium] This problem wasn't introduced by this patch, but gprs_xmit()
  charges the full skb->truesize to the PEP socket with…
- [Medium] This problem wasn't introduced by this patch, but gprs_xmit()
  calls netif_stop_queue(dev) and then re-checks pep_writeable(sk) with…

--

net: phonet: protect GPRS socket callbacks with RCU

This commit protects sk->sk_user_data with RCU in the GPRS socket callbacks,
so that gprs_write_space() called from sock_wfree() no longer races with
gprs_detach(). It also moves the pn->ifindex updates, the sock_hold() and the
detach check under lock_sock(sk).

> diff --git a/net/phonet/pep-gprs.c b/net/phonet/pep-gprs.c
> index 7f68d8662cfb0..7680c52310d32 100644
> --- a/net/phonet/pep-gprs.c
> +++ b/net/phonet/pep-gprs.c

[ ... ]

> @@ -137,23 +141,41 @@ static int gprs_recv(struct gprs_dev *gp, struct sk_buff *skb)

[ ... ]

>  static void gprs_write_space(struct sock *sk)
>  {
> -	struct gprs_dev *gp = sk->sk_user_data;
> +	void (*write_space)(struct sock *sk) = NULL;
> +	struct gprs_dev *gp;
>  
> -	if (netif_running(gp->dev))
> -		gprs_writeable(gp);
> +	rcu_read_lock();
> +	gp = rcu_dereference_sk_user_data(sk);
> +	if (gp) {
> +		if (netif_running(gp->dev))
> +			gprs_writeable(gp);

[Severity: Medium]
This is a pre-existing issue, but can a task already sleeping in
pep_sendmsg() miss its wakeup while GPRS is attached?

When gp is set, gprs_write_space() only wakes the netdev queue, and
gprs_state_change() only stops the queue and drops the carrier. Neither calls
the saved old_write_space or old_state_change callback.

If one thread is waiting for credits here:

net/phonet/pep.c:pep_sendmsg() {
    ...
	done = sk_wait_event(sk, &timeo, atomic_read(&pn->tx_credits), &wait);
    ...
}

and another thread then enables PNPIPE_ENCAP_IP, a later credit grant or pipe
disconnect does not wake sk_sleep(sk).

gprs_detach() restores the callbacks without waking anyone, so the task would
stay asleep after detach until a signal or another event arrives. Should these
callbacks also forward to the saved ones, or should gprs_detach() issue a
wakeup?

> +	} else {
> +		/* Pairs with rcu_assign_sk_user_data() in gprs_detach(). */
> +		smp_rmb();
> +		write_space = READ_ONCE(sk->sk_write_space);
> +	}
> +	rcu_read_unlock();
> +
> +	if (write_space && write_space != gprs_write_space)
> +		write_space(sk);
>  }
>  
>  /*

[Severity: Medium]
This isn't a bug introduced by this patch, but could gprs_xmit(), which
follows gprs_write_space() in net/phonet/pep-gprs.c, leave the TX queue
stopped while credits are available?

net/phonet/pep-gprs.c:gprs_xmit() {
    ...
	netif_stop_queue(dev);
	if (pep_writeable(sk))
		netif_wake_queue(dev);
    ...
}

There is no full barrier between setting the queue's XOFF bit and reading
tx_credits. On a weakly ordered CPU this seems possible:

CPU0 gprs_xmit()                    CPU1 pipe_rcv_status()
  reads tx_credits == 0
                                      sets tx_credits = 1
                                      gprs_write_space()
                                        queue not seen as stopped,
                                        wake is skipped
  XOFF bit becomes visible

Would smp_mb__after_atomic() between the two calls close this, as
netif_txq_try_stop() does?

[Severity: Medium]
This is a pre-existing issue, but does the gprs_xmit()->pep_write() path leave
sk->sk_wmem_alloc elevated for skbs that carry a frag_list?

gprs_xmit() charges the full truesize to the PEP socket:

net/phonet/pep-gprs.c:gprs_xmit() {
    ...
	skb_orphan(skb);
	skb_set_owner_w(skb, sk);
	len = skb->len;
	err = pep_write(sk, skb);
    ...
}

On a pipe that is not aligned, pep_write() then reduces truesize while the
socket still owns the skb:

net/phonet/pep.c:pep_write() {
    ...
	skb->len -= flen;
	skb->data_len -= flen;
	skb->truesize -= flen;
    ...
}

When the skb is freed, sock_wfree() uncharges only the reduced truesize, so
flen stays charged for each such packet.

gprs_setup() advertises NETIF_F_FRAGLIST, and gprs_recv() builds frag_list
skbs for misaligned data, so forwarding between two gprs interfaces looks like
one way to get here.

After gprs_detach() and close(), would sk_wmem_alloc then never reach zero, so
that the PEP socket is never freed?

[ ... ]

> @@ -273,18 +295,22 @@ int gprs_attach(struct sock *sk)
>  		err = -EINVAL;
>  		goto out_rel;
>  	}
> -	sk->sk_user_data	= gp;
> +	sock_hold(sk);
>  	gp->old_state_change	= sk->sk_state_change;
>  	gp->old_data_ready	= sk->sk_data_ready;
>  	gp->old_write_space	= sk->sk_write_space;
> -	sk->sk_state_change	= gprs_state_change;
> -	sk->sk_data_ready	= gprs_data_ready;
> -	sk->sk_write_space	= gprs_write_space;
> +	rcu_assign_sk_user_data(sk, gp);
> +	/* Ensure sk_user_data is published before installing callbacks. */
> +	smp_wmb();

[Severity: Low]
Which read barrier does this smp_wmb() in gprs_attach() pair with?

The lockless reader does:

sock_wfree()
  sk_write_space = READ_ONCE(sk->sk_write_space);
  sk_write_space(sk);
    gprs_write_space()
      gp = rcu_dereference_sk_user_data(sk);

There is no read barrier between the two loads, and the smp_rmb() in
gprs_write_space() comes after the sk_user_data load. A weakly ordered CPU
could run the newly installed gprs_write_space() and still see the old NULL
sk_user_data.

The new NULL check makes this harmless as far as I can tell, but the comment
describes an ordering that the reader does not get.

Could gprs_write_space() use an smp_rmb() before loading sk_user_data?
Alternatively, could the smp_wmb() be dropped, with a comment saying that NULL
is tolerated during attach?

> +	WRITE_ONCE(sk->sk_state_change, gprs_state_change);
> +	WRITE_ONCE(sk->sk_data_ready, gprs_data_ready);

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens to packets already
in sk->sk_receive_queue when gprs_attach() installs gprs_data_ready()?

gprs_attach() returns without draining the queue. With
PN_ONE_CREDIT_FLOW_CONTROL, a data packet queued before attach has already
used the only RX credit:

net/phonet/pep.c:pipe_do_rcv() {
    ...
		pn->rx_credits--;
		queue = &sk->sk_receive_queue;
		goto queue;
    ...
}

On the GPRS side the credit is only returned by pep_read(), which is only
called from gprs_data_ready(). The peer has no credit to send the data packet
that would trigger that call.

Can GPRS receive stall here until a control request arrives or userspace calls
recvmsg() on the socket?

> +	WRITE_ONCE(sk->sk_write_space, gprs_write_space);
> +
> +	ifindex = dev->ifindex;
> +	WRITE_ONCE(pep_sk(sk)->ifindex, ifindex);
> +	netdev_dbg(dev, "attached\n");

[Severity: Low]
Was it intended to convert only the attached message in gprs_attach()?

The matching message in gprs_detach() is still an unconditional printk:

	printk(KERN_DEBUG"%s: detached\n", dev->name);

Without DEBUG or an enabled dynamic debug site, the log will show
"gprsN: detached" with no earlier "gprsN: attached". Could both sites use the
same helper?

>  	release_sock(sk);
> -	sock_hold(sk);
> -
> -	printk(KERN_DEBUG"%s: attached\n", dev->name);
> -	return dev->ifindex;
> +	return ifindex;

[ ... ]

> @@ -294,14 +320,22 @@ int gprs_attach(struct sock *sk)
>  
>  void gprs_detach(struct sock *sk)
>  {

[ ... ]

> +	WRITE_ONCE(sk->sk_state_change, gp->old_state_change);
> +	WRITE_ONCE(sk->sk_data_ready, gp->old_data_ready);
> +	WRITE_ONCE(sk->sk_write_space, gp->old_write_space);
> +	rcu_assign_sk_user_data(sk, NULL);

[Severity: Medium]
Does rcu_assign_sk_user_data(sk, NULL) in gprs_detach() provide the ordering
that the smp_rmb() in gprs_write_space() relies on?

The comment there says:

		/* Pairs with rcu_assign_sk_user_data() in gprs_detach(). */
		smp_rmb();

but rcu_assign_pointer() skips the release for a constant NULL:

include/linux/rcupdate.h:rcu_assign_pointer() {
    ...
	if (__builtin_constant_p(v) && (_r_a_p__v) == (uintptr_t)NULL)
		WRITE_ONCE((p), (typeof(p))(_r_a_p__v));
	else
		smp_store_release(&p, RCU_INITIALIZER((typeof(p))_r_a_p__v));
    ...
}

The sk_user_data wrapper passes __tmp1 | __tmp2, which an optimized build is
expected to fold to constant zero, and it adds no barrier of its own.

That would leave the sk_write_space restore and the sk_user_data clear
unordered. On a weakly ordered CPU, a concurrent sock_wfree() that already
loaded gprs_write_space could then do:

gprs_write_space()
  gp = rcu_dereference_sk_user_data(sk);       <- NULL
  smp_rmb();
  write_space = READ_ONCE(sk->sk_write_space); <- still gprs_write_space
  if (write_space && write_space != gprs_write_space)
      write_space(sk);                         <- skipped

Can the wakeup be lost this way, leaving a task waiting for send buffer space
or EPOLLOUT on the PEP socket asleep after detach?

Would an smp_wmb() before clearing sk_user_data, or clearing it with
smp_store_release(), fix this? The pairing comment would need an update to
match.

> +	WRITE_ONCE(pep_sk(sk)->ifindex, 0);
>  	release_sock(sk);
>  
>  	printk(KERN_DEBUG"%s: detached\n", dev->name);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179852005539.515.13262833247922613396.phonet-gprs-rcu-v1%40b4
