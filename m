Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247119;
	b=zYDbZhz9yOmEV87GkyTlfcuskM31KHZSU1XWK42wAq96ZUiQOpdQZGGjnUu3yiTuueJC
	 nHyv2jX4ZREg/MXMD6DXxMrJGXzMqQKVTypudlfPJ3W69QYmRWpzNvEDcWogZzwOTsJM7
	 iNWPg3MElI9DMUPCkJSw6LsJXZOdc/x8Khu/xG+3KCPO1JJpZjv6hmS6Qgk+NDNxJFaPC
	 rfgMbYr3gql8qD0E3LZFTCS+QY/jQ9Yd1xGAqA45zhszsrBB53wFkgh4+mhQ7vgEVdjq8
	 41K8HLFdfQbUFB8nYdmtg1V3hfWgjWC8dlBn1+PRGB9NL9BMhDZDtKEWge+grdPf5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247119;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bh7bUFy5qc0noaoSG65raHn4M+4BH9PD3LtnYvDdH7c=;
	b=SqhalqLVVERXUuPaxGe7qIpYYE/bdXckptqGagZnrbT9AOcYCwtVM00xr38lV52JGuxp
	 youR13ksTqFBfzClHmqaf/s81btg67q52/AvIC64bRApHgi0CQHU/ORfm/mu1nLgSB2Dt
	 TdaeXcM15ET3tSt15HbFVfpoUwb6j+Xrmz08mfmz5VKfNVDfcG7NNn6HLV2kgf2fk3C7u
	 c0SoS7nsMV5kNCs9VqtcmKYloHd42LOeq6wMuckS9ZjWfYcXrIkEGitnJGduGw9Sq2m0i
	 w6q3PeMx0QvKVl+kHDeAIiVjqbvrRC3j0xcWRHk6WXQ8yzKLEGJhupiB7cWnE6KTMlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zb4qfZKh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dXZPGzgS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3CC60A380E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3CC60A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zb4qfZKh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dXZPGzgS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797247116;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bh7bUFy5qc0noaoSG65raHn4M+4BH9PD3LtnYvDdH7c=;
	b=Zb4qfZKhI/pbfzdm4OGK5d5GN+c+7f0v4I0356bP0yelvXFFjSG9wkbAquy0ve8e+n/P/e
	veAGMx44hdGn78+mwb2yJc97pxbRlbpforld2dA/n0HwGWNiN/gJvPUMZWnqFv0BkLLpQG
	myqlyqXCPcKqSWCoWqnzd3cD8pOm1ps=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-425-sg3AGWNbN3Wqbx_EZWDvMg-1; Mon, 14 Dec 2026 11:18:34 +0000
X-MC-Unique: sg3AGWNbN3Wqbx_EZWDvMg-1
X-Mimecast-MFC-AGG-ID: sg3AGWNbN3Wqbx_EZWDvMg_1797247113
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a17741243eso2760635e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797247113; x=1797851913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bh7bUFy5qc0noaoSG65raHn4M+4BH9PD3LtnYvDdH7c=;
        b=dXZPGzgSLaJfoiIwYmebczIgcmD0AWsqQhJQRn8fLG+M/HVYZXrimBEkzz7Z4m99IT
         DTz9/S5s09Mv87NCbhtdbY6l23Uup0RmicxVkcvbBSvSwgL2+lyFI0vIQErZv+HLj46E
         mtr969n9F/m62DV9Rjt/e7smTa8vTEyWpzr3p8tWPVN8AYLvuwHzmUHTGY9xyIK7pzhr
         C6FJKXNzAlcMdIlmqGET+qeGZ10gGnWJHvLydw03h1yZ1V2/LSCO+v8Y/mCfh7EXsjTj
         KaHwaYlVdUQEznc0UrVqn2d1EX/HkUOLbrwe3foMQdRabcjwY8lf0SMPK/ZCUOHuD38r
         TCuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247113; x=1797851913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bh7bUFy5qc0noaoSG65raHn4M+4BH9PD3LtnYvDdH7c=;
        b=wxmn4UUaF5dRf/StIQJVZvgxyDn2f5odkLMe2vRbSihQKqDJ/c1tPsHXvwGyBxb6NA
         h23YC5034jToTtDli4ZNOUb97MfjS+Tkkw2/D76fhZJNbabkBOujMA06yywgkuRz9JSh
         PKs0DIRzi1URic5HF+wtIDmNFq0+uuM8gb8dxXgJDymc9N7WQtRJNrmv82+bWj3LgSFR
         mx0GONq8+qNSSfZiPjv/eOsNZojD21+oUazjFAej99J4mUhuxNxdG5j62iLLciVJElPb
         Oc6acpy2co8RJ6aqsR3uaOL+PTMNiR+GKHBil7JNqAhxmj9JMPX03hvB31jcLJmd9Rle
         NeAg==
X-Forwarded-Encrypted: i=1; AL+hErG4M2KG/Yq/6QlQfr+evtWBdXSuZqhl6+rdZeg+GW7FYmLWQNRaKodnIgY3Da6n0tir7AXVQsmCUocamps=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dNykh7hQ9v0uoaRtURMPgrez7/Bx0qMunaZ+C7wS0UDa8RYVf
	+2IUQGMZWBM6c51hqdt9nmzxIZOmgs3A3X7tsRc9LCDOrbSeBk7z6wLby0So2rVVgC5G2Vjp56h
	juFlxpHc2HqITAONk7qkuvr1flc36usxOFU1KmnwV++PxsvasXzqOr+SRLW1UwcJrTA==
X-Gm-Gg: AZFdTZd5+SrqmXocejb6tcupYKoa1KvBcyLZBgBgvdkC6Pov02ugE/2NwaTu/uGT7vR
	aZCQrfG6/EnSBh/13FP6g1FkUoROnwm8NuzGriRw6oAmE/eA8lHGkwhXsye3TI5/cJTU2PRetcr
	82GNNiTNRAOPLVMCYzCR4sndgTlV11FWJcL/6qJrHBIorwvkio/w8e7YixgDTkvX5EzEybguG5E
	N1nlbbsvPNmsl8zM9qiOYt5Y1PBlxZQGeQnHfvY+souQxHXGsMDB9l1Rm+tHUASKjEhZLVC3NX3
	sTIJdd+UpURqvuuwQZ/PX/684idzKILeWnSgm9kZguQTOOAR4PUVKZ/WChM0QgRxvsu6Em5kTHs
	JdMYCdNAiURHcDRdZO14mdi7GKzs5gHezPAsZaq0rFsGtFWyepcc5EPZyQK/m3RaHN0ojFHvMZA
	TXpT3nXiMoM4Jo1ZUZ8YuraJCq7l6GO/AAinP+8mDy2TAy
X-Received: by 2002:a05:600d:82c7:b0:4bc:8888:bef1 with SMTP id 5b1f17b1804b1-4bc88d50af8mr85489675e9.17.1797247113217;
        Mon, 14 Dec 2026 03:18:33 -0800 (PST)
X-Received: by 2002:a05:600d:82c7:b0:4bc:8888:bef1 with SMTP id 5b1f17b1804b1-4bc88d50af8mr85489255e9.17.1797247112835;
        Mon, 14 Dec 2026 03:18:32 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm269416955e9.15.2026.12.14.03.18.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:18:32 -0800 (PST)
Message-ID: <771dc183-61f2-42f3-9616-69224e9d54a6@redhat.com>
Date: Mon, 14 Dec 2026 12:18:30 +0100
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
Subject: Re: [PATCH net v8 0/2] net: dsa: sja1105: preserve the PTP_CLK pin
 function on disable
To: Ahmad Byagowi <ahmadexp@gmail.com>, netdev@vger.kernel.org
Cc: richardcochran@gmail.com, horms@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, olteanv@gmail.com, andrew@lunn.ch,
 linux-kernel@vger.kernel.org
References: <20261208002852.27463-1-ahmadexp@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261208002852.27463-1-ahmadexp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 01:28, Ahmad Byagowi wrote:
> The EXTTS and PEROUT callbacks share the PTP_CLK pin. Disabling one
> function must not switch a pin still used by the other function.
> Keep disable behavior independent of the mux selection.
> 
> Changes since the mixed v7 series:
> - Split out driver patches 1 and 2 as suggested by Simon Horman.
> - Keep the EXTTS code unchanged and carry its Reviewed-by.
> - In PEROUT, select the pin only after validating and programming
>    the timing registers. Do not add rollback after the start command.
> 
> Previous series: https://patchwork.kernel.org/series/1224818/
> Split suggestion: https://patchwork.kernel.org/comment/27445059/
> 
> Coding-assistant support was used to revise the PEROUT patch, prepare
> the local regression fixture and edit the changelogs. The mux ordering
> follows Simon Horman's review.
> 
> Validated with standalone tests that execute the driver callbacks
> against modeled SPI and clock operations, and PTP/SJA1105 object
> builds on x86_64 and i386 (allmodconfig/allyesconfig, W=1,
> KCFLAGS=-Werror). No physical switch was tested.
> 
> Ahmad Byagowi (2):
>    net: dsa: sja1105: keep pin function on EXTTS disable
>    net: dsa: sja1105: keep pin function on PEROUT disable
> 
>   drivers/net/dsa/sja1105/sja1105_ptp.c | 16 +++++++++-------
>   1 file changed, 9 insertions(+), 7 deletions(-)
Given both issues addressed here are present since day-1, there
is no H/W testing, and we are very late in the cycle, I'm applying
them to net-next.

/P
