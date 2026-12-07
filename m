Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664038;
	b=k9QRZ9zoCeLchIpd1LnTWc9d1mWutMzsRo4kN0WC2SWpmi8N9alfCbJhRbKd6nkAU2NZ
	 wnP+rIM+Jx/nkbXrs0tbdjRiRaTRdCO10ysK0OXjMEB1+0h+BAD4IPUmqnTG3Ltr0iBeU
	 Z0b6STML+xTPxaVUe0dKfZPARCuR9+qhgXoTWezCJcGfHnFRwd/IatPzUJWlssGp4mcM8
	 tCjDFNGxgM0FQOqfGghtkVFEjG11cWDt4WM2udCsV+M9VUHGuG5ggRAgem1HivetBoouC
	 UecG4O7QMnqt6PpYore8MXiOppibcVc8ZbRV0dSx3tyQBnJeM0iIsXnGifPEMPCbhzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664038;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
	b=Nnc09SxgOKJgIvAtKY/kJqFg1R02XIXfAUS/Nl6UpNW8o2gV4Rqc421mF3rS5+UU5r0L
	 ljVBZi4txgK+b5aPltRc8A5UX/JMJZTc4OH4gKFyQ0ElR75bvXk6bR9BfXxITVZzj9mjM
	 T4HTcqn8BwyI0G58OsRI+Ur56/EBY3v+LAoWryoaAZw8j/cp19odx5CKxIKY74DKwP3dk
	 qvz2nDNkx/PI54uiSPmaTr/4yzYX/Lga//14pd5RJJpmvUFrsZrUeYagGQgZzsu9ukF4B
	 oaWKNVQ4qhtUHIkWQ70zDRTL/hLLX11/e+qkoRSem8RwqQx29fo8CzYGz+NFzIEepsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PaPzWuOm;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C67606A687
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C67606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PaPzWuOm
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b413997581so2127620a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:20:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664036; x=1797268836;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
        b=wbyITAsv2+H5A03pOJud7BJcMvmXX+nAWNngTqMV2T7hKRUCvjzsRe2HZt+ZbWfyr8
         BEh0tOEElCLGpPVg3gdfEBqCD7p4TABuU3NknvTwRucvZ7NpTzxJuk6k+DLObg72dUHN
         bedQmhuZw+PH/loJpfqQ8DVqhUi4gdNzbJPtkMJB0IoG6A+/uuYUTtAgjmXeVso6EGvt
         sDimfIdroT7ZhS6DdRh4AnRBjrGWUh+mpjK1BFAKzkUUI8O3iLrkTTLthXsiJun06dMS
         DrPkM0ZWNIhQLrsL4KzvidZG8+bWByn46DDxkK+/jPdPlcJK/MV6O17XF6gWTE2ELIJd
         A9/w==
X-Forwarded-Encrypted: i=1; AL+hErHAb8f2G+2FPc8HIafxgGWHtRuuNd/FR82DTIb5Ci/rkKBNXxZMOT3jJyV0Zmn3evKjJKzAmAxp20GapzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcQ/Pl3URQ6qAtG1gO161xqikO8ZiDO2Xmlj5RxwlyS36iud5t
	eQV/7nF0SyskHMCAmm2i7wscX2ihcnd46zBgaHkMsaTyDOE/iwe6jSsj1/gdbOjR+ehHQ+0Er37
	W8lHEl7NZVh2BGhdO3nP/3t4n2xOu0/KUizNTbg0+YW76gz4lelr3zENx2Zpgn3NVfZY0yB+HOn
	qYxoqJKw2DPAPbLkSCal9kOZMH1kSz/IANh2kFfJVkjIQOfBHghkIkoMRjX42xVMaOu3Qxgb+F6
	gfgCdFRD9VVXmBIpsq8Uf3O
X-Gm-Gg: AZFdTZccj4bOQ3r0D64PnUVydusczMGmfninrOCN1srap8TfASNbLNOSx7Ys9e0bvdE
	iW10kZeYDRVwZdo47AIBq7hr9MYNjKcIYAHHVuB/f157+jd+2eEuIhKtQPoCOytIVytpl0t5xq5
	dmfVgAHw3O0tWMC3UO4OxLo50WjQBGgVt/3RnfERgZ16sOgYfy6uCxNBRDdXNWrgkJ5VCkrnIN6
	dLQF62HWCmcSKfK0beLQTQQtKIZLG5WfuJWPwvs7xGzZxwgu41frNOer4/8BXeuSW/MGR4erAA7
	KiesN9SMih3eeR2sLyJFGT1YkdWR5uzwZXoM3zINW3AQvlnRyIakgayjurdCpDgBD/f1tC/i9jg
	EFVA6rvoJhPsdiX0Iwz9cXO0twnBulkHqNOT68SYPJdasiZPgNlQT9gsdcU5R+px2YzV+EVfM7I
	al/hfwjBzsj2r8qFYBNZ9GKp0ZGIURGy4lDZZugzav
X-Received: by 2002:a17:90b:4485:b0:3b3:ba43:54c3 with SMTP id 98e67ed59e1d1-3b5e0656ba2mr9392371a91.33.1796664035614;
        Mon, 07 Dec 2026 09:20:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84ba8139csm47999a91.2.2026.12.07.09.20.35
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:20:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so80545a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796664034; x=1797268834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
        b=PaPzWuOm61wzQFsXk3b23Vtu8zQK7BMeaIAONroIWMusSJNI9NRBbZVnl1GSeUGpcO
         8aXDCPoNu4o4sBh/xhWA1FWov5+6wZ4ahCDJN+GF+QkUbMo7ko0T49MnpFqr5a4NhJgD
         /r0DViL8k7i1fqvRLJLD3wTxTNcN40UZG91bc=
X-Forwarded-Encrypted: i=1; AL+hErGxPKsitKQryiu+2gcKec0xGtkIYpfESZxxLunEns0uQulB4Q0H/BdjYg2wr7Q/WpKzqO/QeVVxgyy2usM=@vger.kernel.org
X-Received: by 2002:a17:90b:1650:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b5e068df59mr9889482a91.46.1796664033388;
        Mon, 07 Dec 2026 09:20:33 -0800 (PST)
X-Received: by 2002:a17:90b:1650:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b5e068df59mr9889453a91.46.1796664032867;
        Mon, 07 Dec 2026 09:20:32 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm144630a91.12.2026.12.07.09.20.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:20:32 -0800 (PST)
Message-ID: <47584289-f102-4a5e-a5fa-10da40434da2@broadcom.com>
Date: Mon, 7 Dec 2026 09:20:28 -0800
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
Subject: Re: [PATCH 3/3] pinctrl: bcm4908: Set .owner = THIS_MODULE in
 bcm4908_pinctrl_desc
To: Ian Rogers <irogers@google.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>,
 Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
References: <20261206172052.3906812-1-irogers@google.com>
 <20261206172052.3906812-4-irogers@google.com>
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
In-Reply-To: <20261206172052.3906812-4-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/6/26 09:20, 'Ian Rogers' via BCM-KERNEL-FEEDBACK-LIST,PDL wrote:
> pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
> and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
> try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
> pin controller module pinned while consumers hold pinmux reservations.
> 
> Because bcm4908_pinctrl_desc omits .owner (and bcm4908_pinctrl_probe()
> copies it verbatim before calling devm_pinctrl_register()),
> pctldev->owner remains NULL and try_module_get(NULL) silently succeeds
> without taking a module reference. When built as a module
> (CONFIG_PINCTRL_BCM4908=m), the driver can be unloaded while consumers
> are actively using its pins.
> 
> Set .owner = THIS_MODULE in bcm4908_pinctrl_desc.
> 
> Fixes: f7e322d99f11 ("pinctrl: bcm: add driver for BCM4908 pinmux")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
