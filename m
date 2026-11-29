Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968892;
	b=wkr5HDupaxWtUc6TfPaef6I2sDLUfDjdH/nlCgsfir6Va6oowrmTncqxYzMEPmL0Xz7I
	 MfCfzoB+Fq7xX8VjK2WdBdXgi3s6GRx2AWa2800jsdngq2yrPhfj1aKcO+KWN12LK3sSm
	 DN+q1gzYs+w1JTW6RbYGtqu9JJci7DPL87Hx9hRf6PK4AogvIQlnQC0vm4i6RwT4yL0ST
	 oStfxXJvH7zEpEQuIpsE/OA0CepHZdLa8jbsM5JfjRyco9cYYx5JJnZK4vNuO2RnzdQlD
	 F4nP7wTOMug4IOnFNKokVuESwAhNgCWe9FAXOIBOW36ROkbLQffn8cUecDTztqZ+p4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968892;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z7xDJ4pPcPlZFdXD6q5KSXF48I6d3nDZ7YHClU4uQ+0=;
	b=pgdI02Pl3LHNRYhzUq6CdPuvIeETCHjrdWw44aXIfxS8cBEyYC2Gs9hTfvLd8B5yRTiR
	 4BMEAwZfZtYYJklU01SZkTLaJ887y6B79aOou9Oi1b9MI5bmWlacdocMJWLYOq27DdAkw
	 m9tOTR+feAAeNvS5lOUtlrGA4oBCXzIr/ntivc/c6/ffTkHzsGO4vBUJvoNSrjjK6y5nL
	 ZIcHG6EBJJ9dLv2QE3nR7d/cCCWaGi2pp3WTOuxq7kv6ikOpNoSvy78Xw7LwLUskSthTF
	 7wL26dcAsVKjKIHCrn1ZBFGP8cIqiA7UOtI0YzXlYIl+q6ldq3ZFn2HLgXBhIKk/cng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=capBLkIL;
	arc=none smtp.remote-ip=95.215.58.39
Received: from mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BACA606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BACA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=capBLkIL
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NEmawtvFQM+01v580MU2DI2A4m3IKbqCXrms8B5EsN4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795968888; v=1; x=1796573688;
 b=capBLkILWFGqUS/FiCcwInoheTZ4cSXmoCs3KXWROhFZ5uxYaPU535d4h4SJznuA9T14M1/V
 khS/lgOZ6rbI6EGKLp85adYo+PoWy/CETi3Wlk2O/LhgTCPUTw91S8ZsGsTPUc6XciJQwTdmZtq
 k3ScokCyNN3x8Xvu4v6q/hKs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1f4ffb168135f312;
	Sun, 29 Nov 2026 16:14:48 +0000
X-Mizu-Trace-ID: 1f4ffb168135f312
X-Migadu-Flow: FLOW_OUT
Message-ID: <4c64f737-3809-46e3-b86f-99298ed8b778@linux.dev>
Date: Sun, 29 Nov 2026 16:14:43 +0000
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
Subject: Re: [PATCH net v3 1/3] net: ti: icssg-prueth: Fix TX timestamp
 cleanup crash
To: Meghana Malladi <m-malladi@ti.com>, diogo.ivo@siemens.com,
 philippe.schenker@impulsing.ch, haokexin@gmail.com, devnexen@gmail.com,
 horms@kernel.org, jacob.e.keller@intel.com, pabeni@redhat.com,
 kuba@kernel.org, edumazet@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, srk@ti.com,
 Vignesh Raghavendra <vigneshr@ti.com>, danishanwar@ti.com
References: <20261110122700.1849634-1-m-malladi@ti.com>
 <20261110122700.1849634-2-m-malladi@ti.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261110122700.1849634-2-m-malladi@ti.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/11/2026 12:26, Meghana Malladi wrote:
> prueth_cleanup_tx_ts() incorrectly frees ERR_PTR(-EBUSY) slots. The TX
> path reserves slots with ERR_PTR(-EBUSY) before storing the real skb
> pointer. Use IS_ERR_OR_NULL() to skip these reserved slots during
> cleanup, preventing NULL pointer dereference and freeing errors.
> 
> Fixes: e2dc7bfd677fc ("net: ti: icssg-prueth: Move common functions into a separate file")
> Signed-off-by: Meghana Malladi <m-malladi@ti.com>
> ---
> 
> Changes from v2(v3-v2):
> - Added this commit in the series which fixes the pre-existing issues
>    flagged by sashiko
> 
>   drivers/net/ethernet/ti/icssg/icssg_common.c | 9 ++++++---
>   1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
> index 4a7d1a6f470b..8cb2ad2ebece 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_common.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
> @@ -1426,10 +1426,13 @@ void prueth_cleanup_tx_ts(struct prueth_emac *emac)
>   	int i;
>   
>   	for (i = 0; i < PRUETH_MAX_TX_TS_REQUESTS; i++) {
> -		if (emac->tx_ts_skb[i]) {
> +		/* Slot may hold ERR_PTR(-EBUSY) if the TX path reserved it
> +		 * but has not yet stored the real skb pointer.  Skip the free
> +		 * but still clear the slot so it can be reused.
> +		 */
> +		if (!IS_ERR_OR_NULL(emac->tx_ts_skb[i]))
>   			dev_kfree_skb_any(emac->tx_ts_skb[i]);
> -			emac->tx_ts_skb[i] = NULL;
> -		}
> +		emac->tx_ts_skb[i] = NULL;
>   	}
>   }
>   EXPORT_SYMBOL_GPL(prueth_cleanup_tx_ts);

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
