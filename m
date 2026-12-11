Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997017;
	b=TTD0pdI0LGTrLs0rK+aoEwKwSuKX75xDBNdlQkc2tuviTe1LEchhzQD9UKSdxql4BrZR
	 4UithvOoMjzmfrx8omRtSVz4AMN52TEyZ4s/SKIMAB93de6n0OcUI/n7B8Va8iT+lz+Wx
	 LhE2sOBq5ev7ZNtv2TuwrPD7MSvHf9eRbETy6CH1zCN6M+7p1+qmmXkmdlPc67th8LWXu
	 AHF185xoNs0HddKzK3qov+kodkFpA96u+SCso7N8V5J6VZoQADc//SSRjqlpRs+vMorao
	 GS7S3fXpSG7aVphEYTlAIhwQYwqkv8DXnq88d5vbCFFuYP8+51/cRuf5VX9FTbPISiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997017;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=1cZUoovYZzMtFYUTblPvdxq8ZOrk+xYJnPM80t4wyq8=;
	b=EA3m6u6FSGBqsiKiC0VCG0c/Fso8DxEav0FUvUE/WEHCW+Z1Cpi75tsKYaW/00VQIuov
	 ujD9+0g6ElCBmDn+un7i8DJRpvV173l6IRnoc1oEB0nAaD+BZ6K7kPgQcBDNg5z4bndQj
	 4vyElrsl1OeMyfcblFvzAcnYtisALrWsPmZX9ddnWvpfLK9hh63wimPUcpLnBTb5L6hWn
	 PGpPPOPZaZyecGM9YPNm/MdLnqkJ7+vyywNJ0zhCcfq4IQdO5FnTwr62MjZWT8ItHGle4
	 d14hE2UPOyMg4CE/38PTieCOeRAYXAmEHEIpErvXsk4cFOxJ5+V1AuMsiLbNx1bYCig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wY9rXAFx;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA7D606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wY9rXAFx
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id byToxWBaTV16Ic10qxMFMz; Fri, 11 Dec 2026 13:50:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c10pxo16wl0cZc10qxhl6o; Fri, 11 Dec 2026 13:50:16 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1bff98
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=EgahoUkMAAAA:8
 a=JAvKSIzPfkAc1nriKq8A:9 a=QEXdDO2ut3YA:10 a=iu1RdAkWPggJNXp73yw7:22
 a=D2SkTF70-_n5gOfERQdM:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=1cZUoovYZzMtFYUTblPvdxq8ZOrk+xYJnPM80t4wyq8=; b=wY9rXAFx9jRr
	XVYNwT0n95IhUeyi0ikUhDUXZ75zS3jcSSZ6iTerbX66b19uFpi9QMZGSNzPhqvVjKOAhwqSGcEN+
	ajj02zm5GsMLdQEdVpcyJIoh8o8E1rhY+VxQ1VBbJuizFyJsKJQHUoCmM12Ela9gpq6qHXjF4ZimU
	YdauHzYnC6rrU6EQEn4fUQkL7pUBc4dKfW1IoHe09zoXJNtr3kAzNS1FSTY1nDHGgVs9UAgZk1H3Z
	aT8u28kc8JIL5R3qwQ7A1GAJ+yt1V2MFoRu69fhgEdYZCgwy+FvBxJXea5ldr/d497XhLCe7mh9rU
	u16df9lZVJCeO6OpCLDm6A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:46560)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc10p-000000017Y8-20yK;
	Fri, 11 Dec 2026 19:20:15 +0530
Message-ID: <a098ca15-d609-4a16-84c6-a48225498db9@roeck-us.net>
Date: Fri, 11 Dec 2026 05:50:14 -0800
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
Subject: Re: [PATCH] watchdog: pika: validate the heartbeat from
 WDIOC_SETTIMEOUT
To: Guanglei Zhu <zhugl3@xiaopeng.com>, wim@linux-watchdog.org
Cc: guozh23@xiaopeng.com, linux-watchdog@vger.kernel.org,
 linux-kernel@vger.kernel.org, Liu Chao <liuc63@xiaopeng.com>
References: <20261211101658.1859933-1-zhugl3@xiaopeng.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 xsFNBE6H1WcBEACu6jIcw5kZ5dGeJ7E7B2uweQR/4FGxH10/H1O1+ApmcQ9i87XdZQiB9cpN
 RYHA7RCEK2dh6dDccykQk3bC90xXMPg+O3R+C/SkwcnUak1UZaeK/SwQbq/t0tkMzYDRxfJ7
 nyFiKxUehbNF3r9qlJgPqONwX5vJy4/GvDHdddSCxV41P/ejsZ8PykxyJs98UWhF54tGRWFl
 7i1xvaDB9lN5WTLRKSO7wICuLiSz5WZHXMkyF4d+/O5ll7yz/o/JxK5vO/sduYDIlFTvBZDh
 gzaEtNf5tQjsjG4io8E0Yq0ViobLkS2RTNZT8ICq/Jmvl0SpbHRvYwa2DhNsK0YjHFQBB0FX
 IdhdUEzNefcNcYvqigJpdICoP2e4yJSyflHFO4dr0OrdnGLe1Zi/8Xo/2+M1dSSEt196rXaC
 kwu2KgIgmkRBb3cp2vIBBIIowU8W3qC1+w+RdMUrZxKGWJ3juwcgveJlzMpMZNyM1jobSXZ0
 VHGMNJ3MwXlrEFPXaYJgibcg6brM6wGfX/LBvc/haWw4yO24lT5eitm4UBdIy9pKkKmHHh7s
 jfZJkB5fWKVdoCv/omy6UyH6ykLOPFugl+hVL2Prf8xrXuZe1CMS7ID9Lc8FaL1ROIN/W8Vk
 BIsJMaWOhks//7d92Uf3EArDlDShwR2+D+AMon8NULuLBHiEUQARAQABzTJHdWVudGVyIFJv
 ZWNrIChMaW51eCBhY2NvdW50KSA8bGludXhAcm9lY2stdXMubmV0PsLBgQQTAQIAKwIbAwYL
 CQgHAwIGFQgCCQoLBBYCAwECHgECF4ACGQEFAmgrMyQFCSbODQkACgkQyx8mb86fmYGcWRAA
 oRwrk7V8fULqnGGpBIjp7pvR187Yzx+lhMGUHuM5H56TFEqeVwCMLWB2x1YRolYbY4MEFlQg
 VUFcfeW0OknSr1s6wtrtQm0gdkolM8OcCL9ptTHOg1mmXa4YpW8QJiL0AVtbpE9BroeWGl9v
 2TGILPm9mVp+GmMQgkNeCS7Jonq5f5pDUGumAMguWzMFEg+Imt9wr2YA7aGen7KPSqJeQPpj
 onPKhu7O/KJKkuC50ylxizHzmGx+IUSmOZxN950pZUFvVZH9CwhAAl+NYUtcF5ry/uSYG2U7
 DCvpzqOryJRemKN63qt1bjF6cltsXwxjKOw6CvdjJYA3n6xCWLuJ6yk6CAy1Ukh545NhgBAs
 rGGVkl6TUBi0ixL3EF3RWLa9IMDcHN32r7OBhw6vbul8HqyTFZWY2ksTvlTl+qG3zV6AJuzT
 WdXmbcKN+TdhO5XlxVlbZoCm7ViBj1+PvIFQZCnLAhqSd/DJlhaq8fFXx1dCUPgQDcD+wo65
 qulV/NijfU8bzFfEPgYP/3LP+BSAyFs33y/mdP8kbMxSCjnLEhimQMrSSo/To1Gxp5C97fw5
 3m1CaMILGKCmfI1B8iA8zd8ib7t1Rg0qCwcAnvsM36SkrID32GfFbv873bNskJCHAISK3Xkz
 qo7IYZmjk/IJGbsiGzxUhvicwkgKE9r7a1rOwU0ETofVZwEQALlLbQeBDTDbwQYrj0gbx3bq
 7kpKABxN2MqeuqGr02DpS9883d/t7ontxasXoEz2GTioevvRmllJlPQERVxM8gQoNg22twF7
 pB/zsrIjxkE9heE4wYfN1AyzT+AxgYN6f8hVQ7Nrc9XgZZe+8IkuW/Nf64KzNJXnSH4u6nJM
 J2+Dt274YoFcXR1nG76Q259mKwzbCukKbd6piL+VsT/qBrLhZe9Ivbjq5WMdkQKnP7gYKCAi
 pNVJC4enWfivZsYupMd9qn7Uv/oCZDYoBTdMSBUblaLMwlcjnPpOYK5rfHvC4opxl+P/Vzyz
 6WC2TLkPtKvYvXmdsI6rnEI4Uucg0Au/Ulg7aqqKhzGPIbVaL+U0Wk82nz6hz+WP2ggTrY1w
 ZlPlRt8WM9w6WfLf2j+PuGklj37m+KvaOEfLsF1v464dSpy1tQVHhhp8LFTxh/6RWkRIR2uF
 I4v3Xu/k5D0LhaZHpQ4C+xKsQxpTGuYh2tnRaRL14YMW1dlI3HfeB2gj7Yc8XdHh9vkpPyuT
 nY/ZsFbnvBtiw7GchKKri2gDhRb2QNNDyBnQn5mRFw7CyuFclAksOdV/sdpQnYlYcRQWOUGY
 HhQ5eqTRZjm9z+qQe/T0HQpmiPTqQcIaG/edgKVTUjITfA7AJMKLQHgp04Vylb+G6jocnQQX
 JqvvP09whbqrABEBAAHCwWUEGAECAA8CGwwFAmgrMyQFCSbODQkACgkQyx8mb86fmYHlgg/9
 H5JeDmB4jsreE9Bn621wZk7NMzxy9STxiVKSh8Mq4pb+IDu1RU2iLyetCY1TiJlcxnE362kj
 njrfAdqyPteHM+LU59NtEbGwrfcXdQoh4XdMuPA5ADetPLma3YiRa3VsVkLwpnR7ilgwQw6u
 dycEaOxQ7LUXCs0JaGVVP25Z2hMkHBwx6BlW6EZLNgzGI2rswSZ7SKcsBd1IRHVf0miwIFYy
 j/UEfAFNW+tbtKPNn3xZTLs3quQN7GdYLh+J0XxITpBZaFOpwEKV+VS36pSLnNl0T5wm0E/y
 scPJ0OVY7ly5Vm1nnoH4licaU5Y1nSkFR/j2douI5P7Cj687WuNMC6CcFd6j72kRfxklOqXw
 zvy+2NEcXyziiLXp84130yxAKXfluax9sZhhrhKT6VrD45S6N3HxJpXQ/RY/EX35neH2/F7B
 RgSloce2+zWfpELyS1qRkCUTt1tlGV2p+y2BPfXzrHn2vxvbhEn1QpQ6t+85FKN8YEhJEygJ
 F0WaMvQMNrk9UAUziVcUkLU52NS9SXqpVg8vgrO0JKx97IXFPcNh0DWsSj/0Y8HO/RDkGXYn
 FDMj7fZSPKyPQPmEHg+W/KzxSSfdgWIHF2QaQ0b2q1wOSec4Rti52ohmNSY+KNIW/zODhugJ
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261211101658.1859933-1-zhugl3@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc10p-000000017Y8-20yK
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:46560
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKSQmORi0pmarSS8fVRAB1GIw66sNhwH+SfGP6f8nDT5xIUVIELIgE0clikZw9OWbVLGRocwUoxAsthLsTT1xL4mLmoUHSEy1/5RRUJpL88UuR408ABr
 +EGUcsbMcti+VUdcGwGNuK5hLo/mzZgkVSZcMS282uXhTwz4Abx4AEWLTqBK3DyLikP0zCxtW8l9re/m0yQZvY7y0cF2zVXbYavaogD8FXeBlpC/Ogvxh8P0

On 12/11/26 02:16, Guanglei Zhu wrote:
> From: Liu Chao <liuc63@xiaopeng.com>
> 
> The user space timeout is taken from the caller without any check:
> 
>      if (get_user(new_value, p))
>              return -EFAULT;
> 
>      heartbeat = new_value;
> 
> It is then turned into the next deadline of the internal timer:
> 
>      pikawdt_private.next_heartbeat = jiffies + heartbeat * HZ;
> 
> A zero or negative value puts the deadline in the past, which makes the
> timer stop patting the watchdog and reset the machine right away, and a
> large value overflows the multiplication.
> 
> The hardware is programmed for WDT_HW_TIMEOUT seconds and the timer runs
> every WDT_TIMEOUT, so only a heartbeat within that range can be honoured.
> Reject anything outside it.
> 
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

Old driver not using watchdog subsystem. As I have mentioned
several times before, I will only apply patches fixing problems
in such drivers if they are severe and if they are observed
with real hardware.

NACK.

Guenter

> ---
>   drivers/watchdog/pika_wdt.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> Verified by compiling an x86-64 allmodconfig kernel with this
> change applied (zero warnings).
> Requires the PIKA FPGA watchdog; not exercised at runtime.
> diff --git a/drivers/watchdog/pika_wdt.c b/drivers/watchdog/pika_wdt.c
> index 09fc76aaa051..6cbfca0b38c8 100644
> --- a/drivers/watchdog/pika_wdt.c
> +++ b/drivers/watchdog/pika_wdt.c
> @@ -196,6 +196,9 @@ static long pikawdt_ioctl(struct file *file,
>   		if (get_user(new_value, p))
>   			return -EFAULT;
>   
> +		if (new_value < 1 || new_value > WDT_HW_TIMEOUT)
> +			return -EINVAL;
> +
>   		heartbeat = new_value;
>   		pikawdt_keepalive();
>   

