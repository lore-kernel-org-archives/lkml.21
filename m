Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272620;
	b=YaagksSRPfhZ1wq5IBHpLGNsvdPZmaHSPCUwePSXfKGlVFJUt31tq39Bp4E0BPqfVt1e
	 O6WSzFUNhvux9TlsifbjZZuLcezRTFuLipR4BlS+f7LLTg79l8KVudgEKyGJeVbDdwCvr
	 VyKT6OPsdIsChCeZgxy9SBFzYvo/GJpc61rLCFjo1am+snVrARf+9D5hklOZMRQ/WjjzE
	 PsjDGbwQVCJ5lkVZQEVq7A5303aC8FL5ciNncY82U0258FItWlyLkMpzxJjJMAkLxBxDe
	 v85SfXRCvMvtr64xrmEebquGsF9RYZKLSU729+4t11UhQhVRI9NnWTYkQgLNRe5tIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272620;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=KcGmpfiev7si1yQlOpdlIYOLji71mTx5SklXE2k3oM4=;
	b=0DdpLFHH5fPcmbuW9e0IwdNh9xFR9QCjxEjpo51+lIhl2s12Iy0NAC/2AU/cJUFHgpGT
	 t00rJMm/pEvMR6V7iU/GcrUz3xWrTngwKAjDsJq3QLQKGhbCNYXbw4azOCJCZ54gM9uf8
	 8zdIep0bpfrJ6zyYNYs98TqiPS/QZhE2yJmFcMe/bsS2iOsqzSuk3NL5lqniUbcSEy4lq
	 615Wq7r3we8Kd/k+N5ZkPNkiwfOpi0EjWsFAgyBDBdzrpIe0hs/Ka5i4dUNJeMz+nyuza
	 Rus4sa5f+rzXEnyYqhnNfyyL1aJBgCvpT+5ruf7H05j7AISzbVFIB9O8/0vPzOzLaAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NrCBScsm;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA947606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA947606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NrCBScsm
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so5630474a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 20:36:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272618; x=1796877418;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KcGmpfiev7si1yQlOpdlIYOLji71mTx5SklXE2k3oM4=;
        b=ubMrJJ9HK4WuPrIHvweutxBRzU/byLwZoxoDqpWbUgqsySuJyNVr4Z6IcsEmrohEoz
         INxz0i2boYke8YPTvS8fwv5BCymnZwq66k4y6HJteKU0OFNB2EuIMhXuqKqrYQ+AsYwk
         6g8ZmIdksoEvWmZCYm8DoQ5PB/xyW2Y1Oh7fei46s9w2i5XEYYNoG0wMb7QSCdaPKL2T
         pGjqbcTV1Gs7DkiXbh6dEQ5OEHM5TBm9BbXVUZH6uMl+KeiaXBCvAJUfsBKjw/u6EgIK
         zexmE9SjOgJEE9GAM+3thyPaXfiK6TqdqXux6nhclxnOdA2p0iVEw1rT3SDpgI5cqRfd
         pdlQ==
X-Forwarded-Encrypted: i=1; AL+hErHdM/yRJxnXevmrIv75Y7kxk7JonUcPB0fV8euMxNWEfcBEGUxZQHUYLLgLEjLwE5eKrH/kO4J5mQvn6lI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GpDfw2AiM3soIyQd+87PDLMToomq7NjzyU/f3LZ6eklixZJPs
	ZKsxe9xzzrb7uME0AeT3KoLFfIKV7VHAPMJ+a4xc58TbKSrsnJodj5X8CvEIykB/NvDSMoqL2jO
	y5AUdhavOY0A+lrXJqxb/MhpN0m1bZWW08nG5olWgSpLpx28KNF7LhmZLo7zqPTHfrOk0lV4lwB
	ko1ZysaL2PFw5FGJxviL5FjRI40WbusBwD8d+dLK8A0Qr3AFZaDiK+7ZQ2CPccQBSTDkCZaC40f
	lUFLHYiTIMDychWUMlXQyjm
X-Gm-Gg: AZFdTZfrLflWy8263dQToYaEi+cbJ4s5NfrefLumnfC164/HtGw0GibG1aqPbrKe4W4
	zb6206iipNq8PFDAl33TUsAqoNLkWmLDyDePZB1JH374wzl/2HaXjjP3s1ecQJEJfCaTqsbfFml
	Y6Yk2QTm+Wa7zfVIABbBosSH9pOVjqewtVQZEJuw65r2HZUeNdkL6Zc9vtYJqV+jGHKLiS+Hugc
	pAUVPTR4cDAs10b8HzWjQ6ygzBMB+MIxY9U9q/3YxAJaAB+jmUlPCXWTNe9XHx4cxAa/UsqyF6H
	OvQZZkKTvyUZUiXv/9Q/Pw5TzKhYTFQOOjGd83gsv3aa9FUESkBu5tLOpa2QmxitxjiUn/EUQ/g
	wrcSfk4/ETV1XFs0HxglTOTwJvGbhxtOXRM5xylwlM3nMCO5P7nvhwhYcOy2yl0feDom2oxCDa3
	MOY2VeYWTqXxkQmyZfroH4jgd91Etqdhvzr+BUnxEKQLY=
X-Received: by 2002:a17:90b:4a48:b0:3b3:cde6:d8d3 with SMTP id 98e67ed59e1d1-3b41c961793mr35362997a91.38.1796272618299;
        Wed, 02 Dec 2026 20:36:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cdfdd9sm981955a91.8.2026.12.02.20.36.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:36:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386177b0516so9286332eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 20:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796272617; x=1796877417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcGmpfiev7si1yQlOpdlIYOLji71mTx5SklXE2k3oM4=;
        b=NrCBScsmsHR+lujQKqm1SXAV/aDz4wCFLihrWqey5JO2x+J7G4FS7Mwp6qpqI+vCoi
         u2S3O6zctYzW36mmdSND5fEDe6Yq14iiZrlBSZZdPW2nHGmDcD1QPqOHdgdUSxJVDy8U
         nFlRwZZ0M1CxRDzj7JLSz44oF5qcJc/CB9mU0=
X-Forwarded-Encrypted: i=1; AL+hErEohhicjpIT2A390WMsDAtRv7fN6nN67koY5l/gFtNF2XdwoILnIYBCtbduhaoA38zgVuzWtbYmhLgVWNI=@vger.kernel.org
X-Received: by 2002:a05:693c:4146:10b0:387:1be3:2c1b with SMTP id 5a478bee46e88-3871be47e6emr9503574eec.15.1796272616638;
        Wed, 02 Dec 2026 20:36:56 -0800 (PST)
X-Received: by 2002:a05:693c:4146:10b0:387:1be3:2c1b with SMTP id 5a478bee46e88-3871be47e6emr9503552eec.15.1796272615979;
        Wed, 02 Dec 2026 20:36:55 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm84398870eec.0.2026.12.02.20.36.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:36:54 -0800 (PST)
Message-ID: <753af079-32ba-492d-ba9e-c39113557b06@broadcom.com>
Date: Wed, 2 Dec 2026 20:36:53 -0800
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
Subject: Re: [PATCH net 1/2] net: bcm4908_enet: keep the RX buffer when the
 refill fails
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261202095611.156840-1-kudzo51@gmail.com>
 <20261202095611.156840-2-kudzo51@gmail.com>
Content-Language: en-US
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
In-Reply-To: <20261202095611.156840-2-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/2/2026 1:56 AM, Kordian Chmielewski wrote:
> poll_rx() refills a descriptor before it passes the old buffer up the
> stack, but bcm4908_enet_dma_alloc_rx_buf() writes the results of the
> allocation and of the mapping into the ring slot before it checks them.
> When either fails, the slot is left with buf == NULL, the old buffer is
> lost while still mapped, and read_idx stays on a descriptor the DMA has
> already completed. A later poll takes that descriptor again and, once
> its refill works, hands the NULL buffer to build_skb(), or to
> skb_free_frag() on the bad-frame path.
> 
> Allocate and map into local variables and update the slot only once
> both have worked. When either fails, drop the frame and give its buffer
> back to the DMA, so that the ring keeps going.
> 
> Sashiko's reviews of the TX ring series pointed this out. I have not
> seen a refill fail on its own on the hardware.
> 
> Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

