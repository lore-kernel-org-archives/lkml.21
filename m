Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746076;
	b=NwL4dbMajpXUQFMcOEoT+YY16zWOT3BpQmPSF9earjFuQurSLlpnHSA3DT5vH7d7rxGk
	 CXEi9z2540bueo5+IUk2CR/OyATAyvRQx6rYQH+TvLa9JdC7sd1bfN+oTH3yQxXnsW8h9
	 PRmkOo38XlcFKy/8Cp9bC7vg46gOyabg0grc7bWw64RsaYTUGOflGkiKkYzqfrmeDjI1c
	 Ix2ZOZNy4kd79b8JT2bb2J88KsfDyPDtGKrFiqFVsBl5Kg3WEmjy98kn6DRSVHTKovLUO
	 r+Oj4qFv18pBwd1/jwZbaO55RM98Q84xPtcHzoYsJKgxfbR6PjxTFuicGPhARBsCMcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746076;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IJaQsg3VjOsrtrzUqF/mC/WpGrsruXwv+9DjWaCbaD8=;
	b=AI20mYlimPrhOellEuQC+t8JThu/0KNhNY6oGCOI2Wh/44+QfCW0sb6ywiNywwGL5e0n
	 GXwneSoJZQAj2EqPJsXQi0Tmvk4Wf1YZMTfBKTu6fNzIOdHVZxq26U0mhGMBC1oO9hijF
	 1zSNFX7N6XGCpwxldxNcpDdt4d9drftsu9n9w0mmQIAx72hyMyCPiQeH52FR7m1eMwYdn
	 hMUO2SF8TqnkxJ4bNyPZq0qPvB5XtTTGz4N32SEnFIyex9i48dmtecUwh6q30hjjoIZ0D
	 KegMHkzSDtf16PDMvMd/6RJtXmEfuwxHef9LgfVxrElk6+RCaQJjA2YFzG+RGt4HNJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVzEAFgy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBD2606A6A5;
	Thu, 31 Dec 2026 19:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVzEAFgy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF4E51F000C4;
	Thu, 31 Dec 2026 19:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746076;
	bh=IJaQsg3VjOsrtrzUqF/mC/WpGrsruXwv+9DjWaCbaD8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eVzEAFgytDEfS3cON082CRTH3FF6Yk1wlDH+4hnmsbYl6uDcYTXXB6WksI2HDsCBw
	 nIJsZ7EvLRLcPlFOdqD829b612mZfg+u5z5rvzqoTCTvaRDiRFUzM6ApMxQv9MGCKd
	 905sAWysGWt8f8QKYXTq/hpODS075r6Th3QzJ6q4nlHvTmy/7ksgY4vfXPg2j3cz9i
	 tGF5gU0aUr87+O0UIpTUx9RnEFvVznMuTn+ek0bWkv44shdz1+ZSyrxfhT+ZZBd2Bz
	 XF6EKaYLsPloei9pj/cPvOcCJcHBMPuerIZpTKnGhSgUmJ0uGoM9++JSE0whyvDk32
	 1dUTplkKX8LRA==
Subject:
 Re: [PATCH net v2 2/2] ovpn: disallow TCP ULP stacking on ovpn sockets
From: netdev-bot+sashiko@kernel.org
To: luob87709@gmail.com
Cc: antonio@openvpn.net, ralf@mandelbit.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sd@queasysnail.net, john.fastabend@gmail.com, ncardwell@google.com,
 kuniyu@google.com, horms@kernel.org, rjethwani@purestorage.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 19:41:15 +0000
Message-ID: <179874607543.2435140.6114236799110885048@kernel.org>
In-Reply-To: <20261230043921.479-3-luob87709@gmail.com>
References: <20261230043921.479-3-luob87709@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

New issues:
- [Low] The commit carries `Fixes: 11851cbd60ea`, but it cannot be built
  or work without the preceding patch in the series, commit "tcp:…
- [Low] The changelog says the patch rejects "non-TCP/UDP sockets ...
  early in ovpn_socket_new() under lock_sock()".

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  ovpn_tcp_close() can skip the real TCP close when close() races with…
- [Medium] This problem wasn't introduced by this patch, but the new ULP
  rejection is reported through it.
- [Medium] This problem wasn't introduced by this patch, but the
  attach/detach pair it edits is still unbalanced.
- [Medium] This problem wasn't introduced by this patch, but
  ovpn_tcp_poll() calls WARN() when sk_user_data is NULL, and a poll()…
- [Low] This problem wasn't introduced by this patch, but the comment in
  ovpn_tcp_socket_detach() says the callbacks "were saved in…
- [Low] This problem wasn't introduced by this patch, but
  ovpn_tcp_socket_attach() and ovpn_tcp_socket_detach() update…

--

ovpn: disallow TCP ULP stacking on ovpn sockets

This patch makes ovpn_socket_new() reject TCP sockets that already have a ULP
installed. It also sets tcp_sk(sk)->no_ulp while a TCP socket is attached to
ovpn, so that kTLS or espintcp cannot be installed on top of it, and clears
the flag again on detach.

> Reject non-TCP/UDP sockets and TCP sockets that already have a ULP early
> in ovpn_socket_new() under lock_sock(), and set/clear tcp_sk(sk)->no_ulp
> in ovpn_tcp_socket_attach() and ovpn_tcp_socket_detach() so __tcp_set_ulp()
> rejects subsequent ULP installation with -EBUSY before reaching
> ulp_ops->init().

[Severity: Low]
Is this description accurate for the non-TCP/UDP case? In ovpn_socket_new()
in drivers/net/ovpn/socket.c, the new check returns before the lock is taken:

	if (!tcp && !udp)
		return ERR_PTR(-EOPNOTSUPP);

	lock_sock(sk);

Only the inet_csk_has_ulp() check runs under the socket lock.

The new branch also looks unreachable. The only caller,
ovpn_nl_peer_new_doit() in drivers/net/ovpn/netlink.c, already rejects the
same sockets since commit d17ea9ac8719 ("ovpn: validate sockets before
attaching peer transports"):

	if (!sk_is_udp(sock->sk) && !sk_is_tcp(sock->sk)) {
		...
		ret = -EOPNOTSUPP;
		goto peer_release;
	}

Could the changelog say that this hunk is only defensive, or could the check
be dropped?

> Fixes: 11851cbd60ea ("ovpn: implement TCP transport")

[Severity: Low]
Should the changelog mention the dependency on the preceding patch in the
series, "tcp: generalize kcm_attached flag to disallow TCP ULPs"?

That patch adds tcp_sock::no_ulp and the check in __tcp_set_ulp() in
net/ipv4/tcp_ulp.c that this fix relies on:

	if (tcp_sk(sk)->no_ulp)
		goto out_err;

It has no Fixes: or stable tag. If this patch is picked alone because of its
Fixes: tag, the writes to tcp_sk(sk)->no_ulp in ovpn_tcp_socket_attach() and
ovpn_tcp_socket_detach() in drivers/net/ovpn/tcp.c would fail to compile.

If those lines were dropped to make it build, installing kTLS after ovpn
would still be possible.

> diff --git a/drivers/net/ovpn/socket.c b/drivers/net/ovpn/socket.c
> index 4765f4063b712..74c0c4c47243e 100644
> --- a/drivers/net/ovpn/socket.c
> +++ b/drivers/net/ovpn/socket.c

[ ... ]

> @@ -139,12 +140,15 @@ struct ovpn_socket *ovpn_socket_new(struct socket *sock, struct ovpn_peer *peer)
>  	struct sock *sk = sock->sk;
>  	int ret;
>  
> +	if (!tcp && !udp)
> +		return ERR_PTR(-EOPNOTSUPP);
> +
>  	lock_sock(sk);
>  
>  	/* a TCP socket can only be owned by a single peer, therefore there
> -	 * can't be any other user
> +	 * can't be any other user or TCP ULP
>  	 */
> -	if (tcp && sk->sk_user_data) {
> +	if (tcp && (sk->sk_user_data || inet_csk_has_ulp(sk))) {
>  		ovpn_sock = ERR_PTR(-EBUSY);
>  		goto sock_release;
>  	}

[Severity: Medium]
This is a pre-existing issue, but does the -EBUSY returned here by
ovpn_socket_new() ever reach userspace as an errno?

The only caller, ovpn_nl_peer_new_doit() in drivers/net/ovpn/netlink.c,
replaces every error from ovpn_socket_new() with -ENOTSOCK:

	if (IS_ERR(ovpn_sock)) {
		NL_SET_ERR_MSG_FMT_MOD(info->extack,
				       "cannot encapsulate socket: %ld",
				       PTR_ERR(ovpn_sock));
		ret = -ENOTSOCK;
		goto peer_release;
	}

When OVPN_CMD_PEER_NEW is given a valid TCP socket that has kTLS or espintcp
installed, userspace is told that the fd is not a socket. The real error only
appears in the extack text.

The same handler returns -ENOTSOCK when sockfd_lookup() fails, so the two
cases can't be told apart by errno. Could it return PTR_ERR(ovpn_sock)
instead?

> diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
> index f6a64e04d9af9..8cfd72e165be0 100644
> --- a/drivers/net/ovpn/tcp.c
> +++ b/drivers/net/ovpn/tcp.c
> @@ -225,6 +225,7 @@ void ovpn_tcp_socket_detach(struct ovpn_socket *ovpn_sock)
>  	write_unlock_bh(&sk->sk_callback_lock);
>  
>  	rcu_assign_sk_user_data(sk, NULL);

[Severity: Critical]
This isn't a bug introduced by this patch, but can clearing sk_user_data in
ovpn_tcp_socket_detach() make a concurrent close() skip the real TCP close?

inet_release() in net/ipv4/af_inet.c loads the close callback without the
socket lock, so this ordering looks possible:

CPU1
inet_release()
    loads sk->sk_prot->close, which is ovpn_tcp_close

CPU0
ovpn_socket_release()
    ovpn_tcp_socket_detach()
        sk->sk_prot = peer->tcp.sk_cb.prot;
        rcu_assign_sk_user_data(sk, NULL);

CPU1
ovpn_tcp_close()
    sock = rcu_dereference_sk_user_data(sk);
    if (!sock) {
        rcu_read_unlock();
        return;
    }
inet_release()
    sock->sk = NULL;

In that case tcp_close() is never called for the socket. Does this leak the
struct sock with its connection still open?

The socket is also never orphaned, so sk->sk_wq and sk->sk_socket keep
pointing into the socket inode after sock_free_inode() has freed it.

When the remote end sends more data, the restored sock_def_readable() in
net/core/sock.c would then do:

	wq = rcu_dereference(sk->sk_wq);
	if (skwq_has_sleeper(wq))

Is that a use-after-free of the wait queue?

Peer deletion can come from netlink, keepalive expiry or a transport error.
Commit 775d8d7ad02a ("ovpn: tcp - use cached peer pointer in
ovpn_tcp_close()") describes the same race between close() and peer removal.

Could ovpn_tcp_close() call the restored base close() when it finds no
ovpn_socket?

[Severity: Medium]
This is a pre-existing issue, but can a poll() racing with peer deletion
trigger the WARN() in ovpn_tcp_poll() in drivers/net/ovpn/tcp.c?

sock_poll() in net/socket.c loads the ops pointer with no lock held, and may
run sk_busy_loop() before using it:

	const struct proto_ops *ops = READ_ONCE(sock->ops);
	...
	return ops->poll(file, sock, wait) | flag;

If ovpn_tcp_socket_detach() restores ops and clears sk_user_data in between,
the poller still enters ovpn_tcp_poll() and hits:

	if (WARN(!ovpn_sock || !ovpn_sock->peer,
		 "ovpn: null state in ovpn_tcp_poll!")) {
		rcu_read_unlock();
		return 0;
	}

The ops load is outside any RCU read section, so the synchronize_rcu() in
ovpn_socket_release() doesn't seem to cover this window.

Returning 0 also means that this poll call can miss readiness. Would it be
better to drop the WARN() and fall back to the restored poll handler?

[Severity: Low]
This is a pre-existing issue, but a comment earlier in
ovpn_tcp_socket_detach() in drivers/net/ovpn/tcp.c names a function that
doesn't exist in the driver:

	/* restore CBs that were saved in ovpn_sock_set_tcp_cb() */

The callbacks are saved in ovpn_tcp_socket_attach(). Could the comment be
updated?

> +	tcp_sk(sk)->no_ulp = false;
>  }
>  
>  void ovpn_tcp_socket_wait_finish(struct ovpn_socket *sock)
> @@ -601,6 +602,7 @@ int ovpn_tcp_socket_attach(struct ovpn_socket *ovpn_sock,
>  	/* avoid using task_frag */
>  	ovpn_sock->sk->sk_allocation = GFP_ATOMIC;
>  	ovpn_sock->sk->sk_use_task_frag = false;

[Severity: Medium]
This isn't a bug introduced by this patch, but should sk_allocation and
sk_use_task_frag be restored on detach as well?

ovpn_tcp_socket_attach() in drivers/net/ovpn/tcp.c overwrites both fields
without saving the old values. ovpn_tcp_socket_detach() restores the
callbacks, sk_prot, ops and now no_ulp, but not these two.

If the peer is deleted while userspace keeps the fd open, the socket goes
back to being a plain TCP socket that still allocates with GFP_ATOMIC and has
task_frag disabled for the rest of its life.

Since detach clears no_ulp, kTLS can then be installed on that socket, and it
also allocates with sk->sk_allocation.

> +	tcp_sk(ovpn_sock->sk)->no_ulp = true;

[Severity: Low]
This is a pre-existing issue, but should the stores to sk_prot,
sk_socket->ops, sk_data_ready and sk_write_space use WRITE_ONCE()?

Just above this line, ovpn_tcp_socket_attach() in drivers/net/ovpn/tcp.c
updates a live socket with plain stores:

	ovpn_sock->sk->sk_prot = &ovpn_tcp_prot;
	ovpn_sock->sk->sk_socket->ops = &ovpn_tcp_ops;

ovpn_tcp_socket_detach() restores them the same way:

	sk->sk_prot = peer->tcp.sk_cb.prot;

Both sk_prot and sock->ops have lockless READ_ONCE() readers, for example
READ_ONCE(sk->sk_prot) in net/core/sock.c and READ_ONCE(sock->ops) in
sock_poll(). A setsockopt() or poll() on the fd during peer creation or
deletion would be an unannotated data race.

TLS and espintcp use WRITE_ONCE() for the equivalent sk_prot and ops updates.

>  
>  	/* enqueue the RX worker */
>  	strp_check_rcv(&peer->tcp.strp);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230043921.479-1-luob87709%40gmail.com
