Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304010;
	b=UF9DWLUjnSg5eQt93YEh6Iu4mx0ZQ4Q/BC/NxVnBE28WZ3lni4AA6WlZDHfdFyx7LkRr
	 OvI4hVFcpMpxDLVxI2VztDEAX6j8tWLCw9C3WSg3SOwSotcnUmxXfpd7sGYMwVk6peEPI
	 a1Ig4WjyXlEXXxTcZw4mQ0Y6qU6XygD6eQB1nGwghYqMCOh/mCE/sN9uC6MqaKIMVVoEy
	 ExqdhCgjKTrXCr8ipbgjoL0ITJHeOekOwej+ifRfo5TB/4zu8eya2S7UnGSx3057f9QfA
	 RWQulyjRfYo6BrgatSH1rHI2HPyr+moOOsjcx2gk2RVWgwgDGpfsz6NljyiGfps1izg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p7qXyL+HaeZQs+eXVfMLyIOO8Vo0BB3AVsBstDBwKL8=;
	b=QuyKEtzxc68LEYzo0lRiuaD7MbL9BC5yO4B0wcvE/kDpiauEk0duM15uLNaVbaXuJm7A
	 ygck/TNVi6r/ZpEzKRuv/pZx//VkyNM+5GToHmoXcUC04TmTUvbnPIlvLjdtcpHp/0eCN
	 8hsYkWpmfu/gKi0kz8HvoTwwkSYiLUcR3t8uLfV4XK7L9Xt59X6myJnz4KB8K2ZSLsKPv
	 oQwyzNAWoUR089eSsykTPjHTsg3ifkkETgM+3pEfTF2EtF1zyxjLlZfqjdR8psvEWWJRD
	 zM1p+plKVt/M/FAg/Qx1jKDo669nC1Kvw8wlUhsWLyjlgjLOtY2h7zSojeWOJReQH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqaLF7UV;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E245606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E245606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqaLF7UV
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so338037c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797304009; x=1797908809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7qXyL+HaeZQs+eXVfMLyIOO8Vo0BB3AVsBstDBwKL8=;
        b=rqaLF7UVUnc+R9TIDCTbWflh96bAr1r4DYaTXKEvAI5IJUMB3+9MpeYh+KA/rk8qQf
         7BLh1zTKEWoLflNwLuAlaG7sN/kBecikNcCJ1LMyJqpwYzgEQ9+phYLTDqyivIAaDKY+
         K/kOALtdJH3URAqZOx3ypmpACkDA0l/dCbIKZjs1lcVp2zRBepwysUxvq0S7iYi6TUHQ
         FtF5JUwr/+eu8vHnAwppI1V776yLG8G5ZhINRlk4z+9mj9oA7LbxXF7x3RJuFer1IxrD
         ev08312A1ZNzKmw+E9GHUo1n33xzeAZSyKlYZZFB7cZ5/Ipf27uZErhM0v2X7VaVZ3tN
         sJIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304009; x=1797908809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7qXyL+HaeZQs+eXVfMLyIOO8Vo0BB3AVsBstDBwKL8=;
        b=Gp7BsplXzuDFsGx3dYJd1yb8nn++L1dwBlhSHf9adUtGt/jqt9hweV4uqqTJui5oz6
         vlZ3E5up236T5cYJA68MeJgFO1N6gUr0FbMip3O61cgqBIUqjkZXV4zyltmJf1zH9Qhy
         PFFYj8MKRsSwaAGWgphy6zeZRTQ22R2Jjvh3rPpFeRiCkjD7ZDoCZ14yUb+aGbbkTLud
         Yeks0H+g5CyeljA+yuWW7SDzUPBIqlaqO+RBrpjo/PQz/B3BFDvo0ITobRBtwvmGW8Nm
         8NaOwyGXHBr+OWv162rSKXqJOsuF44bIqqJ6zXEROGrkYSTFM+vJqZTJFX3ozqaodImg
         qCaA==
X-Forwarded-Encrypted: i=1; AL+hErH/E3O1Qpkl2i74OWYAjy8L/o7Tk2ncitZ4OA7j770f8cC1SE6yxoNyQiqar19ePrUS8ZTSLkLGfMUg8JM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RyOvd3/8JkQt14UjsgNwOR+cUcbh8JIG7K0klB6X/1kSsrAiF
	THb9iTipv+DixaMAXxxU4x6ZooV8EXUmlLA7zsd8LDiQcoO5OOVfiMZ2TsH4Mg==
X-Gm-Gg: AZFdTZewhUATzapD269Q50G3RFRH4QIgO1Z+F/XOcbqKTHuq5y28PU+7Sqt7cxlAT7S
	QYg/1yWQ2uMlPO+wryYuZMe0n68OgCXAM7KHhCZ6MXgbBk/7/bj9/iHetBhEcI3f0HZjbQ49yOZ
	1exUdS6CjQvJKxRxNu/kX2slAHDBXqRVwPTXJRldVlFSxGUG4tmteCqcKyFuBgTjrsMJQBHfwJ7
	/Nf5O+Mb1LiafiUOUfk5CoC3NTCYeV2e1LZHCxIp7i8cL4m2+cdQMFup/GtTMF2I0HTGKFUKFFO
	PuyOB0kDjAVMEqvTrc5cGCmdDT7zksFgEYb2155kWSvOOnr5CTMKB7/mvWQe/E/hwu3vsTpUEWS
	CUnG5VrzqOjpevZzyec35BzY8N3Y8m+h2TJnp9Qi+dOZ6AkZFWMi4IBFV7SPjC6WOvopDgJp+UZ
	ngVCTujiu0mhRbWz4Vx3SDAQoA5JPIyCNn7HKLLM/zPw9gS4mo9j7HlE/563So1vMh68uyDDNAE
	sYgjV4cA5fv/C/bin/MOSk0XvHqJQdf02DJDzcPipTBZHpTDrjO1AG4jlvY6Adlp6G2m+B4Ao9s
	96cAZVETChjycDqsZh7B0BMfmpfA68Zxfuz+fiBhIpJqZ6coW7AyxlcVncFA3hseA5VJzilIUxL
	pAHqLBIfh56ztFOwZ+PDRqn1z
X-Received: by 2002:a05:7023:e42:10b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1b783bf4f8amr609519c88.16.1797304009036;
        Mon, 14 Dec 2026 19:06:49 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm1170372c88.6.2026.12.14.19.06.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:06:48 -0800 (PST)
Message-ID: <d859887e-d1e1-4257-b9de-15b41f0039ee@gmail.com>
Date: Mon, 14 Dec 2026 19:06:48 -0800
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
Subject: Re: [PATCH net v6 07/10] net: au1000: restore RX buffer addresses
 when restarting the MAC
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261208010448.2916600-8-f.fainelli@gmail.com>
 <179691880169.3148.9312202079797695739@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179691880169.3148.9312202079797695739@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/10/2026 8:06 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In au1000_init() (drivers/net/ethernet/amd/au1000_eth.c, lines
>    726-728), the new RX descriptor reload passes…
> 
> --
> 
> net: au1000: restore RX buffer addresses when restarting the MAC
> 
> This commit changes au1000_init() to reload each RX descriptor's buffer
> address from rx_db_inuse before setting RX_DMA_ENABLE. Without it, the
> address left behind by the MAC DMA engine is reused after a close and
> reopen. That can make a receive start partway through its buffer and
> overwrite memory past the allocation.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index ea2766343d518..ec28ed33bf698 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
>> @@ -724,7 +724,8 @@ static int au1000_init(struct net_device *dev)
>>   
>>   
>>   	for (i = 0; i < NUM_RX_DMA; i++)
>> -		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
>> +		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
>> +		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
> 
> [Severity: Low]
> This isn't a bug, but should this be a plain store rather than writel()?
> 
> The rx_dma_ring[] pointers are declared without __iomem in
> au1000_eth.h:
> 
>      struct rx_dma *rx_dma_ring[NUM_RX_DMA];
> 
> au1000_setup_hw_rings() also casts the __iomem away from the ioremap()ed
> macdma base when it fills them in:
> 
>      aup->rx_dma_ring[i] = (struct rx_dma *)
>          (tx_base + 0x100 + sizeof(struct rx_dma) * i);
> 
> So &aup->rx_dma_ring[i]->buff_stat is a plain u32 *. The MIPS writel()
> takes a volatile void __iomem *, which means make C=1 will report a new
> "different address spaces" warning on this line.
> 
> Every other access to the RX buff_stat register uses a plain dereference.
> That includes the rx_head read a few lines above in au1000_init(), the
> &= ~0xf in au1000_reset_mac_unlocked(), and the initial load in
> au1000_probe(). It also includes the au1000_rx() reload that the commit
> message says this change matches:
> 
>      prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;
> 
> The rest of the series keeps this writel(), so at the end of the series it
> is still the only accessor-based access to rx_dma_ring.
> 
> On Alchemy, writel() works out to a native 32-bit store plus a barrier.
> The value written is correct on both endiannesses, so there is no runtime
> effect.
> 
> Would it be more consistent to write this the same way as au1000_rx()?
> 
>      aup->rx_dma_ring[i]->buff_stat =
>          lower_32_bits(aup->rx_db_inuse[i]->dma_addr) | RX_DMA_ENABLE;
> 
> The other option would be to mark the ring pointers __iomem and use
> readl()/writel() for every access.

That's a good suggestion for a series of cleaning to this driver, which 
can come next.
-- 
Florian

