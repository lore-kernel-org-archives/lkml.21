Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974719;
	b=zuRpwQnZp6UWC0XIAfhX0GU5BaOeQc9ve+ng1SyhOWDX7ewz3BmS9GjfJkW8mfwC/AR4
	 XfF/UPbrhodN+B32WFp1r08cxBsHHZneV4NrYonVhlaurAPUKJEEVYWAGRTIfvGjDv2Ch
	 TqX9W/HmntxW6ltBL+jmrpSxFh2FDOtn7Jzdena0N4RC1OupEEJB7ymKjG5UwVU2tcNHu
	 ENNgvwwYSzM7SVNhKbpZyNVSjNiWokhlRddCXA6X7IC47pHITsEEZX8aA1Mqr2czTLZXJ
	 lmNvkKedy1WMPQ+VmAwWIvyZI/yvNnkIvC4WEbrdOutpVvpJ3qnx42IQJX1GUPIAQTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=H6uN1lBfYuvnUlmCFk9eDh0778fX6PdqHQkzuuaP2yk=;
	b=iCq8Na4xxq3nUJqaG6LTmzSEm4Wvpz8W6jaUeda3Paplxd7iPvf57T4qjBbvdWrQXIf2
	 pdAJ4HCTswOAIUKanJFPvjNjGo60GJpDGbQnf84Q9QiaiM/EHwdBWPP3LRoGQSziLTiR/
	 LzXCl+06OcLD27OUe5UOfLapGb7NJ3iH4Igb6bF5SzMiQ87cz+BnUdsm/I/mhpGC/HDn2
	 FJhBvqPSH79YWiJLQ/zyzF0MpzOosSmfTgrEW2uubCAuqKknmbgki/3Z1iKQWngxvYM0B
	 mAJPqa8SwswhxE5jZC0hjM30qRQBlKW3/jMhZQnaO62jCsS5b6U411ndNQrU5cZAD3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=StQkv48X;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E81606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E81606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=StQkv48X
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9213659143bso118574126d6.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795974718; x=1796579518; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6uN1lBfYuvnUlmCFk9eDh0778fX6PdqHQkzuuaP2yk=;
        b=StQkv48XsygWLjZ2x5T5fs5g1bpbrr6glfgQTg/6IyyuTHfDAH9ph8WPoJoyYPlim+
         cYV0R0jTYjLN28TGHYrdAFl1L5Q3kLO17IazdtfgIhuwfPlsT/6RgvFFDZG0iTwbvesj
         1I0dCOJNeayg8EVxFGhYc/a0VHYuWYOMsylLI66mXGGvkXl3SEd6h7HrMEuS2f7qpf8w
         i0Du5nMvR0lIFjxO8XYwiMEpptgDuEAbmNl61AWayQU0wc6/7q2X7PdNnD/0/oywj+So
         1tvgT8ORfYstauKXgObgDlad5kenOkyaslG7+F6Is6Lr8pLC4rxZOCTNH2HGpH5LzuHY
         2Pzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974718; x=1796579518;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6uN1lBfYuvnUlmCFk9eDh0778fX6PdqHQkzuuaP2yk=;
        b=a3E/pRWqU4QsU9azywLXcw4IJvy3u9VEXKT3RzpllQ53ZWhiu1rb1qiwTN9l6cca2v
         iw7VkBJ5vdG1YYicOpM4IGxReHwPhNgFn2MyaeAWu8kQAr8A7G/dcVjPObGtlQvh8qYZ
         ddEwY7OIXeGKj4K3p4W+bBgTGjaWHDInqxws1H3RAHTsgvN1SW2WfgsryUMlGLJJzy9N
         DJ8KD9+f7WCzGHvLjHDiC3uFO4CtT7bjOM12rV50vUOZJ0GHSbuKnbU/1rESLUu4Tx3K
         vPZ0YhlMnOQmNlgCTaiBussgx4C6s3ObmuRa9LoLQ/B0aL8RioQraBsE/ed4NKfcYp7S
         qBtg==
X-Forwarded-Encrypted: i=1; AL+hErE1D/3GVWAhbImLqEJPEymtMhq1cfdM5vpkYGcvtKXjHjlveszdInWunmH4O6TWiz5AnWcoCFiioOZFD58=@vger.kernel.org
X-Gm-Message-State: APuU4Z+meBIQ+3R+rLdk+5J8B4uCHesVrCakx8qiuERhN3JVpUT8mEe5
	Adr0oI+OxFsqy/FZPSbcp9K35KKUBts/L7IS3AJmmuAb64TvT7tJo3POdZ0xFXPiFRuV/cnY/Ic
	sq6MQ4lgCzA==
X-Received: from qvrp8.prod.google.com ([2002:a0c:fd88:0:b0:921:34f1:e659])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:4eaf:0:b0:921:1e23:3e9c
 with SMTP id 6a1803df08f44-92134a3730emr572119596d6.18.1795974717567; Sun, 29
 Nov 2026 09:51:57 -0800 (PST)
Date: Sun, 29 Nov 2026 12:51:56 -0500
In-Reply-To: <179534083350.2499182.16621119046570934510@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179534083350.2499182.16169984227830330896@gmail.com> <179534083350.2499182.16621119046570934510@gmail.com>
Message-ID: <willemb.333ef8b58d479@google.com>
Subject: Re: [PATCH net 1/1] ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
From: willemb@google.com
To: Kyuwon Cho <kyuwoncho18@gmail.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	David Howells <dhowells@redhat.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Kyuwon Cho wrote:
> When __ip6_append_data() starts a new skb for a fragment that is not
> the last one, it adds the dst's trailer_len to datalen. On the paged
> path pagedlen was computed before that, so with an xfrm dst

> 	copy = datalen - transhdrlen - fraggap - pagedlen;

> is trailer_len instead of 0. getfrag() copies those bytes from the
> message iterator, but the MSG_SPLICE_PAGES branch right after it also
> runs when getfrag() succeeds and resets copy to 0, so length is not
> reduced by the bytes just copied. On the next pass the splice branch
> finds copy larger than what is left in the iterator, warns and returns
> -EIO, so sendfile() of a UDPv6 datagram that needs fragmentation over
> an xfrm tunnel fails:

>    WARNING: net/ipv6/ip6_output.c:1796 at __ip6_append_data+0x17ed/0x4b70
>    RIP: 0010:__ip6_append_data (net/ipv6/ip6_output.c:1796)
>    Call Trace:
>     <TASK>
>     ip6_make_skb (net/ipv6/ip6_output.c:2097)
>     udpv6_sendmsg (net/ipv6/udp.c:1717)
>     sock_sendmsg (net/socket.c:841)
>     splice_to_socket (fs/splice.c:811)
>     direct_splice_actor (fs/splice.c:863 fs/splice.c:1114)
>     splice_direct_to_actor (fs/splice.c:1023)
>     do_splice_direct (fs/splice.c:1157 fs/splice.c:1183)
>     do_sendfile (fs/read_write.c:1351)

> IPv4 is not affected: __ip_append_data() does not add trailer_len to
> datalen.

Dropping this broken else-if is definitely right, will apply.

But it leaves behind why copy is rt->dst.trailer_len on the paged path in  
the
first place.

Matching IPv4's __ip_append_data() (keep datalen = maxfraglen -  
fragheaderlen,
add rt->dst.trailer_len to alloc_extra only when datalen == length +  
fraggap,
and drop the later datalen += rt->dst.trailer_len) keeps non-paged  
allocations
the same while making copy == 0 on the paged path. Could make a useful  
net-next
follow-up.

For non-last fragments, __ip6_append_data() subtracts rt->dst.trailer_len  
from
datalen, computes pagedlen from that smaller value, adds rt->dst.trailer_len
to alloc_extra, and then adds rt->dst.trailer_len back to datalen. Because
pagedlen is computed in the middle of that subtract-and-add, copy ends up as
rt->dst.trailer_len instead of 0. That leaves two issues on the paged path:

1. Every non-last XFRM fragment under MSG_SPLICE_PAGES (and transport-mode
    MSG_ZEROCOPY) still copies trailer_len bytes into the linear skb head
    instead of splicing them, and shifts the spliced pages to an odd offset
    (ESP6 trailer_len is always odd).

2. If large non-fragmentable IPv6 extension headers leave less than
    transhdrlen + fraggap + trailer_len bytes of payload room per fragment
    (e.g. MTU 1280 with 1208 bytes of extension headers and 33-byte ESP
    trailer_len), pagedlen underflows (unsigned int) while copy wraps back to
    +trailer_len. skb_put() then exceeds maxfraglen, and sendfile() fails  
with
    -EFAULT when fewer than trailer_len bytes remain in the iterator, even
    though a normal send() of the same datagram succeeds.



> The branch was added by commit ce650a166335 ("udp6: Fix
> __ip6_append_data()'s handling of MSG_SPLICE_PAGES"), when copy could
> be negative on this path. Since commit 736b380e28d0 ("ipv6: account for
> fraggap on the paged allocation path") a negative copy returns -EINVAL
> before this point, so remove the branch.

> Fixes: ce650a166335 ("udp6: Fix __ip6_append_data()'s handling of  
> MSG_SPLICE_PAGES")
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
> ---
>   net/ipv6/ip6_output.c | 2 --
>   1 file changed, 2 deletions(-)

> diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
> index cb648c839431..5887e537f662 100644
> --- a/net/ipv6/ip6_output.c
> +++ b/net/ipv6/ip6_output.c
> @@ -1742,8 +1742,6 @@ static int __ip6_append_data(struct sock *sk,
>   				err = -EFAULT;
>   				kfree_skb(skb);
>   				goto error;
> -			} else if (flags & MSG_SPLICE_PAGES) {
> -				copy = 0;
>   			}

>   			offset += copy;
> --
> 2.43.0



