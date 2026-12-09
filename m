Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858360;
	b=Pu2NjvdSiMxA9g7uNuKOvZ8jCPNy8RcbXKuguUV+I+cH8T4tMTFZ0d5yt/YKbPFCRxa5
	 zjJ0ngnXkcJknBngvEaZIZOWIUgVcdpf+G/Mk2WZdFFoCLvZ4XlCqipyStt7NZTWDZOGu
	 kwk25POkipDsN5QiyrXJyHO5f9XgTnaEvKHbJlGFfwCnWRDtpfoAh/4ACMTyl1dYKybpM
	 klwebJ9fkDYGhDZqawXLgaGB4dC+OBLE2qIYTr4+zG2uGtw4+ysFwUPy11A45u19QcCBx
	 LKUv5pxWq0b1MH9Ch2jpE6hhbCOvpaCsg9c6ZqPJq7grdmMLduVm6foo+pY+mvDRW1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858360;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=D+JF3p/Q0VP0kHOtIa+l0hXIFykzOyAscUyUYspJ7EI=;
	b=zKhOSh217LxGgckLXgSzr6y9+9ifX2SZRULPSJmi59VLNGYrqlWK9MMq/+ppfyyoDzjg
	 BoeuJPPfqlx9oZO7tQsCBzMyi5eKEItVJoGb8ut7tcJpesoaLpnIi0KZXl6VFGinMw/4I
	 zRURlnw0aDl2FxNEvf2IjkpdralJnlQ9wFAbI4TXNntLAbzaucMFSZ/D/0kOurFo8L6b2
	 VIpdu1VI1gDYAgXsRR1mPz+HmaSRD2qY3BAHIiZ10h5Lm8YAaAVudmtHJQYAyw8AyNKlL
	 qE/XC1QrZB7C/Gz9RqWbQI2zgptJ8pp9q+8oAc9ZV2f3ke6KY8z20GAdnR+fJCPgsGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IJdar+ql;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A047F606A329
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A047F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IJdar+ql
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso778280a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:19:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858359; x=1797463159;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D+JF3p/Q0VP0kHOtIa+l0hXIFykzOyAscUyUYspJ7EI=;
        b=jAvgcNev6ettNW/U7F9Ja5zQ3yDBeQX6lsXk1iI21utbZdTKD5Pv2rZG1VzBn2h+A6
         IjXRSuSdri5nOwz6ZYwaMC5GBazWqPFJwrWIxjKASfFlb+sP32TR+Q/mLdqsli1RFdzb
         nTZ0IVP5AXWhonyt5OnYSNMiJhoTyzX9GT78F9sYV4P9X7unxdE2AFlHrgzt5fUOWHgw
         +FZPomN4vvdLTZx1vavIomLq8zU+U2tJTt+RlDN3TA9W1YFLM53f8ikeWZoRMykaYYxH
         yZdcE1XXNATWoQnz9dU+M3q1Lm52H1KRa0PwAGbaSrJVm/92MPWV2YlCZ+zTeW0IHDR6
         ZOQA==
X-Forwarded-Encrypted: i=1; AL+hErEscpoHD92ryAfKK9DQ/d6sZBN+qOfuSJfdHKOzWSf/WLfsoMMlaA0vaqJ3RhS6U+O5yrHdHhJDZwUFKeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA45eL7bD7+wUK9agGJ+dsIkvo8lFC5HT65TNzsFTVtXxFOMB0
	KoUzqd8eMtrKZ4MFPR8O7qo62rgHfeIPHQFbWWaJ49SJ2dW19L0KTcSghahGfRv576eIcxAAA2H
	9NRkUc3ZiMr5mDkGqlbzBnzIPg7tuZ3GvGd477z7f4171Oqm/GRl4ol0WndXWX3y5nPLhrwS5Tu
	9cIbriJg8aUKOI7ZrOFTGpBd/XoF/I6Rp6Y1J+Xg+eodho6mWCot2SjX9Rj0+bwAk+8JVfJ2oNH
	O2yrwtb8y+7mulgZrcyJWjS
X-Gm-Gg: AZFdTZci2PQI7jo29naNgZHtNx8vLJyUEBn5RCWqqU9UMH7/Uvzob4b90EZPH6Ol6ZH
	jbkJF1mwnaBK9xaGESIBZdVEOxBqZWEe5ITV4KO5Td59xoF40yIhkpKFChAAzScvcHU9Ayzk6Dx
	FFcTY/KSxhJ8P3GVrmMeMBpE8vD7IRXTEaMHHlpFnjed2NkDUzNBDmGOffd0ys24haCa3S1g5g7
	Fu0qemhTaehnsKpecOo7Zw1wSwjLtYSA4VlpFfL1rbmlCiJ1kiZKRZzZGdVwEAzUopQuCSb8iyu
	r2yt/CfM60gbWOkqjZIdYgMCgWd8HgOQM+tnTh10R8+gfsQwwmMVRv++cBC/YgwDzrKzvvWE/2W
	Ypvo9r4qEK2nvzcSBhi6cIWKcNJ54Og65GvdH4359x11D6ApP5cC0hh77gVsPElP2Eiz5tPTpBA
	nqPMytWCuD06yamkvNXE2IcAIV8YfgnsIhIlGLock8d1I=
X-Received: by 2002:a17:90b:57eb:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b86f39b84bmr4367044a91.20.1796858358886;
        Wed, 09 Dec 2026 15:19:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f5f417esm158097a91.0.2026.12.09.15.19.18
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 15:19:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so342162785a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796858358; x=1797463158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+JF3p/Q0VP0kHOtIa+l0hXIFykzOyAscUyUYspJ7EI=;
        b=IJdar+qlyXSQFBxSNNDsOd/MGkN2EK5qRC4CdEmcxfsCQKPs1q8r/YGw+WF8J+UgPf
         lanMTdBeC7mOQoJjXB5OcMQuTiXbB68iw7VcyaY6C3SGpRap1pOKPs1d0jV9iUIpECPV
         SRIsyqz+QAQfkZUoKffkE60i5o0DhB9vwawDc=
X-Forwarded-Encrypted: i=1; AL+hErHYO0fDivag/k713fcTvgJ6ebttauygUrhtoXaR8IUSaMJxd1mUcjlOHD/PolaR8/BB6n2MtMhuG4/YQEc=@vger.kernel.org
X-Received: by 2002:a05:620a:2987:b0:949:849d:e3c7 with SMTP id af79cd13be357-94ac2e81192mr767949185a.33.1796858357725;
        Wed, 09 Dec 2026 15:19:17 -0800 (PST)
X-Received: by 2002:a05:620a:2987:b0:949:849d:e3c7 with SMTP id af79cd13be357-94ac2e81192mr767946285a.33.1796858357285;
        Wed, 09 Dec 2026 15:19:17 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289e3sm296407985a.24.2026.12.09.15.19.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:19:16 -0800 (PST)
Message-ID: <119b908a-b29e-446f-8398-4e54cd2d096c@broadcom.com>
Date: Wed, 9 Dec 2026 15:19:13 -0800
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
Subject: Re: [PATCH net-next v2 1/4] dt-bindings: net: dsa: brcm,b53: Add
 reset-gpios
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
References: <20261209213540.409737-1-wafgo01@gmail.com>
 <20261209213540.409737-2-wafgo01@gmail.com>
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
In-Reply-To: <20261209213540.409737-2-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 13:35, Wadim Mueller wrote:
> Some boards wire the switch reset to a SoC GPIO, for example the
> BCM53134 on ASUS RT-AX56U. Allow to describe it.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
