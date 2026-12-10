Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936472;
	b=XMeYWF48rM7j5q4lHQlhKhxIVFw5OrWJ0TZ6K/ApPIZ2PqDDdxnOBD0xNPxSzW486DBn
	 mFki70nABsHUYzgu/tuVm7W/NS3OeUE/wIL7IUukctCsWPWiwAesPw4anbRqaUQMfdQqq
	 xf5TxwbfBpzgxj7CFAJfFiv98CN13vDPfGHPjQ8vR1jWUjG2cOyDtXi1dtMPoP8pUNqSD
	 ZIDunMUoPlVct7N1vy/9i7peXNJpIPv9Q5wXOkbsDyHL5XPC/hubQ+jMbpUo1fBN1WUuo
	 s7R7rGaLMRvLkHsoa0xxoquiWhN4SlEtuLeq+M55GjJ0VZoqZ79/rRjFEKrAks7syEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936472;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=PkY/SEGy5WQ9V+cG65NBcLynR0eqvEl+cO4RLQBO4zs=;
	b=5DIRsCLedLDoOulGWMAo+4F0xxAR2ZQF2WqvF/154VsRzSb9C1m8UWHASTxlRIApQwFM
	 yv+PoZtbSwvUoTy6xd18K+Z7RkBUF3a5hHhdM8PtrjPNPofttnaoYKMu3POvqthp1tZUc
	 Y7tu9pQFUjV78V9EpIX5RLsd9C03QMxacdOZbZq9YSbT9NnHA+3YQfue/zv0kZdVEgxxN
	 Sn9MbNA+pX3vicG2YuChCypp3K9OzLBMZgxgIzK0Fe5pccbMg0yDD3sYEkeUllUq5/S4e
	 GndRODc7rytZYKaSwwEcEB4eEpY7MBUFkNC57oEeB4ayFi7xpAeZkHC/fkWoBqvv3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=R8aDkEZe;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3094A606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3094A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=R8aDkEZe
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so100683a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:01:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936471; x=1797541271;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PkY/SEGy5WQ9V+cG65NBcLynR0eqvEl+cO4RLQBO4zs=;
        b=xoIeXyTEmP/R6ZYQCEJN45MXPzB/Qcu5fyqx+r/vKW4okwJpHrKboySXSIvvuW63nn
         s73DCGlfru8aI3RPp9ibpmouvJl2D7X/z/CNj7+0FXJq0Qqwek6aIbM+YZuP4TDvXn0r
         vRj1iOK3hRmH/dg8Mdp5TVlo213BJBeQWueEhRSleEFwurak6NqLkriLp8olm6vdjui1
         HmUb/SKIPlswArrnKANQM6G211OWrKAEZ7t/sGu9o2heYD7a0l7S9Ogx7J/uiANXgl/c
         FDSaPbNv/BPQIvWluh0N8TpIPwY/V0niMBKV3LEEz/amkxxwXgMxxrLNvaFafQIaBebm
         hXdA==
X-Forwarded-Encrypted: i=1; AL+hErH2aCU01aUu7y3EZh8zGXFsAWcRCezYscyHyA8i6GPGVmxtJr00DN6iPXojrmgPWwFLMcnpYFR7kNcRGek=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvoyoodxLO2jChr5Kj0Fk8EXgPvePeObqhIM7G/b/eRFQjPf4L
	TSHlMVUyWwlQTznRNbXDTtWDmx3D8MkjLxfVAaq4OvRDEAJ1GiTP8NuXP/FvX1CAVsVhPlNVj+Q
	0/EN6jEJOQPaaxxaNZlHEWyHERdd6bgghx6bsmEXbnbyyf5Os2jhUxG2Gf4Zz7Th7s/36ZGeHxc
	mJHD2mfaqD14sop/JfCXxg7A3QVdUdTibBSPwGi4spat9dA3bo5r2cTDo6KaCq3a7YaWhjrq+w5
	SUSfJGxoHTklh3jTxGoWWpv
X-Gm-Gg: AZFdTZdLDJuuwFHAEZM8tilrsBpD67g9dn5ZmVeJsvq34Ctl5LrjQPmxdZX8+XnXzbM
	b/0RjamFg+cJG/LpOEYvkXxR6qKqdFXRz+gpN5jQXUb0mzNOO/K/DEpJTjW3QAVVXf6C2COpjc6
	Djh1LIxL8jv2jslqBpdQSQDHSdPsTRD4P82RP1XTokU22EwqNzlF6koYXf5exXWbL4SpNOhndjD
	hFNe2RCkmGgxCjTWtFqOtuzOkVssh3H56ExjVBo8Ny+SakaQ7qkarMxT6dK2KNBqeG1KfJhRYj8
	w29YsEO53fg6h0PCWeXEwW5iqNlTQiHBChWeA8pZx5nY12R3WSuXM8VmxCn/qClP0i0kW1fePwY
	KuuuxCDCFcpuk0p8LEA/X7MzGHNMeeg2usODfCA7slY7W34GJndNI7OVsqjbj2T3OpEEEs2kl60
	sMRRzGzFjVtxZH31CGPOwfQQ628Q26CAA6Ky0PhiW6pFQ=
X-Received: by 2002:a17:90b:5644:b0:3ac:af8b:6f3 with SMTP id 98e67ed59e1d1-3b8ba86a3d5mr221354a91.52.1796936471314;
        Thu, 10 Dec 2026 13:01:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc40cc95sm55459a91.5.2026.12.10.13.01.10
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:01:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so35145285a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796936470; x=1797541270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PkY/SEGy5WQ9V+cG65NBcLynR0eqvEl+cO4RLQBO4zs=;
        b=R8aDkEZeALs2y77VnwC4a5wdy9SfxPIUB4P78R7gZ/Ps3/XRsini1iw7uFJxjcg75h
         UHNvkxiqzq/NNed598QTd4IIfwu8p3Ud588e/6gRtYvyichTSiB81XKmYQF8lXg2oT5E
         UCGhXFRYq92KAWoz39sqTJ+QAaP6Y+foKf9vw=
X-Forwarded-Encrypted: i=1; AL+hErHpEOh9f28qclREG+HZk4xT0LORGYEQsYmrOqzw+bEj7p5JQPDX12kGm9q0L6NbLYbcmGSiQl16ea1BQsE=@vger.kernel.org
X-Received: by 2002:a05:620a:1a20:b0:93e:7192:191c with SMTP id af79cd13be357-94ae6ca1a35mr42150385a.17.1796936469665;
        Thu, 10 Dec 2026 13:01:09 -0800 (PST)
X-Received: by 2002:a05:620a:1a20:b0:93e:7192:191c with SMTP id af79cd13be357-94ae6ca1a35mr42138485a.17.1796936468981;
        Thu, 10 Dec 2026 13:01:08 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae5113766sm53623085a.43.2026.12.10.13.01.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:01:08 -0800 (PST)
Message-ID: <b9d6533f-70e5-4350-b4d4-2db576d74a30@broadcom.com>
Date: Thu, 10 Dec 2026 13:01:05 -0800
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
Subject: Re: [PATCH net-next v2 2/2] net: bcm4908_enet: use
 netdev_alloc_frag() when open() fills the RX ring
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261210205822.701768-1-kudzo51@gmail.com>
 <20261210205822.701768-3-kudzo51@gmail.com>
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
In-Reply-To: <20261210205822.701768-3-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/10/26 12:58, Kordian Chmielewski wrote:
> bcm4908_enet_dma_alloc_rx_buf() allocates the RX buffers with
> napi_alloc_frag(), which takes them from a per-CPU cache meant for
> softirq context. NAPI calls it that way, but open() fills the whole ring
> through bcm4908_enet_dma_init() in process context with BH enabled, so
> a softirq that allocates from the same cache on the same CPU can
> interrupt an allocation. With lockdep, the lockdep_assert_in_softirq()
> of local_lock_nested_bh() in __napi_alloc_frag_align() also warns about
> such a call.
> 
> Let the callers say whether they run in NAPI, and use netdev_alloc_frag()
> when open() fills the ring, as bcm63xx_enet does. Called from open(),
> netdev_alloc_frag() disables BH around each allocation.
> 
> Fixes: 3a1cc23a75ab ("net: broadcom: bcm4908_enet: use build_skb()")
> Suggested-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
