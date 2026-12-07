Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618201;
	b=icWlIVH/E38z7h5aKWfgxe21yvZA/O5e8U+cZLJc5MF60OIJrppL7WQj6SfbhkeugY55
	 u4H+xKm0ur7SIeOWNCWRJGCgItWaSL/V+E+Aikuvif1+m4Gbmzw9fOntHKh8QSQ4CHxEm
	 vfxVnvHoMifmJv5IhYLwVriFJOwhPwF5xvOUTMJAMfQgHuFPpF0nW4GkeYWX8J6zJwjxy
	 FeqNVNDuyV8zUQHIHDvImakkY43FMKzHvmPJ65fP9zo2UvFEh5p+vOl2AkwRh1Tjuz66I
	 mh8rskku/8qyOtagKEvwPoBRSfkQnQB6TO0uX8Ir6I6o8mwxqvtcxQdLvsQ/aRVQ6Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=;
	b=1+iOO/B5C7hgUlD2vcfInxJfXKQA50iD1SsTRl7VBkg1/YztbemsmQyCUouQEgYFa+Gm
	 Z++/QXwoN/ARGisGNQ+O8aczY/Y+ING9Ttv8nL0dNU9TUsINAwJ3XMdCkUXTImhhWrJbe
	 qg9zozTLIe1H8ngBe6GYSQ3rjfc8HuBlaMu+LtGCHBUhCHdsWWHdXj17IjPTvU+zk8xm5
	 JKAieWtFmtwCEl1c32uXyVUZHl6RoKH4tKmzO7+tONCoALikxcrICQK52Ybqk1FqGAUmQ
	 DDj8sy/O04y3hEu2SUoc7XsXIxUPF7/FZXQXk42c2bdszJgymDL5DTI/f5NDXeFDflQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HXVYlQPI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYgYPL+s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2969A606A6A4
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2969A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HXVYlQPI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYgYPL+s
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746BAi2016624
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 04:36:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=; b=HXVYlQPIFzQ4aSMS
	UkstQ5vFMyGbP3w3K58fGUYIX2/PD3p8Bk+fVQYaWb/RGNg3CZWxT4iSZ3XWxCUn
	BD898ADuAe1Lgh9BBBrrNrFv1q9S0XHHilrP7D0BWixTALq3FHTR0rwrzsuyl0mX
	GkSbF4ooxGA3p5Dx6XI9DCfxyNTJKMqvbq5Lhs+GChJJAKbi4t/ewYv4dtqxkzP7
	LcZnSpQnZqNtpZSUHOaOZOsuKAfE6f/tD7P5I/Gmbcw6yy45EU6xBLxjrXIJvE4m
	tZxD5gu3H02qNtaTRJ/7bTWdJmRcbcbSb0FCc1OUq2tt2Kku2vqol3IjQePm50Mm
	+HT41Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj5epk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:36:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so2732520a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618199; x=1797222999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=;
        b=gYgYPL+sCECnqUISvfQ81hAq8T3UmX9KT948Ru+/aTJUpWHcCN6u9osOG/QtEQeWJE
         PV2jCZI5s45g+dE7yaMvej4PVZoUnsVl//LOfrk+EAYa36ZjnZPEbyeDr+Jzhg6Lkxbt
         D6RaO7w2tolKRD7qw8wEHQ7laYkb/3auaD4mrtqtWLVTF4JWLLpTozf7c3a4+Yg+jJUn
         OjGNBP83flVqWalOe7SLeTU8wTeN/Jg8OX1iknFokxSXumxSGeMRBvjYvYho7ugJtbx2
         ZYfxyIqxCzd/AbqOUQoC+ICcQ/F+TB6p/lPMZep9yoi7Uu6AH87qwNLdQ8DMHC8krVt3
         H4kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618199; x=1797222999;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=;
        b=REjhFFgFK3aqx70OtnoTiBLSgulNNIkv1xUxEf02HEle2Z+fLfDNukY2rz328gGxJW
         37uIbtz5nDHpr1feDRO7v4Ru2MqxHkOMRw7IIx9cma2nNEZaIeoHAA/WACKNa9X77YMX
         J2pwnfjwFgNNs0lXa1fs3IGvmnDDua/Ps+mb1OGMFhhip93RZIpzJEzOaNothrEr6Z3L
         +5nF4BgVOyPV7hryzJmuiGR9dSuPUsl/DDgXruL3y6JEtqNDFfEfDeHAALyX+fymsk6t
         I9979EeuS+KtnJ7HBDWDjPtw63IKS/N/6K6JZpiNj8Eb6IgNxdSseyVYKMsLaxk//pFT
         /TRw==
X-Forwarded-Encrypted: i=1; AL+hErEJ7pPnR6ow5WGy/1t0fbwkWw/L1cKpC046ieCUznAdlGfEe/eL5RbsoKEcA47B2MqmcUstjO0RD6YPPlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbA/SwzHFj0TDCCC9glcZIM7pV1+U77Tcjv7EOtwvS2jJfPeIK
	vnEvw0sXyPyvuocB1RQ+xQySROY1kdI3XCbIS7TgSLsSBh7HuRsu9rCmh82wBvVOjE8o23fR9NC
	PlavNvfgSjLrLK4/i0SUYVmWTpVN3lVQdxc1Xno1WE7cnH4OuUrJUtpdP94SRB+AKjps=
X-Gm-Gg: AZFdTZcdPzwAfwPejBaaPhuWOWMOZhihSeQdwqBiWf28pRQtZk05ncQsVXiyia9X3wq
	FNsQFdKYcJ8b/iAtyESPxCgXRT2qotVAnD6V+TKwOKCYEdgxytR8sImAt/wTRPb3P/pwHX2xJg1
	c5ENOhli6sVpT8MH8Y7PQcuc16BcHS57JYEzynuSKxNRoY+bUk1/D+E38cJl71w1kq61/L84cvH
	kxQCJttak00/q/nhcPCybxUPcbkVZIUFQF8XysgaLYvAAH+nP80cXIlvlM5n7I9lRX08VOQTC5t
	7FDaBkFtEbxiOHVEJSSVJQjt9NLC2+/YqvuHLV0vw+nan0bfGVP1xoVMX/eBO7wMQs/xAFjt7P4
	hBsL1XRZYNxt4yK72WzsrDrKMZq0hS4vRIkA4mSEUA+j+e/VLnmjELM3DfoSOpS33M5FSDah9DS
	5DvyYOhMHNTwocrks3p39CxxvscXGjwDnRqbdeTZqawCs=
X-Received: by 2002:a17:90b:562c:b0:3ab:9c73:12f with SMTP id 98e67ed59e1d1-3b5e0635c9emr8572214a91.24.1796618198741;
        Sun, 06 Dec 2026 20:36:38 -0800 (PST)
X-Received: by 2002:a17:90b:562c:b0:3ab:9c73:12f with SMTP id 98e67ed59e1d1-3b5e0635c9emr8572192a91.24.1796618198234;
        Sun, 06 Dec 2026 20:36:38 -0800 (PST)
Received: from [10.133.33.84] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm14576693a91.5.2026.12.06.20.36.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 20:36:37 -0800 (PST)
Message-ID: <3cefbe62-9b95-475c-bb90-93c2f23238f4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:36:34 +0800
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
Subject: Re: [PATCH] OPP: unlink opp_table from lazy_opp_tables before freeing
 required_opp_tables
To: Ziheng Wei <zihengw03@163.com>, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261204031243.1758640-1-zihengw03@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261204031243.1758640-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX10br/IExywk+
 dOMyZ422184AmjTdJpylq4mX2U2bOJ2XYxdWFRzs9MqJEE/ja3WjZpNml805Ncfl1w5+IfLtoL0
 zt/VE8YipQB7+FnqtA7caFzxZdO2wJM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX2arg92xK+2gf
 00K5N48CANq44YpoXH4I4ZHLttqWvzunc1BozUUVR+d3reKcFdkHrKhwMnYUq2Wl1GXqZ6NXhsM
 NPF4YFiA42e3X22+lQtSq2zS14KuuPw3dkCf7VHyYF0t5awqZpcH9oEt6zHKesFMLSn4NBsaED/
 /WKwBOICG7cv6PlESFUyUEtSk4pZAkPR2+a9fE9NDQGoYgQ3u7ot6SiZ0a7BPqxJE8Gs55hHPsX
 z5wniPJCzWxHEU/7vnBYqQlO+tYVlqHw+joSWGcDfHR5/q5T+cN8Dbm7TJDh24vhzn0NMN65heE
 jE3TmT5H8Hloe31ynpbQ4Ek2OWihNwRAgeCs5OpcFNpW/TxmMST8FPbf71ULN7k8B/FkcqlvYkB
 RExBI74rmq5D7ZP33JTbjULXWD9OWhrq6J6vnFMpAedqZEyz1ynFQGVAS6FjvniTg+GEw3qlSVZ
 Gsz8QPjFH4p1qcrb8Zg==
X-Proofpoint-ORIG-GUID: c2bM-FETTsnJ_jLNkVa-aHz8zL1jdpFk
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b1637d7 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=a5ZwJjRnDhLTsjx5mxUA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: c2bM-FETTsnJ_jLNkVa-aHz8zL1jdpFk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

On 12/4/2026 11:12 AM, Ziheng Wei wrote:
> In _opp_table_free_required_tables(), required_opp_tables is freed and
> cleared before taking opp_table_lock and removing opp_table from
> lazy_opp_tables. A concurrent lazy_link_required_opp_table() holding
> opp_table_lock can still find opp_table on lazy_opp_tables and read or
> write the freed required_opp_tables array (use-after-free).
> 
> Unlink opp_table->lazy under opp_table_lock before dropping references
> and freeing required_opp_tables. Release opp_table_lock before calling
> dev_pm_opp_put_opp_table() to avoid recursive locking.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: 7eba0c7641b0 ("opp: Allow lazy-linking of required-opps")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>


I reproduced the UAF on QEMU (KASAN enabled) by adding
a delay around the kfree(). It goes away with this patch applied.

AFAIK, The same window can also:

  - leak a reference, if the required table is linked after the put loop
    but before the kfree();
  - hit a NULL pointer dereference, as the count and the array pointer
    are cleared without the lock, so a reader can see the old count and
    then the NULL array.

This patch fixes both too.


Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>


> ---
>   drivers/opp/of.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/opp/of.c b/drivers/opp/of.c
> index c773766e7..cfe5b8111 100644
> --- a/drivers/opp/of.c
> +++ b/drivers/opp/of.c
> @@ -123,6 +123,9 @@ static void _opp_table_free_required_tables(struct opp_table *opp_table)
>   	if (!required_opp_tables)
>   		return;
>   
> +	scoped_guard(mutex, &opp_table_lock)
> +		list_del(&opp_table->lazy);
> +
>   	for (i = 0; i < opp_table->required_opp_count; i++) {
>   		if (IS_ERR_OR_NULL(required_opp_tables[i]))
>   			continue;
> @@ -134,9 +137,6 @@ static void _opp_table_free_required_tables(struct opp_table *opp_table)
>   
>   	opp_table->required_opp_count = 0;
>   	opp_table->required_opp_tables = NULL;
> -
> -	guard(mutex)(&opp_table_lock);
> -	list_del(&opp_table->lazy);
>   }
>   
>   /*
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


-- 
Thx and BRs,
Zhongqiu Han
