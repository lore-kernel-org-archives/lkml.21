Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012095;
	b=y76xKCoHa/9Hw6tcFTNxwdKyJhL4YxzSY4uP0/CWG5D71XssOtBK1I/XsgHARww67n2J
	 T9TCOLqjFY6zyHAhm++rUIE5c4Sv40APEh1YPGZGSK9qPulRxaIfcgz3gnV6asEmVhpmQ
	 ZfUDuyb1WTLfy5XUc4j7EOEFIw2fYXPhTqYqqUTnLxmFErES3to5IflsgaheQFZsVWNb4
	 rJhN1NWUAXahDHHToJ7UUQYNtr5DTGemqocxQNRp6+tUviR1mw5+W4OV25ZSVDNsi4aX2
	 O8d3GFhJpevOHB776FCkmwHKuvKK99LZ7ClIcWs3MLHy0XEtvfOE4FAcvbeTqvCipVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012095;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sWXhMnuJRSKj3TLG1y1VxH6m9bLcT2E+I1Tb/0bMT9U=;
	b=Bui3NtCmnQIRDhxIaO/MQ0nXZ3xuUuSiMUO4VJTWykQBD1zzBUWItMNPE70FH/FdBUih
	 ssy480kgnGAUDgdcjn34+otCtcWRenXGkxcIHrWro4eFcyhbcMVJIahtsHdw8FjEcdm06
	 lVCJLo19NKXBim67a3pPELO5OrOJuWmjlGPdRdZnIsngKlN4wvCbqj/U6cJVy4EM8e5mc
	 /zkxUlbxntAAlXRxerz7O+utl8jDmjJtHCz6FlZHehoLrszJ7v9I/ccbAXt70bYDUgRQ5
	 J8ld56EaOR5AiBwf2VHip6hcQQnMKwaLJ0mst4aZus1ZvYXvdUY01P7gxPMpZeeUw5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXb0KltE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2156606A338;
	Wed, 23 Dec 2026 07:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXb0KltE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA42D1F000DD;
	Wed, 23 Dec 2026 07:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012094;
	bh=sWXhMnuJRSKj3TLG1y1VxH6m9bLcT2E+I1Tb/0bMT9U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eXb0KltE+eKKgYdjH3wINL9KjV/VWTKx47fVP8jHWUy/cKOZWNCvf8VnGpTOtAQTs
	 UmCrNdyLKY0t42w7mWxw6bYPTMXnpBbRtTjd/fOM4JpLbuE0/KJuMGCsqheLdO/HkC
	 ZV0JX9PD6cUf0faRdEkiKLTu8iN1Z9H08uX34yhjJ9A+MUPVuB3uyW+mzHZxwx/l/N
	 JrsCULwd/zeNWhgVV1TNh56wUgGdjdG+GuH7ORD58mXQImpBBAZJVw0OPgaAPrMOKP
	 lxXr5qU5Mn/JQZOHXLHaLSh4hrk0TWD5jItfWCW3F9hfS/h/LvDzbbznp0XvNskCLc
	 A0F7sUVbrpKFg==
Subject:
 Re: [PATCH net v2 08/13] net: ftgmac100: Remove obsolete ndo_poll_controller
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, joel@jms.id.au,
 andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:48:13 +0000
Message-ID: <179801209344.179043.9943219468797079723@kernel.org>
In-Reply-To: <20261219070147.2228631-9-william@wkennington.com>
References: <20261219070147.2228631-9-william@wkennington.com>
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

- [Medium] After this patch, netpoll services ftgmac100 only through the
  NAPI poll with budget 0, and that path still frees TX skbs in a way…

--

net: ftgmac100: Remove obsolete ndo_poll_controller

This removes ftgmac100_poll_controller(), so netpoll now services the
device only through netpoll_poll_dev()->poll_napi(). It also changes the
RX loop in ftgmac100_poll() to a while loop. It also skips the MAC restart
when budget is 0, so a budget 0 poll only cleans TX completions.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 0801fade5ec29..41b6a5e5e4dc6 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -1320,15 +1320,17 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
>  		ftgmac100_tx_complete(priv);
>  
>  	/* Handle RX packets */
> -	do {
> +	while (work_done < budget) {
>  		more = ftgmac100_rx_packet(priv, &work_done);
> -	} while (more && work_done < budget);
> +		if (!more)
> +			break;
> +	}
>  
>  
>  	/* The interrupt is telling us to kick the MAC back to life
>  	 * after an RX overflow
>  	 */
> -	if (unlikely(priv->need_mac_restart)) {
> +	if (budget && unlikely(priv->need_mac_restart)) {
>  		ftgmac100_start_hw(priv);
>  		priv->need_mac_restart = false;

[Severity: Medium]
With ndo_poll_controller removed, the budget 0 poll is now the only way
netpoll services this driver. The commit message says "netpoll's budget
== 0 calls only clean TX completions". Is that TX completion path safe to
run in netpoll context?

This is the call chain:

netpoll_send_skb()                /* local_irq_save() */
  __netpoll_send_skb()            /* lockdep_assert_irqs_disabled() */
    netpoll_poll_dev()
      poll_napi()
        poll_one_napi()
          napi->poll(napi, 0)
            ftgmac100_poll()
              ftgmac100_tx_complete()
                ftgmac100_tx_complete_packet()
                  ftgmac100_free_tx_packet()

At the end of that chain, ftgmac100_free_tx_packet() frees the skb with:

	/* Free SKB on last segment */
	if (ctl_stat & FTGMAC100_TXDES0_LTS)
		dev_kfree_skb(skb);

dev_kfree_skb() is consume_skb(). The comment above dev_kfree_skb_any() in
include/linux/netdevice.h says kfree_skb() and consume_skb() must not be
called while hardware interrupts are disabled.

The TX ring holds ordinary stack skbs, so consume_skb() here can run:

  - skb_dst_drop()
  - the socket destructor (tcp_wfree() or sock_wfree()), which can drop
    the last socket reference
  - nf_reset_ct(), which can free a conntrack and use spin_lock_bh()

It can also trip DEBUG_NET_WARN_ON_ONCE(in_hardirq()) when netconsole
prints from hardirq context.

netpoll handles this itself in netpoll_zap_completion_queue(). It frees
only skb_irq_freeable() skbs directly with __kfree_skb() and passes the
rest to dev_kfree_skb_any().

Could budget be passed down into ftgmac100_tx_complete() so the free uses
napi_consume_skb(skb, budget)? Its documentation says core may pass a
budget of 0 for netpoll / netconsole, and in that case it acts like
dev_consume_skb_any(). Switching to dev_kfree_skb_any() would also work.

The dev_kfree_skb() call is older than this patch, but this patch makes
the budget 0 TX completion path the driver's only netpoll mechanism. The
call is still unchanged at the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219070147.2228631-1-william%40wkennington.com
