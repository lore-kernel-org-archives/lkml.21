Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841975;
	b=QzSSS4orsBwzkqdWhsLnmSgdi43IhH/j4Uk5pCR/kzueDByKHogtP/dRrHavD0DxORa5
	 uVa90ZQ7YG4DR5oHOwo2qc+/G2lAZP4b2jQg3dzlybmkf2zoMSZEjkg2ObMrYd2ki+uaU
	 lonhzsiLh00/kH5gK3xWEoDDFWl2BoU7VBrNTAT+q6JWQx/oERuAKDcr5YngMrAjsjvNi
	 NIONjdN52AcCmyl46U65soVNr/OQIyiAZr6q2FmGQTdyi7TC2cavpZA7cjsi9M1xKDB4n
	 PmE6yyVQUjrXVauKoj27RCHdicvV49GV3sVuor53AzcVciWLdQX34M3j7D6VW5uXoBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841975;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=F2Jv+M/OSgakL3xZ8iL9/8yODgYvgYOX0aeBWyDE/HY=;
	b=jRH63+pidOjoqZFqdYilSIOFsP2vMo1rFmAzJjawPSSiz06gApYlBlpQWhMkWsBBIeAy
	 myjaoBNJK4KoNmBSmb5lwo6w5jicqm8C2bv4ZSrir+vm6TiXovJcexBWari98OiQ46fyp
	 gg03TVvFB3lbeJ7vr8+RNH1BeYwCUY/1SqEGT9uKtlYIIQFzw2dUN7k2QWgISZ/T0tjbB
	 9GTAP5qXv+jUvGRioXNtXELf8mcbKu7OVeWCoK1491bT6pzHfHAPEpNslPtGWKZqnXlb5
	 9kQv9EMlxDxiY1R/mi6ZKCQBvBWasbheWZyFVfsZVY+GjxpKcPlmhxYn/MHT3vtTOIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y+bcul9n;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3787E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3787E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y+bcul9n
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f037bc348dso10835785ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:46:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841974; x=1797446774;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=F2Jv+M/OSgakL3xZ8iL9/8yODgYvgYOX0aeBWyDE/HY=;
        b=nWmfsxTi0Y0G6T1uydqDLVAu6PSkx7O7MASuQOhPz4Tea9h8f0Vl4YjxzdnNs9Fd49
         wpd/qES5DtX4nYrJBIcfhp1PHN38XsEf+zjXbImJQYhl77ZapcVRvRf+hlZTG1vju5q2
         L+J+mPHcmStJ3Lz2OTHSrQ3wRyenZO0iLEy1fcsMr7UsQlwNC+Y8RF5n2XhBmjhoqB10
         D19PTQHQrtw6xV6gTiM4GzgGB/7dSX+9rjLhu7Yy+pfrWT0vLG/tJDsFKyu77AiB+Low
         9rZhgghieX1dYMH+oM8Ajtq6H3o5dwoFsiXCi7XSE45DGdDbunHQxiYD+eV/8DywmohI
         IW+Q==
X-Forwarded-Encrypted: i=1; AL+hErEibRWyp/bp+FyzdlV6eeyoCShjgvCP6GfUVTSV/PS3KI53v3kE16rXVGXEcmzJB75oLlU9JXl6uNmT2hM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi09n1WSCUZ+SGBT3EiYVXnJX4Urh9vp2AWpVKSun+XzDZGvip
	h79aD+mjbf8+w7MkITxONeLb5Meb1Mw7vztXzpzwxy+sb/dgVQy2PQupg+gyW/NljUBqQj572P1
	H3k61RRiVtwICIW88mHA9wVUVjB1f1ZqJE941U3Bf6/4+EUeyMO6k8fwBTHcEqb4x3IeOWtCGVG
	mBMOBq/1DFSloq7h2Hg1LcSmwAHA8J50cWc2Jt2L5HDmWAIqUoq+5EzI3cbzZ9uf459AbYTuWO0
	fCm8Yxb6nXBVqdsPCubJbIt
X-Gm-Gg: AZFdTZcY9+0xBGTKO7FrOOBqBhuRwSTC9ZZalHazFtiWyOgr0WsCBHP0zfifVs/Pl2r
	05cuRUKQbLwzy+P/q1Rh5DlMI0ZoIUGiE7G9CHknjuDVrZrqEHQA+9k1yXBnGcnv/sEMLIIHvnm
	JjFdm2gNPywF8S8BTEZa1D/OjcFIGV/L/D2unVFJhPMf0R26SayX3kJbsgDpuW9xNf4We6ljg0X
	9wpXmg0wzKucPuQJoXJJHn6m6j6AZv8F3t7zxn4lhnRu5rVwJTmOPOopt2pKNSkEo+9lzmIvAxH
	Ci56JzpHEcmF+Az8ir2IkKu3mYTQG3Px67Kw90TvSQ0fEQ3apDmZA3CC+WhpiVIV8EA5HyqWRim
	4/qSrUBCLDhlN55CnVlaaAGVZxqHapqIDyDB1fT8VUIpwjw3CXW27ETBlEc1NpXKI
X-Received: by 2002:a17:90b:5188:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b86f08fbbcmr4172463a91.0.1796841974191;
        Wed, 09 Dec 2026 10:46:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89d239d4asm152778a91.1.2026.12.09.10.46.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 10:46:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53661e036a2so22440781cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796841973; x=1797446773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F2Jv+M/OSgakL3xZ8iL9/8yODgYvgYOX0aeBWyDE/HY=;
        b=Y+bcul9nQbu9YZV1W9PQZMV4oL5xklgKCe2v0NlBDGk3uKTcc9WR9hMYAcqcRr/MA2
         fU94DDv0qpPGceMDHua1NRiLcWAdphQd3728R2MlZ0embc3tD3aj5vSGsmyVRedE7zsB
         ONsAb8G5tuWJqpb3s405V7kE0Rto+9u6fggWg=
X-Forwarded-Encrypted: i=1; AL+hErHG/s+PtmQAvoNSyyHF/JUe/vIkeh4sw74H0ArRkVjs2Lw2RjQJ53iNfa4QrJA+QH7lkm/fUC/ROAEGhNw=@vger.kernel.org
X-Received: by 2002:a05:622a:4894:b0:55c:fa5a:b233 with SMTP id d75a77b69052e-55e7da31afbmr53459621cf.43.1796841972709;
        Wed, 09 Dec 2026 10:46:12 -0800 (PST)
X-Received: by 2002:a05:622a:4894:b0:55c:fa5a:b233 with SMTP id d75a77b69052e-55e7da31afbmr53458961cf.43.1796841972137;
        Wed, 09 Dec 2026 10:46:12 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c314330asm24143246d6.18.2026.12.09.10.46.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:46:11 -0800 (PST)
Message-ID: <816aa34c-68f3-4263-89f6-abc97cdef6cf@broadcom.com>
Date: Wed, 9 Dec 2026 10:46:08 -0800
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
Subject: Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for
 2.5G
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Jonas Gorski <jonas.gorski@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-5-wafgo01@gmail.com>
 <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com>
 <20261209081420.26328-1-wafgo01@gmail.com>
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
In-Reply-To: <20261209081420.26328-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 00:14, Wadim Mueller wrote:
> On 12/7/26 14:36, Florian Fainelli wrote:
>> I think you can use a few more checks here:
>>
>> SGMII_STATUS (page 0xe6, offset 0x40) has PLL_LOCK, SPD_2P5G and
>> LNK_STAT, but the patch never checks them.
> 
> Good idea. In v2 I will poll PLL_LOCK after the PLL sequencer start and
> print a warning if it does not lock, or if SPD_2P5G or LNK_STAT is not
> set. I don't have the 53134 datasheet, can you tell me the bit positions
> of these three bits?

Yes certainly:

PLL_LOCK is bit 11
SYM_ALGN is bit 10
SPD_2P5G is bit 9
SPD_1G is bit 8
SPD_100M is bit 7
SPD_10M is bit 6
SGMII_MODE is bit 5
RX_ALGN is bit 4
RX_SIG_DET is bit 3
TXP (TX pause is bit 2
RXP (RX pause) is bit 1
LNK_STAT is bit 0

> 
>> 0x14 would be port 4's MII registers
> 
> Yes. The 53134 has internal PHYs only on ports 0-3, and the vendor driver
> (sf2_platform.h, "sequence provided by 53134 AE") programs the IMP
> SerDes through this page. The writes do reach the SerDes: without them
> there is no traffic after a switch reset. In v2 I will use
> B53_PORT_MII_PAGE(4) with a short comment, and the existing defines from
> b53_serdes.h (B53_SERDES_BLKADDR, B53_SERDES_MII_REG(),
> SERDES_DIGITAL_BLK, FIBER_MODE_1000X ...) instead of magic values, as
> Sashiko suggested.

Do you think you could do something like this:

1. Add a serdes_map_lane for BCM53134, mapping to port 4
2. Reuse b53_serdes_init(), the PCS ops and link_set.
3. Add only the chip-specific PLL and 2.5G init as a helper in 
b53_serdes.c, with a PLL_LOCK check.

> 
>> The datasheet calls this DETECT2P5_CTRL, a 32-bit register, bits 7:0
>> DETECT2P5_CTRL_VALUE. There is no "SGMII IMP enable" bit. The patch does
>> an 8-bit write of 1, so the macro names are misleading.
> 
> OK, I will name it DETECT2P5_CTRL and do a 32-bit read-modify-write of
> bits 7:0. The vendor driver writes 1 there without a comment. Do you
> know what the value 1 means?

We have the following:

DETECT2P5_CTRL_VALUE are bits 0:7
DETECT2P5_PD (power down) is bit 8

I don't know why it is a bitmask TBH
-- 
Florian
