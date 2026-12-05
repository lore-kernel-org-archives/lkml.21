Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443456;
	b=HXO5xoA7KbqjxLplM38KS2hwBKd/og3EPGcHCW/6ex3U6g9ds/9Rl+PK6Jk/CcLsV8MW
	 PEvnZ/cd/gpYj84tIuHQmuafTK4v7Lfy4gGJsdsG5BKNRqvj6cpTMzAR4FIUj0xeEnnsL
	 BzWoV/HeRSKRSFaosERk9bUNGnOa8lyRR/YH3aFg29zul2HvdWoFaflg0kBhz+Jqo7rzH
	 Dn1tK4lWevtlHWJbsaZvwwOLtoBAD8Cjt5+pvlfgSFfKXA0WEAc63BximYat+ZPrG1tuF
	 Mv8O86y/mglEPYyGGwEf08RbK9e3lKDEbMdTxv6kpLAIgmsiCS3LuzXwn8g8ycxlbrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443456;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=W7QTcIcKmTAarFGFPJ1E6P4mJZzSMlWwbV312IWaZgE=;
	b=n7cwXZs+ZmHA3oADU11CVn6kOFht2ebjzWiGmDu1XHUNI8yxjiLcYZnww/9KOGc/HAdx
	 zo+LBJlr1ytz6hwHmqhztA9sGPgn1weyaruiwdMygVQFADxBZvyeZvWIHM8LOGlCWgAkg
	 hdjP2qKrxczGl9+Av63bjwhuJUEKb0tzsaCC8aMuoLXmRUVlTeNeGPrLst9Sqsx3jphqn
	 sFdHY5Vm7b8CJnZhZimNtevLdUiCwJXXkjEtD+ulLgVJwtKXFt/8epCsQvYXVc47MtmIs
	 akpAV97r4S0CT0APVDesKe2MPg3M2k9HBiPwaH2pYo4oEKdrF4l1ZiFC+Ncg4aJLL+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dTAFlVrn;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE85606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE85606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dTAFlVrn
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f045b921caso11416345ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 20:04:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796443454; x=1797048254;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W7QTcIcKmTAarFGFPJ1E6P4mJZzSMlWwbV312IWaZgE=;
        b=A1TD6eKcBCE+6MOKhCr8SyA+UpN3uHkm0vXjeFVhnIc0d9EZDkJ9v/oboG6u2bSPoF
         LjW/PughBUgIkZde30xUSZvOO1YyCtnksCGIgpiG+7CoFpPG4BgV6Q4w4j/V9nwOhKPM
         lU5RgP8J6VN6nbwdVsehdX+k6eLrTQd/vrtKEcFnhVci97bENM4Yt9Uh+Qox2kXoiSKo
         JWTIjrbnoKgnPoDjEqd4HSEll99ibi6G4tTmSh8UJBNDZ4bvezF3qWwGOtKYuwexydq7
         GUn7105fh+GJ/R76Cxm64Yeq3ygzGYoofVv2OoMC/yjc381EIcji6CJ/lAj91Xnru78C
         GOkw==
X-Forwarded-Encrypted: i=1; AL+hErE+ecPRtsTKG43VLblKqZy+iwr70NjJZrj3B9/eh4k/BvoAuEA1TiqRtXRZdnQixmVnN8QiJ54mrQbGU80=@vger.kernel.org
X-Gm-Message-State: AB4q+uGswjYmC88aepnxfCNEEJ4ncAaGAsNg0ZDOgB6Na7k/GHpvZGGk
	/QZSQqbKZVZjUjBDHd/a2Nb5BdJZiKiaInBgSyJSzXYe/uxohrW1/NXxEg5EfgIczDmLkjAWrkQ
	a8risF0X2CPxeAEwdLB3RIl2gSUfR+jHYtIpRGqap7vJugrH08TlgGN0GkWmsHxPWB3wGmMR0i+
	Yn/Q3pvreMV9Sj7+IViVi8wUb5+qUmdC01t7lBLzUPpVoVRyzTXNUVReUleB8PmQ9Gd2m9+0HoM
	B+6AMmw8LLDIc6A9s6+6ot0
X-Gm-Gg: AZFdTZdnnd40AQl5o4CA1O3FKFH9Jpp02M6r980IT/b7FQXeWo8L3uARg5Y4028NRv/
	XUeGIkbiTU3p/WFjMvuJX2TsUt7QdL3U1RUvnHURR7qg/W1tkCOmmTid97CzoxYTw15AWbrihuX
	h5Ql/MofmjMkINEW4I67V858V8GBi219tzOs46zqMgUZ5ajnucz8Xk/BWumAWSmIBioElR6lCA1
	SK08XHGkprK1SJtA0CUMJd8haFuQSQC85NLKwD7Cru04Zl/HuCBDDhT3PU057Gbr82DQjQvHoOV
	CDVBz38rMBljLjDgqiqOZ6fBXNuNCcpzNHdOsZtsFPeEvaVyK2Piny+mfo6nEUxAk0Ikt2zV0xo
	QNnksmm1J6d5HK0a4DV0948GfJxkgg5V2NcySdgwOjm6sai3wBxvv+tNmdV+xQor/zSumZW0Fmf
	/WQn5wn7du8+eZNtjDJz1LZTnpyjpWSfzBODvGtYux
X-Received: by 2002:a17:90b:280a:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b5e0695e75mr3660068a91.38.1796443454206;
        Fri, 04 Dec 2026 20:04:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddb91193sm2969558a91.1.2026.12.04.20.04.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:04:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5fad69bso2431375c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 20:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796443452; x=1797048252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7QTcIcKmTAarFGFPJ1E6P4mJZzSMlWwbV312IWaZgE=;
        b=dTAFlVrnUhKZ/KYpE6PdfnonXQMogyyOisfMfA8eTnQOySoBYlj7/iqhWgc5GzLSRq
         7hgok0MuVZ8bH+v4GMGkYW76luY/JKDTQRGDwF7tGLd1rsIvZPE+XjuF1w3OJETpVgGC
         ORouSwmMYv/hC8OKxZ1Oxx4pNxxeJcbNH5Ctc=
X-Forwarded-Encrypted: i=1; AL+hErFTd4EzxO2nwUYxTnUSCHJijSqrAwuk3hqgp2Ki+EO90EmT+EkyCeZtf6/hDqEbo1lFE89F3ADeOFGsqZQ=@vger.kernel.org
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr3561825c88.34.1796443452553;
        Fri, 04 Dec 2026 20:04:12 -0800 (PST)
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr3561801c88.34.1796443451924;
        Fri, 04 Dec 2026 20:04:11 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm11835431c88.7.2026.12.04.20.04.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:04:11 -0800 (PST)
Message-ID: <7fbbcb99-45f7-4e0f-8205-dcb9d36f8014@broadcom.com>
Date: Fri, 4 Dec 2026 20:04:10 -0800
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
Subject: Re: [PATCH] irqchip/bcm7038-l1: Fix potential stale handlers on probe
 failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, tglx@kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com, radu@rendec.net,
 cernekee@gmail.com, linux-mips@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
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
In-Reply-To: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/2/2026 3:29 AM, Guangshuo Li wrote:
> IRQ-domain creation can fail after the per-CPU parent handlers have been
> installed. Freeing the controller without clearing those handlers leaves
> them referencing freed storage.
> 
> Track each installed parent IRQ and detach its handler before releasing
> the controller. Also unwind partially initialized CPU resources.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 5f7f0317ed28 ("IRQCHIP: Add new driver for BCM7038-style level 1 interrupt controllers")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

