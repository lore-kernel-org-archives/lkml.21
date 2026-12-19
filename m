Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650919;
	b=C9ZXLTopErorINheCC2N4pmLr9xkm8RkM5wRDHd7rPQlHZ/krgme5B4Jy9ldWUwkqC4b
	 CdS7uX9M0jD3NXJJ12pP2PGUkgkXu7VZiZyER5acGO/sl8i2FXkPoNdBfVV+lW3TCUUCC
	 278Ah8caBlf7JMOy9zyrECI3NKrf7CI3HD59kntKuaQ5M6me2Biy6L3497aN3cDH3XiFN
	 BPvjtgjn0i0kC5Xf4CNirZ6bX+t9pXJtmebcTzNNHKj7GY/eXlmuLQxarYbVVA7iWB5bT
	 Gly0a7zfYv2TTe21t4+8+34hMtjlQsox+TKQpiZzRMpnWUhrCV3qCN2ic08D4TOc+dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
	b=HIsfTcQZBKEK5BjB8JprysVpvrxmL//FfaZciIMl38V/BGqlYFq8lIdc4XLwsMgx9n4V
	 oOvSX1zaLDaCqWbLM7NJYzxf9ll5BRjGmV5NdgBCoTnSVZEWkhn6PSL9Eq6X8ZDQkNNsh
	 LxlHOAD2eywtBLD1bwd0u6zRbLxEiI5sj6HTDUH7mIsxOu+IFvr6pmjZXb8k0I4oaNr7X
	 LjRxj/tnBgtLqmEkZiXYYP1uQcy7bJll/86VRJFYqSPmvMuMcvOjDW2ScXQXxMqC4TSqj
	 IOQC80bbRzt2ti+bnZYU9SOGWvdFJZQ69fgBmJA5vYaltfpsBrjpxrk3FvnovdE+XDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=RoZeSPpE;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44334606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44334606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=RoZeSPpE
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-50bbc4b1832so1770670fac.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797650918; x=1798255718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
        b=RoZeSPpE2y/AgZmnAGBM5FCj6vh8yKFGgR2qx+IoDy+gsN0uTL/FANK5kv4ywWeMrg
         uYwqSbQyC7OMi78/1n1/9KqdU7Y4LCwlGgXsGE1ycPV6qeZwr9LbE/D02ke9AEdD/C0N
         4JdDQbfc9W5K4E0HHlFI6b+CC0LaM8hXxeti/De9advlKjNmnPpL09BPp8scQuWw5CYs
         yKnBtMOwthHzCILqoxaPdwAWGVYlUQGEsUOH2SHvinmyHtCcmIdjnM+V5mNx5JwDdWp9
         /myU+n0BByP5Y6bCKP+EXJxxzMBerQgyoH4h3djuTF9UproJ/WJW0qSIwzNIQ07tmW0m
         p5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650918; x=1798255718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
        b=hYYrZwufy6vxOpogA2me0IRba6bJ+3R1I7FH5wFvYc2VqaRCHN/mmcjwpsl2RGVL9X
         kQ7wRSfA+WmKuQlL0ipaAXk6VQxRinQFO9ZMtt1tj+A52+KgtBWlHYwu5j1vG3007fYJ
         w2jUDOvSTvRwXfzaMCeUQs/v4B2fmwh5HQzJ3OJLLt1IW5OQvBNYkymjfiKIYNslti1v
         RTXt630Mw1JVa4XLqmwp8P2ngdpMA/pedbDEFZEV/cLbk916uYPG7dPKlOdqRC+/7z9V
         34FEUcnIN+69HSWb7GfHEMNSGAVA/ylahY8Nf8SDEIAQFV3fMDfORScMtoOrE2lzMjbG
         HmDw==
X-Forwarded-Encrypted: i=1; AL+hErE++nqe9YlpXTbfsMbi6K5TkcWA7y+3b7z3bzJFvGOuL1FhixGKEhQ/7Pq9vdqfg7AwrpXFaDwp4v39W7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVgGiA4I7fmT1phJWp1bYEPohScWKjCDyxxwt3p8ZoFztxucSW
	DGQyS78uyvr8Eb96UGW5FRLorTiPFjHGHkimySXqXK/oNafXX+5zHY77UebIGSdoyl8=
X-Gm-Gg: AZFdTZdleWcKHDX8xZvddIybubUz6gYCRImYKIXrbiarbXn2s+3VaWqzkZC1DUIWc0M
	DUpD6k2hIxEwAr83R1EWukqgbg2GehRvY3ySWyl/RapFzVGGI0WzsKoRF/PMsVMF/ghkZhMjJ+4
	1c9MM/tlWlsOjXnR581VYm4cu382cUBsYiwez/37341iUVmXolVug6H7bTRvTb6ju6dewYxn2jf
	a95DWipq1XrGPRCZ/eBH8ykjxVmOA9Sy/f3GStrKTVQGCfFh1KkBgPYHocreVnbPfwWnJajQEAH
	k2V72gPAcB117+DUk37QrafXDhNwiSjJZa6b7EFwxz0h4ItzzXMDnNWJeQn86NCO6ay9uldp+s8
	Fs9j7IVWOgvIdfICBB/4a416OUAAwPHFyBZGH5IFvsYhEzw7ZV+cAWflLpqCx87K8l4G/WSOxKF
	0gwpuDmJ+Sa4YaJYfmByU7eE7QzEMc26mQMVyxsaBt3Zm4N24lKrC3uClOaQiOHXc+WMhScue5U
	wXeyx8Fe62O7wzv/eH7vWX1RTAuUYcqNnNZU/hIwPF1WbcPvloXEFLEo8BbZsfEAnAfraAmMNoU
	lYqagdV1Qp175G7Zy3TWjE+KzAUWLw1/LhabLl4zWT1gAC7nx3CvAnnBIrI+y6M12cUg9On4pyM
	=
X-Received: by 2002:a05:6870:82a5:b0:4a7:424b:934 with SMTP id 586e51a60fabf-5121ad9952fmr398949fac.12.1797650918142;
        Fri, 18 Dec 2026 19:28:38 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b8210d1sm648172fac.17.2026.12.18.19.28.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 19:28:37 -0800 (PST)
Message-ID: <51e91d97-d6aa-48bf-bc1b-8c35c38e845e@riscstar.com>
Date: Fri, 18 Dec 2026 21:28:36 -0600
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
Subject: Re: [PATCH net-next 1/5] dt-bindings: net: add support for Toshiba
 TC9564
To: Andrew Lunn <andrew@lunn.ch>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
 p.zabel@pengutronix.de, peppe.cavallaro@st.com, joabreu@synopsys.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 daniel@riscstar.com, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-2-elder@riscstar.com>
 <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
 <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
 <7e2b7331-8b50-4e69-b3a8-5c01127d26d8@lunn.ch>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <7e2b7331-8b50-4e69-b3a8-5c01127d26d8@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 4:58 AM, Andrew Lunn wrote:
>> Anyway, should I simply omit specifying what's supported in *our*
>> binding and just inherit phy-mode from "snps,dwmac.yaml"?
> 
> Seems reasonable. Make the C code fail the probe if an unsupported
> value is found.

I'll do that: inherit whatever values are valid for phy-mode,
from "snps,dwmac.yaml", and have the code return early with
an error if an unsupported one is found.

>   
>> Otherwise, I think something more like this:
>>
>>      phy-mode:
>>        enum:
>>          - 10gbase-r
>>          - usxgmii
>>          - 2500base-x
>>          - sgmii
>>          - rgmii
>>
>> (Should the rgmii option be constrained somehow?)
> 
> Can your support all four rgmii modes? Or does this MAC have hard
> coded delays you cannot turn off?
> 
> https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

I was aware that there are different varieties but thank
you for pointing me at that great resource.

Our board does not use RGMII.  The 10 Gbps PHY is a Marvell
AQR113C and and its connections are labeled on the schematic
with "USXGMII".  The 2.5 Gbps PHY is a Qualcomm QEP8121 and
its connections say "SXGMII".

The binding would allow RGMII but the C code (initially) will not.

Thanks.

					-Alex

>        Andrew

