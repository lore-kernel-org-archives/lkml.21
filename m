Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838877;
	b=Zu34bCJnMzhWDbJyUZMuk16Fol+wbmR+vhHrqVc1IqR9kyA7h0EeEdxEHeoyZ5cYijFB
	 QOoQ0dGfDp2Y98Vkqp4Yg7+AXrSSN1dnXbqf/1lNSoIzSV9BUzLccS3MfmI1ysK9wB43v
	 T5kun3VD4aK/XlyJuYM3V3gfueOAYwflzlPMoAQNyXImldeNUwUuUEN/089uZx1zg3+Ik
	 9dGE/HPDjS41NKSxMOePXUHTsImVc5+zkxIa2yXf0wFW5kVzutU40fT2d+DLPyIMQGQdP
	 iLYFGMl+0RxBGqxsM8A5zpuwoDILE8uiXMK6OED3pzkDmiPp3lBpYASqAvjViZchk3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838877;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=ow9aOCxfEJSiGF8gSpJK08HNaWFBaZwvgSgggPZIxI4=;
	b=A7rj4c1oc/rPbQAqqzIXXwbTVpEUCmaRcJaiQSsx4gc5BZL+oFGa7EVh/cIzMZpiT8HP
	 I7UpBu60fCoPs9PJdNkiBEwWhqHAQFptG40ns2/wLO47GZe56PiTmZk7eLcC37LMv+41x
	 J3sc8gmax5c6E/nWi0ANb/AR3O8eYAVVfTqz74kD8tEKq3RnqNiX06Xj4laClatIWQ+kh
	 L8Ul+ICQjKeES1rRKNrzTRloq/PwdWID9WQuaexFDPJTK7BT0QQl/Pz/BQV/axOeIeS7J
	 Kox71Q3ctRoxfSzAeYGSTltXrBzp9Qt1x9CrlKxoQq+z+wLNRv5E/IHOMlxLalWt33w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dWewZRXd;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A7A606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dWewZRXd
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so710113b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:54:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838876; x=1797443676;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ow9aOCxfEJSiGF8gSpJK08HNaWFBaZwvgSgggPZIxI4=;
        b=vGEdZNf0D8Cl1bymw8ellKO81/zoqtwDuFZUN1B6alz3XL4HxzehAByhlHpWE9wCUe
         0M9IPLXKmNAe7rgRD90eUskQ2CQVFN+HZO3Qv1G1kdgbsKKULfwesLHW2AsOW2+sEIMF
         diGzoigv2PystiClMXvMDCVfqGuJQ9+QpfaNdlHUOXAdt/M0cFOnF3xpn/YJGpaOF2eu
         QjPV4QHZ2f9AB2vtq2RgRCGKk5U+t/Kd89ubQo87xLj9ntLqD9Y51mPO/79EON+W3J4j
         9I9xPjelWzBQHvrtDvs12biTdLJlFp1QWEwttzp+yeUom3r2VasXrCNSVPmMMSUJfn3a
         vAsQ==
X-Forwarded-Encrypted: i=1; AL+hErEM/oM7q5YC81UhwpTJEn7bl0UYfHBHoOKtzOMhDWdzEPB2cj/pTTM2lofP30Zlb6loUf/K0gVkQokTy+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYCZVQaCuUHrnKVsjPS3M8vb5NAAVIhsPMhDipGC9wS1qtTxOU
	uYE1ukcH+jJ9k5dhpbFlq91TJeOwI3UNrr7M5KLTfPrTnh2Fv8eLLmAxpBsZhxK1lhjbtNQ1UEV
	5M2mm4RTqT7KbMlWMhinwYobBw6IMq9s+H4pJGUFA4CAcDT1m8wyKNl6ZMITyVDmpYkJNA/ARLJ
	4H/iclr4b0KlWz62WhErVzPf9Apb90v7x9/9o9WR24Z32iWtGjmrU5hh8KVt3+xOwlVLhpKwWmk
	QcFNQ9Fn0WTN8XjYbGO1nqo
X-Gm-Gg: AZFdTZdytn969S6WpXAvFTsvFADJ/4ISiokgetEmJ6nYHevpzB+1t/TwaEypheRfPxS
	I/WqZ9xZf6dQLH4xkrX9mTl1vTUndzBlpgprQF78iWU4kmuF2DtANPTlgiRthYi6xtYUN6c8HyO
	45vT1FHgpEHXn4rd8jij/uyq5PckCRWfvboSVp4IRXuHIjo0mq/wR9zlDzSMTqmCzYBpOhDGex1
	REI/mmNbT5oK9VdfC8hiNJXOoWmUpZGGCHvYU7ZZb15S4O0LvtV7OGjyt+s/AmEShFnI5glldvn
	eYNj8VLiv7RfxZg2Sdcgd+N62LGtz4JfM9LBkHjk+qQ7iFh7zbI057kNjU1JotvMJaayKZy/GFz
	gMO5d0h52QjYuuh1XlPVdM6MQPTIIE+mla6JWP24NoBFfRA4GtJu5te2/W8oovgWpd18F6fWLeC
	9v1czmnmDFeT9hfAdrUXfBhlBxzp/YfdeYjBmfM1DZ
X-Received: by 2002:a17:90b:4c0f:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b86f312e22mr4136197a91.31.1796838875927;
        Wed, 09 Dec 2026 09:54:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89e05257asm6123a91.2.2026.12.09.09.54.35
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 09:54:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92135a58c91so31118256d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796838874; x=1797443674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ow9aOCxfEJSiGF8gSpJK08HNaWFBaZwvgSgggPZIxI4=;
        b=dWewZRXd4xDEoRI/yE2nOqAQcgWL/nBwWDktCtZIKU7m8paAQvIZ1jWg5Jhq6uKNas
         qdo8eEQ37jcwmxYE3d3s7/H3R2q82bFwDQ841HCMeTBoSpeZiL+neww3vgAKFA271GIN
         Pla70Q38OLNabHbO8VWlUpx5NSZbtGh3+HtbE=
X-Forwarded-Encrypted: i=1; AL+hErGeF5iZk3c7OH0i64RuGfL2l0JdV6oabj7wVZ9a215SBKvO/Hvw4oVkDea1U/8EK4Jpl4pn9RoVpo1plcc=@vger.kernel.org
X-Received: by 2002:a05:6214:4a8d:b0:922:e5f6:8aad with SMTP id 6a1803df08f44-923c3699e10mr54697406d6.19.1796838874455;
        Wed, 09 Dec 2026 09:54:34 -0800 (PST)
X-Received: by 2002:a05:6214:4a8d:b0:922:e5f6:8aad with SMTP id 6a1803df08f44-923c3699e10mr54696786d6.19.1796838873854;
        Wed, 09 Dec 2026 09:54:33 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31a1ba5sm22918726d6.44.2026.12.09.09.54.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:54:33 -0800 (PST)
Message-ID: <1292f551-4865-4887-8711-51107c9d024a@broadcom.com>
Date: Wed, 9 Dec 2026 09:54:31 -0800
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
Subject: Re: [PATCH net-next 1/2] net: bcm4908_enet: fail open() when the RX
 ring cannot be filled
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261209152016.3293927-1-kudzo51@gmail.com>
 <20261209152016.3293927-2-kudzo51@gmail.com>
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
In-Reply-To: <20261209152016.3293927-2-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 07:20, Kordian Chmielewski wrote:
> bcm4908_enet_open() ignores the return value of bcm4908_enet_dma_init().
> When an RX buffer cannot be allocated or mapped, bcm4908_enet_dma_init()
> unmaps and frees the buffers it has already put in the ring and returns
> before bcm4908_enet_dma_ring_init(), but open() goes on. It enables the
> DMA and the RX channel with the descriptor base that
> bcm4908_enet_dma_reset() has just set to 0. The descriptors armed before
> the failure still hold the bus addresses of the freed buffers, and every
> slot of the ring is left without a buffer, so NAPI would pass NULL to
> build_skb() or skb_free_frag() for any descriptor it finds completed.
> 
> Free the IRQs and return the error instead.
> 
> Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
