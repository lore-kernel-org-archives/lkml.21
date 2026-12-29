Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565991;
	b=X2nHxnnlZbRT6dbxygbi1Ih7PmNPJQPA8yKrdKz5tW+5oNeJSZMbPRIprDkxFYhZVBGS
	 dzaEpa6G0QHUoiAKSIUvyaXP+xUa3Iy6xGOYmSrfMTdSW4dL7bt2P5zN/qme2om/pGJiq
	 wZS58h/A290vdsuB4DafTF0V6DqK3iSDg95cPclAUgGKrsY2qm0EMFNl+ICIZSB4+GLEd
	 llR6ijGxnrk8OsvLJCm+4izfD01tUwbaGFvkRyxiIlRLZPqAfi8mwxTeLgRXs6XAyTjof
	 8a6nYnxVp7dVLu7Bdz/hnS4GzCgY7Hnz1r+1YKpGe2ACKTpmc8TGDIV8bjeWexXNKHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565991;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=qmRUldYLDng62bkWhtvNhzBGfGEk3F16NxLWDsaRT+M=;
	b=gvZj/9kC9JNlOJjIcgKTE876flFHMSLQ74lbNncV9Gs3nz4kDLuW9Ag86OUD9rq1lKI/
	 w7kibYhbQrOdI+dmggbnEuUfbANmKvmaqsDk0eJp+PwkmkTOiE14IF4RY4TitKQ2aLzEc
	 HX7lM+NpIZ5lADgL/NWx4V5zQFfgJQzAJ3vN25BbPrfWsBHsg6vg+F85/7XFWpY/inOEy
	 YauyhGJx3iYOlbPuwgBNnRu6n3sVdDZrU7VIQ52hqFUdBqS7BiR3f5rMtuTibriY/wftN
	 kkqsxghan+qko+/7ZovbZwRVXm08zt8IOlh1dlXEdX+YUsQkndkvIkrBhbD64HyKOZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CSUeV4Qj;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82A8606A68E
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82A8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CSUeV4Qj
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so2621220a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:39:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565985; x=1799170785;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qmRUldYLDng62bkWhtvNhzBGfGEk3F16NxLWDsaRT+M=;
        b=kmJofD37RaOQmIf01Kkl2QoTlx38ghwueXHWB+uA/tOt/kIn+JNfVKq0rfXzEC0ptj
         Oe8gpucesa9GufbVOcNegoaM/TwB/ms/yxpy+AetBRBMlMkqYPOE0OWtDsA20dMEa0zc
         IWsaiA/5U00JgzsM0N3TzXPrg3wx89TximCxRYRTEgkGjeHmIV9MghPAqu/GnkS+u5YC
         L/95IucbPLQPKBFvLP/ZQQR+zi2qMaT79h+/WlTtVmtYih8xhjwFflmU0Lgjt9xH4r4K
         QS/Pjny9eF13b4WYUhNvc4+DjbF0BFI0yDrDm5QPWHLQPS71OhwrFJR9EbO0mulg9Iuu
         5kCA==
X-Forwarded-Encrypted: i=1; AL+hErHpm141vpHS8gcb5DvZrKCtTrJEr9BHfm/ARNqGep8/9AuFFMOrmxc5Kc4iOhT/jjPtMKxqqWYWxk1WYVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhbc/ZXvAHVw/GCEgGGWs/AGi3aitHDA2A5daE0FoiFAILgTGu
	q/+z4GaUh3+7Xw513HoZuOKbaBEENS8dloDyyVxOwISHg73A/uJZ53G3gq9KTRnafdmXpiN6hCR
	6b92WLZpVDmXSfsxMzgFUUf811GEnX/+s/utw7Bj/1wDwqhvXsYih55V+UPF2mIxWb/Ih9pgqkm
	woMho3Omt+yWZ85yqCetPggE4/l8L5YAbF+l4k4CD1Iu5xZcl7dC5JgFU5GSnFwBDZYBvc7amg5
	CEPqXA9veh5ZTiucsl12+Ee
X-Gm-Gg: AZFdTZfz4Vula1fqkXktvd0Z8oZ5lpJGky3U4YgCvbDVjg6xk+RfgR7h7dcVovu44nz
	DKYAR+t1Mf551vmFGOgPAOo34QoHQvmUX/f3EoK5/O+QLuEzBfM8kV9kOtSqKeXxAVxtKhsXbrc
	qey2Amjgx6qFBgaTYvO068Kkq9d1EgaHBmBfPzNitIsEwbgpvrr9f/0MlV3/2aUe5LztdHVuAFF
	Aki9cgnMFwLFnLYzB0n7QnzsWL1VpcaklHfjV0ZU5gfYdvJ/eFBW40+887Um83+jiy/5sNuJN7T
	XeghyMKyLWH3PHuaPd9gO+yzX8aiNtXnwk6j35SmYfKaDaArFF2i0WckAjp7yrjnDjhbZOrT6+v
	8+QkoLxQeXdcR7OS5bVvQ48LkcjISo2dgWX2pNpsECD9v8B5gZ6qO3Y+zPg8CnfdxIpXCBtvm/W
	vOS2ArpxlgvoDyy7ASP2fkirk6aUrEGhpBMfYqXSR5gLU3pUmXi7U=
X-Received: by 2002:a17:90b:57c8:b0:3bc:d696:48bd with SMTP id 98e67ed59e1d1-3bcd6964adamr1008088a91.55.1798565985009;
        Tue, 29 Dec 2026 09:39:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb6b9960absm20863854a91.5.2026.12.29.09.39.44
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:39:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso6656848c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565983; x=1799170783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmRUldYLDng62bkWhtvNhzBGfGEk3F16NxLWDsaRT+M=;
        b=CSUeV4QjEfr5hLW2M8+3eie0roBfgZi/CpkJoUHVY/3ko9b//NDZfMGvZrWHsFCmx1
         Qtb7qPFKWyZ2TkvBEdguAkyi4AJETQIvPyl1R0jCxcPu2g/zK0WJKLeN4R8YZG8376Gj
         fHeqO1Q7YWKl/rSeO/dAdYfv+o32uCUARdBms=
X-Forwarded-Encrypted: i=1; AL+hErHZ31b1M4oM2RkIyvDYDl2DR31w1lNKI+LEUi5kvdEDHr/zbx3DyuPc/zIAyykX0XbnubhV3mD3sEery+Q=@vger.kernel.org
X-Received: by 2002:a05:7023:e47:20b0:1c4:35ab:565 with SMTP id a92af1059eb24-1c9b731b829mr21403407c88.16.1798565983452;
        Tue, 29 Dec 2026 09:39:43 -0800 (PST)
X-Received: by 2002:a05:7023:e47:20b0:1c4:35ab:565 with SMTP id a92af1059eb24-1c9b731b829mr21403372c88.16.1798565982761;
        Tue, 29 Dec 2026 09:39:42 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm105820436c88.11.2026.12.29.09.39.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:39:42 -0800 (PST)
Message-ID: <6f1caf32-4813-4b5d-ac0a-d0ab604cff11@broadcom.com>
Date: Tue, 29 Dec 2026 09:39:38 -0800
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
Subject: Re: [PATCH] phy: broadcom: brcm-usb: reject phandle arguments without
 a phy type
To: Liu Chao <liuc63@xiaopeng.com>, Justin Chen <justin.chen@broadcom.com>,
 Al Cooper <alcooperx@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: Lin Qiaojie <linqj@xiaopeng.com>,
 Kishon Vijay Abraham I <kishon@kernel.org>, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261220061217.1720847-1-liuc63@xiaopeng.com>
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
In-Reply-To: <20261220061217.1720847-1-liuc63@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/19/2026 10:12 PM, Liu Chao wrote:
> brcm_usb_phy_xlate() switches on args->args[0] without checking that the
> consumer passed an argument at all.  When the PHY provider node declares
> "#phy-cells = <0>", of_parse_phandle_with_args() succeeds with
> args_count == 0 and never writes args[], so the switch tests an
> uninitialized stack value from _of_phy_get().  Depending on that value
> the caller may get the USB2 PHY, the USB3 PHY or -ENODEV, instead of a
> clean error for the invalid binding.
> 
> Reject the phandle before looking at the argument.
> 
> Fixes: 49859e55e364 ("phy: usb: phy-brcm-usb: Add Broadcom STB USB phy driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

