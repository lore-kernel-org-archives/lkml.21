Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104001;
	b=gxiM8QwVS24NaixO+BnONTJOmH2Fy4nkp8aiTAWm4ueYAWXbMaeRKHoBmtB9hYgpn7JQ
	 JpKFWI7I1V/5Sb6hdU2FuUj+YXC/z5WW14N4Enem64X9IWeBq6ekvD5R+RFUiEQDsc20U
	 hugqZKsioLg9XtMwgXy9CBBWvlL60qC+kh6THxVfolpadVcigFS7eEx6tvIcCZ/3r4XpX
	 tWQW3iGjAfSYUNOfp9VwF55/jh3n5uSBjHo5F6ZmdF63MTQ2xp1/5j3P9VRcHBIeYC43d
	 lv70MYL33kzeSCUQtCuXMscQXD063A/7NR42ONa/NIj+IcesOUKbMh6ZCP3FngxrH/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104001;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mISd4ODUiWs4we678bJu2SCeYHr7nLOK56t4wWWZL/c=;
	b=SEp8M88DY3rexStrDlsG7NTNWTBObYlhE9kR+RSotOtoTQAwRkTnLGkzK1GLOVA7dc7s
	 jUn9tLSiEpsOHuEJVHR/bbKJQrTlcxN0ejZRZvik69zmDZuauSImbmoJ5HTw0bVbb+jyX
	 r/r1Jqvn/2YiiaY5JwHcmMTnfWCFkApdD4xYjmXYz7ZBdhF8F2n4GtE98RElqZ/5Nb+Dw
	 fojHfWBjSF4t0zsgx2s3nyYY6bSfufi9fQGe8M+/QFKl9On/DnubBUQ80f2lSjoPd38xQ
	 rkxFAkPkCrr2eS/cbsNHbIWP/GnO1E7LH3OCRp8k9InlpAWDGWQR4u5x27LdJjmg/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJJksVtf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57354606A33D;
	Thu, 24 Dec 2026 09:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJJksVtf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC1651F000D9;
	Thu, 24 Dec 2026 09:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104000;
	bh=mISd4ODUiWs4we678bJu2SCeYHr7nLOK56t4wWWZL/c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MJJksVtfsXpeBOGXNkKW4Hp1C4f0jlC093sGuJ/QcD2cOYrK4idROUeMpC8SvsXli
	 3Duv0pyji3rvbwbFEh2FfTWnZGuChDcdnWLXAe9DLGy5PnAus/Wat/JLmTKNI2krAw
	 0XYofOujOP6yrsJeepU+Hq/M9Nuu2tG+0AMK9lrPdiM7sO65QozprFoGsAIBe9gwRF
	 V1iLquXU+K6ZMB0SIANW4Niq3H/lOwu6PJo+0Q16+Vek3L1TXfNMjEWrmVJKDqOYGW
	 edyNj62Ddcoi/ivJ7o4+m5GXNcSnc/sVO9IF9Z36cvFYiuweubxZTKuUU220lIL+c5
	 iI52c2Hj/Ozyg==
Subject: Re: [PATCH net v3 07/11] net: ftgmac100: Reject TX ring sizes too
 small for TX_THRESHOLD
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 09:19:59 +0000
Message-ID: <179810399935.179043.14365476921101400231@kernel.org>
In-Reply-To: <20261220083800.1-8-william@wkennington.com>
References: <20261220083800.1-8-william@wkennington.com>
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

- [Low] This patch makes the real lower bound on the TX ring size depend
  on the kernel config, but the MIN_TX_QUEUE_ENTRIES constant still says…

--

net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD

This commit makes ftgmac100_set_ringparam() reject a tx_pending value
that is less than or equal to TX_THRESHOLD (MAX_SKB_FRAGS + 1). On
kernels built with CONFIG_MAX_SKB_FRAGS set to 31..45, a 32-entry TX ring
would stop the TX queue on the first transmit, and the queue could never
be woken again.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index dde3ebe055627..0801fade5ec29 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -1194,6 +1194,7 @@ ftgmac100_set_ringparam(struct net_device *netdev,
>  	    ering->tx_pending > MAX_TX_QUEUE_ENTRIES ||
>  	    ering->rx_pending < MIN_RX_QUEUE_ENTRIES ||
>  	    ering->tx_pending < MIN_TX_QUEUE_ENTRIES ||
> +	    ering->tx_pending <= TX_THRESHOLD ||

[Severity: Low]
This isn't a bug, but the minimum TX ring size is now defined in two
places, and MIN_TX_QUEUE_ENTRIES no longer gives the real limit on some
configs.

The fix itself looks correct to me. The constants at the top of
ftgmac100.c are unchanged:

#define MIN_TX_QUEUE_ENTRIES	32
...
#define TX_THRESHOLD		(MAX_SKB_FRAGS + 1)

tx_pending must also be a power of 2. So with CONFIG_MAX_SKB_FRAGS set
to 31..45, the smallest value this function accepts is 64, not 32.

On those configs the check against MIN_TX_QUEUE_ENTRIES just above the
new line never rejects anything. Someone reading MIN_TX_QUEUE_ENTRIES
would assume 32 is a valid TX ring size, and on those configs it is not.

Would it make sense to put the threshold into the constant instead? For
example, something like max(32, roundup_pow_of_two(TX_THRESHOLD + 1)),
or an equivalent compile-time expression. That way the minimum is set in
one place.

>  	    !is_power_of_2(ering->rx_pending) ||
>  	    !is_power_of_2(ering->tx_pending))
>  		return -EINVAL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220083800.1-1-william%40wkennington.com
