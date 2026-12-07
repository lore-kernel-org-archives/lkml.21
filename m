Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682683;
	b=2rme3BaEvVjR0nfaKlZU2S4GnEbr8z3+E44g5RMc8UHsgLFFxrZ8LK5iXfcFOcnFHkN2
	 TBrJgcZdK3Nl75MUc5xOzc24mMKz8YYVg/xEgeQMPrPumfASqDrfUB78LL09MHkuBffhJ
	 If4zGxazK3jX1LoqvvwIOSu9bghtk8+dZCrjKgbuNjU7weTxE3nDk7dpPpclA2hASeZEe
	 v69TEJpNcMhC+2iyq7oQe/f/qiGCHz5ZV7ZCJHTRjSHHRrKwkgmlQXNkZr+dcgsvuvpI5
	 ZPexVeEWq2xLKpEMbVBGv+USgMwApm3OGQKHleELORivBvKe50SBjQ+H8XsfJqfYQ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682683;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=j/7iH4MAgC6bv8iSJLzFA4F2GLRWNUtI751rPg8KZ9w=;
	b=iWq8fflzyMUQTCcU4Hea+Y6W45GikX8o30AS2JKnAQBLPh9u3BLe0+bj9L64EPuzKqxK
	 S2FGkNmcAi26ACVa6kx9MzEqjApIG3d4yx/5keO2tneWhOGVupD8SyZXjgWsa+ewLvyJO
	 jDTxK1It84qTHbgj7SkzN5N8hwo4baCNuypdtil8v+gjXd/I/XolCb6m7RphB92Hobatq
	 whpfSNRo+tHLxThXfpqvNqlZ2DBijjRhU9OUR08mpH4aTrvUq2beuFRIQA874swOAQ7vn
	 3/9cW5Gq/TIWNjfxj2mpHsWx+bpdj3ZOpR76jwQ7979/zlr2QqheqWAvtDd7mdtElVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Qez3Gpv5;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B0E606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B0E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Qez3Gpv5
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8533970eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:31:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682682; x=1797287482;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j/7iH4MAgC6bv8iSJLzFA4F2GLRWNUtI751rPg8KZ9w=;
        b=jMv/DXtjErKVHfdCYZbg/+PtbPJpTWwmAky/N6AXDurlKBtdSMfAm8+xv8OYX8XVue
         vDMB4SdKg3a9RpUOiDR7Ez6zCTA01fKr5CArr/HTcMMM4oVZOpRXMseg/Zn5kxRb/790
         VWd/ITIgbcqbXLjfzu3VLzHCRCqcFcIYEyNd/KvK5CGws+ldF5BpE6IqpXnjzEq32LMZ
         TJMf51uZn2+aGIBN+bJI8dh53lONJU8EaEAXKp0n2TmDi11jqFtqgyLJWc1bFP6X7Qtx
         7pct9d5hHZQCKy4/US4XgDJDP9qUh0lubOizWwObKM+dyh26isWGK/YsGM6/pvoySYo2
         FLWA==
X-Forwarded-Encrypted: i=1; AL+hErH38DGSxTFMSb0pWJtsJTLnAjNHEGTmnZiubw/VdbH+oM+1LfJzlaSpVHa2du5wWZppOAOBu0sdu7hEWZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqv5ndshjcRMOQJMNsEYM/7LwL2BfRFaL6vQw8n436ggYNWkp6
	MZIkmxnlBeEEhO6gSE36hhGYGdqHZ0GVi/HEUnW+OPMC+gz2Rx9G1PzX8DNHChjt6aug0bUdce3
	HIZFD4yhbe6K5SjQ1J2woXQ6HTw7i7806ICG3GY/LayM3GREZ4/6X0fJDdOzDznjJp1qSmoEixd
	eYIXKoPyl+ngqgL26eMw/Mi18sFneXB1a30gvF/T2FribLICs+BDH9kxCqHZ9ahh7dhq3682jHy
	44OkgdNrVZig3EyMgWtIDVg
X-Gm-Gg: AZFdTZdpGG1VZH7Rbau80OZeiUY+zZHSgU2LlvhIIY9PIr/W7phgXbWZesmi6ZFQvXM
	Z80DYAnjvQ0T0504CKGsybxpOfaBeNw/V1UJPR/hxC+7JqjgJIBTF3LtWyRR6xGwnTEXVMGXLIo
	IPQTpAHrZOdJns9W/eIm01vjE41GiHNa0XtzTxtG3ftQ+kTc4jDYw6N3IKDsAZKvizjBMIARxIb
	wvAkY6GxKdPpdgp8RxmP088dOIo0F1UIAsvK3xZKWqvl+FDU7q0qIvzkL/V8fr7Yc1hoOcX5yqB
	et64rVIrflrngmPX3EXhPgJCVDiFUPrhW+fO1ZYw8bfUViOu47YwGJJcvISbZlr4t83vrSrAH/k
	jvbuev+KKRWIQm5wPNjaB0aPhNDF3X7Yp6JEIP1I10VvbuysW1daCZCPL+qdEqFPyb0YBj3L+0w
	0IBOp5Kx54Wqwg9mIjKJMmJP/TbM+mP0nsesYtehj4
X-Received: by 2002:a05:7300:d107:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-387520d28a0mr11522289eec.12.1796682681752;
        Mon, 07 Dec 2026 14:31:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875207c9f2sm1970347eec.3.2026.12.07.14.31.20
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:31:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1012525a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796682680; x=1797287480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j/7iH4MAgC6bv8iSJLzFA4F2GLRWNUtI751rPg8KZ9w=;
        b=Qez3Gpv5Gqv1b5C7k0kasqxfcxTFq0B+hihpe8UIHSDAGoRkkOI3t72/uezErA/RvR
         loJORRVFlBsX0cMdUEZjHK6tdTiuIkMJxL9MZV6NxdHKMMkAtlv2A+pkWTEruQuvzqWQ
         IEoPBtXbU5iFqERE5Zwe94Y9V4YZMDTWhttuw=
X-Forwarded-Encrypted: i=1; AL+hErHYAOj+Yz1VbzvI5mPZie2OMFIwyv+Qrrx1UJ0BnIwnYfbMrY4j4b1tYXASBsK9sVs41rgnBZi3lJZJ+s8=@vger.kernel.org
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5e0536d9bmr11004938a91.5.1796682679650;
        Mon, 07 Dec 2026 14:31:19 -0800 (PST)
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5e0536d9bmr11004909a91.5.1796682679189;
        Mon, 07 Dec 2026 14:31:19 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1609947e3sm696320a12.11.2026.12.07.14.31.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:31:18 -0800 (PST)
Message-ID: <2e1563ab-3833-4fa9-9ae6-341829d9516f@broadcom.com>
Date: Mon, 7 Dec 2026 14:31:17 -0800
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
Subject: Re: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device
 tree
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-3-wafgo01@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261207221352.64396-3-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/7/26 14:13, Wadim Mueller wrote:
> The reset GPIO is only known on BCM47xx, from NVRAM. Read it from
> "reset-gpios" on all other platforms.
> 
> Use logical values for reset, so DT can give the polarity. The
> BCM47xx GPIO is marked active low to keep its behaviour.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>   drivers/net/dsa/b53/b53_common.c | 6 +++---
>   drivers/net/dsa/b53/b53_priv.h   | 8 ++++++--
>   2 files changed, 9 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index ee2d27732c0c..8db025195218 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1020,15 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_device *dev)
>   {
>   	struct gpio_desc *gpio = dev->reset_gpio;
>   
> -	if (IS_ERR(gpio))
> +	if (IS_ERR_OR_NULL(gpio))
>   		return;
>   
>   	/* Reset sequence: RESET low(50ms)->high(20ms)
>   	 */
> -	gpiod_set_value(gpio, 0);
> +	gpiod_set_value(gpio, 1);

This is a pre-existing thing, but the GPIO could presumably be on a 
sleepable bus so we might need to convert this to 
gpiod_set_value_cansleep().

I was concerned this could introduce a regression on BCM47xx systems but 
those set GPIOF_OUT_INIT_HIGH and using gpiod_toggle_active_low() does 
what we would want.

Since this switch is likely on a MDIO bus, the MDIO core can already 
claim a "reset-gpios" GPIO, can this conflict with your code here?
-- 
Florian
