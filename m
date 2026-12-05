Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440935;
	b=bLk1XlW7jQe4niOPbXT8FJeCjpIaX/I7BNi5epvWr5GpYm8TZvpR5Y1L+BCsdwyn0Z+k
	 TH8hR0OjZ/BnNRMUDWZ+9aBkQJof1t5FeRzV/dxUn2qc++g6hK/j9xqvI7cr3cFxPjLoE
	 LlgovqCeP3aBW1iUu+35cKSCHtyiD3m0iqTkDeVWWnTxOvZiEdp5XG8pUIlaJaMPun9Qy
	 Tr4k3pVgpL+mc7JmTFgTiu1qLhF1e27AF5i2MCTNQ3j5mc23Zo3SxEsbCYD6Y2t0PVk5W
	 U9Owcfq9AxhvD3dVAMqmA7kpjjTw6Y05ZGEScws0KhUt2fe6b2Z/4jnCLBrOHGSMZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440935;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=okQ+xsFSfmwy7urMM5LzBFW/7u7BsoxDcUOdDA2HXi4=;
	b=kpDnTTD0/7oZ60Pi0e6TqkUb+zZY0Y4QCViEEzF1HKsbHDvLwEK4xC4Bd7+dm84a9YgG
	 P0DruvuSbH674gDLEBaOasgYo1n1z/LW96rvWJoilpxiy7moRaC9+YTqu1XKnVmam5yZg
	 1M5MIWYC/xfJ4XUyyRv+LgflmwYM7WPsCROAm6AEXG/Trf/nKDpn1BT8DQmIX7K3+TLXT
	 SJh1LOJ7Fmh5AoPeM+52QXLNvyKKRFLslXrrGwIdhxaBL79XTxQoAj3WtuAQHVNNTL5Xc
	 Qdap672xjGmbTwshHvBD7WmPbego2iQXbzHCaAlN/6ufSXpNzRkeZKhmAG1jgh3rhrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="O/8RTLVd";
	arc=none smtp.remote-ip=209.85.219.97
Received: from mail-qv1-f97.google.com (mail-qv1-f97.google.com [209.85.219.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC2D606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC2D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=O/8RTLVd
Received: by mail-qv1-f97.google.com with SMTP id 6a1803df08f44-9213922de73so31174736d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:22:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440934; x=1797045734;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=okQ+xsFSfmwy7urMM5LzBFW/7u7BsoxDcUOdDA2HXi4=;
        b=a4EyBbxEHyuEUoTUE1lENHh7/AUpuweWJTmHr15HgAcRebyZF4LFDShupH6zcF4chm
         YsqEk8yr9bSZolotIfeBg4fkt25ilmQg2Y7o0q4bHWX9I38MuvzNCsjfcdAodLVYRO+4
         LUy7SxABQCnXUhi+0HmBEkna3KPRKG9DzEVlO+NJ+r1t45dLD2XzNxyMxwBLvilFt+2t
         iUCEDOkAAY3tshhPCOq/s+/4BNyt1Xh7I5I7bmvtjqKViLVWmSOw3Pf+tKRWzfELvJW/
         y2pzRWCbugr85eRXVtgQJREqQiWwwLd6KzV6As3xY1h3f8SIa6Ud3Zx2H5g+rWHylwMj
         nW1Q==
X-Forwarded-Encrypted: i=1; AL+hErF+UF7UVtFnRhyGj5+JB/jo5FsJPChk7dOSNdfPuPUNw/zL/qBxQOXNZlRYBk9KONHiPmNgTNp69kREoQ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TC9cLpSy8Ys825QBYxPPGehg4p8sMjEMIPh+uXK1/Fp5Yt6SE
	tmIL1J9fJ/nP22U0ZvIELrAGkrkUsZYyk9Hw1baEalYwePln/xFtNUYYKCHHJ502voOrcJLds9h
	60p3/yT8/5PvPGSMg0VqI7Y+fDZ/rwnQZX8GlkrFGF4YwJyXnRP+ZzdHZbbmxQc3ZKAzje7ExFV
	dZi3gM5WJ6e9w9JVxmlKk6EPrSiROSZxrm+OAr6tCTCDuRoiy78C8odiDS8GSi1IvKhTpFZDHXu
	1AwAOltH0miEbyXRBuR8XV5
X-Gm-Gg: AZFdTZdcp52+OjIsqjZXH7pqEX7cOYs30eu52y7h4KhhDxVWz1k1Cof9mc0yQZvidCe
	MSDuyDWk1zcoR4EopCfz41OMajoauZUhx+ak+BfrAq2Ou0maAeeP0UWGIsmja3a8+0LQb6+gMRh
	dSWab9GwJyk1yl2U0Ju73g/kC1QS8ETqS10A0/UPe3mJRaBXfMeWELLcO/QMSi351bXtt+kr+0c
	3V4ibA4pVlkRcUdkX/Hq/HFUusTf5A7shb7Atmt5qjYJ2hk0eyeEY708VEXicdJq56ttImT3Ifc
	zZfiGFUtZ65eYTcpcAfS6wYfR+OnYP+GHC5nRSbbb95aZePjIv93Jk8xMUiADUIHMzK7I6HaJpW
	2g8bMdR9M9+kKvOuZm9EQwgNPieuzAe8VxvGdUV6siMzgBBJxH5VEZ8DPXs65ntfvvqZzCtfLmQ
	7pOcYorM4C/dMD8OMZ0KVTRuwbaCgmrpPjlAxsGydM
X-Received: by 2002:a05:620a:2913:b0:949:57b4:387a with SMTP id af79cd13be357-94a827e28fdmr668194685a.36.1796440933862;
        Fri, 04 Dec 2026 19:22:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94a7e73bb71sm34512785a.5.2026.12.04.19.22.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:22:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5fe5174so2499211c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796440933; x=1797045733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=okQ+xsFSfmwy7urMM5LzBFW/7u7BsoxDcUOdDA2HXi4=;
        b=O/8RTLVd9UvMSmKK3IA8N5XkRlVheB1USLFjt4t4nynlAuzcIzdTlJ37CMh7vRkjdG
         2bm1vrXFzlkSpuuO/UHOEK05l4Rgee1Ag3QF6V9F9SAicnRSNkH3ItVEWU5seotPNWNC
         pqRXzYasBFixlklWQPqgZEYYLoJB27O9Mxuus=
X-Forwarded-Encrypted: i=1; AL+hErEbZEh5eZHGa6DWaijnfuTk9lQbIAixeH4xOTK1slzR0ZoFEUddPIBkwMiewaKxER1BfcTOe35TSy7aV0E=@vger.kernel.org
X-Received: by 2002:a05:701a:cc87:10b0:1b5:883f:5b80 with SMTP id a92af1059eb24-1b5d710a31bmr3288244c88.14.1796440932281;
        Fri, 04 Dec 2026 19:22:12 -0800 (PST)
X-Received: by 2002:a05:701a:cc87:10b0:1b5:883f:5b80 with SMTP id a92af1059eb24-1b5d710a31bmr3288214c88.14.1796440931522;
        Fri, 04 Dec 2026 19:22:11 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm10829381c88.10.2026.12.04.19.22.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:22:10 -0800 (PST)
Message-ID: <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
Date: Fri, 4 Dec 2026 19:22:09 -0800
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
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Russell King <linux@armlinux.org.uk>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261204143652.386911-1-wafgo01@gmail.com>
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
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/4/2026 6:36 AM, Wadim Mueller wrote:
> This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
> family SoCs (BCM6755 on ASUS RT-AX56U).
> 
> UniMAC is the same as in bcmsysport, but the DMA engine is different
> (DDR descriptor rings, 32 byte RX status block, TX completion written to
> memory, other register layout). I made a new driver and share only
> unimac.h, like genet and bcm4908_enet do.
> 
> Questions:
> - Is a separate driver ok, or do you want this in bcmsysport?
> - The controller is reset by the PMC in the vendor code. I use the
>    TOPCTRL flush instead. Is that acceptable for now?
> 
> Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
> WAN port of RT-AX56U.

A separate driver makes sense here, bcmsysport.c is an older version of 
the block which does not have all of the features and the register 
layout is different. We could consider creating a sort of UniMAC library 
at some point to serve all of our drivers: genet, bcmsysport, asp2, 
bcm4908_enet, and bcmbca_sysport.

Are you going to add support for the Archer data path as well?

Thanks!
-- 
Florian

