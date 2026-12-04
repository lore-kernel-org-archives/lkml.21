Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420069;
	b=cMD/I9Il7P33EUAaItWXjdNSRrGMdcRiIHxoLoH0JovcNAZV7Hl/NPIDBGCZJOrfdXq+
	 MCjJE69GrDRz1uOSGjnwyOte1gNSM2Df9kdoI4+bULDasJBwJs4I7boCFywOD02QutOj1
	 ENImlaHEudIDPt26AmD1AUYf0K2zCdrmssb5Au3MNvc/FlgpDwGiAAFkUilXPSIqpoz02
	 fNHveV4nHfrw/l1tH/GPZ9lil0yIribNoC/1G6dm4mObAkT5j7g7dGg9xHZ5be4EWbD9D
	 ZNwDcxAXxd/0EPnnj80SvIorBTvCdi+jhSM/NW5VZnEQ64cwNehfl16bkXrWH+bTjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420069;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=XLUclEZFGui0PjM+VQTg1jbHGhVaw1p7dkO3581aK0E=;
	b=qkB1SW0loI8aCwjaamZhmaRUjl5lennDW8ZnDF3eLC2kXkwN9p0mD/xul3zgAKiIUnhX
	 JXcMcH7h8cgEHyNwUPIYsixaaX2VCmD0RPGSPqRX3/tXmeEPPQEP0ldAvXvgNzMXniO17
	 8fw84fQOyvixpCJXiQTMGC2OoOwIbHe+1rLfd3JoetZrLfWlNuycs6myZtLHjC9+ajJ8O
	 wJb9CW9UMrOu9ebR9f3nfzz3rRlZAA86aiEjrjlwRObUUUV093aLfN/W18eNOOV2grt1K
	 ucaR9RUIY0Odj8gGO5PDuTuHJ+CEzmQX19UoLWhtZg/yet0R6koNc4zGLFVUF+hxAAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SCGmfHs7;
	arc=none smtp.remote-ip=209.85.221.227
Received: from mail-vk1-f227.google.com (mail-vk1-f227.google.com [209.85.221.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7502606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7502606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SCGmfHs7
Received: by mail-vk1-f227.google.com with SMTP id 71dfb90a1353d-5eaaa9b1591so996689e0c.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:34:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420068; x=1797024868;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XLUclEZFGui0PjM+VQTg1jbHGhVaw1p7dkO3581aK0E=;
        b=Nlqrx+yFO/3ZOL+gmjl9brx5JnJQusW/Sw8YrOQXFcWmL+f/OrY7PJco+y7K+N/3aR
         c0uLpuFX5+haCXBxxkSART3gHjs0eJFt5gLsnHd33z2jVIwDt1Tao0l7qTzHzWApmptO
         ZX6vqDbs33qqv6shNLPdakVMkRhsEecZcHgrujwaCSms+ELmOJ+M6Sy1Pno5Iv0WsPkb
         sUY58FZhsEZaSWYch/LjsP+m8Tn8thD6RdCj4PraacVwLY1dIUReTlvURXCEBX+Fk6N/
         mSe2vXSL+fjMiXkK6wSCabr8KIsmVBV5d/k0r8IZXZqLrzifs6hsBOWqFgcb55Wt9xdn
         TyaA==
X-Forwarded-Encrypted: i=1; AL+hErFL07f3gNYujbbW3nj/DaRuhsG2p0VqC1cDnZRbrY3dDJwrswMQFIDWfggKI8Wo+dl6N68Dku/5/Z8b21w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oG9fBhr6wyfuxAhNrtDT0rAC7TYy6RRExCfgKssasWZo9TBjT
	vpn6gc0JLtz9ZoU1As9PbeqP/BcCNRox0qmKRRtHi2rHU+Bvj6Gh1pfMSUePpvjNpyk/sfqVFik
	PwNZm1bkiLsmZyXF70N2VaaetE3UE8X/ySFI8bm7bl4wYpMPlVvA1wut37Ks6iNIb7Cr5CtKV91
	3MUGGwQQ/+IyR2ByihWrwnY7CBQrCSK47L/moqIRsinm4NMtTzio3cpiub8GFRp4SA0cyVDgYzA
	R70/TH9aiCzX5yaZIIWutn6
X-Gm-Gg: AZFdTZdMPFemv0tBEUa0BxQhC43eO5zIpGzK0w3hoF16fQFkSIxzwPQ3QnYx1yy0f54
	nCmnX1uHVDquhxbZF8pSg5ydPJnsc99+SzJCBKXm/zKZkcESpW6BeWnPJb7aASdPa0dtFV614ok
	pMaLHrD3I//mvhDhCNe3bFdomn5rO9nS2Byf/eYObkD5DwJdDNB6Gq7ND7UfiYMASmOuUvgtgD/
	An3civ++3Me1tKq8RowH3hUJxWwuUTjtazgQ9C29eYw3tzPR45neUy6XkJVWT0Hi1bCu2kN2T7I
	y3i5EE1u2sCA0dG8ldfCEBDA4h/GN7fiqHboGV5MmSAV/Q18ZkJV2FLINkdPcz5CeVIq2/mSfE8
	De3D1071W5xSrz+NbnD4ff1wTJ0Q6BNFM+GXoZfRry0sAC57DymNip77oQ3h9D9iomuCSKAyDr0
	K93OUawALhdhXjWCaujCEC2AcTtWCdQYCHuJVFuSfs
X-Received: by 2002:a05:6122:1348:b0:5f0:1aea:c21f with SMTP id 71dfb90a1353d-5f01cafe6e5mr3364850e0c.0.1796420067747;
        Fri, 04 Dec 2026 13:34:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99f22d4f3e1sm133176241.2.2026.12.04.13.34.27
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:34:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1225049a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796420066; x=1797024866; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XLUclEZFGui0PjM+VQTg1jbHGhVaw1p7dkO3581aK0E=;
        b=SCGmfHs7c9TpWk2MYSGACvWldwMwEypLp4zti/cyom0Wewy2VqqsbcCfGJvNm5nIQH
         82FuP4uqOd1mNGybfNOQULJBQz/O54TkTwuhRiedtuOk1ojaEj7QUiQ2EW1TUMdlP5/K
         TbIAwrXb2/Cx2H+tp3A63G138Qbt+1sv7fF0Y=
X-Forwarded-Encrypted: i=1; AL+hErHCOm3u/bUjAzf/9OwZyPqYIdd1EPr/j4W7y9rd2S/9VuzEKS3vIdIqchgZoJXQAjZpR2gMpmiqceNHSXs=@vger.kernel.org
X-Received: by 2002:a17:90b:56cd:b0:3b5:3606:f7a with SMTP id 98e67ed59e1d1-3b5e054cc77mr2844929a91.1.1796420066390;
        Fri, 04 Dec 2026 13:34:26 -0800 (PST)
X-Received: by 2002:a17:90b:56cd:b0:3b5:3606:f7a with SMTP id 98e67ed59e1d1-3b5e054cc77mr2844920a91.1.1796420065933;
        Fri, 04 Dec 2026 13:34:25 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db4e13sm2314333b3a.36.2026.12.04.13.34.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:34:25 -0800 (PST)
Message-ID: <abf3167f-10ac-4ef4-befd-61e1a0611caf@broadcom.com>
Date: Fri, 4 Dec 2026 13:34:24 -0800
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
Subject: Re: [PATCH v2] mtd: nand: spi: fmsh: add FM25S01 support
To: Miquel Raynal <miquel.raynal@bootlin.com>, Jie Feng <hjf3108@gmail.com>
Cc: linux-mtd@lists.infradead.org, bcm-kernel-feedback-list@broadcom.com,
 David Regan <david.regan@broadcom.com>, Richard Weinberger <richard@nod.at>,
 Vignesh Raghavendra <vigneshr@ti.com>,
 open list <linux-kernel@vger.kernel.org>
References: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
 <CABOQOSVB6gDDLMfp8nyYpZjyib+ZtnBwKYZewX1OhD0H=OY4qQ@mail.gmail.com>
 <87a4mk68au.fsf@bootlin.com>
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
In-Reply-To: <87a4mk68au.fsf@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/4/26 13:32, Miquel Raynal wrote:
> 
>> Interesting, I have the same patch, byte for byte at:
>> https://lore.kernel.org/linux-mtd/20261123165702.641230-1-hjf3108@gmail.com/
> 
> Since I was happy with the patch from Jie Feng that was earlier in my
> list (in order), I took his, but thanks a lot for the contribution!

Yes all good, I had not found Jie's patch before. Thank you both!
-- 
Florian
