Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049053;
	b=baQBF4Rt3OAGL5j8OPL94mq3R4uCrv7U1Y+eGKq4jKHR33gn6M/CJr/MZH4TjDmVU6VI
	 m/xqzhNu0JgKSP7SZG4X7ymL4ISO4VaK0Oy8XneqHHvZdKQa7/jF0l84uOFe0eVFD870k
	 js3iL52CDfBI+9G9S766WRDozP+kdYiiyWLEi92HiLX4fZ99iAVFVr+0kIVL2zP5q8jX6
	 qsljFaY0DORf8z7xVxNLAqylwU6fSj716uKqbTteb6JIctA7ci0U+NjlhojL1I6lFe2u0
	 5L7NQRtBtMcP1AJWAwk//y+QX2fF8mywXZSaetA2CN7ATUsLccyo4kFKCgWl1mJqdSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049053;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=j4KtcFFF9lipBhCOlSShMmRDg7t0dRGupsFQO9BNS6Q=;
	b=gyzGrifHUBFGEq7NCG5Q0z1ZGDDo5PbTdVl4w8phPeP3PyhV5q4k4BMlP+czeLKHk0F3
	 RcQEsnxNlIDyKq1vD9ZsyIdIwIjKN6BAgWEHEUH6RajG5zTZmo17jHoQkQpewIUcOfqdO
	 ewSP1IfDpUBIR7vETn2nFWq1+gzQs+Q8mXQirR33QEaj0lj1cIPi8sOtVyL1ubAle/mQ+
	 zu6M9pGaZ2NQG+hPJV3z8j6P9i4HcZf/XOk6k4XWalVkC7h/QDiHBgJij3+GD8S1voagF
	 e0oiIXFMrdH4ohBJG5z2zMLFC5F1foVFd0J8AaX5TtBhtDquEUGFMoHRq9Co3triQTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Eg9Gb6X9;
	arc=none smtp.remote-ip=95.215.58.217
Received: from mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E83606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E83606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Eg9Gb6X9
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MShWi3c5L/mmbsoFJlWmk9xfj3h1/tY+FJngTDk1C94=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049050; v=1; x=1796653850;
 b=Eg9Gb6X9VVCb0H+Rwx1e78DACGHFGvTTdCuTQoT8sfhNg5BNieGxEQf9/UbQvq9KQp0kXNut
 l/T6rb4viYx8xq/NDled6MXcbaW/+5GWrxEm0pP2yjP3OJMSYYX97CE7ZFVWWklLR8+dVAZSJqH
 BOtiYLvGigoDFnQdomUDRUf4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 34d36efa2aae0cc1;
	Mon, 30 Nov 2026 14:30:43 +0000
X-Mizu-Trace-ID: 34d36efa2aae0cc1
X-Migadu-Flow: FLOW_OUT
Message-ID: <fdf0167e-4068-49c4-afbf-2130267ec61d@linux.dev>
Date: Mon, 30 Nov 2026 11:18:42 +0100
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
Subject: Re: [PATCH] soundwire: fail slave probe if IRQ cleanup cannot be
 registered
To: Jiawen Liu <1298662399@qq.com>, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>, Jizhou Tong <fqwqf@fqwqf.xyz>,
 Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <tencent_768BC420EF74999D8200877ECD2A1BEB0B09@qq.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <tencent_768BC420EF74999D8200877ECD2A1BEB0B09@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 13:48, Jiawen Liu wrote:
> sdw_irq_create_mapping() publishes the new virtual IRQ in slave->irq
> before registering its devres cleanup action. If action registration
> fails, the reset helper disposes the mapping but the cached IRQ remains
> nonzero, so the peripheral driver probe receives an invalid IRQ number.
> 
> Keep the mapping local until cleanup registration succeeds, clear the
> cached IRQ when the mapping is disposed, and return registration failures
> to the bus probe path before invoking the peripheral driver.
> 
> Fixes: a5fef9baa87f ("soundwire: bus: Move irq mapping cleanup into devres")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

The changes look ok to me, so here's a

Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>

The only problem is that there was already a similar submission in "[RFC
PATCH] soundwire: protect the slave IRQ mapping during alert dispatch",
with additional locking suggested but no answer provided to my feedback.
Adding the initial contributor and Charles in the To: list, not sure all
the interrupt handling problems are solved.

> ---
>  drivers/soundwire/bus_type.c |  4 +++-
>  drivers/soundwire/irq.c      | 22 ++++++++++++++++++----
>  drivers/soundwire/irq.h      |  5 +++--
>  3 files changed, 24 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/soundwire/bus_type.c b/drivers/soundwire/bus_type.c
> index fea15107cd9b9..f832065745981 100644
> --- a/drivers/soundwire/bus_type.c
> +++ b/drivers/soundwire/bus_type.c
> @@ -116,7 +116,9 @@ static int sdw_bus_probe(struct device *dev)
>  		return ret;
>  
>  	/* Create IRQ mapping now so the driver can get it in probe() */
> -	sdw_irq_create_mapping(slave);
> +	ret = sdw_irq_create_mapping(slave);
> +	if (ret)
> +		return ret;
>  
>  	ret = drv->probe(slave, id);
>  	if (ret)
> diff --git a/drivers/soundwire/irq.c b/drivers/soundwire/irq.c
> index f18be37efef8e..9618c10ddacca 100644
> --- a/drivers/soundwire/irq.c
> +++ b/drivers/soundwire/irq.c
> @@ -51,13 +51,27 @@ static void sdw_irq_dispose_mapping(void *data)
>  	struct sdw_slave *slave = data;
>  
>  	irq_dispose_mapping(slave->irq);
> +	slave->irq = 0;
>  }
>  
> -void sdw_irq_create_mapping(struct sdw_slave *slave)
> +int sdw_irq_create_mapping(struct sdw_slave *slave)
>  {
> -	slave->irq = irq_create_mapping(slave->bus->domain, slave->index);
> -	if (!slave->irq)
> +	unsigned int irq;
> +	int ret;
> +
> +	irq = irq_create_mapping(slave->bus->domain, slave->index);
> +	if (!irq) {
>  		dev_warn(&slave->dev, "Failed to map IRQ\n");
> +		return 0;
> +	}
> +
> +	ret = devm_add_action(&slave->dev, sdw_irq_dispose_mapping, slave);
> +	if (ret) {
> +		irq_dispose_mapping(irq);
> +		return ret;
> +	}
> +
> +	slave->irq = irq;
>  
> -	devm_add_action_or_reset(&slave->dev, sdw_irq_dispose_mapping, slave);
> +	return 0;
>  }
> diff --git a/drivers/soundwire/irq.h b/drivers/soundwire/irq.h
> index 86e2318409dab..224c5aad22817 100644
> --- a/drivers/soundwire/irq.h
> +++ b/drivers/soundwire/irq.h
> @@ -15,7 +15,7 @@
>  int sdw_irq_create(struct sdw_bus *bus,
>  		   struct fwnode_handle *fwnode);
>  void sdw_irq_delete(struct sdw_bus *bus);
> -void sdw_irq_create_mapping(struct sdw_slave *slave);
> +int sdw_irq_create_mapping(struct sdw_slave *slave);
>  
>  #else /* CONFIG_IRQ_DOMAIN */
>  
> @@ -29,8 +29,9 @@ static inline void sdw_irq_delete(struct sdw_bus *bus)
>  {
>  }
>  
> -static inline void sdw_irq_create_mapping(struct sdw_slave *slave)
> +static inline int sdw_irq_create_mapping(struct sdw_slave *slave)
>  {
> +	return 0;
>  }
>  
>  #endif /* CONFIG_IRQ_DOMAIN */

