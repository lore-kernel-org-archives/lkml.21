Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.248.49.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302398;
	b=gMlJK8DX82cyD2R5mlx3nN3TRmaHRB1qh4a3EokcHKI9Zv9X4Gj30vmV0FXVwxapQl/0
	 2xZzIrzzo+SKNqOIXfu2OsDxw/zPMiQaTRp1XHf+K7KgDEE0ExOvT7iA1WVE3v109Q5R0
	 HTjMTAG2JGTxRJQe0fF4GKCHAQHJUg1YUonVtdsl4+5iwmrQvqHiLY1KRvdWXuQRUyO8T
	 8wFUfQAlqpSratqMMbIavEj62dIh2EmYnMFGw6uobwAcJN36zSA+JjqkW1cMQPY/7ReXj
	 Zc89GbwBtyh79WDd3iw94ddS8mAF4i/44tFGfZNhYTb2s6FFQX8uLYO3x7fJSEyZIGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302398;
	h=DMARC-Filter:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PfRADejE/L1mmzJa/QBar5Rh3f8+vwl9HyyLVPZWvTI=;
	b=MuLZL52uC5VoCJyJjZ4VCufgIjSBDpjKvsGDpJNAI9BceHhcv3mn6eW3tXBEDeGibM5f
	 NnFaAUaYwMMHeQdvvwzkHRMgc8bJQzOsFdQd6yD0JQ8GaM/63Tq6Ow03mmuS3RzBlnl3u
	 YM3JUA1jSh/tstdffYazok/mvjMt1+msupLmi8v1jvzAlAf6C6CnqrQO6LSj29IYPKW1D
	 fuuQMeRj5hPgRyLwqq+3zOi3juDG8uleVFqlMn18ddRJWhmmegplXOP/9BHQNBt8LetVj
	 32JoSgG62XVqizF0A7BssEGuR26FqEyxpvaKBvWOBVfQ6Jp7j9az/KBRDtQ6lJRxvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=socionext.com;
	spf=pass smtp.mailfrom=socionext.com;
	arc=none smtp.remote-ip=202.248.49.38
Received: from mx.socionext.com (mx.socionext.com [202.248.49.38])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3B0B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B0B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=socionext.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=socionext.com
X-CSE-ConnectionGUID: Y3LzNG+VRlS28P7vUkfQog==
X-CSE-MsgGUID: 21nCrz+WRfygMBFBM8xYdg==
Received: from unknown (HELO kinkan3-ex.css.socionext.com) ([172.31.9.52])
  by mx.socionext.com with ESMTP; 15 Dec 2026 11:39:50 +0900
Received: from mail.mfilter.local (mail-arc02.css.socionext.com [10.213.46.40])
	by kinkan3-ex.css.socionext.com (Postfix) with ESMTP id 221E42069E4E;
	Tue, 15 Dec 2026 11:39:50 +0900 (JST)
Received: from iyokan3.css.socionext.com ([172.31.9.53]) by m-FILTER with ESMTP; Tue, 15 Dec 2026 11:39:50 +0900
Received: from [10.212.247.167] (unknown [10.212.247.167])
	by iyokan3.css.socionext.com (Postfix) with ESMTP id 575ED10A09A;
	Tue, 15 Dec 2026 11:39:49 +0900 (JST)
Message-ID: <a709d882-e6bf-4d05-be68-f9bef3f3365f@socionext.com>
Date: Tue, 15 Dec 2026 11:39:52 +0900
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
Subject: Re: [PATCH] irqchip/uniphier-aidet: Use raw spinlock for register
 update
To: ShanShanZhang <shanshanzhang711@gmail.com>,
 Thomas Gleixner <tglx@kernel.org>, Marc Zyngier <maz@kernel.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Cc: Radu Rendec <radu@rendec.net>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Rob Herring <robh@kernel.org>, linux-rt-devel@lists.linux.dev,
 baijiaju1990@gmail.com
References: <20261213090520.163639-1-shanshanzhang711@gmail.com>
Content-Language: en-US
From: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
In-Reply-To: <20261213090520.163639-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

Thanks for the patch.

On 2026/12/13 18:05, ShanShanZhang wrote:
> The AIDET interrupt chip implements .irq_set_type(). The callback is
> reached from irq_set_irq_type() via __irq_set_trigger(), or from
> __setup_irq() while configuring IRQF_TRIGGER_* flags. In both cases the
> IRQ core holds the raw desc->lock while calling the chip callback.
> 
> uniphier_aidet_irq_set_type() -> uniphier_aidet_detconf_update() ->
> uniphier_aidet_reg_update() then acquires priv->lock with
> spin_lock_irqsave(). On PREEMPT_RT, spinlock_t is a sleeping lock, so
> this is an invalid wait context.
> 
> Protect the DETCONF register update with a raw spinlock. The critical
> section only performs relaxed MMIO accesses, so it is safe to keep it
> in atomic context.

The change looks reasonable to me.
The lock only protects MMIO register updates, so using a raw spinlock should be safe.

Acked-by: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>

> 
> Fixes: 5ed34d3a4387 ("irqchip: Add UniPhier AIDET irqchip driver")
> 
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Weird blank line will be fixed.

> ---
>   drivers/irqchip/irq-uniphier-aidet.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-uniphier-aidet.c
> b/drivers/irqchip/irq-uniphier-aidet.c
> index dca3c6003539..a96221a0f23b 100644
> --- a/drivers/irqchip/irq-uniphier-aidet.c
> +++ b/drivers/irqchip/irq-uniphier-aidet.c
> @@ -23,7 +23,7 @@
>   struct uniphier_aidet_priv {
>   	struct irq_domain *domain;
>   	void __iomem *reg_base;
> -	spinlock_t lock;
> +	raw_spinlock_t lock;
>   	u32 saved_vals[UNIPHIER_AIDET_NR_IRQS / 32];
>   };
>   
> @@ -33,12 +33,12 @@ static void uniphier_aidet_reg_update(struct
> uniphier_aidet_priv *priv,
>   	unsigned long flags;
>   	u32 tmp;
>   
> -	spin_lock_irqsave(&priv->lock, flags);
> +	raw_spin_lock_irqsave(&priv->lock, flags);
>   	tmp = readl_relaxed(priv->reg_base + reg);
>   	tmp &= ~mask;
>   	tmp |= mask & val;
>   	writel_relaxed(tmp, priv->reg_base + reg);
> -	spin_unlock_irqrestore(&priv->lock, flags);
> +	raw_spin_unlock_irqrestore(&priv->lock, flags);
>   }
>   
>   static void uniphier_aidet_detconf_update(struct uniphier_aidet_priv
> *priv,
> @@ -183,7 +183,7 @@ static int uniphier_aidet_probe(struct platform_device
> *pdev)
>   	if (IS_ERR(priv->reg_base))
>   		return PTR_ERR(priv->reg_base);
>   
> -	spin_lock_init(&priv->lock);
> +	raw_spin_lock_init(&priv->lock);
>   
>   	priv->domain = irq_domain_create_hierarchy(
>   					parent_domain, 0,

Thank you,

---
Best Regards
Kunihiko Hayashi
