Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849529;
	b=aGn6boG93M9aka7+JzDnAExntyedR4JtDAKQckgNy87PH/aNPElGlRbrd2DCIzf5g0K9
	 NFaf6USulaPVE2d8KMIito8hVvMdqEeI+l6W/tLwRIZAsV/FtP7OjE+g1a8yYYnvqunYy
	 R0oSr5/ZopJFB7tP87YMnonLn0OSCDWFISg6e4WIStJLwDUDTG9sjCOP2j+9xllY5K2QH
	 k5pOYE9dudYjNYXQew66rEkqs1ymzRwYcmzlzcpLz7EJ2s74SYgy5GMJmyb1DWT0ume4l
	 KjDpIJK6CaqySnjAS6sKMv7iIpxeN2lNj1gXucgJT+Mtr2FHRp5FYw3xrRjKqBWbWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849529;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=McESDNMYijpuKdys62X15TIBA3Vd0PAqvZVCVLXctx0=;
	b=qtTNM+UO7oEzsB6t4b44XrldpOQuuymtMWvpFEh7SlvqSKAYIBgcJNHd3FU7g3uZTt7D
	 JERBpnbZ0jW3X+j2oXeaKIphFN+UGyQThiX4R1CJPmrYi103t6MFgY5SWhhPWP4esF4WE
	 75Rb5jEPDtLrxz3cnRRHArRU5hpDlKe+jGtAULN9iQITFEcWyAimLD0BhO83o0KJoxIRQ
	 zRF6PSXqDFWQbzcxzbreFdYJh71tlQXI4f1G23jr+lFNI2RheLnP8nle6t0GC99QaDnII
	 zAMsSyr/Yt8WlWUAcHSW7a+e39fzW/vmtfQwgk1ZbqrNNA5vtVGNlnxzLaf7XvNf8eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWrTnhgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39600606A31A;
	Mon, 21 Dec 2026 10:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWrTnhgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BFB61F000D9;
	Mon, 21 Dec 2026 10:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849529;
	bh=McESDNMYijpuKdys62X15TIBA3Vd0PAqvZVCVLXctx0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dWrTnhggoZq4tlzKOV9ybJ5cyRaMtKJO99lwiqex/TTkBdWI0bootwF/WcO8EZ1Yt
	 It/zJJmPcc5Bads37kIfI374xKMourOYfRVPaLnmJvGdO5d6T1lQWau9kSDRVQrwzS
	 diWVZ1dW000KFUv6vK3Fj8xcd8nP72mV3rI1HajCiibuYl/4b6AX7j64CGZ3aDah0l
	 zG+dmyadHecDqUg344myJ+krdr4an49yO7+uSvF5w6cpYezCXZmjLZDFTfcLU/I/um
	 I+6lcTu0MCOzqiskdD2eNNgUv5LlhrY6Ym1rBp+t5gJgGVmUzHqN4gDeV6hsqDKi8R
	 vaePUjZAqnZ/A==
Subject: Re: [PATCH net] net: fix KASAN out-of-bounds read of
 alloc_skb_for_msg() headers
From: netdev-bot+sashiko@kernel.org
To: piyus@presceralabs.ai
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org,
 horms@kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai,
 sd@queasysnail.net
Date: Mon, 21 Dec 2026 10:38:48 +0000
Message-ID: <179784952802.3147.13595120127758329537@kernel.org>
In-Reply-To: <20261217093204.1095823-1-piyus@presceralabs.ai>
References: <20261217093204.1095823-1-piyus@presceralabs.ai>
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

- [High] net: alloc_skb_for_msg() omits mac_len, breaking XFRM decap and
  IP-TFS
- [Low] In net/core/skbuff.c, alloc_skb_for_msg() now allocates a real
  head buffer for the wrapper skb (`alloc_skb(headroom, GFP_ATOMIC)`,…

--

net: fix KASAN out-of-bounds read of alloc_skb_for_msg() headers

When strparser wraps a frag_list skb with alloc_skb_for_msg(), the header
offsets copied by __copy_skb_header() point into a head that does not
contain those headers. This lets espintcp hand stream data to xfrm as an
IPv4 header, which can end in an out-of-bounds memmove(). The patch
allocates the wrapper with the first skb's headroom and copies that
headroom in, so the copied offsets point to the real headers.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..9891b22769d06 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -1642,12 +1642,20 @@ static struct sk_buff *__skb_clone(struct sk_buff *n, struct sk_buff *skb)
>   */
>  struct sk_buff *alloc_skb_for_msg(struct sk_buff *first)
>  {
> +	unsigned int headroom = skb_headroom(first);
>  	struct sk_buff *n;
>
> -	n = alloc_skb(0, GFP_ATOMIC);
> +	n = alloc_skb(headroom, GFP_ATOMIC);
>  	if (!n)
>  		return NULL;
>
> +	/* __copy_skb_header() copies the header offsets of @first, which
> +	 * point into its headroom.  Copy the headroom as well, so that the
> +	 * offsets still lead to its headers.
> +	 */
> +	skb_reserve(n, headroom);
> +	memcpy(n->head, first->head, headroom);
> +
>  	n->len = first->len;
>  	n->data_len = first->len;
>  	n->truesize = first->truesize;

[Severity: High]
Does the wrapper also need first->mac_len?

__copy_skb_header() copies mac_header along with the other offsets in
the headers group, but mac_len lives outside that group and is not
copied. __skb_clone() handles this with C(mac_len) right after its own
__copy_skb_header() call, but alloc_skb_for_msg() leaves n->mac_len at
0. With this patch the wrapper therefore has skb_mac_header_was_set(n)
true, a real copy of the Ethernet header in its headroom, and
mac_len == 0.

Before this patch that did not matter much for espintcp, because the
wrapped message carried a bogus IPv4 header and was dropped at SA
lookup. Now it is decrypted and reaches the inner mode decap code,
which trusts mac_len.

In IP-TFS mode, __input_process_payload() in net/xfrm/xfrm_iptfs.c
saves old_mac from the outer skb. For each inner packet it builds with
iptfs_pskb_extract_seq(), it then does:

    skb_set_mac_header(skb, -first_skb->mac_len);
    memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
    eth_hdr(skb)->h_proto = skb->protocol;

With mac_len == 0 the mac header lands on skb->data and nothing is
copied. The h_proto store then writes ETH_P_IP or ETH_P_IPV6 into
bytes 12 and 13 of the decrypted inner IP header. Those are the first
two bytes of the IPv4 saddr, or bytes 4 and 5 of the IPv6 saddr, so
authenticated traffic is silently rewritten after decryption.

In tunnel and BEET mode, xfrm4_remove_tunnel_encap(),
xfrm6_remove_tunnel_encap() and the beet helpers call
skb_mac_header_rebuild(). With mac_len == 0 that moves mac_header onto
the network header and copies 0 bytes, and the h_proto update is
skipped. The decapsulated packet loses its L2 header, unlike the same
message arriving through strparser's usual skb_clone() path. AF_PACKET
taps and anything else on the rx path that looks at the mac header
will see this.

Any ESP-in-TCP peer whose message starts in an skb with a frag_list
can hit this. That is the same IP-fragmented or frag_list GRO traffic
this patch is meant to fix.

Would it be enough to add something like:

    n->mac_len = first->mac_len;

next to the __copy_skb_header() call here, so the wrapper matches what
__skb_clone() produces? Separately, is it worth having
__input_process_payload() skip the eth_hdr(skb)->h_proto store when
first_skb->mac_len is 0, or is the alloc_skb_for_msg() change
sufficient on its own?

[Severity: Low]
Does this assignment lose the truesize of the new headroom-sized head
buffer?

alloc_skb(headroom, GFP_ATOMIC) sets n->truesize to cover the wrapper's
sk_buff, its skb_shared_info and the new head. This line then overwrites
it with first->truesize, so only the child skb's memory is counted.

The headroom depends on the rx path. On NIC rx it is link, IP and TCP
headers plus NET_SKB_PAD or XDP_PACKET_HEADROOM. On loopback it is close
to MAX_TCP_HEADER. So the head can be anything from a few hundred bytes
up to about a kmalloc-1024 object.

The only caller, __strp_recv() in net/strparser/strparser.c, installs the
wrapper as strp->skb_head and only adds to it later:

    skb = alloc_skb_for_msg(head);
    ...
    head->truesize += skb->truesize;

Consumers then charge the socket using that value. For example,
kcm_queue_rcv_skb() in net/kcm/kcmsock.c does:

    if (!sk_rmem_schedule(sk, skb, skb->truesize))
    ...
    atomic_add(skb->truesize, &sk->sk_rmem_alloc);
    sk_mem_charge(sk, skb->truesize);

and sockmap charges it through skb_set_owner_r().

As a result, the wrapper's head memory is never counted against sk_rcvbuf
or the memcg and protocol memory limits. This path is reached when a
message starts in an skb with a frag_list, for example IP-fragmented TCP
or frag_list GRO.

The alloc_skb(0) overhead was already left out before this patch, but the
patch adds the headroom-sized allocation to the uncounted memory.

Would it be better to keep the truesize that alloc_skb() computed and add
the child's to it, something like:

    n->truesize += first->truesize;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217093204.1095823-1-piyus%40presceralabs.ai
