Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272805;
	b=zsSX+RyV1lRmfQ0DH6xvzPYPOEvqfsDej3HpxkV+0Ti70mQ8Vr7K52Ng8jTVGv0XYssn
	 upHcmjps3hVlUuiCDXArNnzN6DDnp+oK6fbH1Q3HZ4FcFqyNsggVrkSOjuWVaZ9cXyDJY
	 VY9DFSIdQQdZMSy+n1y374CUGyR/FDzXJnm89SjgjbD9IFl8cqQIZJ5MRClqse/EYubwy
	 BObwT/eWOKhhAFGKwtYO4Y1AdOkYpN3AjSDZZ4lxs6NFdPazZ/cCZMNY0M5Ynjpian/UA
	 c1Uu/2rvOWXHVqNvzzqTfxXojXBU6FtZSJHsrgGIOyuEmJQOmdPNVy2C4FljIWHl+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272805;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=VzfKLjqfaTaJZvg1NOWHoRCT7oR3PBbT4fJqc0xpyoU=;
	b=ic6ovYjzopD/pIXz6rkWlWXrJUhe/BSvOAAaPZJyN7rNSaXMTnqr/3w5nAvv0KHp6HHI
	 a+y8BeIcGn8s2OKMhEumzP+0N34e4TGRD0ZFdT1zAaEjMYdbyusG/+cGJ8oraRMy3Pvcb
	 nSIMZ9bIu2fOW8GEbFAFtiwmDbA4WReKSKt377RCNljZJDU0UfjhydTgT8zZQmPNiNOEy
	 j24ptZDS4fIfzPVgTiq1UjghErFRtRBUDc/MXFnpLauCTM1l0sFXtUcVxAu2501nUrSDl
	 JcM7C2ddBsVjTTNqvnm8Rz/hyx8tECShDf36UexnOd+eeIAucSZ8bqd5KcZVs8YVpLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dtFqjwjW;
	arc=none smtp.remote-ip=209.85.217.98
Received: from mail-vs1-f98.google.com (mail-vs1-f98.google.com [209.85.217.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2771C606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2771C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dtFqjwjW
Received: by mail-vs1-f98.google.com with SMTP id ada2fe7eead31-7db7f87b82aso833998137.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:26:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272804; x=1797877604;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VzfKLjqfaTaJZvg1NOWHoRCT7oR3PBbT4fJqc0xpyoU=;
        b=LgYsMK5BdT6/PgYo3wbE/S+MlbV7C2xUP+Fn0IMaPcPCCN8VTPZ7jBlElfF5AGCKIR
         K+1FsGtbcNopijohyrkWBVgVkI8T4zAiSnsoWfbAGNY4EVMIVL3loyh2JNGdz/58ts7B
         h+b1KGwfpBqW1HziUywcHOwKwgeV7zR/gN0/uJiz2X9LbWNP1D+Bj6rZKa8rNPSr1NlO
         xH4XFWmuY6MyBh/mVG+DYp3dcjgasrrAMG05QOgmSkSIuijm4ur5kyAHsPPSTEN7SPGo
         NDrq/g/oy1f67qbTE+PBM8dmSv0lVALFjjPrTWdcWhdwKkUMyhF7uvVWU1mhh2MT7RAc
         Fc3w==
X-Forwarded-Encrypted: i=1; AL+hErHSP1Bi3zSjSfylq0fDJKp4rCzbqWNCiUvT23Hr6c5Bpe84I7FkAhxsokAYzTc4vomyENEzAQDd+MBEs0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVmQCOw/6kTBu9m9p8MP3TXjOC9P5qsRxKbwbTinwUu3yb9Bqs
	QOeZOuqb9OHwQdOfAZjkZ6opjg19Rsvv728BXL7uzj3IXh6jviY+/mpkyVTck9ide+Er22YmtMo
	le1ZC0gbZ8GT7gWHkcsYeaUkGd7zvOQYzYeSuB3IiGUt/NbQd8RCY5qmzQpHpn0R+9C8AkTf/kL
	u3FZt09GTl3IJqf9Ai+nImUl1tar9hPPTxFEvWfkc+26obzIPW1Nyj80TBuJLrP1uCTRhlvty7D
	DUh0DEFsrDJc/QbFO4PRdmt
X-Gm-Gg: AZFdTZc82hgsD9xmBvnRYoX/J7OlP+ot5E6Z6m6bSqxQRcYvajeDrC0y3e4cU9vdNo6
	TqWKEAxtcyOMsShnc277Ce3OIWq43EdkcWKH8RKcaq+1ez3s7ReRcZpAgIgaJHSjTjPZvep8ro8
	a2wz2nGy1AgXoIsfQlEd1FgJIqK+z8lDx15DjmwVkVvB1auJTLgPUH6chXfVnz2LtbS9GP4F1J3
	agua4a+UroQdBZxoz87Zexh0dXJQPXyWBH+cdMKYsKUSHJMcS3bE8WxjbRAdnPu+eAfuJhKOLZk
	l8DI2Cdj3VTRTzoU3KcR+L0+TeX1d3BIkjFc/W15znV63USSdNOfYv2KCOw9JKVitKuOqu5sMOt
	eJN9xVYB5brpdCSYlC5Xte2mrVrOQj4qyRphihRxzRhggXOisRMsm44aBzZmlhCLffh7DmENxfl
	IRJPpIQQ4T2ti5kD/LDCrm0SAnkiyxgnKHGLZL2snH
X-Received: by 2002:a05:6102:578b:b0:7c3:873c:b3fa with SMTP id ada2fe7eead31-7db8dc6f72fmr3338566137.4.1797272803902;
        Mon, 14 Dec 2026 10:26:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a1478a952esm460391241.7.2026.12.14.10.26.43
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Mon, 14 Dec 2026 10:26:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so24434465ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797272803; x=1797877603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VzfKLjqfaTaJZvg1NOWHoRCT7oR3PBbT4fJqc0xpyoU=;
        b=dtFqjwjWUEkzQ2WtdFMbVm52FjF1Lnh9l8AilOTUWQ7LGKmqXb8qO0biqRIsnD3NpO
         axWHgBXPcFUpWzNtAmOw4FOqnCJhDhV9+pfRgMcnw3M5jc0Wu4TQCH+xFaH5Dd8oe3Es
         ampFB/FwWhHp12tyjtuCK5mmPBYikCQK2aBTY=
X-Forwarded-Encrypted: i=1; AL+hErEqigAmjqmEi1BU7IE3nd3pps+uQkaBJZf7a+ZZJVKd7KZ69MmLj3ysAIHkYQLlkefcN5N38EB4z40cVPw=@vger.kernel.org
X-Received: by 2002:a17:90b:2d82:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b8ea00fa2bmr5225290a91.14.1797272802520;
        Mon, 14 Dec 2026 10:26:42 -0800 (PST)
X-Received: by 2002:a17:90b:2d82:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b8ea00fa2bmr5225268a91.14.1797272801957;
        Mon, 14 Dec 2026 10:26:41 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a5f7sm1203720a91.2.2026.12.14.10.26.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:26:41 -0800 (PST)
Message-ID: <dd43051f-cd70-44cf-bd30-b63fe1be48fa@broadcom.com>
Date: Mon, 14 Dec 2026 10:26:39 -0800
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
Subject: Re: [PATCH net-next v2] net: dsa: b53: add LED support for BCM53125
To: Joseph Telaak <joseph@telaak.dev>, Jonas Gorski <jonas.gorski@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Lee Jones <lee@kernel.org>, linux-leds@vger.kernel.org
References: <20261213-b53-leds-v2-1-e198fdd507b7@telaak.dev>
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
In-Reply-To: <20261213-b53-leds-v2-1-e198fdd507b7@telaak.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/13/26 13:55, Joseph Telaak wrote:
> The BCM53125 drives its port LEDs from one controller in the control
> page: two 16-bit function words (0x10, 0x12), a per-port map choosing one
> of them (0x14), an enable map (0x16) and two mode maps (0x18, 0x1a) that
> put a port's LEDs off, on, blinking or under control of the functions. A
> port shifts out the functions set in its word, highest bit first, so LED
> n of a port shows the n-th highest function, up to four LEDs per port.
> b53 leaves all of this at its strap defaults.
> 
> Register the LEDs under a user port's "leds" node as LED class devices
> the netdev trigger can offload: link, activity, link and activity, full
> duplex, and link or link and activity at given speeds. A request is
> supported only if the port's LED order can show it and a word can hold
> the port's new word: one that already does, else one no other port uses,
> else one only ports without LED nodes use, which then show the new
> functions too. A word another port with LED nodes uses is never
> rewritten. Only chips flagged as having this controller register LEDs,
> today the BCM53125.
> 
> The mode maps act per port, so one LED cannot be switched on, off or
> made to blink alone: there are no brightness or blink operations,
> default-state is not applied, and an LED keeps its hardware function
> when its trigger is removed.
> 
> Tested on a BCM53125 with two user ports' LEDs offloaded to the netdev
> trigger (link; link and activity).
> 
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---

Woohoo excellent, here is some feedback:

   Issues found
   - Offload depends on the order LEDs are configured (medium). 
b53_led_plan() treats the strap-default functions in a port's other LED 
slots as constraints.
     - With the datasheet default 0x2C04 for function word 1, a port 
with two LEDs fails with -EOPNOTSUPP if LED 0 is set to link and 
activity before LED 1 is set to
       link. Setting LED 1 first, then LED 0, works.
     - The LED has no brightness ops, so the netdev trigger write 
returns -EOPNOTSUPP as well.
     - The author's test covers only one LED per port, so this path 
looks untested.
   - LEDs without a DT node can go dark (low). The planned word keeps 
only the first num_leds functions, and it is rewritten whenever the word 
doesn't already show the
     requested function.
     - A port that lists only reg 0 loses the functions behind its LEDs 
1 to 3.
     - The commit message only mentions the effect on other ports that 
share the word.

-- 
Florian
