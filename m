Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676180;
	b=Var1YG0/i/GClRqpKMhD2OOUHZBwEYTdpHqNeC/Iyo7mtBBnSCuOwoB19wUsHCw5Py5B
	 ejlPIQylQEuKQT6nOEcSBV5L7twdq7wazWPt3ZrmbzM7ySe3lGneJ5L2Qco3vYhjHLmS5
	 XgtlcRmxL3WMcYVue7/eyB4iuX0jqCi8SIeX7pGs/sZZhq9fzo5hSgKbZaFBKcBbvqZVB
	 JTHr5bw02TXkknG5pvhkXOj2R6DhYXzvVh9Ccsi2c24Y7B2q+5RwbRb0TcyyUfihqM958
	 S5tk3ytmOQal1shXPXDWapXPYG83qcwLmb1AhTkPHZAxyTt15Ux16v8EsdRgmgiUbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yLah1MXExG5GOy5wbYH00elXeJsXoynGwAe+yfqQ2cM=;
	b=r+7+mHhb+b1Zz+oj6CLkXotQkLWr+VuXrLH4EIrWj/vVjMcqD9sqsEjtyAOzXqBbAkPh
	 IDqBx5n+pW5M6QQeH5atJSwO853Eoo1ZZ5uUyOaxIC0aDDCMR9Mk5ataYyyohYd0UgPw3
	 esaaznlcdGf3Oi0oYH3kXEocRz7kLdzoYB9IAp1uefFhXlATilYeJA4GqlnVxUyTxF9T2
	 fNwEUTOjOYG6vIl45PlM8+0I2DYoqyyBEK8ooEFDpuWyzeLiNggHwyKsplSibxXYeCv2t
	 xwfbgfbpkkT6UyBGQDVBsFIXukFa26sNkcbYg6mazeflf6vJrg1N9Ylh7IBANEvilwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwPP3igP;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC11C606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC11C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwPP3igP
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso11817349c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798676179; x=1799280979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLah1MXExG5GOy5wbYH00elXeJsXoynGwAe+yfqQ2cM=;
        b=fwPP3igP62dfq0RWbEJwGCQlnHJSOSd358S+jw4f6Y8Ocoj+LPU36Ba04V/RS0clXX
         aD6GhlNWuiTAqFDBJGOhpNm1pcQ1kbZ0oKUARpTRHbgPKrzkIjb5Wl7bHMdcG3NzMd4z
         VxLNrYoTlmRhZl8dzq9998+CCjoxesDK9i58xExQM+lQ2SKQBUWCFJxRCr2SlOBDxdUF
         OR8r49TmuQeqzTzurELefAQts1hK/oaUddzjxXkqzYB0xj9ff88tmAagKh7pdqvWVDpY
         wSW6eUeERrxvoP0wio+wMbA/d5NZqPvWyFRlABPGjkiJi41Vr0XQdaOVVV3UW4CI5OcI
         /jCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676179; x=1799280979;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLah1MXExG5GOy5wbYH00elXeJsXoynGwAe+yfqQ2cM=;
        b=fZ1ZX0CIkHRXL+UDeP0EoKSs2nC4CYgOo0Aw2urYdup3IFx/XegjmU6JKu7DU4PtFR
         4uzZ6hS19hnkh8ZQ6wSNBKIO8MuFvVIR5OAKHKzJ/c4vDYDN18DcjV9ExnbzHYC6XZpn
         IFCRfmWdsqkLL0elM4uFXBI4bZMdvp9tMealNbPhe5vjgRmhXg2O8dPBLdkpyzp0+kCm
         h2gfVbozwDSVYfLmQcgOtnIr2kKJ+hGl3PQKBswtKO2qzYdVyZlNvUP3WHzJ33yFKCgJ
         EhxcLgyZG1xJmUQZDogXNQc4AjsCg2YYjAbpRTIMtJIMSl8uTjXkvK17jdOVZgrz/WEX
         WgSg==
X-Forwarded-Encrypted: i=1; AL+hErEG+sL0DxL7yzOmAmHwhmcePs+h51DR7psipCgr29z9s21QZvY//UL/1z25KtBbNhj9q9X3ba0pCi/NWAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdA6XjiKZUjKBUW/kO0mhZ36jwUOOna3B0xi8pZNxydc5tDkya
	cNjMf1a2bYxgAwVBoId4ZAafyq1sq6/s+fox7219e8OOibz03yyHC/5H
X-Gm-Gg: AZFdTZcOcBd4eKOaP2WCcbs85DDhF2sqdvK1gsonW1kOP2lZI6Jfazkpu2ofiAtPrac
	BzfZLRbZZaOT0u1ICcaUa2mHcf0BYIxepAc8g6PGSIUeHTP1k0cHFvECBcofx4OOkWxkoCQpj/x
	meSgkD9QVDmwqZ1Y/0LaNKkXbWWB7ub69fFWhUVtT6UHYHCDDW9RkTbPqGW9jLyznGHotVfn59U
	tP30z+PJvaDJ3uW9u3wyGDmyq6LrQgfYD3fdafsO1tQ7UMLahzqC28vR1VAnu7GapH0BWctgWdp
	CwPgDxv1qeje08KnAs2U0DmulFGAcajTG3r1yAbRAylpHaOhfOqWsY+JWDMQfjCtlQp4/kFw4Zw
	rl6lJsCbifQBtFrBFAGljfNRJxRFkULVk1Xzvfyx3FkGpsRaJT0yAQW5hyLVnKhn/GdeM/q41yh
	i15048TjnyCCAZjGhn0vyq8UFs8qrY2cjl+SCRILYlwNZXZw41RzGG/47FNXGj+kZPlsUcBbTzH
	US7Kx+HL6IseB+ujT0ja6E11BeNZgi6I6ljJ8hEjmXn6O/KhdaCrI3/i/uhpqEfGb+G0lX+Ny5c
	gG0AY5XcjiQpqrUGZsPReeBD/2lX1Gs5ZF3yjrED7k6EtOqQOzBFEBubTiTL8WqZnv/KzbshTq8
	lqQRP7eddDMRKpLQU2g3BOXrxl/RxbxjwOZryXdSOZSA=
X-Received: by 2002:a05:701a:694c:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1c9b3640253mr29382673c88.4.1798676178989;
        Wed, 30 Dec 2026 16:16:18 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm109616124c88.10.2026.12.30.16.16.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 16:16:18 -0800 (PST)
Message-ID: <52a15cd3-6153-45e1-9c79-e8ed964426fa@gmail.com>
Date: Wed, 30 Dec 2026 16:16:16 -0800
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
Subject: Re: [PATCH net v8 07/12] net: au1000: restore RX buffer addresses
 when restarting the MAC
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261222174133.2885567-8-f.fainelli@gmail.com>
 <179818811675.179043.8717262079110886578@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179818811675.179043.8717262079110886578@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/25/2026 12:41 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In drivers/net/ethernet/amd/au1000_eth.c, the patch makes
>    au1000_init() reload each RX DMA buff_stat register with writel():…
> 
> --
> 
> net: au1000: restore RX buffer addresses when restarting the MAC
> 
> The MAC DMA engine advances each RX descriptor's address as it transfers
> data. Before this patch, au1000_init() only set RX_DMA_ENABLE on whatever
> address was left in the descriptor. The patch reloads each RX descriptor
> from rx_db_inuse before enabling it.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index ea2766343d518..ec28ed33bf698 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
>> @@ -724,7 +724,8 @@ static int au1000_init(struct net_device *dev)
>>   
>>   
>>   	for (i = 0; i < NUM_RX_DMA; i++)
>> -		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
>> +		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
>> +		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
> 
> [Severity: Low]
> This isn't a functional bug, but should this use the same accessor as the
> other writes to buff_stat?

Ideally yes, and this can be done as a subsequent change.
-- 
Florian

