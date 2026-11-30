Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063561;
	b=yitgUSGfB2KzoAsPl3iwgwQuKP6eJAr9upHmimT0uw+JETpzR1/OvKMbrhYlDUqrotaD
	 EzP2WuPsFBFjFNjgVlq8vsx87n5DH5oIU5O1TfZItNR4a0zzK+Y+EcIjM5L07dOqOV4Fb
	 7yK/Bs4ZkScNxNmkhtJwobtt2CeCD+HntWUjezDTzwGi5VCsWv6PpwhEncwUun37LVCVk
	 umZ+0I6AdVPNg+9QysV4EFUaYXpmypR32lc+4u/X/ttDZsFCvJXDoj/KRMqOkCNWrQHWV
	 GknjzuGydCy5XCpmlxxhaRDB/8j8I+74vnepT7DXWrowoo5h6b7aSwSc5Pvb+sUR1sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063561;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=RKP0K6JXPIYnOd1nRHjFCgc8tGmWNcSJ9HUM2qx2ew0=;
	b=Ey8cWq1DIgzUHymOaPfD01zvhIOjUE5TMke0K+rXpmf67GRIdJbu7l8J3C3MsfLiDNjH
	 1xmZadJGG42PCvF2Wqe5+vg9J4JmChykKyT06PjfAZBq05vsXOqt7Wb1Bfj43k/rQV46Y
	 2TKLe/CZgIPpGPrYmP+cBgR9I6mBtzVIP5GqM+/0fi1KzFwvi3hrvEojPGsb8kG6FEFWx
	 IHfjwn6uQFZrPP2atTfwiYjvOG5jFeFZ07z25QnTgB9RuyD7fBHPebFsiSR/LtwUHowGx
	 VDc4gPalPbkIxSR4WWjPXKhLPpf0tIPUlwjwJRHb9lK6nTAD2tIXuy9sIHRpOnvZzIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZrllZSaS;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48BD606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48BD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZrllZSaS
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cdab938dc83so4284977a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:32:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063560; x=1796668360;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RKP0K6JXPIYnOd1nRHjFCgc8tGmWNcSJ9HUM2qx2ew0=;
        b=cpnAp2m51K8IfZR0cEZRt6pyJzcW29ot9ycu3wtNELPulK0eIa3SlyXotv0/d8bCo/
         TDoGOaCLX6r1uumVxPbGZa2tN1PfW+rYDvMqaAgdkn4REssVt0hfV01yg82f6xjd70JY
         QMjsyDkr8ROJGb+mX3DOIRjQruXRGReanxOJYHENRLprgu6fsEQz2RKyTUiJGfPECKM1
         ceseHt9FwjoIlDSdf0lSKdtZf4BrC2PurFHROdRJb2wRmyYYV1QZBqDHRAC5XFX3TC3K
         VEX5zOfjgsiEtj0IOkGsx1xLumrz+kUfnCNGRnGFBomSmwCtolEW4sxyOCmdfSldYA18
         sGUA==
X-Forwarded-Encrypted: i=1; AL+hErFmrr2fHqxFj1Z6bJuZpx5RQNJ3tzEtZhlJJPsHTOUZfhPE48a8npiy1WKYgDBeHKPHjIc63LxSLRV2onw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+m8UUDjY0qpJTLJsZJR+ZoTafMu8irrCSqkm4bh7vQ1u5HPzZa
	YRIjuUgvUhlGqxleDg5Rj/LnL+T90W7djlRXvqr7vJn5xtqcDoiJIyRz/LruDHM+0KPTe/xQ6GK
	85B15Hy+nOGAjgVZb0ecgz83tprG/MEz6WJqdoXbuMZHbgmGayj2wBnpozGjA6oiyCtD6/VCaeO
	gndPGzmGDenusrlIDMQWwTle1jCykg0xL9v+dZ1au0cGxAkU8/9enC43xJt24iiR61eBCX86I0r
	DaAD02ra1r5YPSQeScwqfU6
X-Gm-Gg: AZFdTZcMjBzrDCpwHSf625MNY0eNuF7/LT6wBTlTqCkwyc6v2SDGsKz/MLjoiH0RHJc
	PzFosUAU3sdb3yd2OYM7z549jqj7c0w7bfsc9nkQWjIszUUAbrkVa6q0vUy2LdkKvnXzacGowm7
	CZRdeSLD6mPlvKx5bR4z/k5VuSpi9kBmjlu0Hdy3Kho+w1BCG0ImndArd35k8X+Wz0tKOsWYno/
	qjBwJ197qGFAFypYh/VYbsiun0gwOxYP8nyKa8XCRlyYKpPtLAvhLA3MdDI9MkJbtGH0oNPvl63
	pziHexfQ5aBXLyPLE4d5KEhDoIK8LQxtOOBNwO8hMgN+l+7NFAHFm0LlBnLHk22JU+eNhFeedXh
	9g0Ppsm46fhBqph+OZk+CBKe5Xh6DxlxzbO0fsVpSpEU7j89CrnTMagD8mDkJHRSq4IHKLZkLyF
	J40fIkuqGQnm77Wi07xIN5bP7pdBojQH5lCOxct1o/9uw=
X-Received: by 2002:a17:90b:5346:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b41c9bbe00mr32116437a91.66.1796063559981;
        Mon, 30 Nov 2026 10:32:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b42a5a2de9sm21745414a91.5.2026.11.30.10.32.39
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:32:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd48746a49so6146767a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796063558; x=1796668358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RKP0K6JXPIYnOd1nRHjFCgc8tGmWNcSJ9HUM2qx2ew0=;
        b=ZrllZSaSwDtI9zdkcxuNUTLQkSf5A2iKhQAeyps37AZQt/q9b3btdd4WRbqcRQGiFo
         8dnoN739LRcHBuqSeLDhNYEVBol65sWtmJ3OEIDA/aZW1nf2rh4X7fDeh9EQ2saJU3u5
         6G0oXh2iPCvscj0LUA9Si1wDidqsCxbmOCjKY=
X-Forwarded-Encrypted: i=1; AL+hErGg7L53rGtcORrNdcw94hDHpl4e/lcQLB51dXStpCPiYPL+BEl3A6pGVobFSxucdR3nT04/OypwmM07+5k=@vger.kernel.org
X-Received: by 2002:a17:902:e847:b0:2ed:3db6:2eb0 with SMTP id d9443c01a7336-2f03f1d63c6mr353316735ad.48.1796063558219;
        Mon, 30 Nov 2026 10:32:38 -0800 (PST)
X-Received: by 2002:a17:902:e847:b0:2ed:3db6:2eb0 with SMTP id d9443c01a7336-2f03f1d63c6mr353316315ad.48.1796063557686;
        Mon, 30 Nov 2026 10:32:37 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a8asm168585815ad.24.2026.11.30.10.32.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:32:37 -0800 (PST)
Message-ID: <113f0517-a8a1-4af7-ac91-ca549cc32bba@broadcom.com>
Date: Mon, 30 Nov 2026 10:32:35 -0800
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
Subject: Re: [PATCH net] net: bgmac: unregister the fixed PHY on probe failure
 and removal
To: Simon Horman <horms@kernel.org>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, rosenp@gmail.com, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, linux-kernel@vger.kernel.org
References: <20261120003044.2366432-1-florian.fainelli@broadcom.com>
 <179548085846.3135.4498796165187686052@kernel.org>
 <20261128150858.GI31322@horms.kernel.org>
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
In-Reply-To: <20261128150858.GI31322@horms.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 11/28/26 07:08, Simon Horman wrote:
> On Tue, Nov 24, 2026 at 12:40:58AM +0000, netdev-bot+sashiko@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 1 · Medium: 1 (1) · Low: 0
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [High] The new bgmac_phy_disconnect() reads phydev after
>>    phy_disconnect() may have freed it, which is a use-after-free on the…
>> - [Medium] bgmac_phy_disconnect() picks the release method from the
>>    device tree, not from how the connected PHY was registered.
> 
> Hi Florian,
> 
> I'm suspecting that neither of the above two issues manifest
> with in-tree DT. And if so, I'm thinking they are more theoretical
> bugs than manifesting ones.
> 
> But none the less, maybe it would be nice to make things a bit more robust
> at some point. Either by prohibiting configurations that lead to the
> conditions described at setup-time. Or making the tear-down more symmetric
> with setup.
> 
> Nonetheless, I agree this patch fixes a bug in a minimal way appropriate
> for net.

Thanks, yes, this is mostly defensive at this point, but it helps keep 
the noise floor level down with Sashiko such that subsequent changes are 
more meaningful when reivewed.
-- 
Florian
