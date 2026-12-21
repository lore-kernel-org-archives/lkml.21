Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851758;
	b=aIVhbf0gLRxY+BSiq2ZkPCDiSRMDjvvKAu22yEZOeX1rT8LfyFJUQN+U2XqZiGnxJmkH
	 VVz4yoKhF/QrIPcA01PoBQycZwg2tsOj7Y87ggUK37KkCiGp+v52oOpzv+WKskZTkYATW
	 neY9HDwbxA8B+W5WiCuLp4e4EUrbNUwTNDhocrIKwcHnZNQqDcQgQy0P0Y4Ukbwu/PrBv
	 /l/UXKAQ2bxIbVOJIViGpbvHKntHhpH0jx7HVTgWF5kTW+/ACY3inuokv77xpMYgbCPmz
	 Fv/xyp6NmG7vBAKl7iVwoiw2d+3mh2WoYrnO5vZScDqx+4It47TAt6Qn079xS+VkZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851758;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XWDB1x+ZXsGZw59M9OAVfrBMzb9RWxPfq6NfWnhzCTY=;
	b=IeLdwNADYnc1EtpQu5bFN1ZEgNR4qruJ+UJTMyZxS5Fy5TUAhSSfo6vMTywxiPb2D3ho
	 N41uxQpju5v35yltKp4CqZisRbEj7NZ3fJcvme1I2fdAZvUMCM8TpdjL/SoVxBrVIZR0d
	 PC0Xa4vjudJGq/vLCxyw/v26Vjd4+3Jhh5NxQdwQel2TEUvaJPKtZaszQJFToWZTmuE8z
	 4OWl5nqj2DsobJTUl/ArolcojOvIeO+15nKPvdTG7gipTy1SfLRxD3OOWv6C07h+wWnmt
	 2RjW8SSLhbFEIYTahK26OLQ+bnxWYSjKheUw8pyc/uXJH/J8rYbaDFvovngO3+D5qwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=AB2ALqFJ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4A5606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B4A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=AB2ALqFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797851755;
	bh=0Sm6Fqz0jv3RTM6kdH5v/gDSB1ojy7S2pbZYjZtVWqE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AB2ALqFJpPnqifzUU6N7ku3YPcoCnFNgNOQTsp6WtLCGqS/Stw/jFkjo3KCrR7Q9r
	 DVT3hDVnPbVRp7f16Px3oxDB5xo76qvUaFMoCgKwjxsTuyrnwAea/VJHBGsenRp6jS
	 RMmvMmwn+dERhJYoVbXC+gm6pBjCCUSk9MH3EJ4pOByDbSm7oADahTuO70nFck9fSf
	 3GsV8LN07zA/V0J6ROS6n9+mqEnsmxOMHz94gxUF+tzZeEAzJnDRwI/RjKPtPTYh0S
	 XQFSXLA3691659PeefbD7efSJDkj+xDKNhyLyofAYnbkHXU98DWDdut5ZW7trGrVNP
	 h+QWX5OW2cnPQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4325617E0311;
	Mon, 21 Dec 2026 12:15:55 +0100 (CET)
Message-ID: <bac3374e-e05f-4377-b957-ca425a739d82@collabora.com>
Date: Mon, 21 Dec 2026 12:15:54 +0100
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
Subject: Re: [PATCH] ARM: mediatek: check ioremap() return value before
 writel()
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 Russell King <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261220153805.26011-1-davemadmaxxx@gmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261220153805.26011-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 16:38, David Maximiliano Hermitte wrote:
> In mediatek_timer_init(), if ioremap() fails and returns NULL,
> writel(GPT_ENABLE, gpt_base) dereferences a NULL pointer.
> 
> Warn and skip enabling GPT6 if ioremap() fails.

How can that actually *really* happen?

Cheers,
Angelo

> 
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> ---
>   arch/arm/mach-mediatek/mediatek.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/arm/mach-mediatek/mediatek.c b/arch/arm/mach-mediatek/mediatek.c
> index fd3a8834f..b3d22eb3b 100644
> --- a/arch/arm/mach-mediatek/mediatek.c
> +++ b/arch/arm/mach-mediatek/mediatek.c
> @@ -26,12 +26,15 @@ static void __init mediatek_timer_init(void)
>   	    of_machine_is_compatible("mediatek,mt8127")) {
>   		/* turn on GPT6 which ungates arch timer clocks */
>   		gpt_base = ioremap(GPT6_CON_MT65xx, 0x04);
> +		if (WARN_ON(!gpt_base))
> +			goto out;
>   
>   		/* enable clock and set to free-run */
>   		writel(GPT_ENABLE, gpt_base);
>   		iounmap(gpt_base);
>   	}
>   
> +out:
>   	of_clk_init(NULL);
>   	timer_probe();
>   };
