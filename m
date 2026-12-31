Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746075;
	b=XfGmWIHDgX/wxgOqhgNUJj5nEAJKvryf4IjsqTMEc+i8gGiMnnPpL75UIn0HIrMVMNvb
	 W1gMbUfD/hgjlzBmAj5hR0TCvZmzmfITGTVAmqHezBCF6PUIfW4lJlYQDVlM8lHZq311f
	 /KGAlUC1plpgKfKMjLeVGMpDdGAR9/DpsHCQzD2Pi/xezwJVQeQ14Z33vNRzz0Zi6xn18
	 kTKP83RaGEhoG36QbqUDryT+AXNj7yF2ueEprH7GDImjio52GoXfJmlPwe/UqkyRv6mrs
	 QmkxYa97a5lAupfLsZmIku45DddW6PvSP2389a/wP2ONtGXxdPxDmIJ4jxo7YMAgRRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746075;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xz26xfJbiG65tGiSmhSnhH2IjaGsz4ZpWiZ5j40T5lg=;
	b=sn4xEhI0a7W5Qmk1gGM68O+Y0l068zNJc2KQ2jGRWTximkKwcxYFeJBVlsCc4TkQ3KLH
	 hff79UlUpBtU8hkj3TdmSm29DsbYWoEe8gfZb+pxpNU1T7hOLX510EeiK+CQluSK/w3tI
	 3JZlGxU+4NgyEFwRBf/ofBIyRqjT7U/IluVcA5xdaPuQDOg9Z3fHksPkVCT6nyymirNF3
	 khDuttYeWBUnCbzFRn3evbU1V2HUISbI+q5t+VBlivwkyI7vcjZGtDj1ONcKo+eiEmfqH
	 C+7KW+GdEiePn58u0ZtgE4kewVh9Td7H2YnUVzzYWSIxdocP8pQ0pIdPpNSPIkaeYhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSevE8GF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0130606A698;
	Thu, 31 Dec 2026 19:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSevE8GF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9001F000CA;
	Thu, 31 Dec 2026 19:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746075;
	bh=xz26xfJbiG65tGiSmhSnhH2IjaGsz4ZpWiZ5j40T5lg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OSevE8GFJ0BeYdXnv6G6O0xAFvSHKC4vAM1JJI7BwEwYdEhcTi+idMzCpKU/bhI/1
	 zU/NW94MXVJ8knMaBhp6o8ckvJ5t/DxRk+D/MiwShUVB48QgxYbgAT5dSmXqo5JjSD
	 I9Wm8OCl4355JaJH50nI9jfRVD5sNVB8n9PBn9tPVDrKGc+hLKdXpY+ix2O5nA6cEm
	 qrvuViz0RlAoGDOqKfjNLCI+LNknfQd4bIVIhTUyBw4NkEn4+Ju00T3V9Rd21Abwek
	 XpP/7GQ4IZEYcCOxmyD7LdKmQ8d88z9EMvRsjba+jUFg5/MGNNNkTklzTD8hGgr49B
	 eR0JaC7SYD3QQ==
Subject:
 Re: [PATCH net v2 1/2] tcp: generalize kcm_attached flag to disallow TCP ULPs
From: netdev-bot+sashiko@kernel.org
To: luob87709@gmail.com
Cc: antonio@openvpn.net, ralf@mandelbit.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sd@queasysnail.net, john.fastabend@gmail.com, ncardwell@google.com,
 kuniyu@google.com, horms@kernel.org, rjethwani@purestorage.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 19:41:13 +0000
Message-ID: <179874607395.2435140.5998632764862229325@kernel.org>
In-Reply-To: <20261230043921.479-2-luob87709@gmail.com>
References: <20261230043921.479-2-luob87709@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] kcm_unattach() clears tcp_sk(csk)->no_ulp at
  net/kcm/kcmsock.c:1398, then releases the csk socket lock around…
- [Low] The patch fixes a user-visible side effect but has no Fixes: tag.
- [Low] The patch adds an unconditional no_ulp member to struct tcp_sock
  but does not add a row to…
- [Low] Documentation/networking/kcm.rst still describes the restriction
  on an attached transport socket as TLS-only: 'TLS cannot be enabled on…

--

tcp: generalize kcm_attached flag to disallow TCP ULPs

This commit replaces the KCM-specific kcm_attached boolean in struct tcp_sock
with an unconditional no_ulp flag. The check moves from tls_init() to
__tcp_set_ulp(), which now returns -EBUSY for any TCP ULP before calling
ulp_ops->init(). KCM sets the flag on attach and clears it on detach.

> Other non-ULP TCP socket owners such as ovpn face the same mutual-exclusion
> problem with TCP ULPs.  In addition, checking the flag inside tls_init()
> runs after __tcp_set_ulp() clears SOCK_SUPPORT_ZC and after tls_init()
> calls tls_build_proto(sk) on the socket's current sk_prot.

[Severity: Low]
This isn't a bug in the code, but should this commit carry a Fixes: tag, and
should the message describe the user-visible effect of the old ordering?

Before this patch, setsockopt(TCP_ULP, "tls") on an established KCM-attached
socket went through:

__tcp_set_ulp()
    clear_bit(SOCK_SUPPORT_ZC, &sk->sk_socket->flags);
    ulp_ops->init(sk)
        tls_init()
            if (tcp_kcm_attached(sk))
                return -EBUSY;

The bit was not restored on that error path, nor later by kcm_unattach().
Subsequent io_uring zero-copy sends on the TCP socket would then fail in
io_uring/net.c:io_sendmsg_zc(), even though no ULP was installed:

	if (!test_bit(SOCK_SUPPORT_ZC, &sock->flags))
		return -EOPNOTSUPP;

The late rejection came from commit 746dbdc5fa60, which was itself marked for
stable. Would this tag be appropriate?

Fixes: 746dbdc5fa60 ("kcm: reject TLS on attached TCP sockets")

> diff --git a/include/linux/tcp.h b/include/linux/tcp.h
> index 3d6eb6c8681dc..e7be3e4458f93 100644
> --- a/include/linux/tcp.h
> +++ b/include/linux/tcp.h
> @@ -517,9 +517,7 @@ struct tcp_sock {
>  #if IS_ENABLED(CONFIG_MPTCP)
>  	bool	is_mptcp;
>  #endif
> -#if IS_ENABLED(CONFIG_AF_KCM)
> -	bool	kcm_attached;
> -#endif
> +	bool	no_ulp;		/* Disallow TCP ULPs on this socket */

[Severity: Low]
This isn't a bug, but should no_ulp also get a row in
Documentation/networking/net_cachelines/tcp_sock.rst?

The comment at the top of struct tcp_sock asks for this:

	/* Cacheline organization can be found documented in
	 * Documentation/networking/net_cachelines/tcp_sock.rst.
	 * Please update the document when adding new fields.
	 */

The document lists the neighbouring is_mptcp, smc_hs_congested and syn_smc
fields, but not no_ulp, and no later patch in the series adds it. A row after
is_mptcp with empty fast path columns would match the struct order.

[ ... ]

> diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
> index b58045df101e5..feaa5ca856375 100644
> --- a/net/ipv4/tcp_ulp.c
> +++ b/net/ipv4/tcp_ulp.c
> @@ -136,6 +136,10 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
>  	if (icsk->icsk_ulp_ops)
>  		goto out_err;
>  
> +	err = -EBUSY;
> +	if (tcp_sk(sk)->no_ulp)
> +		goto out_err;
> +

[Severity: Low]
This isn't a bug, but could Documentation/networking/kcm.rst be updated to
match this check in __tcp_set_ulp()?

The section on attaching transport sockets still describes the restriction as
TLS-only:

  TLS cannot be enabled on a transport socket while it is attached to KCM.

With this patch, installing any TCP ULP on an attached socket fails with
-EBUSY, and no later patch in the series updates the text. Perhaps something
like:

  No TCP ULP can be installed on a transport socket while it is attached to
  KCM; the attempt fails with EBUSY.

>  	err = -EINVAL;
>  	if (sk_has_decrypt_user(sk))
>  		goto out_err;
> diff --git a/net/kcm/kcmsock.c b/net/kcm/kcmsock.c
> index ca789812124e8..4f0fb793dd8c6 100644
> --- a/net/kcm/kcmsock.c
> +++ b/net/kcm/kcmsock.c

[ ... ]

> @@ -1395,7 +1395,7 @@ static void kcm_unattach(struct kcm_psock *psock)
>  	WRITE_ONCE(csk->sk_write_space, psock->save_write_space);
>  	csk->sk_state_change = psock->save_state_change;
>  	strp_stop(&psock->strp);
> -	tcp_sk(csk)->kcm_attached = false;
> +	tcp_sk(csk)->no_ulp = false;

[Severity: Medium]
Can a ULP be installed on csk while KCM is still transmitting on it?

no_ulp is cleared here, but kcm_unattach() then drops the csk lock before the
KCM transmit side has been stopped:

	/* Call strp_done without sock lock */
	release_sock(csk);
	strp_done(&psock->strp);
	lock_sock(csk);

During that window tx_stopped is still 0, and the psock is either on
mux->psocks_avail or reserved through psock->tx_kcm. Could this sequence
occur?

CPU0
kcm_unattach()
    csk->sk_user_data = NULL;
    tcp_sk(csk)->no_ulp = false;
    release_sock(csk);
    strp_done(&psock->strp);        <- can sleep

CPU1
setsockopt(TCP_ULP, "tls")
    __tcp_set_ulp()                 <- no_ulp is false, succeeds
setsockopt(SOL_TLS, TLS_TX)

CPU2
kcm_write_msgs()
    reserve_psock()                 <- or psock already reserved
    sock_sendmsg(psock->sk->sk_socket, &msg);

kcm_write_msgs() holds the KCM socket lock rather than the csk lock, and its
send loop does not recheck tx_stopped. The sock_sendmsg() call would then go
through the TLS sendmsg, so KCM message bytes would be sent as TLS
application data on that connection.

If the psock is still reserved when CPU0 continues, kcm_unattach() also calls:

	kcm_abort_tx_psock(psock, EPIPE, false);

Would that set sk_err on a socket that now belongs to the ULP?

The early clear was carried over from kcm_attached, but the commit message
says:

    This also extends KCM's exclusion to all TCP ULPs

and that does not appear to hold for the whole detach.

Could the transmit side be stopped and unlinked, and any active sender
drained, before no_ulp is cleared?

Moving the clear after the second lock_sock(csk) would narrow the window, but
would not cover the deferred psock->done case. It would also need to avoid
clearing a flag set by a concurrent re-attach, since sk_user_data is already
NULL by then.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230043921.479-1-luob87709%40gmail.com
