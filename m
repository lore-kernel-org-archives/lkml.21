Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154310;
	b=dEowhIArMpWsYcr78QE0JFDRk95GWqAqz12l+Ek72o8PY7ZGj4+gao/WE3tjseDdrkVa
	 0qWsioYeVGuPM04NtfZ/oBXanJ8/IsIRDO1XghmdqbkIG1aQqZvOSt8WUqwPeldpzKXhE
	 xtXFpsbnVHP2Q4OiHFlbJ6ZLAqQ1f4HyxG/exF37cZ7PgjLi5w8qimrC+jz7sa5dYkeUn
	 FXCMoB6pV6MZGZFIbxIR6Y50kdjkoN3Ry8ewIwd6+Hq39p5xHv1S+Akc8gOu127NYVeUX
	 9d7jz76la2yAKY8z4wCUhgkwRPEmf0l63OH5/8+Awri49MnrQLiN3o19PSwhuwipBaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154310;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IaATVdrzVzlpgvTOalzvNl/Gl8NPe0968BKPSUHIk3Y=;
	b=VpQyZm7pz2uwW/BwvBIpkXnJbYPojHdHp5y4if3FNH5GqyOoA1jMs/5zyAxsHRKR6lU6
	 uBuTRG2oPrFPw4GZLN7R4tYdU3uWJLNFc60kqcHFu4GO83ejsj0iIJdxg492eSb0xtIXX
	 iqgbQ49pbaOolmUo1+1vEs+C+SLYBdAoQjHMIRojkUZL+NUmZylqO8VQ904wE2O9KlWL7
	 bgeJHM2mpIjT7t1XFNlLk5+hgKrlfR9d1K3JOvYmoPAHsYzMKj7s2dRbEZM+4ETxUpYWC
	 FuIoT7W02Stiim+ty1jTu9H9ZA9Dop7M8l24SxX0v4Dl/VvTMPkSqM1P7EFhWyefjQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkEZi3eL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E70F606A31D;
	Sun, 13 Dec 2026 09:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkEZi3eL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6351F00936;
	Sun, 13 Dec 2026 09:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154310;
	bh=IaATVdrzVzlpgvTOalzvNl/Gl8NPe0968BKPSUHIk3Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HkEZi3eLrAH3UF7aFqYXEZSg5cCvW1H7nZfQeX1XHCbdJ2jIeHX+pIAFZgx3zpcae
	 MGaAIGd1pK5OzXiAcCYbUL0nfO2bATAU+X23stD7RZlUqfS/wW5TwqAN1fVZ3vTw2L
	 mw6zQzOJ+AcDVyTpP0fy8iQT2Jb445E312JHSX1UJwsLfdlBXDBBVfRgt6mjZ8EVDX
	 S0YbW+M0UvsZjn0zKZx7X050Q4ebB+8h2gw3SFoPOd2rqOz5E2gpl8cviRQS8iEcDN
	 1+7o7j8e4WM6pGQLTjLU4nVGEb0sVBQxblXKwjGTZrPgxUe1TVCGBXmu0zqpvBTj66
	 BLAW7xCIufWLA==
Subject:
 Re: [PATCH net] net: enc28j60: cancel work queues before freeing the netdev
From: netdev-bot+sashiko@kernel.org
To: haojiang@stu.pku.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, yuanfuxie@stu.pku.edu.cn,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 09:31:48 +0000
Message-ID: <179715430895.3136.205271966866140049@kernel.org>
In-Reply-To: <20261212093123.2754510-1-haojiang@stu.pku.edu.cn>
References: <20261212093123.2754510-1-haojiang@stu.pku.edu.cn>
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

- [Medium] The patch adds cancel_work_sync(&priv->tx_work) to
  enc28j60_remove() (drivers/net/ethernet/microchip/enc28j60.c:1605).

--

net: enc28j60: cancel work queues before freeing the netdev

The patch adds cancel_work_sync() calls to enc28j60_remove() for tx_work,
restart_work and setrx_work. They sit after free_irq() and before
free_netdev(), so a pending or running handler can no longer touch the
freed struct enc28j60_net.

> diff --git a/drivers/net/ethernet/microchip/enc28j60.c b/drivers/net/ethernet/microchip/enc28j60.c
> index d6c9491537e47..fdeb3f64c8ab4 100644
> --- a/drivers/net/ethernet/microchip/enc28j60.c
> +++ b/drivers/net/ethernet/microchip/enc28j60.c
> @@ -1602,6 +1602,9 @@ static void enc28j60_remove(struct spi_device *spi)
>  
>  	unregister_netdev(priv->netdev);
>  	free_irq(spi->irq, priv);
> +	cancel_work_sync(&priv->tx_work);

[Severity: Medium]
If tx_work is still pending here, does this leak priv->tx_skb?

enc28j60_send_packet() hands ownership of the skb to the deferred work and
returns NETDEV_TX_OK:

enc28j60_send_packet() {
    ...
	priv->tx_skb = skb;
	schedule_work(&priv->tx_work);
    ...
}

The only place that frees priv->tx_skb is enc28j60_tx_clear():

	if (priv->tx_skb) {
		...
		dev_kfree_skb(priv->tx_skb);
		priv->tx_skb = NULL;
	}

Only enc28j60_irq() reaches it, on TXIF/TXERIF.

During remove, unregister_netdev() runs enc28j60_net_close(). That calls
enc28j60_hw_disable(), which masks all interrupt sources:

	nolock_regb_write(priv, EIE, 0x00);

free_irq() then removes the handler, so no TX-complete path is left that
could free the skb.

The commit's own reproducer has tx_work still queued at remove time. In
that case cancel_work_sync() dequeues it and returns true. The return value
is ignored and priv->tx_skb is never checked. free_netdev() then frees
priv, which holds the only pointer to the skb.

That leaks the sk_buff. It also leaks any socket write memory charged to
it, since sock_wfree() never runs and the owning socket can stay pinned.

A related leak predates this patch. If tx_work has already run but the
completion interrupt is lost to EIE=0 or free_irq(), tx_skb is never freed
either.

Would it make sense to release the skb after the cancels and before
free_netdev()?

	if (priv->tx_skb) {
		dev_kfree_skb(priv->tx_skb);
		priv->tx_skb = NULL;
	}

Another option is to quiesce tx_work and free tx_skb in ndo_stop.

> +	cancel_work_sync(&priv->restart_work);
> +	cancel_work_sync(&priv->setrx_work);
>  	free_netdev(priv->netdev);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212093123.2754510-1-haojiang%40stu.pku.edu.cn
