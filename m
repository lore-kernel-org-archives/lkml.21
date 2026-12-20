Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779408;
	b=lzrCIAOZ6elr63RRZr8cb3G3yiErmSdgROoUO5whZM0Exb9gymLAPTOzqk7qerHWgxZg
	 tfoPir9HLT9NmkbJ9km10684eFvtJBpMa+5vUqSWorL5aVA4llAtWA2IFt3JpK6dQHuHB
	 ohw76xqZ1M5IVnEX26V++0dLSYv8JYGE6tfxLiobX/mz7QIjgWtD6fnrOEOdDwdLBGY5V
	 p4AnZgHVKzY29xSgUFYZS+wDGdTZSZbXZGOe0Ki3wRClalU16GY/BZjmsoWBvfGyaDjSP
	 G0BnBM9BZG4+l/cH5jusyCllsqxLnuZONY7P6TuKy+0gtPD5Q9J0VwR56d76yylHqxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779408;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3yi5QvtRUnLgUAwWFaddHcZJ82Eo1rEbFXeKT+NLEHI=;
	b=giIaqBkXQKpN7IbVtK0TA0RPSs+1kEWtoSeKUqtsLtb7dri1hhLjQ0rn25VNVQclskqK
	 zswsoQB0LIih+w/ALIhEnDjwvqqu+xSUpKXMUM76NiIEgMQLLMIuIsVDYtRiIWnyXlOAP
	 DaWhQoJNq7JR0KCsOlEq2S07tWm0OfvxhJwni9j0yOudXYg5wt+bTG6e0FnrPVlIQzM6n
	 68mbWAXEW2H+Kll19ZAPAc6HuL7Ge6j5SSloMD3eeF1LvmJjNQyBSsbK3sIu+bRJSx3wB
	 2SfLmJvOj6A3hbX4RkrmNqBFOwWfX6V1G2Ar54rC/6j5ES1j8eKlrw+c71l9gPJMZRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVUupzK4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9CB606A325;
	Sun, 20 Dec 2026 15:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVUupzK4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61D651F000D9;
	Sun, 20 Dec 2026 15:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779408;
	bh=3yi5QvtRUnLgUAwWFaddHcZJ82Eo1rEbFXeKT+NLEHI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EVUupzK4bWhGQGuckEpC098cqx5a5rgRunH5QAGFPGmaIlEx8niV08D1bXHp1CQ5i
	 j3N79iUfydj/5fr/krIEi6aZ6bjAL/ZWEnXGuyDxf+Vx+ViEx70BarmJP56xe897iy
	 G7QGOwKxYgwBGzeqEBk8RH+F7wpIe+t2Che1H8oozwbWhPeKWtnGYuvPdkkxvsCom/
	 7UvlE0m6cPH6QCazAXbrsyyTuio+lFuMwxsUQagriz6FjizU5twk178yRHBk5V0N9H
	 qzmSXqDUyDygGUVukMgSj4fwsvNYwCHv1SRJVQkLWW+zLHorLxbnzuw75H5JBmx6WD
	 +yTXB9h4Vbnfw==
Subject:
 Re: [PATCH net] tipc: validate header and payload length in tipc_disc_rcv()
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, ying.xue@windriver.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 15:10:06 +0000
Message-ID: <179777940689.3147.4486371729301984858@kernel.org>
In-Reply-To: <20261216145615.10485-1-yanhaishuang@cmss.chinamobile.com>
References: <20261216145615.10485-1-yanhaishuang@cmss.chinamobile.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds `if (msg_hdr_sz(hdr) < MAX_H_SIZE) {
  kfree_skb(skb); return; }` to tipc_disc_rcv() in net/tipc/discover.c…

--

tipc: validate header and payload length in tipc_disc_rcv()

This patch moves the header field reads in tipc_disc_rcv() so they happen
after skb_linearize(). It then drops discovery messages whose header is
shorter than MAX_H_SIZE, and messages that set TIPC_NODE_ID128 but carry
less than NODE_ID_LEN bytes of payload. The aim is to stop a 16-byte leak
of uninitialized skb data into peer_id.

> diff --git a/net/tipc/discover.c b/net/tipc/discover.c
> index b9d06595b0673..f4c1058f9573c 100644
> --- a/net/tipc/discover.c
> +++ b/net/tipc/discover.c

[ ... ]

> @@ -218,6 +213,24 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *skb,
>  		return;
>  	}
>  	hdr = buf_msg(skb);
> +	if (msg_hdr_sz(hdr) < MAX_H_SIZE) {
> +		kfree_skb(skb);
> +		return;
> +	}

[Severity: Medium]

Does this check drop discovery messages from peers that send a 40-byte
(INT_H_SIZE) header?

tipc_msg_validate() accepts any header size from MIN_H_SIZE to MAX_H_SIZE:

net/tipc/msg.c:tipc_msg_validate() {
    ...
	hsz = msg_hdr_sz(buf_msg(skb));
	if (unlikely(hsz < MIN_H_SIZE) || (hsz > MAX_H_SIZE))
		return false;
    ...
}

tipc_disc_init_msg() has built discovery messages with a MAX_H_SIZE header
only since commit 948fa2d115c5 ("tipc: increase size of tipc discovery
messages") in v4.1. Before that it used INT_H_SIZE. That commit says
INT_H_SIZE "was enough for Ethernet/IB/IPv4", and the Ethernet and
InfiniBand media addresses both fit inside a 40-byte header.

Before this patch, a frame with a 40-byte header still went through
msg2addr() and tipc_node_check_dest(), and the link was set up. The only
defect was that msg_peer_net_hash() and msg_sugg_node_addr() (words 13
and 14) were read past the end of the header.

With the new check, those frames are freed silently with no ratelimited
warning. Can this stop neighbour discovery and link setup with such peers?

TIPC still has code for older peers elsewhere. For example,
tipc_link_bc_init_rcv() has "Compatibility: accept older, less safe
initial synch data". This function also keeps the non-TIPC_NODE_ID128
fallback:

	else
		sprintf(peer_id, "%x", src);

Would a narrower fix work instead? It would read words 13 and 14 only
when msg_hdr_sz(hdr) >= MAX_H_SIZE and default them to 0 otherwise. It
would keep the TIPC_NODE_ID128 and msg_data_sz() check below, which is
the part that closes the 16-byte leak into peer_id.

> +
> +	caps = msg_node_capabilities(hdr);
> +	if ((caps & TIPC_NODE_ID128) && msg_data_sz(hdr) < NODE_ID_LEN) {
> +		kfree_skb(skb);
> +		return;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216145615.10485-1-yanhaishuang%40cmss.chinamobile.com
