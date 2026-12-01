Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163952;
	b=rMajOsg+/Lbwgmfbk8vN2MZFVR0M5lHBIe+4ztfnHQeaPOEMg02hscV4+btajmsxg2oW
	 /FzU12Dep/q0IgGRT0iZgZzlKBZEp9JEjOEFTfaI2mAZ5hdkCg8giFSY9dI8gFlMsRyab
	 iuYJDM9iJZUgMzQScWAd9zwfBsNBea1gB4wyJ88qJReF0MhUHQcP70lEc58eYq6kAq+Iw
	 a20hdq+JWlB/jHLhpD7YM8MihKlfqvyFxncHgQnYhuFiP5OrV3F2tOkfgCKv/DgU8M1ws
	 J8lND71wY+9u0K+clvtO6VyNhFcIjlpyWYlm6sGUUU+8M3aUKxa9WCoH2rxtzplChDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163952;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=vsSTtfEKDXHNednGGrMhrwbLs/oVExb3ZtYD+3ent8g=;
	b=knS70s/xZYb6D6jkVswQ7eMPCoAo6kkvJ6yXiRH0yyjVugx6U10b7GPhfPaxm/ivxtBp
	 yNTog7XAn1Y8+Cy7KCpx7iGoaUAN6ZyovSPk/6+fvwlA+BkNSSJDdfU5OLyd9qIHmViDV
	 W9Y12aa/3YFEtbAqd63M23ge7ByB0RLlqL9LofGjcB6sEOwe4XmjcPe1V1BzAKqJRYNLs
	 XStYODVmSfxciIBJ32miZTgYGwaLg+oHCqs2xwWVut7mcBxGr7XLbUBGGZcUk3UJy3j7i
	 9vFlhMLBmz/G/qykudGWISZwpy1RC91rHx3O7JbPmqTo5c9EbBx3LZifL7WE9sJBLLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ka550XKU;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7757606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7757606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ka550XKU
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1704384a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:25:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163951; x=1796768751;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vsSTtfEKDXHNednGGrMhrwbLs/oVExb3ZtYD+3ent8g=;
        b=wuZlmOTfm/rOYwUq6RGvBk2bYMAVi6eqgVdqyWnmjqxXGxueofWDDSIdEsUJ+YxtPb
         T9FWX5nVojyIMfdpdmAlJ5e0wH+5xTKYKyePWTHoNThdMtm7A+xVn07OJyzqWGZfFT4u
         zrCGIiU/fpLKt+NygF5E6Ug8ahob8Cg1s3i2IvDnU0TboKQtpGNzJg4Neun7y2Ts3cz+
         dyaMYdJLaPN4BBZnCVUtkSQ4wASQb9FOr2MOtKXg21MAABN34EyHOkRUxMPdugwWwO3N
         gYijdMfRaFwGtRPQRBBNhJLYvHOjk5LjR3EIqUNaP8VcT2PYQLcMzTtpFMWMVYV26Tbj
         RTcA==
X-Forwarded-Encrypted: i=1; AL+hErHSn4WdcNhuv9AuTtzj0W7euAioYE3Cayy38lyjzpBNAsOzTAyyVigz5JhglEDBNK4zCcmrQnm12h7DgxE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8po+jzxIgIe10JjEyzEPQcxPy0qcd4+QX+70a9ynkysu/WE1sp
	4CJv8GMs94GG4VJ1q++Lol+btmqLJ5EkUrj1RwqfVgQRAFloW6fChd2MkYhMRXT4WpH4LoEVavU
	/PauL2fuXEk+L0hkZuxzHlw4HfAgXarc+Fz68JeyKAS2U/Lggy1R79wRblCDooJthrtnyCzuvqY
	naA8UL9Hxm4PSCpAL1CFJqQxsDLFQGSQD3EL1exzR2qtGQxBv4REVTS+Z0J2ytEdDzruoCWd99Z
	90ry1eWuNFtRhIUVsXkqZsb
X-Gm-Gg: AZFdTZc92BF6Dfxtuuq3Bp0+cQBqP5TU25UHV3KN/b/SqS1HkPO6aconmGFQnJCR0Da
	RCdhCdsu8lPnijqYr21ih4AEtAK1bbrKN3GWhd7qfknuHfHrKVumEIcdy01+2D42Wfjw0MVl0aQ
	p/radOj7tcMofnzqNHBIpvYQEPE2YomzxIgNH0QWt1jWlPnXArXZZoLFFte2QkqkM1ttJklyIiG
	zHoHm1rz1I3tClOvvW5cwtBVFdHY9G/KkwrRvLEQz+nCxcpc8mLFGH1xFhxMoa7IdxB+KJQMVun
	KIkizg39Y4qiE2WCcJCj75LNjDwk/oXgX0ZPQJNy6oEyV3Hsq2xv/KMm3YJS96BA0eSlQNWTLck
	kjCZXD4AwPgKYPn/r64BOqR5oZjyOY37oyBrsOXsphxv/C+TysxRXYzne+BULfLDv21bi7TejjW
	x04SiStaGEW+0Z2ZkAZQmvz54EzUmyo8GBDUm4jhiqy4U=
X-Received: by 2002:a17:90b:39a7:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b41c7b5dfamr37953570a91.2.1796163950935;
        Tue, 01 Dec 2026 14:25:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4062eb7cdsm24754675a91.8.2026.12.01.14.25.49
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:25:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso15054603eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796163945; x=1796768745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vsSTtfEKDXHNednGGrMhrwbLs/oVExb3ZtYD+3ent8g=;
        b=Ka550XKUdsD2htp5Q7V8cLyPIyYvasiKfo5YkWnfAi0J1XOLCt1mo5p8XrB2mJEism
         UZzQ+R8t8nW/SHA/lJQR6NhQtTNlH6m2nfqHIEt9CXXTLjGY5QtoPW7OQSFAZgINlIb9
         QTcyR28qxSmNfnay/jUmO4A7Jt20SyuPChtrc=
X-Forwarded-Encrypted: i=1; AL+hErH6DVOUmaIZtjdUydUuzaVfMnX8RSDSv0736+aZd09FmBiVY7BczqVmDptDIhy694kQ4LUQDvox8l3Jvdc=@vger.kernel.org
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr1474948eec.38.1796163944698;
        Tue, 01 Dec 2026 14:25:44 -0800 (PST)
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr1474905eec.38.1796163943984;
        Tue, 01 Dec 2026 14:25:43 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm104485489eec.7.2026.12.01.14.25.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:25:43 -0800 (PST)
Message-ID: <749ccbbf-a6ea-4243-b6f1-3a300d376c23@broadcom.com>
Date: Tue, 1 Dec 2026 14:25:42 -0800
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
Subject: Re: [PATCH] ARM: use a register-indirect load for TEXT_OFFSET in
 head.S
To: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org,
 "William (Zhenghao) Zhang" <william.zhang@broadcom.com>
Cc: Broadcom Kernel List <bcm-kernel-feedback-list@broadcom.com>,
 Farhad Hussain <farhad.hussain@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Karl Mehltretter <kmehltretter@gmail.com>, Sasha Levin <sashal@kernel.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261201191842.4115983-1-florian.fainelli@broadcom.com>
 <c54d8a08-22be-4ee0-9092-3224a02d0a1b@app.fastmail.com>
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
In-Reply-To: <c54d8a08-22be-4ee0-9092-3224a02d0a1b@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

CC William,

On 12/1/26 14:06, Ard Biesheuvel wrote:
> Hi Florian,
> 
> On Tue, 1 Dec 2026, at 20:18, Florian Fainelli wrote:
>> From: Farhad Hussain <farhad.hussain@broadcom.com>
>>
>> add/sub with #TEXT_OFFSET requires TEXT_OFFSET to fit ARM's 8-bit
>> rotated immediate encoding. Platforms that need to run the kernel
>> from a start address above the default (e.g. to avoid colliding with
>> a firmware-reserved low-memory region) can end up with a TEXT_OFFSET
>> that no longer fits, breaking the build. Load it into a register with
>> ldr =TEXT_OFFSET instead, which works unconditionally and has no
>> effect on normal configurations where the immediate already fit.
>>
>> Signed-off-by: Farhad Hussain <farhad.hussain@broadcom.com>
>> [florian: commit message, forward porting]
>> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
>> ---
>>   arch/arm/boot/compressed/head.S | 3 ++-
>>   arch/arm/kernel/head.S          | 6 ++++--
>>   2 files changed, 6 insertions(+), 3 deletions(-)
>>
> 
> We currently have
> 
> arch/arm/Makefile:textofs-y     := 0x00008000
> arch/arm/Makefile:textofs-$(CONFIG_ARCH_REALTEK)  := 0x00108000
> arch/arm/Makefile:textofs-$(CONFIG_SA1111) := 0x00208000
> arch/arm/Makefile:textofs-$(CONFIG_ARCH_QCOM_RESERVE_SMEM) := 0x00208000
> arch/arm/Makefile:textofs-$(CONFIG_ARCH_MESON) := 0x00208000
> arch/arm/Makefile:textofs-$(CONFIG_ARCH_AXXIA) := 0x00308000
> 
> none of which appear to need this. So which value of TEXT_OFFSET
> are you using, and is this platform supported upstream?

The value that triggered this was 0x01008000 with ARCH_BCMBCA using 
OP-TEE and it was using a local textofs-y override rather than what is 
currently upstream.

Thanks to your message this had me go back to the SDK's history and it 
looks like this was corrected earlier this year to 0x8000.

Let's drop this for now, unless you object William?
-- 
Florian
