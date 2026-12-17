Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519498;
	b=TwT3DjCrDIsmDlZ2NufXGX5OJsWBjORT+fmvfLWVsFEaP3/543vBep3fLRV4LlISGZ1n
	 qpPhuAavN8Cki4z3pqpfubjdq5YpcrQLtPnzv0wXzx+425zuYkiE9eQnbydSgVZkdPAIG
	 ej5yOLFOXWoFe/LTIhYRdJfe+TkegRfvX8sUGjf/lAdi1WYzEs6TMy7CP4xhmK73scwex
	 4CRQGfSRm1nRhVWSoyT0U8eX/dV+3cOov4uEeQygFVa3A5WlZ1nSVGt/eefwVgCMgGP9W
	 YMFWo2EVa39fFdOfityajDZCnBr+fkjw11l1FrfmZKtPlzekqrKEpJE40hcuqFIghbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519498;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=/ArDcPsHOMfn/+LMX1KGyeKWmoynXipGDTfqLaVeNew=;
	b=TSU5DadoP8Hh55qmkMApAX39pCloR9Rs8+jiRCRrUByKcwXfk6R/1npja6BfWBiWd7c7
	 1XFg91AAkLKTZLyB9DkEpE6r5qYznKswYKY0iuNsCQJ1MjgSZ0iZFO3XDGJqCHiecTecQ
	 D0Sku+O1IJAPOY4eNqixDnM8lwaoXtSAJhy7vIw3brvlz2+wbmTFBCQb0fyebBMgQU34Y
	 O2sk9TrJAaac8Gk9sgWPQqTLHit/OJ4Ie/9tq7eKc++/hsUro5HE7hN5bHAxmdoeS+kUa
	 3tB6s8WH67BUObSfpUnTFe+AgdKmbNO5E2Pf1xtpfHji2DQM858rgB3n2qg5a0UBo0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Wds8g+sK;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BA3606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Wds8g+sK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 84B1DC072A4;
	Thu, 17 Dec 2026 14:58:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C8C99604ED;
	Thu, 17 Dec 2026 14:58:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 520D8103C110D;
	Thu, 17 Dec 2026 15:58:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797519495; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=/ArDcPsHOMfn/+LMX1KGyeKWmoynXipGDTfqLaVeNew=;
	b=Wds8g+sK7In8xDoAJRPs/znv/TmeruF1N5UHcK19syuzutP7oWM2PCeRLNkwSNA7LMVaLJ
	1W0AVFf6qPF2J5jmWjaBZHIvDSaDRkvQYn3nwOXMKx66p4LGlMr60MTrVqSYEe/s9Y4Fkg
	YdO7y13N2tiMEaHd6rbL7v1uPWRFkwS8EUGviJHmTuKpo8CMnD5CdTts7S9IhxOQIaEszx
	qOesjwuE7pMEqgzFn9EKsi2LEuQM/JHY8bFH19TTmg1iQYQrCve0RfpVUyBBENrow+2cps
	DaHaN9uXtt62jH37FQwADtjyv0J7Jrwjd5VC1TwW4Zw8QICdMh1+kWm+5ludZw==
Message-ID: <2d91c185-1b1d-4216-8e13-78fbbbc479be@bootlin.com>
Date: Thu, 17 Dec 2026 15:58:08 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net: dwc-xlgmac: clear skb after freeing on RX
 error path
To: Ziheng Wei <zihengw03@163.com>, Jose Abreu <Jose.Abreu@synopsys.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214132953.228176-1-zihengw03@163.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261214132953.228176-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/14/26 14:29, Ziheng Wei wrote:
> In xlgmac_rx_poll(), when error or pkt_info->errors is set, the driver
> frees skb with dev_kfree_skb(skb) and jumps to next_packet without
> clearing skb.
> 
> If the same descriptor also has CONTEXT_NEXT set (CDA=1) and the NAPI
> budget is exhausted on that iteration, the post-loop check
> "if (received && (incomplete || context_next))" saves the freed skb
> pointer into desc_data->state.skb of the next ring slot.  On the next
> xlgmac_rx_poll() call, that dangling skb pointer is restored and freed a
> second time.
> 
> Clear skb to NULL after dev_kfree_skb(skb) on the error path so any
> saved state across poll boundaries holds NULL while still preserving
> state.error and state.len for draining multi-descriptor frames.
> 
> Found by LLM-assisted static analysis. v1 was reproduced with KASAN in
> QEMU; v2 drops the extra state-save guard (v2 compile-tested with clang on
> x86_64; runtime verification pending).
> 
> Fixes: 65e0ace2c5cd ("net: dwc-xlgmac: Initial driver for DesignWare Enterprise Ethernet")
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Is this driver even used ? It has no in-tree user, zero activity besides
the LLM fixes and broad API conversion, and overlaps with stmmac (although
the XLGMAC path in stmmac doesn't seem to be used too)

from the few LLM generated commits that test it with Qemu [1], it seems that
just bringing the interface down then up again is enough to crash it, so
I guess no-one uses it ?

[1]: https://lore.kernel.org/r/20260523104740.295650-1-pchelkin@ispras.ru

Maybe folks from Synopsys can shed some light on this ?

Maxime

> ---
> v1 -> v2:
> - Drop the extra "skb &&" check in the post-loop state-save condition so
>   multi-descriptor frames with skb == NULL and error == 1 still save
>   their drain state across poll boundaries (caught by Sashiko AI review).
> 
> v1: https://lore.kernel.org/r/20261212040156.44321-1-zihengw03@163.com
>  drivers/net/ethernet/synopsys/dwc-xlgmac-net.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c b/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
> index 37101dc50d04..1ac66ae89e8b 100644
> --- a/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
> +++ b/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
> @@ -1180,6 +1180,7 @@ read_again:
>  				netif_err(pdata, rx_err, netdev,
>  					  "error in received packet\n");
>  			dev_kfree_skb(skb);
> +			skb = NULL;
>  			goto next_packet;
>  		}
>  
> 
> base-commit: 45bacdddb52a72fa32f4e46eb00b5f4219c46d97

