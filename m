Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169686;
	b=wpHezbhOjSPS0xmcMau0dNo04ZqxVItjmF6IhJseFs8bRrrIFxGtulUNxNCfWELIWmf8
	 SKHBiP4d92T43Q49OoGjXxPD92XlY4MH5lQfqh9R21sol4kHPk6TAC2FICev4YhTW5BT0
	 UaJl+r8eIP36ZGzoo9Y7SDMko30/RCfOSc7E9vZl+jO8EvGhbA0JQMwaQqcRKZmWMqPtH
	 q9dNo8ZI40adw/GPWVXnYMBHvDFLv32DQKgR10cTlPTzRB/fTlnm6QHHIOjrYox2U2BBj
	 xuDnvDtBAiDkgK9+vyLkJO51QYyAUSebSYtBoFyK5XcHZGIFENDm2jYevcuMgS6ynfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169686;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
	b=Id+A9HGksMB7tfZx1SqsKJHdVO5KWb2OlXAojBzZ/HrL8z6VkXO9jFvtKsxGlMHPQNkk
	 EjHRMXkmeWhBhDUE/SCMfBZMmLxDKoMLSJd1CALMJYPEWjd+5YyoGek2Erjx0sZhiAYf7
	 DSuYTkgqZvcQyCVGqrnmwoUrEHxP2wgMutCoVg6Q8PAmwnBmN96i4bajO81TRRcqaldjH
	 TFOsdsp4K3gdqcXzGg+JaUqONiaj3ZujfDBdT3/2ktde0fdCJkbyqXZBZGygCPF0h3Nnt
	 cqqYMr6bGvWwE7bLOrDiCICsn1spgxCblPXI3skI/xhExbqQVywOrZowp5iLCkE9byg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SfLcFaUh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NTD3jdjd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F98606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SfLcFaUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NTD3jdjd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIeAKi452927
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:48:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=; b=SfLcFaUhOqFmkwhI
	Od8JL33IMP5UAnO6rXxKaGhEIj6fY0mBmS/du/0L8jE+s9+aF1Jmx9U3p1YfShNY
	eMW2lxgwvyB41xobenXYAymX8NMMrPoi0FicaUjIVArMSjZniEkehjPTp3AAW71k
	BOSu7WnL0FavsnXC1b2CAnDjxwzL1lpAEs+4ht0WTmYIi+F7b1CMkVtyOUh8qD52
	JtS25SOZSIQJUedEjlLyQUIN8x68hioieO3ABR/7HolfDViPzcCX2u+5GDhx6QBT
	oo5cWcfjkZg+3Vk3GMtfbzI080uOVbw9S1AcW9JapsvPFJYja/XPv4bwAdvjAqn1
	T6oFIA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt2rkx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:48:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1263312a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797169685; x=1797774485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
        b=NTD3jdjdP2V/3GFcPdZ6hto1PtGM8dsIShQgcevrXF14s7fUmRm2TE9es11ZF5xIAh
         45kJLuiRb4kmTAEqR6Bme9FCzzwH0mQAUGw+CqLkRe/SbX4mh3D9CQtd3WH74yd0ageQ
         PbBQaI0BqRud2rbKJAkLXyOihrpJqp7TbzADITU+WPBxmSJLDhtevWSVYnqeAIzP+cZr
         MUqZP/e+em+y09klPiqEN8Nv1l/WZoE9O6MyKOHEWptvPtBB3jC0vqVrlhtEKoKLQJHu
         1KCd1I48zVdkAQpBPgwbwE+2SMSxNhY5yt0C7hfgdqefjMngwv+sy2n88ctoUkb9fdih
         dB6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169685; x=1797774485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
        b=uakqeWHJtueokazpEZNuQVMEe0xbEB6EAkX/1TikjL/ZOjRbudiT9U2fKJRlAOj8pR
         Sprr7Dc2FbAEMIVfP0Fjrf64+cqf/Gs95DlSQFZqCtd0y4ETEwAKc0FeP/HVDuSQBRnl
         hYXqzsYUlLFOzau8ygGRqRirGy3/PyxJ0oKXnNWlsjcD8KR6IiIbMy9UmAGPF6PvSEOr
         QUSbgqjL0hd8+jpv4kuVMMLQRIYRUqWRhxwik0LVJybjqXVVdc4zvKSN6z3KiMAX/3c6
         hHpOU0N71ONUwnplb6uwcFCLFViHiaMQV2NRiX1pQ2uYkAncS6+gYc81cm5l/tHXVwGt
         a5Fg==
X-Forwarded-Encrypted: i=1; AL+hErG457z7+SovaNX3Z568EYufvHLU4wK2l3/hwZRusdnNJa8humr1G9mxGI1UffqqyGI+xmyyUgjYyZZAURs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUrVuH3OUD/C3Dbc9yP1eNXnlMyvslEb9X8xRGeE4uaR24lX0V
	n4ZI6OstgK9t2qb5VjUSfcT0O321Ieru8uf4znWZUDT2x8uzB7L7sXtZmwd+fi2MCOcjpylauGe
	jBd5yroWzpkdG5JJCUYMVjLc0PieVAnYGNQo7bVJdvzqLEdg7akgMmeoZjzSYy7kTAIs=
X-Gm-Gg: AZFdTZcEG8v3tpaSq64z9a8BhjWHE94QHz2vOvpf+LVIWEEME1wY3sRp52eDtj7F4Gy
	HqlkkuaHMAAhVbkiYR4JCXa0qFdXew9gVpvDCrUzSKZs/5Y5m5hvWAc1M22QbN3slJXJIJkTSvP
	3purGCULkWyMrKhzTDg/e6QFyTWmV/avryTpNnw03/nIXh6HLAjtdsceSWihZK6HN7tXOzGSSDh
	5Zcm+Ury+g+B3Kh0m28NhYxcwji75Q7BIlgxhxatjfIR3aZd89t1NTcRagJ22SgdZ+NB+KERUrz
	Xg+OFdWi+LddPdkSGywds8uqjYxQKF5vDnv53z9Fy2RMa7DIIoQxlvDon0p+aAZZiKVZ1Va/4JN
	OeJEa5EKgw/ALD1kRcGRJaCycnZdGKMV8W8AvvxsX+1AvyctRAW//ekBNYjxSbbf91Iq4FerQDu
	6HASKC5IE5yz2x6fyu8lKFgWRhvQREdxI=
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr2527389a91.21.1797169684776;
        Sun, 13 Dec 2026 05:48:04 -0800 (PST)
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr2527361a91.21.1797169684283;
        Sun, 13 Dec 2026 05:48:04 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm12169409a91.15.2026.12.13.05.48.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 05:48:03 -0800 (PST)
Message-ID: <43677024-a156-4aab-a069-0b058302f02f@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 21:47:58 +0800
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
Subject: Re: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
To: Junlin Li <junlin_0118@163.com>, Sven Peter <sven@kernel.org>,
        Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261212105501.82997-1-junlin_0118@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261212105501.82997-1-junlin_0118@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1ea215 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=exTuIojHiOOF71P7otcA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX5mjlsudN/tsA
 HXLS1g1ZBOl0QjvKFqG2+z1HXHg5fDQAfqzRPxpWQ8EVLZP4kgXk/r16HdDuT9Daq9+bmg21mKe
 atCpUqC2+wA5q31FjbGhD5mZ/SYkf868nMlIaS+yk7pBJX90BFWqE46RDxDcknzL5z7ofAhE/Id
 Bv2EtNzE/MvtNbO+p5eI/MiwYmPGYkU/vU0LbYCV1gDzksPaUgxK4ApSyYbR5q3uOABOShc+Akx
 ZZnqVLa4MliAMZ1i0rS8eEMoPatLLGF5XLGSXRLoesQWQZdZhhsz1lVDW1qDinRyayKyHHlH7Q8
 7FAnuNRhIxHrFhNFzIjBfAxzmTJGM+qTIaY67VmnmjcDDsSGZA+IOIhh1CTTEaMy012KYIBFwtH
 lYMP3cf2nmkODHKbilQl0P5G18+jxMJY4vYti8do7pJjuCl8Wk+5w72qeXVE+gAA58akuYzIwCK
 9rQppN3tANQ47qo7K6A==
X-Proofpoint-GUID: wj9EzcO3-8F7WCLucju0mY5pBdb5tIKq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX1nRKa5sV9nWy
 uo7nutsnxMJp2liQNLdAIwGdBZ8Ax1roMUhcUdy1RCONFtTsu0+c0afkO/lPm10L6BPU+4X7uJj
 XdmQAZBRl77Aar33JsR2aA8959ZmPGo=
X-Proofpoint-ORIG-GUID: wj9EzcO3-8F7WCLucju0mY5pBdb5tIKq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130053

On 12/12/2026 6:55 PM, Junlin Li wrote:
> apple_soc_cpufreq_find_cluster() drops its reference to args.np via
> of_node_put() right after of_match_node(), then passes the same node
> pointer to of_iomap(args.np, 0).
> 
> Keep the reference until after of_iomap() returns, releasing it on both
> the !match error path and after mapping.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>

Looks right to me.

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Just a note:
The node should come from the boot DT and stay in
the live tree, so the early put cannot free it and there is no
user-visible effect today.


> ---
>   drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/apple-soc-cpufreq.c b/drivers/cpufreq/apple-soc-cpufreq.c
> index 7c50ce74f..63332f8bf 100644
> --- a/drivers/cpufreq/apple-soc-cpufreq.c
> +++ b/drivers/cpufreq/apple-soc-cpufreq.c
> @@ -220,13 +220,15 @@ static int apple_soc_cpufreq_find_cluster(struct cpufreq_policy *policy,
>   		return ret;
>   
>   	match = of_match_node(apple_soc_cpufreq_of_match, args.np);
> -	of_node_put(args.np);
> -	if (!match)
> +	if (!match) {
> +		of_node_put(args.np);
>   		return -ENODEV;
> +	}
>   
>   	*info = match->data;
>   
>   	*reg_base = of_iomap(args.np, 0);
> +	of_node_put(args.np);
>   	if (!*reg_base)
>   		return -ENOMEM;
>   
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


-- 
Thx and BRs,
Zhongqiu Han
