Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338169;
	b=tGEaLrmvGtppGuEsPu2/cq4a8/aJZTYvQyifRDSZsfRVJEuLzz8yaKvJPzmmJ4j95K6q
	 JzTvg6/f29pDhgp1NYaU5risMNChOT+ZQct7MOx7Y2FqfWjhN4EQG4bX/O8ATFXyFXO/S
	 pURA9mBOxMXdLllAVAVvp2VONEbm1A1QUlniSFOM2IFhsAnTd7NOPWDydiqSSW/snv45O
	 4jhUqElgfXdhA8idYAEUiAviWb460kINoTlsx+wBX3PFywI615Nwj+Esj/X6G+0lzxU1P
	 aMF61exVrK5N8qUqleUoJrkqpX4Y5sNeMOWJst4HaiUSQYdFCINuyS82ZHlLlLxDCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338169;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=Aj3J/qatY86jJXgKlFZysV1czLSlqCS4p0Aiip/2eJw=;
	b=vuzuuj6Z74uQLMEq4k53w2fRIcIHD5+uCU1bFR1sjiDnyUrUn4jRlM7DVpcyxcfyRlnS
	 7TkuzT5B08n7UGAildasMf95gpiG9HylBGhI2fjGHlAdW8vukkpP4uVwn4y/LAHgsYZHL
	 Uu0ZdViUdA0TJken2v2J7no56kQarSBJWT95vM8QsQZdpnoiHHZJt9OM0b2T7ejJeZks2
	 bN2zZ/nRhCYzt1ThSScsRZC7FhQlWCewVlmgX+BZp0Gx1N9M/yvspf32ggDVpJf8lHcJ7
	 7zgk49FmEUfKk8kwyt+iARnjiVk6h0QIvP8dE0coogOINwyUxO9NtaOd5yFhZzKsB1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MLxMH0ie;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D465F606A33F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D465F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MLxMH0ie
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-387486ad5abso193670eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:49:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338168; x=1796942968;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aj3J/qatY86jJXgKlFZysV1czLSlqCS4p0Aiip/2eJw=;
        b=Sg1zCH8+YrU2Ix2q/7UGHP1yH/kSa1C2NLyroIVdmIKPmT1OJW+GHggtzQ+thST0Cr
         RtykmBMS+RdK1sNs595zFsdNm87/sqK5b0Qa/o6oLKMBQKREAQ+vEjCPaxhQTQHfZ9Oc
         e5jKEjX7eBopIdGbq4gQkhAt5MDStdYxPAiP3a8pw5n99YzB5cCoqHEfPBil/PimnyIQ
         liN0L9PeiemLbfaEuCpxww/lLvpsZOre+uerdEYk9ghbch/ORYHO79IxOM3uPgRBs/o8
         YSHtWeyZozMxvgy/mAQLKBoA0GE4zbxKXUL8UfhS0lnJq+Sy4Db8JV75gCxRpLz75MB2
         GzLQ==
X-Forwarded-Encrypted: i=1; AL+hErGyTpw//x4YZAtTRL18B7hCr9LhyMgO5MHWLtI+tb0e3Q6YXyVmIdRhuYaHT0aYAkAG3jSH7gRfQX7Ul0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GFNWBa1TBOD5MdzY6xM5kgnYwHPe9fwDRGOKOb1qPS/Jl7lRv
	k8gWi/7SGvf/j3cBqzayhUZur+O1XNw26ZvEYJkl76gOPXR1ILCn8u+PaPq897eYjteBhgRRz1S
	fh0Hr0oHWIYc6fC+DbDBByEUbBXQ6Z6CQaim7uJUatzRZlTsKMhqfZMVPz64h2IPxZVYjj6W8QC
	reFleQXG9V629oDK0mxxUBeCigNcI5eEAnXipfBOViJBDx8sZS8hxsNUMvBXFeQEw1zlc6GIiBf
	9kDhIQ8TmcW35ZfLV4CXPb9
X-Gm-Gg: AZFdTZf7Judy8QKXi7Iux9VHzfvaSFtrmZjLjSUz6r1m+oNMimbki4367ZAu9L2ets1
	V3GljVMZmuzIl++7grjFRivSIc/NA4TeJ74qICvEQgaNNS1ksukxMR9p61mUdOn5txeM6jbd2IU
	AICLLAT+HsxrZtJuEnJb3ZrvpwiIlmueMIZ/SJ1xoOQrAx6QabHpHChSuzyC4GdfL+R+awB61dZ
	pSnR7bUO9pIHx+h+3neK5RbpguAGsZEs6/Q5GooKIQYDwgB4ksqGhGxq+G5jAq782eikHNzdV/K
	NcnJi6/LuJHrlH42de2q6lK/c1IP6blIQc7X7hTJbZzwbE8YrSqphGDhn28VVofQ4X0IR7Rd2Xq
	HKZ0g0Ona6r1XAHPc9XJ9STaFaFC9b/kjlIeLqL5uPYJBD1x/SjoTzIVA1JtzDoQ99ZdvSWBr32
	JdJVsDAKHpuCdg6kd5zY3cIhrJLk4XteOQGTrVzbvCbkE=
X-Received: by 2002:a05:693c:808c:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3875215e106mr213776eec.11.1796338167544;
        Thu, 03 Dec 2026 14:49:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521a17b2sm41853eec.12.2026.12.03.14.49.27
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:49:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so1521285ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796338166; x=1796942966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Aj3J/qatY86jJXgKlFZysV1czLSlqCS4p0Aiip/2eJw=;
        b=MLxMH0ieQ6/T6EzYj+jKVP/EVYbZ3QO3eRqZT+IYb6lW3OrRzsZu9H+cINaQVMFEe2
         3i/jDvuX/3OfmWaOFTw39GdvnCOdt3Wq79X0rWvr8yCegjvsuOMvlE1mheLNZpbGgvYJ
         w1VG006Ip1sf43KZclrRJDZEgd9FVoIZXZ4GE=
X-Forwarded-Encrypted: i=1; AL+hErH1JHIizGVH5z3s/JlRVzIZkuxFDyzdM2Q7BKx1Svy3EC8HPGBwR+jZk6JpPtvGlM3qc5Ydt00ViWpxSG0=@vger.kernel.org
X-Received: by 2002:a17:903:3888:b0:2ef:e8f2:ba28 with SMTP id d9443c01a7336-2f1ba1a0016mr226465ad.36.1796338165850;
        Thu, 03 Dec 2026 14:49:25 -0800 (PST)
X-Received: by 2002:a17:903:3888:b0:2ef:e8f2:ba28 with SMTP id d9443c01a7336-2f1ba1a0016mr226305ad.36.1796338165417;
        Thu, 03 Dec 2026 14:49:25 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f92b3sm1314915ad.21.2026.12.03.14.49.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:49:24 -0800 (PST)
Message-ID: <c03fe2c9-c974-4a3c-b7fe-fd446abdb6b7@broadcom.com>
Date: Thu, 3 Dec 2026 14:49:22 -0800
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
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org,
 "William (Zhenghao) Zhang" <william.zhang@broadcom.com>
Cc: Broadcom Kernel List <bcm-kernel-feedback-list@broadcom.com>,
 Farhad Hussain <farhad.hussain@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Karl Mehltretter <kmehltretter@gmail.com>, Sasha Levin <sashal@kernel.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261201191842.4115983-1-florian.fainelli@broadcom.com>
 <c54d8a08-22be-4ee0-9092-3224a02d0a1b@app.fastmail.com>
 <749ccbbf-a6ea-4243-b6f1-3a300d376c23@broadcom.com>
Content-Language: en-US, fr-FR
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
In-Reply-To: <749ccbbf-a6ea-4243-b6f1-3a300d376c23@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/1/26 14:25, Florian Fainelli wrote:
> CC William,
> 
> On 12/1/26 14:06, Ard Biesheuvel wrote:
>> Hi Florian,
>>
>> On Tue, 1 Dec 2026, at 20:18, Florian Fainelli wrote:
>>> From: Farhad Hussain <farhad.hussain@broadcom.com>
>>>
>>> add/sub with #TEXT_OFFSET requires TEXT_OFFSET to fit ARM's 8-bit
>>> rotated immediate encoding. Platforms that need to run the kernel
>>> from a start address above the default (e.g. to avoid colliding with
>>> a firmware-reserved low-memory region) can end up with a TEXT_OFFSET
>>> that no longer fits, breaking the build. Load it into a register with
>>> ldr =TEXT_OFFSET instead, which works unconditionally and has no
>>> effect on normal configurations where the immediate already fit.
>>>
>>> Signed-off-by: Farhad Hussain <farhad.hussain@broadcom.com>
>>> [florian: commit message, forward porting]
>>> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
>>> ---
>>>   arch/arm/boot/compressed/head.S | 3 ++-
>>>   arch/arm/kernel/head.S          | 6 ++++--
>>>   2 files changed, 6 insertions(+), 3 deletions(-)
>>>
>>
>> We currently have
>>
>> arch/arm/Makefile:textofs-y     := 0x00008000
>> arch/arm/Makefile:textofs-$(CONFIG_ARCH_REALTEK)  := 0x00108000
>> arch/arm/Makefile:textofs-$(CONFIG_SA1111) := 0x00208000
>> arch/arm/Makefile:textofs-$(CONFIG_ARCH_QCOM_RESERVE_SMEM) := 0x00208000
>> arch/arm/Makefile:textofs-$(CONFIG_ARCH_MESON) := 0x00208000
>> arch/arm/Makefile:textofs-$(CONFIG_ARCH_AXXIA) := 0x00308000
>>
>> none of which appear to need this. So which value of TEXT_OFFSET
>> are you using, and is this platform supported upstream?
> 
> The value that triggered this was 0x01008000 with ARCH_BCMBCA using OP- 
> TEE and it was using a local textofs-y override rather than what is 
> currently upstream.
> 
> Thanks to your message this had me go back to the SDK's history and it 
> looks like this was corrected earlier this year to 0x8000.
> 
> Let's drop this for now, unless you object William?

Confirmed offline with William and Farhad that we don't need this patch 
anymore, thanks for the review and suggestions Ard.
-- 
Florian
