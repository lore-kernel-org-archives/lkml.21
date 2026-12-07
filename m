Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668381;
	b=jdalAuYv15hZcfU2/oKcYe9ytti1uJP7L69BwxZR8DLYxqJGcwyAtwR802mUgJcsLx0h
	 E4nlRHgXxx50Vfj2Cc67KmVOk/C0pLSX7/psxNSuFxgE+PnEEnpeEnrTsR6BzEqH/5X8h
	 dZw17/OexXboIGwxMtDQS0thrv3JzwMCYXGuMf69vqLy6s9GEz26zjtUUu2lRnzBAXsss
	 BwUL28mBKPIu0/73x2k2KW+o/d5YkllXAQeiEjvK1D0LGzQuuIGJMat/h9t/bLYGOppwV
	 Kxl8zZsE6CazvTl+JLnFoPl9eLmSGBhNZV/3vuDOVNaOcFK30LFjwdqJisZVFbq+haA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668381;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=O7TL6lqLvo/ekApYO6N4c2Ak5FMtVUfZ8uAKt/dXkCw=;
	b=E4kIV1gMBrfIkULkdW/+GXU8syLDbVFi+NYDnNb1e4J5t5g7vpr3OSodAbV6Ck5TSVcx
	 uOQfzm/mCzTk+80JCnj0e/W8JFTowlrP5dvO/4HN1olT/cMdV4PKjkm1P9cOA5ChUmWKR
	 6Q/Dz+4rFCMdg0HGDgLZyju6lo//lLFryAiEmOU15QIsjGu2Uz/mahAGbYOdwLxx4pAc9
	 +woRiMK8Vw9TYM4QcnazpA/8W0FH3GShTb9H4ZyMCM3GtZzoWGk4EXqwU2FzwwgIFZ1mO
	 ayB4bkbbQBB7DWJNVtKccnLH8qkaGRImXQKbpqyDKQUZbW3qx2ScdeZ1+SMvjKDBvNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IIRglYYj;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85FD606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IIRglYYj
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4520a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:33:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668380; x=1797273180;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=O7TL6lqLvo/ekApYO6N4c2Ak5FMtVUfZ8uAKt/dXkCw=;
        b=k6rGrwv5erlnRtWKqW6PcpdyHusKlOYcDi5BDuDd8ezWU5YEXIbrftLYPN/7rBFnbI
         1qGbRJkecf0ibTeOneUpZw6HJ+OXYiB76BKGDtfu/7jwWL99w9Foj7nwU+/iYTJ9CQTo
         PRPAqvPaqfVU3R2Uyy2BULDgY8/oWd1/kYOdC5AlMK7mz2xGEG9S39IN+zrCB8xbA1AM
         JNMcja62s+vBHrtgEpHpmWFep+3tY9wOLYZGL4R2tkcleZVEUFwilczgpQfEwrKRUwlX
         EsV7iiKhPREkP/pnhqZ9NxPJkd+x0UynPIotgSU97WAe1/qcKssOydke5PJ7/w1n1P6v
         DxJQ==
X-Gm-Message-State: AB4q+uHTC1Y5dt8jBWnAtY3cnQQ41Cq7RzxpMllMjoIT0+9inaFeF0nv
	UN5y9Ae12ZcQ5kVazblYyI28/u1QBFffVMM0NfS/fGH653vJsyklB2qhVveKpbwyVVd6ll2KPFD
	5XpDPUqcSy549eM9MUAvxZf9l2WT1nQIJmpZpdYqcFit7z7PS0e3ATAFG8gDtmreSYW3F0Tn/2v
	7WRK/bx4rmY6ct7N/S/5X+UtjX3jbtco2+DPdmEMlk1Uv78hR5lHJi+jJBJKAzduWcki7rFTD8d
	PCXIMrz8/pi+YLEX+Qss8l1
X-Gm-Gg: AZFdTZcCvbc2JBcP28Z2iSpYvBqpxOBsqLoOxy1+9Im+NeX4hqI8+YD72b0Oh6Kmsmn
	+R/O0YqHCQ3fqrR3pFBdf5dMANWOto+jFbDUcPs43l8mYKXqB3//S2uAggp3j7Kz0WcZkCmD6rU
	WIm35q0LxnusPfCUPeOy4P5xaW9k09WoB60sq22ymi+F2EYXPBqnxE0MK1cg5TaH+8xo1LE2Sgi
	Oa4AUG2/7AUTiBhFLUGpL4Rv/zE2yM3YuBacltumyeehVn8xqw+zqICCcpMTuUhcQ9pwZ9nEYP0
	+n8zX1TcHbH1OnxJOQk/RB2BmbOe2mZwsDFiu1ajXnCLQxfHoj4ExYM/y1uwMsYe969XjK7EsS/
	R9yOOh3Ag6M129aOr/VelFFsplhKaQ8qoIQTnu7IdYkLZVgMjGjfm73C451726fOQSH2Zq8VM60
	kBcRiyFLs2dtqh3TUDTMMnIF9NazX4yUcdSwo/l7MC47A=
X-Received: by 2002:a17:90a:d2c8:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b5e047cb15mr10162425a91.0.1796668380085;
        Mon, 07 Dec 2026 10:33:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e396106sm16350a91.1.2026.12.07.10.32.59
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:33:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd762487so108263296d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796668379; x=1797273179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O7TL6lqLvo/ekApYO6N4c2Ak5FMtVUfZ8uAKt/dXkCw=;
        b=IIRglYYjH7/7L5Nnfm6+jLWp4dCJUouBMz52jP+YwR/RDQE+oD38bx+I9vafHRMWdO
         2sEIGHidNjYAitiKza1swSfgX26VqTxHWSBWsMSqm2/GjxXOWR89w9UeL6GCGoH+Fzlg
         8tcyBnFXac7a1gi+1WoBvQ6GdZZguzf2N4ap4=
X-Received: by 2002:a05:6214:4119:b0:90c:4422:84d1 with SMTP id 6a1803df08f44-921e245dfd9mr164529576d6.30.1796668378684;
        Mon, 07 Dec 2026 10:32:58 -0800 (PST)
X-Received: by 2002:a05:6214:4119:b0:90c:4422:84d1 with SMTP id 6a1803df08f44-921e245dfd9mr164529236d6.30.1796668378177;
        Mon, 07 Dec 2026 10:32:58 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05971f6sm97302316d6.31.2026.12.07.10.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:32:57 -0800 (PST)
Message-ID: <e70ef248-5919-41da-9b90-a04de968212d@broadcom.com>
Date: Mon, 7 Dec 2026 10:32:55 -0800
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
Subject: Re: [PATCH v2 1/3] dt-bindings: interrupt-controller:
 brcm,bcm2712-msix: Allow multiple ranges
To: Nicolai Buchwitz <nb@tipi-net.de>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>
References: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
 <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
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
In-Reply-To: <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/4/26 13:18, Nicolai Buchwitz wrote:
> The MIP outputs are not wired to one contiguous block of GIC SPIs, so a
> single msi-ranges entry cannot describe all of them. Define how several
> entries map to the outputs. Allow the legacy brcm,msi-offset only with
> a single entry, which is the only case the driver has handled.

Actually this is a bit more complicated than this, MSI-X[0..63] are 
contiguous into the GIC space and will output to SPI 128..191.

MSI-X[64] -> 196
MSI-X[65] -> 197
MSI-X[66] -> 200
MSI-X[67] -> 201
MSI-X[68] -> 206
MSI-X[69] -> 207
MSI-X[70] -> 240
MSI-X[71] -> 246
MSI-X[72..79] -> 255..262
MSI-X[82] -> 263
MSI-X[80] -> 275
MSI-X[81] -> 282
MSI-X[83] -> 283

I have no idea why this was done this way, but there is clearly a lot of 
interrupt line re-use between 2712 and 7712, so I guess they tried to 
fit within the same number of input lines into the GIC..

> 
> Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
